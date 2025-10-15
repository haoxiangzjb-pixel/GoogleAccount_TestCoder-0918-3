// This file was randomly generated as part of the task.
import { Component } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  template: `
    <div class="profile-container">
      <img [src]="user.avatar || 'https://via.placeholder.com/150'" [alt]="'Avatar for ' + user.name" class="profile-avatar">
      <h1>{{ user.name }}</h1>
      <p>Email: {{ user.email }}</p>
    </div>
  `,
  styles: [`
    .profile-container {
      text-align: center;
      padding: 20px;
      border: 1px solid #ccc;
      border-radius: 8px;
      max-width: 400px;
      margin: 20px auto;
    }
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
  `]
})
export class UserProfileComponent {
  user: User = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150/0000FF/808080/?text=JD'
  };
}