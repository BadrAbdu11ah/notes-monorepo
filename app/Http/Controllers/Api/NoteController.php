<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Note;
use Illuminate\Http\Request;

class NoteController extends Controller
{
    public function index()
    {
        $notes = auth()->user()->notes;
        
        return response()->json([
            "status" => "success",
            "data" => $notes
        ], 200);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'title'   => 'required|string|max:255',
            'content' => 'nullable|string',
        ]);

        // ربط الملاحظة الجديدة بالمستخدم تلقائياً
        $note = auth()->user()->notes()->create($validated);

        return response()->json([
            "status" => "success",
            "data" => $note
        ], 201);
    }

    public function show(Note $note)
    {
        // التحقق من أن الملاحظة تخص المستخدم المسجل
        if ($note->user_id !== auth()->id()) {
            return response()->json(["status" => "error", "message" => "Unauthorized"], 403);
        }

        return response()->json([
            "status" => "success",
            "data" => $note
        ], 200);
    }

    public function update(Request $request, Note $note)
    {
        // حماية: التأكد أن المستخدم يملك هذه الملاحظة قبل التحديث
        if ($note->user_id !== auth()->id()) {
            return response()->json(["status" => "error", "message" => "Unauthorized"], 403);
        }

        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'content' => 'nullable|string'
        ]);

        $note->update($validated);

        return response()->json([
            "status" => "success",
            "message" => "Note updated successfully",
            "data" => $note
        ], 200);
    }

    public function destroy(Note $note)
    {
        // حماية: التأكد أن المستخدم يملك هذه الملاحظة قبل الحذف
        if ($note->user_id !== auth()->id()) {
            return response()->json(["status" => "error", "message" => "Unauthorized"], 403);
        }

        $note->delete();

        return response()->json([
            "status" => "success",
            "message" => "Note deleted successfully"
        ], 200);
    }
}
