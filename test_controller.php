<?php
error_reporting(E_ALL);
ini_set('display_errors', '1');

echo "=== Test through index.php routing ===\n";

// Simulate what public/index.php does
require_once __DIR__ . '/config/config.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/helpers/SessionHelper.php';
require_once __DIR__ . '/helpers/CSRFHelper.php';
require_once __DIR__ . '/helpers/ViewHelper.php';
require_once __DIR__ . '/helpers/ValidationHelper.php';
require_once __DIR__ . '/helpers/QRCodeHelper.php';
require_once __DIR__ . '/app/models/User.php';
require_once __DIR__ . '/app/models/Beneficiary.php';
require_once __DIR__ . '/app/models/FamilyMember.php';
require_once __DIR__ . '/app/models/Barangay.php';
require_once __DIR__ . '/app/models/ReliefPackage.php';
require_once __DIR__ . '/app/models/InventoryItem.php';
require_once __DIR__ . '/app/models/Distribution.php';
require_once __DIR__ . '/app/models/ActivityLog.php';

echo "All files loaded OK\n";

// Now test QR generation through index.php's loading context
echo "\n=== Test QR generation (as loaded from public/index.php) ===\n";
echo "QRCodeHelper class exists: " . (class_exists('QRCodeHelper') ? 'YES' : 'NO') . "\n";

$result = QRCodeHelper::generate('HH-2026-TEST-777');
echo "generate() returned: " . var_export($result, true) . "\n";

// Verify file
$filename = 'hh-2026-test-777.png';
$filepath = __DIR__ . '/uploads/qrcodes/' . $filename;
echo "File exists at $filepath: " . (file_exists($filepath) ? 'YES' : 'NO') . "\n";
if (file_exists($filepath)) {
    echo "File size: " . filesize($filepath) . " bytes\n";
}