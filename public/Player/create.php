
<?php
declare(strict_types=1);
require __DIR__ . '/../../src/db.php';
require_once __DIR__ . '/../../src/helpers.php';

$pdo = db();

$opt_team_id = $pdo->query(
    "SELECT `team_id` AS id, `name` AS lbl FROM `Team` ORDER BY 2 ASC"
)->fetchAll(PDO::FETCH_ASSOC);

$data = ['full_name' => '', 'position' => '', 'team_id' => ''];
$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();

    $data['full_name'] = trim((string)($_POST['full_name'] ?? ''));
    $data['position'] = trim((string)($_POST['position'] ?? ''));

    $rawTeamId = trim((string)($_POST['team_id'] ?? ''));
    $teamId = $rawTeamId === '' ? null : (int)$rawTeamId;
    $data['team_id'] = $rawTeamId === '' ? '' : $teamId;

    if ($data['full_name'] === '') {
        $errors['full_name'] = 'Вкажіть ПІБ гравця.';
    } elseif (mb_strlen($data['full_name']) > 120) {
        $errors['full_name'] = 'ПІБ не може перевищувати 120 символів.';
    }

    if ($data['position'] === '') {
        $errors['position'] = 'Вкажіть позицію гравця.';
    } elseif (mb_strlen($data['position']) > 40) {
        $errors['position'] = 'Позиція не може перевищувати 40 символів.';
    }

    if (!$errors) {
        try {
            $pdo->beginTransaction();

            $nextId = (int)$pdo->query(
                'SELECT COALESCE(MAX(player_id), 0) + 1 FROM `player` FOR UPDATE'
            )->fetchColumn();

            $stmt = $pdo->prepare(
                'INSERT INTO `player`
                (`player_id`, `full_name`, `position`, `team_id`)
                VALUES (:player_id, :full_name, :position, :team_id)'
            );

            $stmt->execute([
                ':player_id' => $nextId,
                ':full_name' => $data['full_name'],
                ':position' => $data['position'],
                ':team_id' => $teamId,
            ]);

            $pdo->commit();

            flash('ok', 'Гравця додано');
            redirect('index.php');

        } catch (PDOException $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }

            $errors['_db'] = 'Помилка бази даних: ' .
                (int)($e->errorInfo[1] ?? 0);
        }
    }
}

$title = 'Додати гравця';
require __DIR__ . '/../../src/header.php';
?>

<h1>Додати гравця</h1>

<?php if (!empty($errors['_db'])): ?>
    <div class="flash err"><?= h($errors['_db']) ?></div>
<?php endif; ?>

<form method="post">
    <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">

    <label>ПІБ гравця</label>
    <input type="text" name="full_name"
           value="<?= h((string)$data['full_name']) ?>">
    <?php if (!empty($errors['full_name'])): ?>
        <div class="err-text"><?= h($errors['full_name']) ?></div>
    <?php endif; ?>

    <label>Позиція</label>
    <input type="text" name="position"
           value="<?= h((string)$data['position']) ?>">
    <?php if (!empty($errors['position'])): ?>
        <div class="err-text"><?= h($errors['position']) ?></div>
    <?php endif; ?>

    <label>Команда</label>
    <select name="team_id">
        <option value="">--</option>
        <?php foreach ($opt_team_id as $o): ?>
            <option value="<?= (int)$o['id'] ?>"
                <?= ((string)$data['team_id'] === (string)$o['id']) ? 'selected' : '' ?>>
                <?= h((string)$o['lbl']) ?>
            </option>
        <?php endforeach; ?>
    </select>

    <br>
    <button class="btn" type="submit">Зберегти</button>
    <a class="btn light" href="index.php">Назад</a>
</form>

</main></body></html>
