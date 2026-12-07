<?php

namespace Tests;

use Illuminate\Foundation\Testing\TestCase as BaseTestCase;
use RuntimeException;

abstract class TestCase extends BaseTestCase
{
    /**
     * RefreshDatabase wipes every table. Refuse to run it against anything
     * other than the in-memory SQLite database, so tests can never empty the
     * real (Docker or RDS) MySQL database.
     */
    protected function beforeRefreshingDatabase()
    {
        $connection = config('database.default');
        $database = config("database.connections.{$connection}.database");

        if ($connection !== 'sqlite' || $database !== ':memory:') {
            throw new RuntimeException("Refusing to refresh database [{$connection}:{$database}] in tests; expected in-memory SQLite.");
        }
    }
}