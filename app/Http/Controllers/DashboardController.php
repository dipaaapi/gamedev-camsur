<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use App\Models\Admission;
use App\Models\Announcement;
use App\Models\CalendarEvent;
use App\Models\Career;
use App\Models\ContactMessage;
use App\Models\IdCard;
use App\Models\StudentBoardPost;
use App\Models\User;
use Illuminate\Contracts\View\View;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function index(Request $request): View
    {
        $schedules = CalendarEvent::orderBy('date', 'asc')->get();
        $announcements = Announcement::orderBy('created_at', 'desc')->get();
        $studentBoard = StudentBoardPost::orderBy('created_at', 'desc')->get();

        $user = $request->user();
        $isStudentOrParent = $user && ($user->isStudent() || $user->isParentGuardian());

        $activityLogQuery = ActivityLog::query();
        if ($isStudentOrParent) {
            $activityLogQuery->where('user_id', $user->id);
        }
        $activityLogCount = $activityLogQuery->count();

        $stats = [
            'users' => [
                'total' => User::count(),
                'active' => User::count(),
                'archived' => 0,
            ],
            'careers' => [
                'total' => Career::count(),
                'active' => Career::count(),
                'archived' => 0,
            ],
            'id_cards' => [
                'total' => IdCard::count(),
                'active' => IdCard::where('status', '!=', 'archived')->count(),
                'archived' => IdCard::where('status', 'archived')->count(),
            ],
            'contact_messages' => [
                'total' => ContactMessage::count(),
                'pending' => ContactMessage::whereIn('status', ['Pending', 'Replied'])->count(),
                'resolved' => ContactMessage::where('status', 'Resolved')->count(),
                'archived' => ContactMessage::where('status', 'Archived')->count(),
            ],
            'announcements' => [
                'total' => Announcement::count(),
                'active' => Announcement::count(),
                'archived' => 0,
            ],
            'calendar_events' => [
                'total' => CalendarEvent::count(),
                'active' => CalendarEvent::count(),
                'archived' => 0,
            ],
            'student_board_posts' => [
                'total' => StudentBoardPost::count(),
                'active' => StudentBoardPost::count(),
                'archived' => 0,
            ],
            'activity_logs' => [
                'total' => $activityLogCount,
                'active' => $activityLogCount,
                'archived' => 0,
            ],
            'admissions' => [
                'total' => Admission::count(),
                'pending' => Admission::where('status', 'pending')->count(),
                'approved' => Admission::where('status', 'approved')->count(),
                'rejected' => Admission::where('status', 'rejected')->count(),
            ],
        ];

        return view('dashboard.index', compact('schedules', 'announcements', 'studentBoard', 'stats'));
    }
}
