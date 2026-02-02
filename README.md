# accordion_app

A Flutter application that displays product collections using an accordion-style expandable UI.
Each collection card shows a horizontal preview of images and expands smoothly to reveal all product images vertically.

This project demonstrates clean UI design, smooth animations, optimized image loading, and proper Flutter architecture.

# Features

> Scrollable list of collection cards

> Accordion expand & collapse behavior

> Only one collection open at a time

> Smooth animations (AnimatedSize)

> Horizontal image preview row

> “+N” overlay when more images exist

> Vertical full images on expand

> Cached network images for performance

> Fully responsive layout

> Rounded corners and elevation

# Project Structure

* main.dart
* Entry point of the app

* accordion_screen.dart
* Manages list of collections and accordion state

* collection_card.dart
* UI for each expandable card with animations and images

> Accordion Logic (How it works)

--The parent screen maintains:
--int expandedIndex = -1;

--When a card is tapped:

--If the same card is tapped → it collapses
--If a different card is tapped → previous closes and new opens

This ensures:

* Only one accordion open at a time
* Animation Approach

--Uses:

>AnimatedSize

* This provides:

* Smooth height transitions

* Natural expand/collapse motion

* No manual animation controllers

 Image Optimization

Uses:

--cached_network_image

>Benefits:

Images load once and stay cached
Faster scrolling
No flickering
Works offline after first load.
