<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\Blade;
use Tests\TestCase;

class CancelButtonTest extends TestCase
{
    public function test_button_preserves_type_classes_and_inline_styles(): void
    {
        $html = Blade::render(
            '<x-cancel-button type="submit" class="custom-class" style="font-size: 0.75rem">Cancel</x-cancel-button>'
        );

        $this->assertStringContainsString('<button type="submit"', $html);
        $this->assertStringContainsString('custom-class', $html);
        $this->assertStringContainsString('font-size: 0.75rem', $html);
        $this->assertStringContainsString('cancel-button--cancel', $html);
    }

    public function test_clear_variant_renders_as_a_link_when_href_is_provided(): void
    {
        $html = Blade::render('<x-cancel-button href="/back" variant="clear">Clear</x-cancel-button>');

        $this->assertStringContainsString('<a href="/back"', $html);
        $this->assertStringContainsString('cancel-button--clear', $html);
    }
}
