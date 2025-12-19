<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class DeepLinkController extends Controller
{
    public function index(){
        return view('main.index');
    }

    public function deeplink(Request $request){
        $text = $request->get('text');
        // Redirect ke custom scheme, bukan HTTP
        return redirect("myapp://deeplink?text=$text"); //scheme (myapp)| host(deeplink)
    }
}
