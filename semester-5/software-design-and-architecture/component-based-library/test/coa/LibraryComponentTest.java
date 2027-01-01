/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package coa;

/**
 *
 * @author sayyam
 */
import org.junit.jupiter.api.*;
import static org.mockito.Mockito.*;

import java.util.*;

public class LibraryComponentTest {

    private LibraryStorageInterface mockStorage;
    private Logger mockLogger;
    private LibraryComponent library;

    @BeforeEach
    void setUp() {
        mockStorage = mock(LibraryStorageInterface.class);
        mockLogger = mock(Logger.class);
        library = new LibraryComponent(mockStorage, mockLogger);
    }

    @Test
    void testAddBook() {
        Book book = new Book("Test Title", "Test Author");
        library.addBook(book);
        verify(mockStorage).save(book);
        verify(mockLogger).log("Book added: Test Title by Test Author");
    }
}
