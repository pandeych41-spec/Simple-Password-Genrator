# 🔐 Batch Random Password Generator

> **A simple `.bat` file that can generate random-looking passwords that are difficult for humans to predict — while demonstrating that randomness itself can have weaknesses.**

This is a small password generator written entirely in **Windows Batch**.

It can generate passwords containing lowercase letters, uppercase letters, numbers, and special characters, while making sure every generated password contains at least one character from each category.

The interesting part of this project isn't just generating passwords.

It's the idea behind it:

> **Something can look completely random to a human and still not be truly secure randomness.**

---

# 💡 The Idea

Humans are generally bad at creating genuinely unpredictable random strings.

A person might create something like:

```text
MyPassword123!
```

because humans naturally follow patterns.

This project takes the opposite approach and uses computer-generated randomness to create passwords that **look extremely difficult for a human to predict**.

For example:

```text
xG7@pL2#qW9!
```

To a person, this looks completely random.

But that leads to an important question:

> **How random is "random" when a computer generates it?**

---

# 🧠 Randomness Can Be a Weakness

Randomness is extremely useful in security.

Random values are used in many areas of computing, including things such as:

* 🔐 Password generation
* 🖥️ Servers
* 🏦 Financial systems
* 🔑 Authentication systems
* 🎫 Tokens
* 🔒 Cryptographic systems

But there is an important distinction between **random-looking data** and **cryptographically secure randomness**.

This project uses Batch's built-in:

```bat
%RANDOM%
```

That is convenient for generating random-looking values, but it is **not designed to provide cryptographically secure randomness**.

So the project demonstrates an interesting security lesson:

> **Randomness can be useful, but weak randomness can also become a weakness.**

---

# ⚙️ Features

* 🔐 Generates random passwords
* 🔢 Generates multiple passwords
* 📏 Custom password length
* 🔡 Lowercase characters
* 🔠 Uppercase characters
* 🔢 Numbers
* 🔣 Special characters
* 🛡️ Forces at least one character from each category
* ♻️ Checks for duplicate passwords
* 📄 Saves passwords to `wordlist.txt`
* 🖥️ Runs directly in Windows
* 📦 No external dependencies

---

# 🔤 Character Sets

The generator uses:

### Lowercase

```text
abcdefghijklmnopqrstuvwxyz
```

### Uppercase

```text
ABCDEFGHIJKLMNOPQRSTUVWXYZ
```

### Numbers

```text
0123456789
```

### Special Characters

```text
! @ # $ % ^
```

These are combined into a larger character set used for the remaining password characters.

---

# 🛡️ Password Rules

Every generated password starts with:

* 1 lowercase character
* 1 uppercase character
* 1 number
* 1 special character

The remaining characters are selected randomly.

This ensures that even a short generated password contains all four character categories.

---

# ♻️ Duplicate Protection

The generator checks every newly created password against the existing `wordlist.txt`.

If the password already exists, it generates another one instead.

This prevents duplicate passwords from being written to the output file.

---

# 📄 Output

All generated passwords are saved to:

```text
wordlist.txt
```

If the file already exists, the program deletes it before starting a new generation session.

---

# 🚀 Usage

Run the `.bat` file.

The program asks:

```text
Enter number of passwords to generate:
Enter password length (min 4):
```

For example:

```text
Enter number of passwords to generate: 20
Enter password length (min 4): 16
```

The program will then generate 20 unique passwords with a length of 16 characters.

---

# ⚠️ The Important Limitation

This generator uses:

```bat
%RANDOM%
```

Windows Batch's `%RANDOM%` is **not a cryptographically secure random-number generator**.

That means the output may look extremely random to a human while still lacking the unpredictability required for serious security applications.

Therefore, this project should **not be used to generate passwords for highly sensitive accounts, banking, servers, encryption keys, or other security-critical systems**.

Use a password manager or a generator based on a cryptographically secure random-number generator for those purposes.

---

# 🧪 What This Project Demonstrates

This project is intentionally simple.

It demonstrates that:

> **Generating something that looks random is easy. Generating randomness that is actually suitable for security is much harder.**

That's the main lesson behind the project.

A password can be:

```text
xQ7@kP2#zL9!
```

and look impossible for a human to guess.

But the appearance of randomness alone doesn't tell you whether the underlying generation process is secure.

---

# 📦 Requirements

* 🪟 Windows
* `cmd.exe`

Nothing else is required.

No:

* Python
* Node.js
* Java
* External libraries
* External programs

Just one `.bat` file.

---

# 👨‍💻 Created From Scratch

This project was **created completely from scratch**.

There is no specific project or implementation that this was based on.

The idea was to create a very small Batch program that could generate random-looking passwords and, at the same time, demonstrate an important concept about computer randomness.

---

# ✏️ Customize It

Feel free to modify the project.

You can experiment with:

* Character sets
* Password length
* Required character types
* Output format
* Number of generated passwords
* Generation logic
* User interface

Because it's a simple Batch file, it's easy to open, read, understand, and experiment with.

---

# 🎯 Project Goal

The goal of this project is not to create the world's most secure password generator.

It's to demonstrate a simple but important idea:

> **Random-looking does not automatically mean random enough for security.**

A tiny `.bat` file can produce passwords that are difficult for humans to predict.

But secure randomness requires much more than simply making something look random.

---

# ⭐ Final Note

This project started with a very simple idea:

> **"Can a tiny Batch file generate passwords that look completely random?"**

Yes.

But the more interesting discovery is:

> **"Can randomness itself become a weakness?"**

Also yes — **when the source of randomness is predictable or not designed for security.**

That's what this little project is meant to demonstrate.

**Small `.bat` file. Big security lesson. 🔐💻**

# ✏️ Free to Edit

You are **free to edit, modify, and experiment with this project**.

You can:

* 🔧 Change the Batch code
* 🔐 Modify the password-generation rules
* 🔤 Add or remove character sets
* 📏 Change the password-length rules
* 📄 Change the output format
* 🎨 Customize the Command Prompt interface
* 🧪 Experiment with the randomness
* 💡 Build your own version

Feel free to learn from the code, improve it, or turn it into something completely different.

> **Take it, modify it, experiment with it, and make it your own. 🚀**
