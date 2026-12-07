@extends('legal.layout')
@section('title', 'Terms of Service')
@section('content')
<h1>Terms of Service</h1>
<p class="meta">Last updated: {{ $updated }}</p>

<p>These Terms govern your use of the Salam Apps mobile application and the website at <a href="https://apps.salaminstitute.org">apps.salaminstitute.org</a> (the "Service"), operated by Salam Institute. By creating an account or using the Service you agree to these Terms. If you do not agree, do not use the Service.</p>

<h2>1. Eligibility and accounts</h2>
<p>You must be at least 13 years old (or the minimum age in your country). You agree to provide accurate information, keep your password confidential, and are responsible for activity under your account. Notify us of any unauthorized use.</p>

<h2>2. Use of the Service</h2>
<p>The Service provides educational content, including bilingual (English/Arabic) PDF books and articles. You agree not to:</p>
<ul>
<li>copy, redistribute, sell or publicly share the content without permission;</li>
<li>attempt to hack, overload, reverse engineer or disrupt the Service;</li>
<li>use the Service for unlawful, abusive or harmful purposes;</li>
<li>access another person's account.</li>
</ul>

<h2>3. Intellectual property</h2>
<p>All content, logos and software in the Service belong to Salam Institute or its licensors and are protected by copyright and other laws. We grant you a limited, non-exclusive, non-transferable, revocable licence to view the content for personal, non-commercial use.</p>

<h2>4. Privacy</h2>
<p>Our <a href="{{ route('legal.privacy') }}">Privacy Policy</a> explains how we handle your data and forms part of these Terms.</p>

<h2>5. Account deletion and termination</h2>
<p>You may delete your account at any time in the app (Profile &rarr; Account &rarr; Delete Account) or at <a href="{{ route('legal.delete') }}">{{ route('legal.delete') }}</a>. We may suspend or terminate accounts that violate these Terms.</p>

<h2>6. Disclaimer</h2>
<p>The Service and its content are provided "as is" and "as available" without warranties of any kind. Content is for educational purposes; we do not guarantee it is error-free or uninterrupted.</p>

<h2>7. Limitation of liability</h2>
<p>To the maximum extent permitted by law, Salam Institute is not liable for indirect, incidental or consequential damages arising from your use of the Service.</p>

<h2>8. Changes</h2>
<p>We may modify the Service or these Terms. Continued use after changes means you accept them.</p>

<h2>9. Contact</h2>
<p><a href="mailto:{{ $email }}">{{ $email }}</a></p>
@endsection
