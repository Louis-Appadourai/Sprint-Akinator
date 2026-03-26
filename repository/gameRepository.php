<?php

require_once './repository/database.php';

function addGame(int $userId, int $resultId): array|bool
{
    $sql = 'INSERT INTO game (date, user_id, result_id) VALUES (NOW(), :userId, :resultId)';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['userId' => $userId, 'resultId' => $resultId]);

    return $query->fetch();
}


function getGameByUserId(int $userId): array|bool
{
    $sql = 'SELECT game.date, result.name FROM game INNER JOIN result ON game.result_id = result.id WHERE game.user_id = :userId';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['userId' => $userId]);

    return $query->fetchAll();
}