import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceItem {
  id: number;
  name: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataServiceG5SsstAV {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) { }

  getData(): Observable<DataServiceItem[]> {
    return this.http.get<DataServiceItem[]>(this.apiUrl);
  }

  getItem(id: number): Observable<DataServiceItem> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get<DataServiceItem>(url);
  }

  createItem(item: DataServiceItem): Observable<DataServiceItem> {
    return this.http.post<DataServiceItem>(this.apiUrl, item);
  }

  updateItem(id: number, item: DataServiceItem): Observable<DataServiceItem> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.put<DataServiceItem>(url, item);
  }

  deleteItem(id: number): Observable<any> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.delete(url);
  }
}