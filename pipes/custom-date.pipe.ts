import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 使用示例: {{ someDate | customDate }} 或 {{ someDate | customDate:'shortDate' }}
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {

  /**
   * 转换输入的值为指定格式的日期字符串。
   * @param value 输入的日期值 (Date 对象, ISO 字符串, 时间戳等)
   * @param format 日期格式，默认为 'mediumDate'
   * @returns 格式化后的日期字符串，如果输入无效则返回 'Invalid Date'
   */
  transform(value: any, format: string = 'mediumDate'): string {
    const date = new Date(value);
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 这里可以使用 Angular 的 DatePipe 来处理格式化逻辑
    // 但为了演示，我们使用 JavaScript 的原生 API 实现一个简单的格式
    switch (format) {
      case 'short':
        return date.toLocaleDateString() + ' ' + date.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
      case 'shortDate':
        return date.toLocaleDateString();
      case 'longDate':
        return date.toLocaleDateString('en-US', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });
      case 'medium':
      default:
        return date.toLocaleString();
    }
  }
}