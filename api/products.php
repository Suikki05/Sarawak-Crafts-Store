<?php
// Demo JSON endpoint for the Member 1 Fetch/AJAX requirement.
// Replace the sample array with Member 3's database query when the API is ready.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
$products = require __DIR__ . '/../includes/products.php';
$query = trim((string)($_GET['q'] ?? ''));
$category = trim((string)($_GET['category'] ?? ''));
$sort = (string)($_GET['sort'] ?? 'featured');
$filtered = array_values(array_filter($products, static function ($product) use ($query, $category) {
    $matchesQuery = $query === '' || stripos($product['name'] . ' ' . $product['category'] . ' ' . $product['description'], $query) !== false;
    $matchesCategory = $category === '' || $product['category'] === $category;
    return $matchesQuery && $matchesCategory;
}));
switch ($sort) {
    case 'price-asc': usort($filtered, static fn($a, $b) => $a['price'] <=> $b['price']); break;
    case 'price-desc': usort($filtered, static fn($a, $b) => $b['price'] <=> $a['price']); break;
    case 'name': usort($filtered, static fn($a, $b) => strcasecmp($a['name'], $b['name'])); break;
}
echo json_encode(['success' => true, 'count' => count($filtered), 'products' => $filtered], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
