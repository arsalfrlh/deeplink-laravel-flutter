<?php

use App\Http\Controllers\DeepLinkController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/index',[DeepLinkController::class,'index']);
Route::get('/deeplink',[DeepLinkController::class,'deeplink']);