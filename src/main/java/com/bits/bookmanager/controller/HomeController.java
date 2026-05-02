package com.bits.bookmanager.controller;

import com.bits.bookmanager.service.AuthorService;
import com.bits.bookmanager.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final AuthorService authorService;
    private final BookService bookService;

    @Autowired
    public HomeController(AuthorService authorService, BookService bookService) {
        this.authorService = authorService;
        this.bookService = bookService;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("authorCount", authorService.getAuthorCount());
        model.addAttribute("bookCount", bookService.getBookCount());
        model.addAttribute("authors", authorService.getAllAuthors());
        return "home";
    }
}
