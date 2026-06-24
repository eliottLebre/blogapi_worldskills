<?php

header("Content-Type: application/json");
// methode acceptée par l'api
header("Access-Control-Allox-Methods: GET, POST, PUT, DELETE");
// acces a l'api partout
header("Access-Control-Allow-Origin: *");