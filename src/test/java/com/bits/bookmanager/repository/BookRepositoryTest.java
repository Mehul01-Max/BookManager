package com.bits.bookmanager.repository;

import com.bits.bookmanager.model.Author;
import com.bits.bookmanager.model.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testCustomJoinQuery() {
        Author author = new Author("Author Name", "Bio", "US");
        authorRepository.save(author);

        Book book = new Book("Book Title", "ISBN-123", 2020, author);
        bookRepository.save(book);

        List<Book> books = bookRepository.findBooksByAuthorName("Author Name");
        assertNotNull(books);
        assertEquals(1, books.size());
        assertEquals("Book Title", books.get(0).getTitle());
    }
}
