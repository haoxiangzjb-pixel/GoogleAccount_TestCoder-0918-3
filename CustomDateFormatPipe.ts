import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 使用示例: {{ someDate | customDateFormat:'yyyy-MM-dd HH:mm:ss' }}
 */
@Pipe({
  name: 'customDateFormat'
})
export class CustomDateFormatPipe implements PipeTransform {

  /**
   * 转换日期对象或日期字符串为指定格式的字符串。
   * @param value 输入的日期值，可以是 Date 对象或可转换为日期的字符串。
   * @param format 期望的日期格式，例如 'yyyy-MM-dd' 或 'MM/dd/yyyy HH:mm'。
   *               支持的格式化标记: 'yyyy' (年), 'MM' (月), 'dd' (日), 'HH' (小时), 'mm' (分钟), 'ss' (秒)。
   * @returns 格式化后的日期字符串，如果输入无效则返回 'Invalid Date'。
   */
  transform(value: any, format: string = 'yyyy-MM-dd'): string {
    const date = new Date(value);

    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    return format
      .replace('yyyy', year.toString())
      .replace('MM', month)
      .replace('dd', day)
      .replace('HH', hours)
      .replace('mm', minutes)
      .replace('ss', seconds);
  }
}
