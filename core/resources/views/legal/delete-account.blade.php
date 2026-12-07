@extends('legal.layout')
@section('title', 'Delete Your Account')
@section('content')
<h1>Delete Your Account</h1>
<p class="meta">Salam Apps &ndash; Salam Institute</p>

@if(session('success')) <p class="ok">{{ session('success') }}</p> @endif
@if($errors->any())
<div class="err"><ul style="margin:0;padding-left:18px">@foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach</ul></div>
@endif

<h2>Option 1 &ndash; In the app</h2>
<ol>
<li>Open Salam Apps and sign in.</li>
<li>Open <strong>Profile</strong> &rarr; <strong>Account</strong> tab.</li>
<li>Tap <strong>Delete Account</strong> and confirm.</li>
</ol>

<h2>Option 2 &ndash; On this page</h2>
<p>Enter your account email and password to permanently delete your account.</p>
<form method="POST" action="{{ route('legal.delete.submit') }}">
    @csrf
    <label for="email">Email</label>
    <input type="email" id="email" name="email" value="{{ old('email') }}" required>
    <label for="password">Password</label>
    <input type="password" id="password" name="password" required>
    <label class="check"><input type="checkbox" name="confirm" value="1" required> I understand this is permanent and cannot be undone.</label>
    <button type="submit">Permanently delete my account</button>
</form>

<h2>What is deleted</h2>
<p>Your name, email, age, country, password hash, verification codes and sign-in tokens are removed from our active systems immediately. Copies in routine encrypted backups are overwritten within a limited period. Files cached on your phone are removed when you uninstall the app or clear its storage.</p>

<p>Forgot your password? Reset it from the app's sign-in screen, or email <a href="mailto:{{ $email }}">{{ $email }}</a> from your registered address to request deletion.</p>
@endsection
