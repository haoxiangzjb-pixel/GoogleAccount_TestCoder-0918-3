import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile',
  templateUrl: './user-profile.component.html',
  styleUrls: ['./user-profile.component.css']
})
export class UserProfileComponent {
  @Input() user: User = {
    id: 0,
    name: 'Unknown User',
    email: 'unknown@example.com',
    bio: 'No bio available.'
  };
}