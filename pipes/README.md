# Custom Date Pipe

这是一个用于格式化日期的自定义 Angular 管道。

## 文件

- `custom-date.pipe.ts`: 包含 `CustomDatePipe` 的定义。

## 功能

- 将输入的值（如 Date 对象、ISO 字符串、时间戳）转换为格式化的日期字符串。
- 支持多种格式：`short`, `shortDate`, `longDate`, `medium` (默认)。

## 如何使用

1.  将 `custom-date.pipe.ts` 文件复制到你的 Angular 项目中，例如 `src/app/pipes/` 目录下。
2.  在你想要使用该管道的模块（例如 `AppModule`）或组件中导入 `CustomDatePipe`。
3.  在模板中使用管道语法 `{{ date_expression | customDate[:format] }}`。

### 示例

```typescript
// app.component.ts
export class AppComponent {
  myDate = new Date(2023, 11, 25, 15, 30, 0); // December 25, 2023, 3:30 PM
}
```

```html
<!-- app.component.html -->
<p>Medium format: {{ myDate | customDate }}</p>
<!-- 输出: 12/25/2023, 3:30:00 PM -->

<p>Short date: {{ myDate | customDate:'shortDate' }}</p>
<!-- 输出: 12/25/2023 -->

<p>Long date: {{ myDate | customDate:'longDate' }}</p>
<!-- 输出: Monday, December 25, 2023 -->
```