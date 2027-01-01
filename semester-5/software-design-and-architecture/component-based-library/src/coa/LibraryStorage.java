/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package coa;

/**
 *
 * @author sayyam
 */
import java.util.ArrayList;
import java.util.List;

public class LibraryStorage implements LibraryStorageInterface {

    private List<Book> books = new ArrayList<>();

    @Override
    public void save(Book book) {
        books.add(book);
    }

    @Override
    public List<Book> getAll() {
        return new ArrayList<>(books); // Return a copy to avoid external modification
    }

    @Override
    public void delete(String title) {
        books.removeIf(book -> book.getDetails().toLowerCase().startsWith(title.toLowerCase()));
    }
}
