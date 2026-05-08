<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class IsLogged
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next, $role): Response
    {
        $role = $role == 'user' ? 'web' : $role;
        if (!Auth::guard($role)->check()) {
            $role = $role == 'web' ? '' : ($role . '.');
            return redirect()->route($role . 'login');
        }

        return $next($request);
    }
}
