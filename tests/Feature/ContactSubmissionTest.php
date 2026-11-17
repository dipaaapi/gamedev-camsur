<?php

namespace Tests\Feature;

use App\Models\ContactMessage;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

class ContactSubmissionTest extends TestCase
{
    use RefreshDatabase;

    public function test_guest_can_submit_a_flagged_contact_message(): void
    {
        $token = Str::random(40);

        $response = $this->withSession(['_token' => $token])
            ->from('/')
            ->post(route('contact.submit', absolute: false), [
                'name' => 'Jamie Doe',
                'pronouns' => 'they/them',
                'mobile_number' => '09123456789',
                'email' => 'jamie@example.com',
                'purpose' => 'Other',
                'other_purpose' => 'Partnership',
                'message' => 'This message contains shit.',
            ], ['X-CSRF-TOKEN' => $token]);

        $response->assertRedirect('/')
            ->assertSessionHas('success');

        $this->assertDatabaseHas('contact_messages', [
            'name' => 'Jamie Doe',
            'purpose' => 'Other: Partnership',
            'is_flagged' => true,
        ]);
    }

    public function test_guest_reply_reopens_matching_contact_thread(): void
    {
        $token = Str::random(40);

        $message = ContactMessage::create([
            'name' => 'Jamie Doe',
            'mobile_number' => '09123456789',
            'email' => 'jamie@example.com',
            'purpose' => 'Inquiry',
            'message' => 'Original message',
            'status' => 'Resolved',
            'is_flagged' => false,
        ]);

        $response = $this->withSession(['_token' => $token])
            ->from('/')
            ->post(route('contact.submit', absolute: false), [
                'name' => 'Jamie Doe',
                'mobile_number' => '09123456789',
                'email' => 'jamie@example.com',
                'purpose' => 'Inquiry',
                'message' => 'A follow-up message.',
            ], ['X-CSRF-TOKEN' => $token]);

        $response->assertRedirect('/')
            ->assertSessionHas('success');

        $this->assertDatabaseCount('contact_messages', 1);
        $this->assertDatabaseHas('contact_messages', [
            'id' => $message->id,
            'status' => 'Pending',
        ]);
        $this->assertDatabaseHas('contact_message_replies', [
            'contact_message_id' => $message->id,
            'user_id' => null,
            'message' => 'A follow-up message.',
        ]);
    }
}
