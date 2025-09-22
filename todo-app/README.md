# React Todo List Component

This is a simple React component that implements a Todo List application with the ability to add, mark as completed, and delete tasks.

## Files

- `TodoList.js`: The main React component
- `TodoList.css`: The styling for the component
- `demo.html`: A demonstration of the component's source code

## Features

- Add new tasks
- Mark tasks as completed
- Delete tasks
- Responsive design

## Usage

To use this component in your React application:

1. Copy `TodoList.js` and `TodoList.css` to your project
2. Import the component in your App.js:
   ```jsx
   import TodoList from './TodoList';
   ```
3. Use the component in your JSX:
   ```jsx
   function App() {
     return (
       <div className="App">
         <TodoList />
       </div>
     );
   }
   ```

## Component Structure

The TodoList component uses React hooks for state management:
- `useState` for managing the list of todos and the input value
- Functions for adding, toggling, and deleting todos

## Styling

The component includes CSS classes for styling:
- `.todo-app`: Main container
- `.todo-input`: Input field and add button
- `.todo-list`: List of todos
- `.completed`: Class added to completed todos

## Demo

Open `demo.html` to see the source code of the component.