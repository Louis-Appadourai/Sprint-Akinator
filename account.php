<?php

session_start();

require_once './repository/userRepository.php';
require_once './repository/gameRepository.php';
require_once './utils/functions.php';
require_once './utils/auth.php';

if (!isAuthenticated()) {
    redirect('login.php');
    exit;
}

$user = getAuthenticatedUser();
$error = '';

if (!empty($_POST)) {
    try {

        // formulaire : changer le mot de passe
        if (isset($_POST['current_password']) && isset($_POST['new_password'])) {
            $currentPassword = $_POST['current_password'];
            $newPassword = $_POST['new_password'];

            if (empty($currentPassword) || empty($newPassword)) {
                throw new Exception("Tous les champs sont obligatoires pour changer le mot de passe.");
            }

            // Vérifier la force du mot de passe
            if (!isPasswordStrong($newPassword)) {
                throw new Exception('Votre mot de passe doit contenir entre 8 et 16 lettres, avec au moins une majuscule, une minuscule, 1 chiffre et 1 caractère spécial.');
            }

            updatePassword($user['id'], $currentPassword, $newPassword);
            redirect('account.php');
            exit;
        }

        // Formulaire de suppression de compte
        if (isset($_POST['delete_account'])) {
            deleteUserById($user['id']);
            logout();
            redirect('index.php');
            exit;
        }
    } catch (Exception $e) {
        // $error = $e->getMessage();
        $error = 'Une erreur s\'est produite, veuillez réessayer.';
    }
}

//chercher les informations de parties
$games = getGameByUserId($_SESSION['user']['id']);

$template = './template/account.phtml';
include_once './template/layout.phtml';
