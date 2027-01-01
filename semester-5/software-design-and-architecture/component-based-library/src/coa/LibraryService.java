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

public interface LibraryService {
    void addBook (Book book);
    List listBooks();
    void removeBook(String title);

}
