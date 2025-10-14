import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 使用方式: {{ dateValue | customDate }}
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {

  /**
   * 转换输入值为日期格式字符串。
   * 如果输入不是有效的日期，则返回 'Invalid Date'。
   * @param value 输入值，可以是 Date 对象、日期字符串或时间戳。
   * @returns 格式化后的日期字符串，例如 '2023年10月27日 星期五'。
   */
  transform(value: any): string {
    const date = new Date(value);
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    const year = date.getFullYear();
    const month = date.getMonth() + 1; // getMonth() 返回 0-11，需要加1
    const day = date.getDate();
    const weekdays = ['星期日', '星期一', '星期二', '星期三', '星期四', '星期五', '星期六'];
    const weekday = weekdays[date.getDay()];

    return `${year}年${month}月${day}日 ${weekday}`;
  }
}