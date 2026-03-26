<?php
session_start();

require_once './repository/questionRepository.php';
require_once './repository/answerRepository.php';
require_once './utils/functions.php';
require_once './utils/auth.php';

if (!empty($_POST)) {
    try {

        if (!empty($_POST['answer'])) {
            $answerId = (int)$_POST['answer'];
            $answer = getAnswerById($answerId);

            // Si la réponse mène à un resultat, aller sur la page result.php
            if (isset($answer['result_id'])) {
                $_SESSION['result_id'] = $answer['result_id'];
                redirect('result.php');
                exit;
            }

            $questionId = $answer['next_question_id'];
            $question = getQuestionById($questionId);

            setcookie('question', $questionId);
        } else if (isset($_COOKIE['question'])) {

            if (!filter_var((int)$_COOKIE['question'], FILTER_VALIDATE_INT)) {
                throw new Exception('Erreur lors du chargement du quiz');
            }

            $questionId = (int)$_COOKIE['question'];
            $question = getQuestionById($questionId);

            if (!$question) {
                throw new Exception('Erreur lors du chargement du quiz');
            }
        } else {
            $question = getFirstQuestion();
            $questionId = (int) $question['id'];
        }
    } catch (Exception $e) {
        // $error = $e->getMessage();
        $error = 'Une erreur s\'est produite, veuillez réessayer.';
    }
}
else{
    $question = getFirstQuestion();
    $questionId = (int) $question['id'];
}


$options = getAnswersFromQuestionId($questionId);
// var_dump($options);

// Définition du template
$template = './template/quiz.phtml';
include_once './template/layout.phtml';
