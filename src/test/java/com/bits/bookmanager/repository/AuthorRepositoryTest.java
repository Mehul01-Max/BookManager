package com.bits.bookmanager.repository;

import com.bits.bookmanager.model.Author;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testFindAll() {
        Author author = new Author("Test Author", "Bio", "UK");
        authorRepository.save(author);
        
        List<Author> authors = authorRepository.findAll();
        assertNotNull(authors);
        assertTrue(authors.size() > 0);
    }
}
