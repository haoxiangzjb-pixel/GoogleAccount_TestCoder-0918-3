import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  role: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card" *ngIf="user">
      <img [src]="user.avatarUrl || 'https://via.placeholder.com/150'" [alt]="'Avatar for ' + user.name" class="avatar">
      <h2>{{ user.name }}</h2>
      <p><strong>Email:</strong> {{ user.email }}</p>
      <p><strong>Role:</strong> {{ user.role }}</p>
    </div>
    <p *ngIf="!user">Loading user profile...</p>
  `,
  styles: [`
    .profile-card {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      text-align: center;
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
  `]
})
export class UserProfileXyz789Component implements OnInit {
  user: UserProfile | null = null;

  ngOnInit(): void {
    // Simulate fetching user data
    setTimeout(() => {
      this.user = {
        id: 1,
        name: 'John Doe',
        email: 'john.doe@example.com',
        role: 'Software Engineer',
        avatarUrl: 'https://via.placeholder.com/150'
      };
    }, 500); // Simulate a small delay
  }
}