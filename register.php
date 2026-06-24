<?php

require_once('config.php');

// si on tente de se connecter
if($_SERVER['REQUEST_METHOD'] == 'POST'):

    $data = json_decode(file_get_contents('php://input'), true);
    $sql = "INSERT INTO user SET ";
    $args = [];
    // Insertion des data récupérée dans la requete
    foreach($data AS $field => $value):
        $sql .= "$field = :$field,";
        $args[$field] = $value;
    endforeach;
    $args['password'] = md5($args['password']);
    $sql .= ' created_at = NOW()';
    // préparation de la requete
    $rq = $db->prepare($sql);
    $rq->execute($args);
    $insert_id = $db->lastInsertId();
    $response['message'] = "user $insert_id crée";
    echo json_encode($response);

else:
    $response['message'] = 'method not allowed';
    http_response_code(405);
    echo json_encode($response);
endif;