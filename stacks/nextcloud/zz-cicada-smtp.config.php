<?php

if (getenv('SMTP_HOST') && getenv('MAIL_FROM_ADDRESS') && getenv('MAIL_DOMAIN')) {
    $nameFile = getenv('SMTP_NAME_FILE');
    if (!$nameFile || !is_readable($nameFile)) {
        throw new RuntimeException('SMTP_NAME_FILE must point to a readable secret file.');
    }

    $name = file_get_contents($nameFile);
    if ($name === false || $name === '') {
        throw new RuntimeException('The SMTP username file is empty or unreadable.');
    }

    $CONFIG = [
        'mail_smtpname' => $name,
        'mail_smtpauth' => (bool) ($name && (getenv('SMTP_PASSWORD') || getenv('SMTP_PASSWORD_FILE'))),
    ];
}
