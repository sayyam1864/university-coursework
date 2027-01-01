/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package coa;

import java.util.List;

/**
 *
 * @author sayyam
 */
public interface LibraryStorageInterface {
    void save(Book book);
    List<Book> getAll();
    void delete(String title);
}
