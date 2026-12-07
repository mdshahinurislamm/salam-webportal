<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title') – Salam Institute Apps</title>
    <link rel="icon" href="{{ asset('favicon.ico') }}">
    <style>
        :root { --brand:#4f5031; --bg:#f6f5ef; --text:#2a2b22; --muted:#6b6c5e; --border:#e3e1d3; }
        * { box-sizing: border-box; }
        body { margin:0; font-family: -apple-system, Segoe UI, Roboto, Arial, sans-serif; background:var(--bg); color:var(--text); line-height:1.7; }
        header { background:var(--brand); color:#fff; padding:14px 20px; }
        header a { color:#fff; text-decoration:none; font-weight:600; display:flex; align-items:center; gap:10px; max-width:860px; margin:0 auto; }
        header img { width:34px; height:34px; border-radius:8px; background:#fff; }
        main { max-width:860px; margin:24px auto; background:#fff; border:1px solid var(--border); border-radius:12px; padding:28px 32px; }
        h1 { margin-top:0; color:var(--brand); }
        h2 { margin-top:28px; font-size:1.2rem; color:var(--brand); }
        a { color:var(--brand); }
        .meta { color:var(--muted); font-size:.9rem; }
        table { border-collapse:collapse; width:100%; font-size:.93rem; }
        th,td { border:1px solid var(--border); padding:8px 10px; text-align:left; vertical-align:top; }
        th { background:#f0efe4; }
        footer { text-align:center; font-size:.85rem; color:var(--muted); padding:0 16px 30px; }
        footer a { margin:0 8px; }
        label { display:block; margin-top:14px; font-weight:600; }
        input[type=email], input[type=password] { width:100%; padding:10px; border:1px solid var(--border); border-radius:8px; font-size:1rem; }
        button { margin-top:16px; background:#b42318; color:#fff; border:0; border-radius:8px; padding:11px 20px; font-size:1rem; cursor:pointer; }
        .ok { background:#e8f5e9; border:1px solid #a5d6a7; padding:10px 14px; border-radius:8px; }
        .err { background:#fdecea; border:1px solid #f5b5ae; padding:10px 14px; border-radius:8px; }
        .check { display:flex; gap:8px; align-items:flex-start; font-weight:400; }
        @media (max-width:600px){ main{ margin:0; border-radius:0; padding:20px; } }
    </style>
</head>
<body>
<header><a href="{{ url('/') }}"><img src="{{ asset('assets/img/logo.png') }}" alt="Salam Institute logo"> Salam Institute Apps</a></header>
<main>@yield('content')</main>
<footer>
    <a href="{{ route('legal.privacy') }}">Privacy Policy</a>
    <a href="{{ route('legal.terms') }}">Terms of Service</a>
    <a href="{{ route('legal.delete') }}">Delete Account</a>
    <div>&copy; {{ date('Y') }} Salam Institute</div>
</footer>
</body>
</html>
