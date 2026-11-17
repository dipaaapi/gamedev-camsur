<?php

use App\Http\Controllers\ActivityLogController;
use App\Http\Controllers\AdmissionController;
use App\Http\Controllers\ContactMessageController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DirectMessageController;
use App\Http\Controllers\FriendshipController;
use App\Http\Controllers\GroupChatController;
use App\Http\Controllers\IdCardController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\PublicInfoController;
use App\Http\Controllers\UserController;
use App\Models\Career;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    $careers = Career::inRandomOrder()->take(5)->get();
    return view('welcome', compact('careers'));
});

Route::get('/all-careers', function () {
    $careers = Career::orderBy('id', 'asc')->get();
    return view('careers.all', compact('careers'));
})->name('careers.all');

Route::view('/about', 'about')->name('about');

// Sample page: shows the loading screen on its own, looping forever
Route::view('/loading', 'loading')->name('loading');

Route::get('/public-info', [PublicInfoController::class, 'index'])->name('public-info');

Route::redirect('/courses', '/#courses')->name('courses');

Route::view('/courses/basic', 'courses.basic')->name('courses.basic');

Route::view('/courses/advanced', 'courses.advanced')->name('courses.advanced');

// Course Admission & Assessment Routes
Route::get('/admission/selection', [AdmissionController::class, 'selection'])->name('admission.selection');
Route::get('/admission/assessment', [AdmissionController::class, 'assessment'])->name('admission.assessment');
Route::post('/admission/assessment', [AdmissionController::class, 'submitAssessment'])->name('admission.assessment.submit');
Route::get('/admission/form', [AdmissionController::class, 'showForm'])->name('admission.form');
Route::post('/admission/submit', [AdmissionController::class, 'submitAdmission'])->name('admission.submit');
Route::get('/admission/confirmation/{admission}', [AdmissionController::class, 'confirmation'])->name('admission.confirmation');

Route::post('/contact', [ContactMessageController::class, 'guestStore'])->name('contact.submit');

Route::post('/contact/thread/lookup', [ContactMessageController::class, 'lookupThread'])->name('contact-messages.lookup');
Route::get('/contact/thread/{contact_message}', [ContactMessageController::class, 'guestShow'])->name('contact-messages.guest-show');
Route::post('/contact/thread/{contact_message}/reply', [ContactMessageController::class, 'guestReply'])->name('contact-messages.guest-reply');
Route::post('/contact/thread/{contact_message}/resolve', [ContactMessageController::class, 'guestResolve'])->name('contact-messages.guest-resolve');

Route::get('/dashboard', [DashboardController::class, 'index'])
    ->middleware(['auth', 'verified'])
    ->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');

    // Friendship Routes
    Route::post('/friendships', [FriendshipController::class, 'store'])->name('friendships.store');
    Route::post('/friendships/{friendship}/accept', [FriendshipController::class, 'accept'])->name('friendships.accept');
    Route::delete('/friendships/{friendship}', [FriendshipController::class, 'destroy'])->name('friendships.destroy');

    // Direct Message Routes
    Route::post('/direct-messages/{friend}', [DirectMessageController::class, 'send'])->name('direct-messages.send');

    // Group Chat Routes
    Route::post('/group-chats', [GroupChatController::class, 'store'])->name('group-chats.store');
    Route::post('/group-chats/{groupChat}/send', [GroupChatController::class, 'send'])->name('group-chats.send');

    Route::get('/activity-logs', [ActivityLogController::class, 'index'])->name('activity-logs.index');
    Route::get('/activity-logs/print', [ActivityLogController::class, 'print'])->name('activity-logs.print');

    Route::get('/users', [UserController::class, 'index'])->name('users.index');
    Route::post('/users', [UserController::class, 'store'])->name('users.store');
    Route::get('/users/{user}/edit', [UserController::class, 'edit'])->name('users.edit');
    Route::patch('/users/{user}', [UserController::class, 'update'])->name('users.update');
    Route::delete('/users/{user}', [UserController::class, 'destroy'])->name('users.destroy');

    Route::resource('id-cards', IdCardController::class);

    // Dynamic Public Info Modifications
    Route::get('/public-info-management', [PublicInfoController::class, 'management'])->name('public-info-management');
    Route::post('/public-info/events', [PublicInfoController::class, 'storeEvent'])->name('public-info.events.store');
    Route::put('/public-info/events/{event}', [PublicInfoController::class, 'updateEvent'])->name('public-info.events.update');
    Route::delete('/public-info/events/{event}', [PublicInfoController::class, 'destroyEvent'])->name('public-info.events.destroy');

    Route::post('/public-info/announcements', [PublicInfoController::class, 'storeAnnouncement'])->name('public-info.announcements.store');
    Route::put('/public-info/announcements/{announcement}', [PublicInfoController::class, 'updateAnnouncement'])->name('public-info.announcements.update');
    Route::delete('/public-info/announcements/{announcement}', [PublicInfoController::class, 'destroyAnnouncement'])->name('public-info.announcements.destroy');
    Route::post('/public-info/announcements/{announcement}/vote', [PublicInfoController::class, 'voteAnnouncement'])->name('public-info.announcements.vote');

    Route::post('/public-info/posts', [PublicInfoController::class, 'storePost'])->name('public-info.posts.store');
    Route::put('/public-info/posts/{post}', [PublicInfoController::class, 'updatePost'])->name('public-info.posts.update');
    Route::delete('/public-info/posts/{post}', [PublicInfoController::class, 'destroyPost'])->name('public-info.posts.destroy');
    Route::post('/public-info/posts/{post}/vote', [PublicInfoController::class, 'votePost'])->name('public-info.posts.vote');

    Route::post('/public-info/events/{event}/archive', [PublicInfoController::class, 'archiveEvent'])->name('public-info.events.archive');
    Route::post('/public-info/events/{event}/restore', [PublicInfoController::class, 'restoreEvent'])->name('public-info.events.restore');
    Route::post('/public-info/announcements/{announcement}/archive', [PublicInfoController::class, 'archiveAnnouncement'])->name('public-info.announcements.archive');
    Route::post('/public-info/announcements/{announcement}/restore', [PublicInfoController::class, 'restoreAnnouncement'])->name('public-info.announcements.restore');
    Route::post('/public-info/posts/{post}/archive', [PublicInfoController::class, 'archivePost'])->name('public-info.posts.archive');
    Route::post('/public-info/posts/{post}/restore', [PublicInfoController::class, 'restorePost'])->name('public-info.posts.restore');
    Route::post('/public-info/users/{user}/capabilities', [PublicInfoController::class, 'updateCapabilities'])->name('public-info.users.capabilities');

    // Contact Inquiries & Replies
    Route::get('/contact-messages', [ContactMessageController::class, 'index'])->name('contact-messages.index');
    Route::get('/contact-messages/{contact_message}', [ContactMessageController::class, 'show'])->name('contact-messages.show');
    Route::post('/contact-messages/{contact_message}/reply', [ContactMessageController::class, 'reply'])->name('contact-messages.reply');
    Route::post('/contact-messages/{contact_message}/resolve', [ContactMessageController::class, 'resolve'])->name('contact-messages.resolve');
    Route::post('/contact-messages/{contact_message}/archive', [ContactMessageController::class, 'archive'])->name('contact-messages.archive');
    Route::post('/contact-messages/{contact_message}/restore', [ContactMessageController::class, 'restore'])->name('contact-messages.restore');
    Route::delete('/contact-messages/{contact_message}', [ContactMessageController::class, 'destroy'])->name('contact-messages.destroy');

    // Teacher Deployment
    Route::post('/contact-messages/deploy', [ContactMessageController::class, 'deployTeacher'])->name('contact-messages.deploy');
    Route::delete('/contact-messages/deploy/{teacherDeployment}', [ContactMessageController::class, 'revokeTeacher'])->name('contact-messages.revoke');

    // Admissions Management
    Route::get('/dashboard/admissions', [AdmissionController::class, 'adminIndex'])->name('admission.admin.index');
    Route::patch('/dashboard/admissions/{admission}/status/{status}', [AdmissionController::class, 'adminUpdate'])->name('admission.admin.update');
    Route::patch('/dashboard/admissions/{admission}/requirements', [AdmissionController::class, 'adminUpdateRequirements'])->name('admission.admin.update-requirements');
    Route::patch('/dashboard/admissions/{admission}/update-all', [AdmissionController::class, 'adminUpdateAll'])->name('admission.admin.update-all');
});

require __DIR__.'/auth.php';
