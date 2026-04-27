<?php
require_once 'inc/permissions.php';
require_once 'session_check.php';
ob_start();
require 'config/db.php';
include 'inc/header.php';
include 'inc/sidebar.php';

/* ==========================================================
   AUTO-GENERATE IAR NUMBER
   ========================================================== */

$year  = date('Y');
$month = date('m');

$prefix = "IAR-$year-$month";

$stmt = $conn->prepare("
    SELECT iar_number
    FROM iars
    WHERE iar_number LIKE CONCAT(?, '%')
    ORDER BY id DESC
    LIMIT 1
");

$stmt->bind_param("s", $prefix);
$stmt->execute();
$result = $stmt->get_result()->fetch_assoc();

if ($result) {
    $lastNumber = intval(substr($result['iar_number'], -3));
    $nextNumber = str_pad($lastNumber + 1, 3, '0', STR_PAD_LEFT);
} else {
    $nextNumber = '001';
}

$iar_number = "$prefix-$nextNumber";

/* ==========================================================
   GET PO FROM PROCEEDINGS
   ========================================================== */

$selected_po_id = $_GET['po_id'] ?? null;

/* ==========================================================
   FETCH PO LIST
   ========================================================== */

$pos = $conn->query("SELECT id, po_number, supplier FROM purchase_orders ORDER BY id DESC");

$error_message = '';

/* ==========================================================
   SAVE IAR
   ========================================================== */

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $iar_number      = $_POST['iar_number'];
    $iar_date        = $_POST['iar_date'];
    $invoice_number  = $_POST['invoice_number'];
    $invoice_date    = $_POST['invoice_date'];
    $date_inspected  = $_POST['date_inspected'];
    $date_received   = $_POST['date_received'];
    $status          = $_POST['status'];
    $po_id           = $_POST['po_id'];

    $stmt = $conn->prepare("
        INSERT INTO iars
        (iar_number, iar_date, invoice_number, invoice_date,
         date_inspected, date_received, status, po_id)
        VALUES (?,?,?,?,?,?,?,?)
    ");

    $stmt->bind_param(
        "sssssssi",
        $iar_number,
        $iar_date,
        $invoice_number,
        $invoice_date,
        $date_inspected,
        $date_received,
        $status,
        $po_id
    );

    if ($stmt->execute()) {
        header("Location: iar_list.php");
        exit;
    } else {
        $error_message = "Error: Failed to save the IAR. " . $stmt->error;
    }

    $stmt->close();
}
?>

<main class="flex-1 p-6">

<div class="max-w-2xl mx-auto bg-white shadow rounded-xl p-6">

<h2 class="text-xl font-bold text-gray-700 mb-4">
New Inspection & Acceptance Report (IAR)
</h2>

<form method="post" class="space-y-4">

<div>
<label class="block text-sm font-medium">IAR Number</label>

<input type="text"
value="<?php echo $iar_number; ?>"
readonly
class="mt-1 block w-full border rounded px-3 py-2 bg-gray-100">

<input type="hidden"
name="iar_number"
value="<?php echo $iar_number; ?>">
</div>

<div>
<label class="block text-sm font-medium">IAR Date</label>

<input type="date"
name="iar_date"
required
class="mt-1 block w-full border rounded px-3 py-2">
</div>

<div>
<label class="block text-sm font-medium">Invoice Number</label>

<input type="text"
name="invoice_number"
id="sd_invoice_number"
required
class="mt-1 block w-full border rounded px-3 py-2"
placeholder="Type or select..." autocomplete="off">
</div>

<div>
<label class="block text-sm font-medium">Invoice Date</label>

<input type="date"
name="invoice_date"
required
class="mt-1 block w-full border rounded px-3 py-2">
</div>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="block text-sm font-medium">Date Inspected</label>

<input type="date"
name="date_inspected"
required
class="mt-1 block w-full border rounded px-3 py-2">
</div>

<div>
<label class="block text-sm font-medium">Date Received</label>

<input type="date"
name="date_received"
required
class="mt-1 block w-full border rounded px-3 py-2">
</div>

</div>

<div>
<label class="block text-sm font-medium">Status</label>

<select name="status"
required
class="mt-1 block w-full border rounded px-3 py-2">

<option value="Complete">Complete</option>
<option value="Lacking">Lacking</option>

</select>
</div>

<div>
<label class="block text-sm font-medium">Linked PO</label>

<select name="po_id"
required
class="mt-1 block w-full border rounded px-3 py-2">

<option value="">-- Select Purchase Order --</option>

<?php while ($po = $pos->fetch_assoc()): ?>

<option value="<?php echo $po['id']; ?>"
<?php if($selected_po_id == $po['id']) echo 'selected'; ?>>

<?php echo $po['po_number'] . " - " . $po['supplier']; ?>

</option>

<?php endwhile; ?>

</select>
</div>

<div class="flex justify-end space-x-2">

<a href="iar_list.php"
class="bg-gray-200 hover:bg-gray-300 px-4 py-2 rounded">
Cancel
</a>

<button type="submit"
class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded shadow">
Save
</button>

</div>

</form>
</div>
</main>

<script src="assets/smart-dropdown.js"></script>
<script>SmartDropdown.init('#sd_invoice_number', 'invoice_prefix');</script>
<?php ob_end_flush(); ?>