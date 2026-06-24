<?php
include_once "headers.php";

// fonction debug
function myPrint_r($value){
    if($_ENV['MODE'] == 'dev'):
        echo '<pre>';
        print_r($value);
        echo '</pre>';
    endif;
   echo '<pre>';
    print_r($value);
    echo '</pre>'; 
};

function getAuthorization(){
    // $headers = getallheaders(); (pour XAMP)

    // si on a une authorization
    if($_SERVER['REDIRECT_HTTP_AUTHORIZATION']):
        $token = $_SERVER['REDIRECT_HTTP_AUTHORIZATION'];
        $token = explode(' ',$token);
        $token = $token[1];
        return $token;
    else:
        return false;
    endif;
};

SESSION_START();