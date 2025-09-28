import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataType {
  // Define the structure of your data here
  id: number;
  name: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {

  private apiUrl = 'https://api.example.com/data'; // Replace with your API URL

  constructor(private http: HttpClient) { }

  fetchData(): Observable<DataType[]> {
    return this.http.get<DataType[]>(this.apiUrl);
  }
}