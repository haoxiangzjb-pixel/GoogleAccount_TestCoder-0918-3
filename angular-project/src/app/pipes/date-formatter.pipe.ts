import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {

  transform(value: any, format?: string): string {
    if (!value) return '';

    const date = new Date(value);

    // Simple format: 'short' -> 'MM/DD/YYYY'
    if (format === 'short') {
      const month = String(date.getMonth() + 1).padStart(2, '0');
      const day = String(date.getDate()).padStart(2, '0');
      const year = date.getFullYear();
      return `${month}/${day}/${year}`;
    }

    // Default format: 'YYYY-MM-DD'
    const isoString = date.toISOString();
    return isoString.split('T')[0];
  }

}