import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="user.avatar" alt="User Avatar" class="avatar" />
        <div class="user-info">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
          <p class="email">{{ user.email }}</p>
          <p class="status" [class.active]="user.isActive">
            Status: <span>{{ user.isActive ? 'Active' : 'Inactive' }}</span>
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{ user.address }}</span>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <span>{{ user.joinDate | date:'mediumDate' }}</span>
        </div>
        
        <div class="detail-item bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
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
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 10px 0;
    }
    
    .status span {
      font-weight: bold;
    }
    
    .status.active span {
      color: green;
    }
    
    .status:not(.active) span {
      color: red;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #f0f0f0;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 120px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      flex: 1;
      margin: 0;
      color: #333;
    }
    
    .bio label {
      vertical-align: top;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience specializing in web technologies. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/100x100',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}