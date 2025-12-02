<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return response()->json([
        'message' => 'Laravel User Service API',
        'version' => '1.0.0',
    ]);
});
