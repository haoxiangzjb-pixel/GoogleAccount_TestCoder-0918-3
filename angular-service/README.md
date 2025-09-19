# Angular HTTP Service

This project contains an Angular service for handling HTTP requests.

## File Information
- Service File: `data-service-dbe8c192.ts`
- Service Name: DataService
- Purpose: Handle HTTP operations (CRUD) with a remote API

## Service Features
- Get all data items
- Get a specific item by ID
- Create new items
- Update existing items
- Delete items

## Requirements
To use this service in an Angular application:
1. Make sure HttpClientModule is imported in your app module
2. Import the DataService where needed
3. The service uses https://jsonplaceholder.typicode.com/posts as an example API

## Usage
```typescript
import { DataService, DataItem } from './data-service-dbe8c192';

// In your component
constructor(private dataService: DataService) {}

// Get all items
this.dataService.getData().subscribe(items => {
  console.log(items);
});
```