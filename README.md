# Protocols & Extensions

## Protocols

* Define a **contract** (methods and properties) — specify *what* a type must do, not *how*.
* Used to model **capabilities** and enable **polymorphism**.
* `{ get }` indicates read-only access; `{ get set }` requires the conforming type to provide a setter (use `var`).

## Extensions

* Add functionality to an existing type without modifying its original source.
* Common uses: helper methods, computed properties, protocol conformance, and code organization.
* Extensions cannot add stored properties or contain executable statements.

## Why Protocols + Extensions

* Protocols provide abstraction and loose coupling.
* Extensions help organize code and share default behavior.
* Together, they support scalable, testable, and maintainable Swift code.

## Common Guidelines

* Use **protocols** to describe shared behavior across multiple types.
* Use **extensions** when behavior logically belongs to an existing type.
* Prefer protocol conformance via extensions to keep responsibilities separated.

## Interview One‑Liners

* Protocols define behavior contracts.
* Extensions add behavior without inheritance or source modification.
* Swift avoids multiple inheritance by combining protocols and extensions.

