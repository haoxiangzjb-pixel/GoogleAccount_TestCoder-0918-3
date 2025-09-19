# Angular HTTP Data Service

This project contains an Angular service for handling HTTP requests with a randomly generated filename: `data-service-dI3Sb6zG3L.ts`.

## Service Features

The `DataServiceDl3Sb6zG3L` includes methods for all CRUD operations:
- `getItems()` - Fetch all items
- `getItemById(id)` - Fetch a specific item by ID
- `createItem(item)` - Create a new item
- `updateItem(id, item)` - Update an existing item
- `deleteItem(id)` - Delete an item

## Usage

1. Ensure `HttpClientModule` is imported in your app module:
   ```typescript
   import { HttpClientModule } from '@angular/common/http';
   
   @NgModule({
     imports: [HttpClientModule],
     // ...
   })
   export class AppModule { }
   ```

2. Import and inject the service in your component:
   ```typescript
   import { DataServiceDl3Sb6zG3L, DataItem } from './services/data-service-dI3Sb6zG3L';
   
   @Component({...})
   export class MyComponent {
     constructor(private dataService: DataServiceDl3Sb6zG3L) { }
     
     ngOnInit() {
       this.dataService.getItems().subscribe(
         (items: DataItem[]) => console.log(items)
       );
     }
   }
   ```

## Requirements

- Angular 2+
- HttpClientModule
- RxJS for Observable support