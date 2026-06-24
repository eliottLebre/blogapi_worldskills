<?php

require_once('config.php');

// si on tente de se connecter
if($_SERVER['REQUEST_METHOD'] == 'POST'):
    // récupere data client
    $data = json_decode(file_get_contents('php://input'), true);
    $sql = 'SELECT * FROM user WHERE email = :email AND password = :password';
    // recupe data client en args
    $args['email'] = $data['email'];
    // mdp clien codé en md5
    $args['password'] = md5($data['password']);

    $rq = $db->prepare($sql);
    $rq->execute($args);

    // si on a un résultat
    if($rq->rowCount() > 0):
        // récupe data serveur
        $row = $rq->fetch(PDO::FETCH_ASSOC);
        // retrais mdp serveur
        unset($row['password']);
        $response['message'] = 'user connected';
        $response['data'] = $row;
        $_SESSION['user'] = $row;
        // créer token sur la date en md5
        $_SESSION['token'] = md5(date("DdMYHis"));
        $response['token'] = $_SESSION['token'];
        echo json_encode($response);
    else :
        $response['message'] = 'error email/pass';
        http_response_code(401);
        echo json_encode($response);
    endif;

// si on se déco
elseif($_SERVER['REQUEST_METHOD'] == 'DELETE'):
    unset($_SESSION['user']);
    unset($_SESSION['token']);
    $response['message'] = 'déconnecter';
    echo json_encode($response);

else:
    $response['message'] = 'method not allowed';
    http_response_code(405);
    echo json_encode($response);
endif;