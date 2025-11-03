import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { MyFeatureComponent } from './my-feature.component';
import { DataService } from './data.service';

@NgModule({
  declarations: [
    MyFeatureComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    DataService
  ],
  exports: [
    MyFeatureComponent
  ]
})
export class MyFeatureModule { }