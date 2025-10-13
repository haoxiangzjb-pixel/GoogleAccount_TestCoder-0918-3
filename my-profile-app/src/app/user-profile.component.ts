import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

/**
 * UserProfileComponent displays user profile information.
 */
@Component({
  selector: 'app-user-profile',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './user-profile.component.html',
  styleUrls: ['./user-profile.component.css']
})
export class UserProfileComponent {
  // Sample user data
  user = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    role: 'Software Developer',
    avatar: 'https://via.placeholder.com/150'
  };
}
