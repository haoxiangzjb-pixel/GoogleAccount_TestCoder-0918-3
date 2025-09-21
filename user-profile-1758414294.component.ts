import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatarUrl?: string;
  bio?: string;
  joinDate: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img *ngIf="profile.avatarUrl; else defaultAvatar" 
             [src]="profile.avatarUrl" 
             [alt]="profile.name"
             class="avatar">
        <ng-template #defaultAvatar>
          <div class="default-avatar">{{ profile.name.charAt(0) }}</div>
        </ng-template>
        <div class="user-info">
          <h2>{{ profile.name }}</h2>
          <p class="email">{{ profile.email }}</p>
          <p class="join-date">Member since: {{ profile.joinDate | date:'mediumDate' }}</p>
        </div>
      </div>
      <div class="profile-body" *ngIf="profile.bio">
        <h3>About</h3>
        <p>{{ profile.bio }}</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #3f51b5;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-info h2 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .email {
      margin: 5px 0;
      color: #666;
    }
    
    .join-date {
      margin: 5px 0;
      color: #999;
      font-size: 14px;
    }
    
    .profile-body h3 {
      margin-top: 0;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() profile!: UserProfile;
}