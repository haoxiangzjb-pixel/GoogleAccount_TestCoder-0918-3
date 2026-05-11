import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  id?: number;
  name?: string;
  data?: any;
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) {}

  /**
   * Получает данные через HTTP GET запрос
   * @returns Observable с данными
   */
  getData(): Observable<DataResponse[]> {
    return this.http.get<DataResponse[]>(this.apiUrl);
  }

  /**
   * Получает данные по ID
   * @param id - идентификатор записи
   * @returns Observable с данными
   */
  getDataById(id: number): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${id}`);
  }

  /**
   * Генерирует случайное имя файла
   * @param prefix - префикс имени файла (опционально)
   * @param extension - расширение файла (по умолчанию 'json')
   * @returns случайное имя файла
   */
  generateRandomFileName(prefix: string = 'data', extension: string = 'json'): string {
    const randomString = Math.random().toString(36).substring(2, 10);
    const timestamp = Date.now();
    return `${prefix}_${randomString}_${timestamp}.${extension}`;
  }

  /**
   * Сохраняет данные в файл со случайным именем
   * @param data - данные для сохранения
   * @param prefix - префикс имени файла (опционально)
   * @returns имя созданного файла
   */
  saveDataToFile(data: any, prefix: string = 'data'): string {
    const fileName = this.generateRandomFileName(prefix);
    
    // В браузерной среде используем Blob для скачивания файла
    if (typeof window !== 'undefined' && typeof document !== 'undefined') {
      const jsonString = JSON.stringify(data, null, 2);
      const blob = new Blob([jsonString], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      
      const link = document.createElement('a');
      link.href = url;
      link.download = fileName;
      link.click();
      
      URL.revokeObjectURL(url);
    }
    
    console.log(`Файл сохранен как: ${fileName}`);
    return fileName;
  }

  /**
   * Получает данные и сразу сохраняет их в файл
   * @param prefix - префикс имени файла (опционально)
   * @returns Observable с именем сохраненного файла
   */
  getDataAndSaveToFile(prefix: string = 'data'): Observable<string> {
    return new Observable<string>((observer) => {
      this.getData().subscribe({
        next: (data) => {
          const fileName = this.saveDataToFile(data, prefix);
          observer.next(fileName);
          observer.complete();
        },
        error: (error) => {
          console.error('Ошибка при получении данных:', error);
          observer.error(error);
        }
      });
    });
  }
}
