import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <h2>User Profile</h2>
        <div class="profile-info" *ngIf="user">
          <div class="info-item">
            <label>Name:</label>
            <span>{{ user.name }}</span>
          </div>
          <div class="info-item">
            <label>Username:</label>
            <span>{{ user.username }}</span>
          </div>
          <div class="info-item">
            <label>Email:</label>
            <span>{{ user.email }}</span>
          </div>
          <div class="info-item">
            <label>Phone:</label>
            <span>{{ user.phone }}</span>
          </div>
          <div class="info-item">
            <label>Website:</label>
            <span>{{ user.website }}</span>
          </div>
          <div class="info-item" *ngIf="user.address">
            <label>Address:</label>
            <div class="address-details">
              <p>{{ user.address.street }}, {{ user.address.suite }}</p>
              <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
            </div>
          </div>
          <div class="info-item" *ngIf="user.company">
            <label>Company:</label>
            <div class="company-details">
              <p>{{ user.company.name }}</p>
              <p>{{ user.company.catchPhrase }}</p>
              <p>{{ user.company.bs }}</p>
            </div>
          </div>
        </div>
        <div *ngIf="!user" class="no-user">
          <p>No user data available</p>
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
      padding: 24px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-card h2 {
      margin-top: 0;
      color: #333;
      border-bottom: 2px solid #eee;
      padding-bottom: 12px;
    }
    
    .profile-info {
      margin-top: 16px;
    }
    
    .info-item {
      margin-bottom: 16px;
      display: flex;
      flex-direction: column;
    }
    
    .info-item label {
      font-weight: bold;
      color: #555;
      margin-bottom: 4px;
    }
    
    .info-item span {
      color: #333;
    }
    
    .address-details p,
    .company-details p {
      margin: 4px 0;
      color: #333;
    }
    
    .no-user {
      text-align: center;
      color: #777;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}