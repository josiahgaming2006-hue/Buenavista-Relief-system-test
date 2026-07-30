<?php
error_reporting(E_ALL);
ini_set('display_errors', '1');
ini_set('log_errors', '0');

echo "=== STEP 1: Check GD extension ===\n";
echo "GD loaded: " . (extension_loaded('gd') ? 'YES' : 'NO') . "\n";
echo "imagecreatetruecolor exists: " . (function_exists('imagecreatetruecolor') ? 'YES' : 'NO') . "\n";
echo "imagepng exists: " . (function_exists('imagepng') ? 'YES' : 'NO') . "\n";

echo "\n=== STEP 2: Include local QR library ===\n";
$libPath = __DIR__ . '/lib/phpqrcode.php';
echo "Library exists: " . (file_exists($libPath) ? 'YES' : 'NO') . "\n";
require_once $libPath;
echo "QRencode class exists: " . (class_exists('QRencode') ? 'YES' : 'NO') . "\n";
echo "QRcodePNG function exists: " . (function_exists('QRcodePNG') ? 'YES' : 'NO') . "\n";

echo "\n=== STEP 3: Generate QR code matrix ===\n";
$data = 'HH-2026-000004';
echo "Input data: $data\n";
try {
    $matrix = QRencode::encode($data, QR_ECLEVEL_M);
    echo "Matrix size: " . count($matrix) . "x" . count($matrix) . "\n";
    echo "Matrix generated: YES\n";
} catch (Exception $e) {
    echo "Matrix generation FAILED: " . $e->getMessage() . "\n";
}

echo "\n=== STEP 4: Generate PNG file ===\n";
$targetDir = __DIR__ . '/uploads/qrcodes';
echo "Target dir exists: " . (is_dir($targetDir) ? 'YES' : 'NO') . "\n";
echo "Target dir writable: " . (is_writable($targetDir) ? 'YES' : 'NO') . "\n";

$filename = 'hh-2026-000004.png';
$filepath = $targetDir . '/' . $filename;
echo "Full filepath: $filepath\n";

if (file_exists($filepath)) {
    echo "File already exists, deleting first...\n";
    unlink($filepath);
}

$result = QRcodePNG($data, $filepath, 200, QR_ECLEVEL_M);
echo "QRcodePNG returned: " . var_export($result, true) . "\n";
echo "File exists after generation: " . (file_exists($filepath) ? 'YES' : 'NO') . "\n";
if (file_exists($filepath)) {
    echo "File size: " . filesize($filepath) . " bytes\n";
}

echo "\n=== STEP 5: Test QRCodeHelper::generate() ===\n";
require_once __DIR__ . '/helpers/QRCodeHelper.php';
echo "QRCodeHelper class exists: " . (class_exists('QRCodeHelper') ? 'YES' : 'NO') . "\n";
$result2 = QRCodeHelper::generate('HH-2026-000004');
echo "generate() returned: " . var_export($result2, true) . "\n";

echo "\n=== ALL STEPS COMPLETE ===\n";