import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http';

import { DataServiceDl3Sb6zG3L } from './services/data-service-dI3Sb6zG3L';

@NgModule({
  declarations: [
    // Your components here
  ],
  imports: [
    BrowserModule,
    HttpClientModule // Required for the HTTP service to work
  ],
  providers: [
    DataServiceDl3Sb6zG3L
  ],
  bootstrap: [
    // Your main component here
  ]
})
export class AppModule { }