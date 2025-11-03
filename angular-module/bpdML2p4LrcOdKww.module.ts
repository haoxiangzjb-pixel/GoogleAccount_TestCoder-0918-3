import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { MyComponent } from './my-component/my-component.component';
import { MyService } from './my-service/my-service.service';

@NgModule({
  declarations: [
    MyComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    MyService
  ],
  exports: [
    MyComponent
  ]
})
export class MyModule { }