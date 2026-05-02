package com.bits.bookmanager.service;

import com.bits.bookmanager.model.Author;
import com.bits.bookmanager.model.Book;
import com.bits.bookmanager.repository.BookRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    void testGetBooksByAuthorName() {
        Author author = new Author("A1", "B1", "N1");
        Book book = new Book("T1", "I1", 2000, author);
        
        when(bookRepository.findBooksByAuthorName("A1")).thenReturn(Arrays.asList(book));

        List<Book> result = bookService.getBooksByAuthorName("A1");
        assertEquals(1, result.size());
        assertEquals("T1", result.get(0).getTitle());
    }
}
