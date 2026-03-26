<?php

session_start();

require_once './repository/resultRepository.php';
require_once './repository/gameRepository.php';
require_once './utils/functions.php';
require_once './utils/auth.php';



if (!isset($_SESSION['result_id'])) {
    redirect('index.php');
}

$resultId = $_SESSION['result_id'];
$result = getResultById($resultId);

//si l'utilisateur est connecté, on enregistre en base un historique
if (isAuthenticated()) {
    addGame($_SESSION['user']['id'], $resultId);
}



// Définition du template
$template = './template/result.phtml';
include_once './template/layout.phtml';
