// F# Record Type for Book Information
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    Pages: int
}

// Example usage:
let sampleBook = {
    Title = "F# for Beginners"
    Author = "F# Community"
    ISBN = "978-0987654321"
    PublicationYear = 2024
    Genre = "Programming"
    Price = 34.99m
    Pages = 420
}

printfn "Sample book: %A" sampleBook
