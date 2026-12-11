<?php
require 'db.php';
if (!isset($_SESSION['user_id'])) { header("Location: login.html"); exit; }
$uid = $_SESSION['user_id'];

$pdo->beginTransaction();
$error = '';
$orderId = 0;

try {
    // 1. Get Cart Items
    $stmt = $pdo->prepare("SELECT product_id, qty FROM cart WHERE user_id=?");
    $stmt->execute([$uid]);
    $cartItems = $stmt->fetchAll(PDO::FETCH_ASSOC);

    if (empty($cartItems)) {
        throw new Exception("Your cart is empty. (Did you accidentally refresh the page?)");
    }

    // 2. Deduct Stock (Atomic Operation)
    foreach ($cartItems as $c) {
        // This query ONLY works if stock >= qty.
        $upd = $pdo->prepare("UPDATE products SET stock = stock - ? WHERE id = ? AND stock >= ?");
        $upd->execute([$c['qty'], $c['product_id'], $c['qty']]);
        
        if ($upd->rowCount() === 0) {
            throw new Exception("Not enough stock for product ID: " . $c['product_id']);
        }
    }

    // 3. Calculate Total
    $total = 0;
    $priceStmt = $pdo->prepare("SELECT price FROM products WHERE id=?");
    foreach ($cartItems as $c) {
        $priceStmt->execute([$c['product_id']]);
        $price = $priceStmt->fetchColumn();
        $total += $price * $c['qty'];
    }

    // 4. Create Order
    $pdo->prepare("INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'paid')")
        ->execute([$uid, $total]);
    $orderId = $pdo->lastInsertId();

    // 5. Save Order Items
    $ins = $pdo->prepare("INSERT INTO order_items (order_id, product_id, qty, unit_price) VALUES (?, ?, ?, ?)");
    foreach ($cartItems as $c) {
        $priceStmt->execute([$c['product_id']]);
        $price = $priceStmt->fetchColumn();
        $ins->execute([$orderId, $c['product_id'], $c['qty'], $price]);
    }

    // 6. Clear Cart
    $pdo->prepare("DELETE FROM cart WHERE user_id=?")->execute([$uid]);

    // 7. Save Email Log
    $emailLog = "To User ID: $uid | Order: #$orderId | Total: RM $total\n";
    file_put_contents('emails.log', $emailLog, FILE_APPEND);

    // 8. COMMIT TRANSACTION
    $pdo->commit();

} catch (Exception $e) {
    // If ANYTHING fails, ROLLBACK (prevent overselling)
    $pdo->rollBack();
    $error = $e->getMessage();
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout Status</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<nav class="navbar">
    <div class="container">
        <h1>Sarawak Craft</h1>
        <div>
            <a href="index.php">Shop</a>
            <a href="orders.php">My Orders</a>
        </div>
    </div>
</nav>

<div class="container" style="text-align: center; margin-top: 50px;">
    <?php if ($error): ?>
        <!-- ERROR UI -->
        <h2 style="color: #e74c3c;">Checkout Failed ❌</h2>
        <p style="margin: 20px 0; font-size: 18px; background:#f8d7da; color:#721c24; padding:15px; border-radius:5px;">
            <?= htmlspecialchars($error) ?>
        </p>
        <a href="cart.php" class="btn btn-primary" style="background:#3498db;">Back to Cart</a>
    <?php else: ?>
        <!-- SUCCESS UI -->
        <h2 style="color: #2ecc71;">Payment Successful ✅</h2>
        <p style="margin: 20px 0; font-size: 18px;">Your Order <b>#<?= $orderId ?></b> has been placed successfully.</p>
        <p>A confirmation email has been generated in the backend.</p>
        <br>
        <a href="orders.php" class="btn btn-success" style="background:#2ecc71;">View My Order History</a>
        <a href="index.php" class="btn" style="background:#3498db;">Continue Shopping</a>
    <?php endif; ?>
</div>
</body>
</html>