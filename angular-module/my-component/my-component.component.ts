import { Component, OnInit } from '@angular/core';
import { MyService } from '../my-service/my-service.service';

@Component({
  selector: 'app-my-component',
  templateUrl: './my-component.component.html',
  styleUrls: ['./my-component.component.css']
})
export class MyComponent implements OnInit {
  data: string = '';

  constructor(private myService: MyService) { }

  ngOnInit(): void {
    this.data = this.myService.getData();
  }

  updateData(): void {
    this.myService.updateData('Updated data from component');
    this.data = this.myService.getData();
  }
}