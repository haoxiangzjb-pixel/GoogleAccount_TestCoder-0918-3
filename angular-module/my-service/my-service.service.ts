import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class MyService {
  private data: string = 'Initial data from service';

  constructor() { }

  getData(): string {
    return this.data;
  }

  updateData(newData: string): void {
    this.data = newData;
  }

  resetData(): void {
    this.data = 'Initial data from service';
  }
}