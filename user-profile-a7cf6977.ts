import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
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
    <div class="user-profile-card">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-info">
        <p><strong>Name:</strong> {{ user.name }}</p>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        <div *ngIf="user.address" class="address-section">
          <h3>Address</h3>
          <p>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</p>
        </div>
        <div *ngIf="user.company" class="company-section">
          <h3>Company</h3>
          <p>{{ user.company.name }}</p>
          <p>{{ user.company.catchPhrase }}</p>
          <p>{{ user.company.bs }}</p>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      margin: 16px 0;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .profile-info p {
      margin: 8px 0;
    }
    .address-section, .company-section {
      margin-top: 12px;
      padding-top: 12px;
      border-top: 1px solid #eee;
    }
    h2, h3 {
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}