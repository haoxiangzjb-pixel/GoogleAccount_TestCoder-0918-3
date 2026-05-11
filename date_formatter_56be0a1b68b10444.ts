import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat',
  standalone: true
})
export class DateFormatPipe implements PipeTransform {
  transform(value: string | Date | null | undefined, format: string = 'YYYY-MM-DD'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    if (isNaN(date.getTime())) {
      return '';
    }

    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    const weekDays = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    const shortWeekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    const shortMonths = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    const dayOfWeek = date.getDay();
    const formattedFormat = format
      .replace('YYYY', String(year))
      .replace('YY', String(year).slice(-2))
      .replace('MM', month)
      .replace('M', String(date.getMonth() + 1))
      .replace('DD', day)
      .replace('D', String(date.getDate()))
      .replace('dddd', weekDays[dayOfWeek])
      .replace('ddd', shortWeekDays[dayOfWeek])
      .replace('MMMM', months[date.getMonth()])
      .replace('MMM', shortMonths[date.getMonth()])
      .replace('HH', hours)
      .replace('H', String(date.getHours()))
      .replace('hh', String(Number(hours) % 12 || 12).padStart(2, '0'))
      .replace('h', String(Number(hours) % 12 || 12))
      .replace('mm', minutes)
      .replace('m', String(date.getMinutes()))
      .replace('ss', seconds)
      .replace('s', String(date.getSeconds()))
      .replace('A', Number(hours) >= 12 ? 'PM' : 'AM')
      .replace('a', Number(hours) >= 12 ? 'pm' : 'am');

    return formattedFormat;
  }
}
