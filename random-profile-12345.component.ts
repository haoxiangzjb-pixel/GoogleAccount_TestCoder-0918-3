import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
}

@Component({
  selector: 'app-random-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="user.avatar" alt="{{user.name}}" class="avatar">
          <h1>{{user.name}}</h1>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <label>Email:</label>
            <span>{{user.email}}</span>
          </div>
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{user.phone}}</span>
          </div>
          <div class="detail-item">
            <label>Address:</label>
            <span>{{user.address}}</span>
          </div>
          <div class="detail-item">
            <label>Bio:</label>
            <p class="bio">{{user.bio}}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 30px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 25px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    .profile-header h1 {
      margin: 0;
      color: #333;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 80px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
    
    .bio {
      margin: 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class RandomProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    name: 'Jane Smith',
    email: 'jane.smith@example.com',
    phone: '+1 (555) 987-6543',
    address: '456 Oak Avenue, San Francisco, CA 94101',
    bio: 'UX designer with a passion for creating beautiful and intuitive user experiences. Loves hiking and photography in free time.',
    avatar: 'https://via.placeholder.com/100x100'
  };

  constructor() { }

  ngOnInit(): void {
  }
}