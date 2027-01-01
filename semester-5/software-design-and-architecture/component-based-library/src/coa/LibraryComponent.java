/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package coa;

/**
 *
 * @author sayyam
 */
import java.util.List;

public class LibraryComponent implements LibraryService {

    private LibraryStorageInterface storage;
    private Logger logger;

    public LibraryComponent(LibraryStorageInterface storage, Logger logger) {
        this.storage = storage;
        this.logger = logger;
    }

    @Override
    public void addBook(Book book) {
        storage.save(book);
        logger.log("Book added: " + book.getDetails());
    }

    @Override
    public List<Book> listBooks() {
        return storage.getAll();
    }

    @Override
    public void removeBook(String title) {
        storage.delete(title);
        logger.log("Book removed: " + title);
    }
}
