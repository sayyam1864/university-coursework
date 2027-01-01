package coa;

import java.util.Scanner;
import java.util.List;

public class MainApp {
    public static void main(String[] args) {
        LibraryStorageInterface storage = new LibraryStorage();
        Logger logger = new ConsoleLogger();
        LibraryService library = new LibraryComponent(storage, logger);

        Scanner scanner = new Scanner(System.in);

        System.out.println("Add a new book (title, author):");
        String title = scanner.nextLine();
        String author = scanner.nextLine();

        library.addBook(new Book(title, author));

        System.out.println("Books in Library:");
        List<Book> books = library.listBooks();
        for (Book book : books) {
            System.out.println(book.getDetails());
        }

        System.out.println("Do you want to delete a book? (yes/no)");
        String response = scanner.nextLine();
        if (response.equalsIgnoreCase("yes")) {
            System.out.println("Enter book title to delete:");
            String titleToDelete = scanner.nextLine();
            library.removeBook(titleToDelete);
        }

        scanner.close();
    }
}
