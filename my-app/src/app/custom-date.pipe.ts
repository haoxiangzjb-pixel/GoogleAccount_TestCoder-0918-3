import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format dates using the standard `Date.toLocaleDateString()` method.
 * It accepts optional locale and options parameters for formatting.
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {

  /**
   * Transforms a date value into a formatted string.
   * @param value The input value, expected to be a Date object, a timestamp number, or a date string.
   * @param locale Optional locale string (e.g., 'en-US', 'zh-CN'). Defaults to 'en-US'.
   * @param options Optional Intl.DateTimeFormatOptions object for formatting.
   * @returns A string representation of the date according to the specified locale and options, or the original value if it's not a valid date.
   */
  transform(
    value: any,
    locale: string = 'en-US',
    options?: Intl.DateTimeFormatOptions
  ): string | any {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    if (isNaN(date.getTime())) {
      // If the date is invalid, return the original value
      return value;
    }

    // Default options if none are provided
    const defaultOptions: Intl.DateTimeFormatOptions = {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      ...(options || {})
    };

    try {
      return date.toLocaleDateString(locale, defaultOptions);
    } catch (e) {
      console.error('Error formatting date:', e);
      return value;
    }
  }
}
