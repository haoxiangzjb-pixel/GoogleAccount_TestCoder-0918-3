import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="app">
      <h1>User Profile Examples</h1>
      
      <!-- Profile with avatar -->
      <app-user-profile [user]="userWithAvatar"></app-user-profile>
      
      <!-- Profile without avatar -->
      <app-user-profile [user]="userWithoutAvatar"></app-user-profile>
    </div>
  `,
  styles: [`
    .app {
      padding: 20px;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
    
    app-user-profile {
      margin-bottom: 30px;
    }
  `]
})
export class AppComponent {
  userWithAvatar: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with 5 years of experience specializing in Angular and TypeScript.'
  };
  
  userWithoutAvatar: UserProfile = {
    id: 2,
    name: 'Jane Smith',
    email: 'jane.smith@example.com',
    phone: '+1 (555) 987-6543',
    address: '456 Oak Ave, Los Angeles, CA',
    bio: 'UI/UX designer passionate about creating beautiful and functional user interfaces.'
  };
}