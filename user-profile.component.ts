import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string; // Optional profile picture URL
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card">
      <img *ngIf="user.avatar" [src]="user.avatar" [alt]="'Profile picture of ' + user.name" class="avatar">
      <div class="user-info">
        <h2>{{ user.name }}</h2>
        <p>Email: {{ user.email }}</p>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      margin: 8px;
      max-width: 400px;
      display: flex;
      align-items: center;
    }
    .avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      margin-right: 16px;
    }
    .user-info h2 {
      margin: 0 0 8px 0;
    }
    .user-info p {
      margin: 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
 // You can add methods here for editing, etc.
}
