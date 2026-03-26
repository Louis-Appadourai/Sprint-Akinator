<?php

// Fonction qui connecte PDO à la base de données et retourne l'objet PDO connecté
function getConnection(): PDO
{
    $host        = 'db.3wa.io';
    $dbName      = 'leilachakour_akinator';
    $sqlUser     = 'leilachakour';
    $sqlPassword = '364045184ae54e8d8ec7019694cadf87';

    $pdo = new PDO(
        'mysql:host=' . $host . ';port=3306;dbname=' . $dbName . ';charset=utf8',
        $sqlUser,
        $sqlPassword
    );

    return $pdo;
}

// var_dump(getConnection());