import { Component, OnInit } from '@angular/core';
import { HttpDataService, DataItem } from '../services/http-data.service';

@Component({
  selector: 'app-root',
  template: `
    <h1>Данные с сервера</h1>
    <ul>
      <li *ngFor="let item of data">
        {{ item.id }} - {{ item.name }}
      </li>
    </ul>
  `,
  styles: []
})
export class AppComponent implements OnInit {
  title = 'http-data-service-app';
  data: DataItem[] = [];

  constructor(private httpDataService: HttpDataService) {}

  ngOnInit(): void {
    this.httpDataService.getData().subscribe({
      next: (data) => {
        this.data = data;
      },
      error: (error) => {
        console.error('Ошибка при получении данных:', error);
      }
    });
  }
}