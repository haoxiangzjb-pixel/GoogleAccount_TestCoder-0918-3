// F# record type to represent book information
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
}

// Example of creating a book instance
let sampleBook = {
    Title = "The F# Programming Language"
    Author = "Microsoft"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Technical"
    Price = 49.99m
}

// Example usage
printfn "Book Title: %s" sampleBook.Title
printfn "Author: %s" sampleBook.Author
printfn "ISBN: %s" sampleBook.ISBN
printfn "Publication Year: %d" sampleBook.PublicationYear
printfn "Genre: %s" sampleBook.Genre
printfn "Price: $%.2f" sampleBook.Price