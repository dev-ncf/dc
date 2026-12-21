<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastro de Investigadores</title>

    @filamentStyles

    <style>
        body {
            background-color: #f3f4f6;
            font-family: ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            margin: 0;
            padding: 2rem 1rem;
            color: #111827;
        }
        .public-container {
            max-width: 820px;
            margin: 0 auto;
        }
        .public-header {
            text-align: center;
            margin-bottom: 1.75rem;
        }
        .public-header h1 {
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0 0 0.4rem 0;
        }
        .public-header p {
            color: #4b5563;
            font-size: 0.95rem;
            margin: 0;
        }
        .success-card {
            background: #ffffff;
            border: 1px solid #d1fae5;
            border-radius: 0.75rem;
            padding: 2.5rem 1.5rem;
            text-align: center;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.06);
        }
    </style>
</head>
<body>
    <div class="public-container">
        {{ $slot }}
    </div>

    @filamentScripts
</body>
</html>