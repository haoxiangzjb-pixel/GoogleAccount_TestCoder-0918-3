import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  role: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <img *ngIf="user.avatarUrl" [src]="user.avatarUrl" [alt]="user.name" class="avatar">
      <h2>{{ user.name }}</h2>
      <p><strong>Email:</strong> {{ user.email }}</p>
      <p><strong>Role:</strong> {{ user.role }}</p>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ccc;
      padding: 16px;
      border-radius: 8px;
      max-width: 400px;
      margin: 16px;
      font-family: Arial, sans-serif;
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      display: block;
      margin: 0 auto 16px auto;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
}