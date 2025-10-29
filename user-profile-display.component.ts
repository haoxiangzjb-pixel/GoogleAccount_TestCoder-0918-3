import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
}

@Component({
  selector: 'app-user-profile-display',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img *ngIf="user.avatar" [src]="user.avatar" [alt]="user.firstName + ' ' + user.lastName" class="profile-avatar">
        <div class="profile-basic-info">
          <h2>{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="profile-email">{{ user.email }}</p>
          <p class="profile-phone" *ngIf="user.phone">{{ user.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <p>{{ user.joinDate | date }}</p>
        </div>
        
        <div class="detail-item">
          <label>User ID:</label>
          <p>{{ user.id }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      background-color: #f9f9f9;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
    }
    
    .profile-basic-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .profile-email {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-phone {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-details {
      margin-top: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: inline-block;
      width: 120px;
    }
    
    .detail-item p {
      margin: 0;
      display: inline-block;
      color: #333;
    }
  `]
})
export class UserProfileDisplayComponent {
  @Input() user!: UserProfile;
}