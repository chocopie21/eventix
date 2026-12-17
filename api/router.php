<?php
/**
 * EVENTIX - Vercel Serverless PHP Front-Controller Router
 * Menjalankan seluruh halaman .php di root dan subdirektori melalui runtime vercel-php.
 */

$rawPath = $_GET['__path'] ?? 'index.php';
unset($_GET['__path'], $_REQUEST['__path']);

$relPath = ltrim(str_replace('\\', '/', (string)$rawPath), '/');
if ($relPath === '' || $relPath === '/') {
    $relPath = 'index.php';
}

$projectRoot = realpath(__DIR__ . '/..');
$blockedPrefixes = ['config/', 'database/', 'components/', 'api/router.php'];
$isBlocked = false;
foreach ($blockedPrefixes as $prefix) {
    if (stripos($relPath, $prefix) === 0) {
        $isBlocked = true;
        break;
    }
}

$target = (!$isBlocked && $projectRoot !== false && strpos($relPath, '..') === false && strpos($relPath, "\0") === false)
    ? realpath($projectRoot . '/' . $relPath)
    : false;

if ($target !== false && is_file($target) && str_starts_with($target, $projectRoot) && str_ends_with($target, '.php')) {
    $_SERVER['SCRIPT_NAME'] = '/' . $relPath;
    $_SERVER['PHP_SELF'] = '/' . $relPath;
    $_SERVER['SCRIPT_FILENAME'] = $target;
    chdir(dirname($target));
    require $target;
    exit;
}

http_response_code(404);
$notFound = $projectRoot ? ($projectRoot . '/404.php') : false;
if ($notFound && is_file($notFound)) {
    $_SERVER['SCRIPT_NAME'] = '/404.php';
    $_SERVER['PHP_SELF'] = '/404.php';
    chdir($projectRoot);
    require $notFound;
} else {
    echo '404 Not Found';
}
