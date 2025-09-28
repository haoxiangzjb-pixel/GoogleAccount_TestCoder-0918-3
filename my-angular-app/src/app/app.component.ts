import { Component, OnInit } from '@angular/core';
import { DataFetcher7221Ab84Service, DataItem } from './services/data-fetcher-7221ab84.service';

@Component({
  selector: 'app-root',
  template: `
    <h1>Angular HTTP Service Example</h1>
    <ul>
      <li *ngFor="let item of data">{{ item.name }}</li>
    </ul>
  `,
  styles: []
})
export class AppComponent implements OnInit {
  title = 'my-angular-app';
  data: DataItem[] = [];

  constructor(private dataService: DataFetcher7221Ab84Service) {}

  ngOnInit(): void {
    this.dataService.getData().subscribe({
      next: (data) => {
        this.data = data;
        console.log('Data fetched:', this.data);
      },
      error: (err) => {
        console.error('Error fetching data:', err);
      }
    });
  }
}