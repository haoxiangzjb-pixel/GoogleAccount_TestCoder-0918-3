import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>ID:</strong> {{ user.id }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a>
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> {{ user.phone }}
          </div>
          <div class="detail-item">
            <strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a>
          </div>
          
          <div class="address-section" *ngIf="user.address">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
            <div class="geo-coords" *ngIf="user.address.geo">
              <small>Coordinates: {{ user.address.geo.lat }}, {{ user.address.geo.lng }}</small>
            </div>
          </div>
          
          <div class="company-section" *ngIf="user.company">
            <h4>Company</h4>
            <p><strong>{{ user.company.name }}</strong></p>
            <p *ngIf="user.company.catchPhrase">{{ user.company.catchPhrase }}</p>
            <p *ngIf="user.company.bs">{{ user.company.bs }}</p>
          </div>
        </div>
      </div>
    </div>
    
    <div class="no-user" *ngIf="!user">
      <p>No user data available</p>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      margin-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .address-section, .company-section {
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-top: 0;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      padding: 40px;
      color: #777;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}