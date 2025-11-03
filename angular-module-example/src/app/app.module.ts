import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { MyFeatureModule } from './my-feature/my-feature.module';

import { AppComponent } from './app.component';

@NgModule({
  declarations: [
    AppComponent
  ],
  imports: [
    BrowserModule,
    MyFeatureModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }