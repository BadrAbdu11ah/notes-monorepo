<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    // تسجيل مستخدم جديد
    public function register(Request $request)
    {
        // التحقق من صحة المدخلات
        $data = $request->validate([
            'name'     => 'required|string|max:255',
            'email'    => 'required|email|unique:users,email',
            'password' => 'required|string|min:8',
        ]);

        // إنشاء سجل المستخدم وتشفير كلمة المرور
        $user = User::create([
            'name'     => $data['name'],
            'email'    => $data['email'],
            'password' => Hash::make($data['password']),
        ]);

        // توليد رمز الدخول (توكن) للمستخدم الجديد
        $token = $user->createToken('api_token')->plainTextToken;

        // إرجاع رد بنجاح العملية مع بيانات المستخدم
        return response()->json([
            'status' => "success",
            'message' => 'User registered successfully',
            'data' => [
                'user'  => $user,
                'token' => $token,
            ],
        ], 201);
    }

    // تسجيل الدخول
    public function login(Request $request)
    {
        // التحقق من إدخال البريد وكلمة السر
        $data = $request->validate([
            'email'    => 'required|email',
            'password' => 'required|string',
        ]);

        // البحث عن المستخدم بواسطة البريد الإلكتروني
        $user = User::where('email', $data['email'])->first();

        // التأكد من وجود المستخدم ومطابقة كلمة المرور المشفرة
        if (! $user || ! Hash::check($data['password'], $user->password)) {
            return response()->json([
                'status' => "error",
                'message' => 'Invalid credentials',
            ], 401);
        }

        // حذف التوكنات القديمة ثم إنشاء توكن جديد
        $user->tokens()->delete(); 
        $token = $user->createToken('api_token')->plainTextToken;

        // إرجاع رد النجاح مع التوكن الجديد
        return response()->json([
            'status' => "success",
            'message' => 'Logged in successfully',
            'data' => [
                'user'  => $user,
                'token' => $token,
            ],
        ]);
    }

    public function logout(Request $request)
    {
        try {
            // 1. التأكد من أن المستخدم مسجل دخول بالفعل عبر sanctum
            $user = $request->user();

            if (!$user) {
                return response()->json([
                    'status' => "error",
                    'message' => 'المستخدم غير مصرح له أو الجلسة منتهية',
                ], 401);
            }

            // 2. حذف التوكن الحالي بأمان
            $token = $user->currentAccessToken();
            
            if ($token) {
                $token->delete();
            }

            return response()->json([
                'status' => "success",
                'message' => 'تم تسجيل الخروج بنجاح',
            ], 200);

        } catch (\Exception $e) {
            // 3. في حال حدث أي خطأ غير متوقع، نرجعه كـ JSON لنعرفه في فلاتر
            return response()->json([
                'status' => "error",
                'message' => $e->getMessage(),
            ], 500);
        }
    }
}