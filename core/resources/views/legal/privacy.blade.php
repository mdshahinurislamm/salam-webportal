@extends('legal.layout')
@section('title', 'Privacy Policy')
@section('content')
<h1>Privacy Policy</h1>
<p class="meta">Last updated: {{ $updated }}</p>

<p>This Privacy Policy explains how Salam Institute ("we", "us") collects, uses, stores and protects information when you use the Salam Apps mobile application (package <em>org.salaminstitute.apps</em>) and the website at <a href="https://apps.salaminstitute.org">apps.salaminstitute.org</a> (together, the "Service"). By using the Service you agree to this policy.</p>

<h2>1. Information we collect</h2>
<table>
<tr><th>Data</th><th>Why we collect it</th></tr>
<tr><td>First name, last name</td><td>To create and display your account profile.</td></tr>
<tr><td>Email address</td><td>To create your account, verify it (one-time code / link), sign you in, and let you reset your password.</td></tr>
<tr><td>Age and country</td><td>To complete your profile and understand our audience.</td></tr>
<tr><td>Password</td><td>To authenticate you. Stored only as a one-way hash; we cannot read it.</td></tr>
<tr><td>Verification / reset codes</td><td>Temporary one-time codes, valid for a few minutes.</td></tr>
<tr><td>Authentication token</td><td>Stored on your device so you stay signed in. Removed when you log out or delete your account.</td></tr>
</table>
<p>We do <strong>not</strong> collect your precise location, contacts, photos, microphone/camera data, device advertising ID or payment information. The app contains no third-party advertising and no third-party analytics SDKs.</p>

<h2>2. Data stored on your device</h2>
<p>To let you read documents faster and offline, the app saves downloaded PDF files in its private cache on your device. You can clear them at any time by clearing the app's storage or uninstalling the app.</p>

<h2>3. How we use information</h2>
<ul>
<li>Provide and secure your account and the app's content (books, articles, banners).</li>
<li>Send account-related emails (verification, password reset).</li>
<li>Prevent abuse and keep the Service working.</li>
<li>Comply with legal obligations.</li>
</ul>
<p>We do not sell your personal data and do not share it for advertising.</p>

<h2>4. Sharing</h2>
<p>We share data only with service providers that host our servers and deliver email on our behalf, under confidentiality obligations, or when required by law. Your data is not shared with other users.</p>

<h2>5. Security</h2>
<p>Data is transmitted over encrypted HTTPS connections. Passwords are hashed. No method of transmission or storage is 100% secure, but we take reasonable steps to protect your information.</p>

<h2>6. Retention and account deletion</h2>
<p>We keep your data while your account is active. You can delete your account and associated personal data at any time:</p>
<ul>
<li><strong>In the app:</strong> Profile &rarr; Account tab &rarr; Delete Account.</li>
<li><strong>On the web:</strong> <a href="{{ route('legal.delete') }}">{{ route('legal.delete') }}</a> (no app needed).</li>
</ul>
<p>Deletion removes your profile and sign-in data from our active systems immediately. Residual copies in routine encrypted backups are overwritten within a limited period, and we may keep minimal records only where the law requires.</p>

<h2>7. Your rights</h2>
<p>You may access and update your profile in the app, request a copy of your data, or request correction or deletion by contacting us. Depending on your country (for example GDPR in the EU/UK) you may also have the right to object to or restrict processing and to lodge a complaint with your data protection authority.</p>

<h2>8. Children</h2>
<p>The Service is not directed to children under 13, and we do not knowingly collect their personal data. If you believe a child has provided us data, contact us and we will delete it.</p>

<h2>9. International transfers</h2>
<p>Your information may be processed on servers located outside your country. We apply appropriate safeguards where required.</p>

<h2>10. Changes</h2>
<p>We may update this policy; the "Last updated" date will change and significant changes will be highlighted in the app or website.</p>

<h2>11. Contact</h2>
<p>Salam Institute &mdash; <a href="mailto:{{ $email }}">{{ $email }}</a></p>
@endsection
