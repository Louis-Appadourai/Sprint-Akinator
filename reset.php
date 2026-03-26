<?php

require_once './utils/functions.php';

setcookie('question');
unset($_COOKIE['question']);
redirect('quiz.php');
exit;
