;;; init.el -*- lexical-binding: t; -*-

(doom! :completion
       (corfu +icons +orderless)
       (vertico +icons)

       :ui
       doom
       doom-quit
       hl-todo
       indent-guides
       (ligatures +extra)
       modeline
       nav-flash
       neotree
       ophints
       (popup +all +defaults)
       unicode
       (vc-gutter +pretty)
       window-select
       workspaces

       :checkers
       grammar
       (syntax +childframe)
       (spell +flyspell +aspell)

       :editor
       ;; god
       (evil +everywhere)
       file-templates
       fold
       (format +lsp)
       lispy
       multiple-cursors
       rotate-text
       snippets
       (whitespace +trim)

       :emacs
       (dired +dirvish +icons)
       electric
       undo
       vc

       :term
       eshell
       shell
       (ghostel +everywhere)

       :tools
       debugger
       direnv
       docker
       editorconfig
       eval
       llm
       (lookup +docsets)
       (lsp +eglot)
       (magit +forge)
       make
       pass
       pdf
       terraform
       tree-sitter

       :lang
       ;; cc
       ;; (clojure +lsp +tree-sitter)
       ;; common-lisp
       ;; (csharp +lsp)
       data
       emacs-lisp
       ;; go
       ;; (haskell +dante +lsp)
       ;; (javascript +lsp +tree-sitter)
       ;; lua
       ;; (latex +lsp)
       (markdown +grip)
       (nix +lsp +tree-sitter)
       (org +dragndrop +gnuplot +pandoc +present +roam)
       ;; php
       ;; plantuml
       ;; python
       rest
       ;; ruby
       ;; scala
       ;; (scheme +racket)
       (sh +lsp)
       (web +lsp +tree-sitter)
       (yaml +lsp +tree-sitter)

       :app
       calendar

       :config
       (default +bindings +smartparens))
