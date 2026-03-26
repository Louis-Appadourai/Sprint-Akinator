<?php

require_once './repository/database.php';

function getAnswerById(int $answerId): array|bool
{
    $sql = 'SELECT * FROM answer WHERE id = :answerId';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['answerId' => $answerId]);

    return $query->fetch();
}

function getAnswersFromQuestionId(int $questionId): array|bool
{
    $sql = 'SELECT * FROM answer WHERE question_id = :questionId';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['questionId' => $questionId]);

    return $query->fetchAll();
}

function updateAnswerById(int $id, string $content, int $questionId, ?int $nextQuestionId, ?int $resultId): bool
{
    try {
        $sql = 'UPDATE answer SET content = :content, question_id = :question_id, next_quest_id = :next_question_id, result_id = :result_id WHERE id = :id';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);

        $query->execute([
            'content' => $content,
            'question_id' => $questionId,
            'next_question_id' => $nextQuestionId,
            'result_id' => $resultId,
            'id' => $id
        ]);
        return true;
    } catch (PDOException $e) {
        return false;
    }
}

function addAnswer(string $content, int $questionId, ?int $nextQuestionId = null, ?int $resultId = null): bool
{
    try {
        $sql = 'INSERT INTO answer (content, question_id, next_question_id, result_id) 
                VALUES (:content, :question_id, :next_question_id, :result_id)';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);
        
        $query->execute([
            'content' => $content,
            'question_id' => $questionId,
            'next_question_id' => $nextQuestionId,
            'result_id' => $resultId,
        ]);
        return true;
    } catch (PDOException $e) {
        return false;
    }
}

function deleteAnswerById(int $id): bool
{
    try {
        $sql = 'DELETE FROM answer WHERE id = :id';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);
        
        $query->execute(['id' => $id]);

        return true;
    } catch (PDOException $e) {
        // error_log('Erreur lors de la suppression de la réponse : ' . $e->getMessage());
        return false;
    }
}
