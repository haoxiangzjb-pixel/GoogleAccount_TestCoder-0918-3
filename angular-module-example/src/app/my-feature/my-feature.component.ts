import { Component, OnInit } from '@angular/core';
import { DataItem, DataService } from './data.service';

@Component({
  selector: 'app-my-feature',
  templateUrl: './my-feature.component.html',
  styleUrls: ['./my-feature.component.css']
})
export class MyFeatureComponent implements OnInit {
  title = 'My Feature Component';
  showMessage = false;
  dataItems: DataItem[] = [];

  constructor(private dataService: DataService) { }
  
  ngOnInit() {
    this.dataService.getData().subscribe(items => {
      this.dataItems = items;
    });
  }
  
  onButtonClick() {
    this.showMessage = true;
  }
}