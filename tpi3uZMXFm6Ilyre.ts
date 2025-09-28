import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface UserData {
  id: number;
  name: string;
  email: string;
}

@Injectable({
  providedIn: 'root' // Сервис будет предоставлен на уровне корня
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/users'; // Пример API

  constructor(private http: HttpClient) { }

  /**
   * Метод для получения списка пользователей
   * @returns Observable<UserData[]>
   */
  getUsers(): Observable<UserData[]> {
    return this.http.get<UserData[]>(this.apiUrl);
  }

  /**
   * Метод для получения пользователя по ID
   * @param id - ID пользователя
   * @returns Observable<UserData>
   */
  getUserById(id: number): Observable<UserData> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get<UserData>(url);
  }
}