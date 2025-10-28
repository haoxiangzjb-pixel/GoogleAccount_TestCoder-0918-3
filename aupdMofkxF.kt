package com.example.toastactivity

import android.app.Activity
import android.os.Bundle
import android.widget.Toast
import android.widget.Button
import android.view.View

class ToastActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Create a simple layout with a button
        val layout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            gravity = android.view.Gravity.CENTER
        }
        
        val button = Button(this).apply {
            text = "Show Toast"
            setOnClickListener {
                showToast("Hello, this is a toast message!")
            }
        }
        
        layout.addView(button)
        setContentView(layout)
    }
    
    private fun showToast(message: String) {
        Toast.makeText(this, message, Toast.LENGTH_SHORT).show()
    }
}