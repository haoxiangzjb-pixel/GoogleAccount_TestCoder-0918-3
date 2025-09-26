package com.example.randomactivity

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomlyNamedActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // This activity does not have a UI, it just shows a toast.
        Toast.makeText(this, "Hello from a randomly named Kotlin activity!", Toast.LENGTH_LONG).show();
        finish(); // Close the activity after showing the toast
    }
}