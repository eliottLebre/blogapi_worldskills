<?php
require 'config.php';
include 'functions.php';

// signaler les route et les méthodes qui sont utilisable
$routes_ok = ["users", "posts", "categories", "comments", "login", "register"];
$methods_ok = ["GET", "POST", "PUT", "DELETE"];
$options_ok = ["posts", "categories", ""];

// récupère la méthode utilisée
$method = $_SERVER['REQUEST_METHOD'];

// Si une route est mentionnée dans l'url on la récupère sinon on ne récupaire rien
$route =(isset($_GET['route'])) ? $_GET['route'] : '';
$option =(isset($_GET['option'])) ? $_GET['option'] : '';

// vérification que la route et la méthode récupérée sont utilisables sinon erreur
if(!in_array($route, $routes_ok)):
    $response['message'] = 'Bad route';
    $response['status'] = 403;
    echo json_encode($response);
    http_response_code(403);
    die();
endif;

if(!in_array($method, $methods_ok)):
    $response['message'] = 'Methode not allowed';
    $response['status'] = 405;
    echo json_encode($response);
    http_response_code(405);
    die();
endif;

if(!in_array($option, $options_ok)):
    $response['message'] = 'Bad option';
    $response['status'] = 403;
    echo json_encode($response);
    http_response_code(403);
    die();
endif;


// cas spéciale pour la route user
if($route == "login"):
    include('login.php');
    die();
endif;

// cas spéciale pour la route user
if($route == "register"):
    include('register.php');
    die();
endif;

// vérification du token de sessions pour les methode autre que GET si il est bon on passe a la suite
if($method != 'GET'):
    // si pas de token on bloque tout
    if(!isset($_SESSION['token'])):
        $response['message'] = "Vous n'êtes pas connecté";
        http_response_code(403);
        echo json_encode($response);
        die();
    else:
        // récupe token client
        $token = getAuthorization();
        // si différent de celui de la session on bloque
        if($token != $_SESSION['token']):
            $response['message'] = 'Token invalid';
            http_response_code(403);
            echo json_encode($response);
            die();
        endif;
    endif;
endif;

// Proxy
switch($route):
    case "users":
        $route = "user";
        break;
    case "posts":
        $route = "post";
        break;
    case "categories":
        $route = "category";
        break;
    case "comments":
        $route = "comment";
        break;
endswitch;

switch($method):
    case "POST":
        // récupérer les data dans php://input pour du POST
        $data = json_decode(file_get_contents('php://input'), true);
        $sql = "INSERT INTO $route SET ";
        $args = [];
        // Insertion des data récupérée dans la requete
        foreach($data AS $field => $value):
            $sql .= "$field = :$field,";
            $args[$field] = $value;
        endforeach;
        $sql .= ' created_at = NOW()';
        // préparation de la requete et affichage de l'id ajouter par le insert
        $rq = $db->prepare($sql);
        $rq->execute($args);
        $insert_id = $db->lastInsertId();
        $response['message'] = "$route $insert_id crée";
        echo json_encode($response);
        die();
    break;

    case "PUT":
        // gestion d'erreur id manquant
        if(!isset($_GET['id'])) :
            $response['message'] = 'Il manque un id';
            $response['status'] = 403;
            http_response_code(403);
            echo json_encode($response);
            die();
        endif;
        // récupérer les data dans php://input pour du PUT
        $data = json_decode(file_get_contents('php://input'), true);
        $sql = "UPDATE $route SET ";
        // Insertion des data récupérée dans la requete
        foreach($data AS $field => $value):
            $sql .= "$field = :$field,";
            $args[$field] = $value;
        endforeach;
        // supprimer la dernière virgule de l'objet json pour éviter les bug
        $sql = rtrim($sql, ',');

        // aplliquer la modification uniquement sur le bon
        $sql .= " WHERE id = :id";
        $args['id'] = $_GET['id'];

        // préparation de la requete et affichage de l'id dans le message
        $rq = $db->prepare($sql);
        $rq->execute($args);
        $response['message'] = "$route {$_GET['id']} modifiée";
        echo json_encode($response);
        die();
        break;

    case "DELETE":
        // gestion d'erreur id manquant
        if(!isset($_GET['id'])) :
            $response['message'] = 'Il manque un id';
            $response['status'] = 403;
            http_response_code(403);
            echo json_encode($response);
            die();
        endif;
        // préparation de la requete en fonction de l'url
        $sql = "DELETE FROM $route WHERE id = :id";
        $args['id'] = $_GET['id'];
        $rq = $db->prepare($sql);
        $rq->execute($args);
        $response['message'] = "$route {$_GET['id']} suprimé";
        echo json_encode($response);
        die();
        break;

    default: // Méthode GET
        $sql = "SELECT * FROM {$route}";
        $args = [];

        if (isset($_GET['id'])):
            if (isset($_GET['option'])):
                switch ($option):
                    case 'categories':
                        $sql .= " WHERE category_id = :id";
                        $args['id'] = $_GET['id'];
                    break;
                    case 'posts':
                        $sql .= " WHERE post_id = :id";
                        $args['id'] = $_GET['id'];
                    break;
                endswitch;
            else:
                $sql .= " WHERE ID = :id";
                $args['id'] = $_GET['id'];
            endif;
        endif;

        $rq = $db->prepare($sql);
        $rq->execute($args);
        // récupère le nombre de valeur retournée par la requète
        $nb_hits = $rq->rowCount();
        $response['nb_hits'] = $nb_hits;
        // récupère les data du serveur
        $rows = $rq->fetchAll(PDO::FETCH_ASSOC);
        $response['result'] = $rows;
        echo json_encode($response);
endswitch;
