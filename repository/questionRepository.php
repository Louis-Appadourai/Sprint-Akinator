<?php

require_once './repository/database.php';

function getQuestionById(int $questionId): array|bool
{
    $sql = 'SELECT * FROM question WHERE id = :questionId';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['questionId' => $questionId]);

    return $query->fetch();
}

function getFirstQuestion(): array|bool
{
    $sql = 'SELECT * FROM question WHERE is_first = 1 LIMIT 1';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute();

    return  $query->fetch();
}

function getNextQuestionFromAnswerId(int $answerId): array|bool
{
    $sql = '
        SELECT q.id, q.content 
        FROM answer a
        INNER JOIN question q ON a.next_question_id = q.id
        WHERE a.id = :answerId
    ';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['answerId' => $answerId]);

    return $query->fetch();
}

function getQuestionsAndAnswers(): array|bool
{
    $sql = '
    SELECT question.id AS question_id, question.content AS question_content, question.is_first AS question_is_first,
           answer.id AS answer_id, answer.content AS answer_content, answer.next_question_id AS answer_next_question_id, answer.result_id AS answer_result_id
    FROM question
    LEFT JOIN answer ON question.id = answer.question_id
    ORDER BY question.id, answer.id
';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute();

    $results = $query->fetchAll();

    $questionsWithAnswers = [];

    foreach ($results as $row) {
        $questionId = $row['question_id'];
       
        if (!isset($questionsWithAnswers[$questionId])) {
            $questionsWithAnswers[$questionId] = [
                'id' => $row['question_id'],
                'content' => $row['question_content'],
                'is_first' => $row['question_is_first'],
                'answers' => []
            ];
        }

        if (!empty($row['answer_id'])) {
            $questionsWithAnswers[$questionId]['answers'][] = [
                'id' => $row['answer_id'],
                'content' => $row['answer_content'],
                'next_question_id' => $row['answer_next_question_id'],
                'result_id' => $row['answer_result_id'],
            ];
        }
    }

    $questionsWithAnswers = array_values($questionsWithAnswers);
    return $questionsWithAnswers;
}

function updateQuestionById(int $id, string $content, bool $isFirst): bool
{
    try {
        $sql = 'UPDATE question SET content = :content, is_first = :is_first WHERE id= :id';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);
        
        $query->execute([
            'content' => $content,
            'is_first' => $isFirst ? 1 : 0,
            'id' => $id
        ]);
        return true;
    } catch (PDOException $e) {
        return false;
    }
}

function addQuestion(string $content, bool $isFirst): bool
{
    try {
        $pdo = getConnection();
    

        if ($isFirst) {
            $resetSql = 'UPDATE question SET is_first = 0 WHERE is_first = 1';
            $pdo->exec($resetSql);
        }

        $sql = 'INSERT INTO question (content, is_first) VALUES (:content, :is_first)';
        $query = $pdo->prepare($sql);
        $query->execute([
            'content' => $content,
            'is_first' => $isFirst ? 1 : 0,
        ]);
        return true;
    } catch (PDOException $e) {
        return false;
    }
}

function deleteQuestionById(int $id): bool
{
    try {
        $pdo = getConnection();
    

        // Supprimer les réponses liées à la question
        $sql = 'DELETE FROM answer WHERE question_id = :id OR next_question_id = :id';
        $query = $pdo->prepare($sql);
        $query->execute(['id' => $id]);

        // Supprimer la question
        $sql = 'DELETE FROM question WHERE id = :id';
        $query = $pdo->prepare($sql);
        $query->execute(['id' => $id]);

        return true;
    } catch (PDOException $e) {
        // error_log('Erreur lors de la suppression de la question : ' . $e->getMessage());
        return false;
    }
}
