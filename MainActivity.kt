package com.example.mytoastapp

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Display a toast message
        Toast.makeText(this, "Hello from Kotlin Android!", Toast.LENGTH_SHORT).show()

        // Optionally, you can finish the activity immediately after showing the toast
        // finish()
    }
}