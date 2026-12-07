<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class LegalController extends Controller
{
    private function data(): array
    {
        return [
            'email'   => env('SUPPORT_EMAIL', 'info@salaminstitute.org'),
            'updated' => 'December 7, 2026',
        ];
    }

    public function privacy()
    {
        return view('legal.privacy', $this->data());
    }

    public function terms()
    {
        return view('legal.terms', $this->data());
    }

    public function deleteAccountPage()
    {
        return view('legal.delete-account', $this->data());
    }

    // Public self-service deletion (email + password) for users who no longer have the app.
    public function deleteAccount(Request $request)
    {
        $request->validate([
            'email'    => 'required|email',
            'password' => 'required',
            'confirm'  => 'accepted',
        ]);

        $user = User::where('email', $request->email)->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            return back()->withInput($request->only('email'))
                ->withErrors(['email' => 'Email or password is incorrect.']);
        }

        if ((int) $user->role === 1) {
            return back()->withErrors(['email' => 'Administrator accounts cannot be deleted here. Please contact support.']);
        }

        if (method_exists($user, 'tokens')) {
            $user->tokens()->delete();
        }
        $user->delete();

        return redirect()->route('legal.delete')->with('success', 'Your account and personal data have been deleted.');
    }
}
