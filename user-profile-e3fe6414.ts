import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="email">{{ user.email }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Phone:</strong> {{ user.phone }}
          </div>
          <div class="detail-item">
            <strong>Website:</strong> {{ user.website }}
          </div>
          <div class="detail-item">
            <strong>Address:</strong>
            <div class="address">
              {{ user.address.street }}, {{ user.address.suite }}<br>
              {{ user.address.city }}, {{ user.address.zipcode }}
            </div>
          </div>
          <div class="detail-item">
            <strong>Company:</strong>
            <div class="company">
              {{ user.company.name }}<br>
              <em>{{ user.company.catchPhrase }}</em><br>
              <small>{{ user.company.bs }}</small>
            </div>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="loading">
        Loading user profile...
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
      font-family: Arial, sans-serif;
    }
    
    .profile-container {
      background-color: #f9f9f9;
      padding: 20px;
      border-radius: 6px;
    }
    
    .profile-header h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 20px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
    
    .address, .company {
      margin-top: 5px;
      padding: 10px;
      background-color: white;
      border-radius: 4px;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulate loading user data
    this.loadUserData();
  }

  loadUserData(): void {
    // In a real application, this would come from a service
    setTimeout(() => {
      this.user = {
        id: 1,
        name: 'John Doe',
        email: 'john.doe@example.com',
        phone: '+1-234-567-8900',
        website: 'johndoe.example.com',
        address: {
          street: 'Kulas Light',
          suite: 'Apt. 556',
          city: 'Gwenborough',
          zipcode: '92998-3874'
        },
        company: {
          name: 'Romaguera-Crona',
          catchPhrase: 'Multi-layered client-server neural-net',
          bs: 'harness real-time e-markets'
        }
      };
    }, 500);
  }
}