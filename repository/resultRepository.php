<?php

require_once './repository/database.php';

function getResultById(int $resultId): array|bool
{
    $sql = 'SELECT * FROM result WHERE id = :resultId';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute(['resultId' => $resultId]);

    return $query->fetch();
}

function getResults(): array|bool
{
    $sql = 'SELECT * FROM result';

    $pdo = getConnection();
    
    $query = $pdo->prepare($sql);

    $query->execute();

    return $query->fetchAll();
}

function updateResultById(int $id, string $name, string $description, ?string $image): bool
{
    try {
        $pdo = getConnection();
    
        if (!empty($image)) {
            $sql = 'UPDATE result SET name = :name, description = :description, image = :image WHERE id = :id';
            $query = $pdo->prepare($sql);
            $query->execute([
                'name' => $name,
                'description' => $description,
                'image' => $image,
                'id' => $id,
            ]);
        } else {
            $sql = 'UPDATE result SET name = :name, description = :description WHERE id = :id';
            $query = $pdo->prepare($sql);
            $query->execute([
                'name' => $name,
                'description' => $description,
                'id' => $id,
            ]);
        }

        return true;
    } catch (PDOException $e) {
        error_log('Erreur lors de la mise à jour du résultat : ' . $e->getMessage());
        return false;
    }
}


function addResult(string $name, string $description, string $image = ''): bool
{
    try {
        $sql = 'INSERT INTO result (name, description, image) VALUES (:name, :description, :image)';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);
        
        $query->execute([
            'name' => $name,
            'description' => $description,
            'image' => $image
        ]);
        return true;
    } catch (PDOException $e) {
        return false;
    }
}

function deleteResultById(int $id): bool
{
    try {
        // Supprimer les références dans answer
        $sql = 'UPDATE answer SET result_id = NULL WHERE result_id = :id';
        
        $pdo = getConnection();
    
        $query = $pdo->prepare($sql);;
        
        $query->execute(['id' => $id]);

        // Supprimer le résultat
        $sql = 'DELETE FROM result WHERE id = :id';
        $query = $pdo->prepare($sql);
        $query->execute(['id' => $id]);

        return true;
    } catch (PDOException $e) {
        // error_log('Erreur lors de la suppression du résultat : ' . $e->getMessage());
        return false;
    }
}
