import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format dates using standard date formatting options.
 * Usage: {{ value | customDate:'formatString' }}
 * Example: {{ someDate | customDate:'yyyy-MM-dd' }}
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {

  /**
   * Transforms a date value into a formatted string.
   * @param value The input date, can be a Date object, string, or number.
   * @param format The desired date format string (e.g., 'short', 'yyyy-MM-dd', 'fullDate').
   * @returns The formatted date string.
   */
  transform(value: any, format: string = 'short'): string {
    // Attempt to create a Date object from the input value
    const date = new Date(value);

    // Check if the date is valid
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // Use Intl.DateTimeFormat for robust and internationalized date formatting
    const options: Intl.DateTimeFormatOptions = this.getFormatOptions(format);
    return new Intl.DateTimeFormat('en-US', options).format(date);
  }

  /**
   * Maps a simple format string to Intl.DateTimeFormatOptions.
   * This is a basic implementation, mapping common formats.
   * @param format The format string identifier.
   * @returns The corresponding Intl.DateTimeFormatOptions object.
   */
  private getFormatOptions(format: string): Intl.DateTimeFormatOptions {
    switch (format) {
      case 'short':
        return { dateStyle: 'short', timeStyle: 'short' };
      case 'medium':
        return { dateStyle: 'medium', timeStyle: 'medium' };
      case 'long':
        return { dateStyle: 'long', timeStyle: 'long' };
      case 'full':
        return { dateStyle: 'full', timeStyle: 'full' };
      case 'dd/MM/yyyy':
        return { day: '2-digit', month: '2-digit', year: 'numeric' };
      case 'MM/dd/yyyy':
        return { month: '2-digit', day: '2-digit', year: 'numeric' };
      case 'yyyy-MM-dd':
        return { year: 'numeric', month: '2-digit', day: '2-digit' };
      case 'fullDate':
        return { dateStyle: 'full' };
      case 'shortTime':
        return { timeStyle: 'short' };
      case 'mediumTime':
        return { timeStyle: 'medium' };
      default:
        // For unrecognized formats, default to 'short' date and time
        return { dateStyle: 'short', timeStyle: 'short' };
    }
  }
}
