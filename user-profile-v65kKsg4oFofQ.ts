import { Component, OnInit } from '@angular/core';

interface UserProfile {
  name: string;
  email: string;
  avatar: string;
  role: string;
  bio: string;
  stats: {
    posts: number;
    followers: number;
    following: number;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img *ngIf="user.avatar" [src]="user.avatar" alt="Avatar" class="avatar">
        <h2>{{ user.name }}</h2>
        <p class="role">{{ user.role }}</p>
      </div>
      
      <div class="profile-stats">
        <div class="stat-item">
          <span class="stat-value">{{ user.stats.posts }}</span>
          <span class="stat-label">Posts</span>
        </div>
        <div class="stat-item">
          <span class="stat-value">{{ user.stats.followers }}</span>
          <span class="stat-label">Followers</span>
        </div>
        <div class="stat-item">
          <span class="stat-value">{{ user.stats.following }}</span>
          <span class="stat-label">Following</span>
        </div>
      </div>
      
      <div class="profile-bio">
        <h3>About</h3>
        <p>{{ user.bio }}</p>
      </div>
      
      <div class="profile-actions">
        <button (click)="sendMessage()">Send Message</button>
        <button (click)="followUser()">Follow</button>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 0 auto;
      padding: 20px;
      background: #f5f5f5;
      border-radius: 8px;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }
    
    .role {
      color: #666;
      font-style: italic;
    }
    
    .profile-stats {
      display: flex;
      justify-content: space-around;
      margin-bottom: 20px;
      padding: 15px;
      background: white;
      border-radius: 8px;
    }
    
    .stat-item {
      text-align: center;
    }
    
    .stat-value {
      font-size: 24px;
      font-weight: bold;
      color: #333;
    }
    
    .stat-label {
      font-size: 12px;
      color: #888;
    }
    
    .profile-bio {
      margin-bottom: 20px;
      padding: 15px;
      background: white;
      border-radius: 8px;
    }
    
    .profile-actions {
      display: flex;
      gap: 10px;
    }
    
    button {
      flex: 1;
      padding: 10px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }
    
    .send-message {
      background: #007bff;
      color: white;
    }
    
    .follow {
      background: #6c757d;
      color: white;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://i.pravatar.cc/150?img=5',
    role: 'Software Developer',
    bio: 'Passionate about building great software and solving complex problems.',
    stats: {
      posts: 42,
      followers: 150,
      following: 89
    }
  };

  constructor() {}

  ngOnInit(): void {
    // Initialize any additional data or services here
  }

  sendMessage(): void {
    console.log('Send message to:', this.user.email);
    // Implement message functionality
  }

  followUser(): void {
    console.log('Following user:', this.user.name);
    // Implement follow functionality
  }
}
