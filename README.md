# Pair Program

This is a Ruby project template that utilizes Minitest for testing.

## Project Structure

```
pair-program
├── lib
│   └── pair_program.rb
├── test
│   └── test_pair_program.rb
├── Gemfile
└── README.md
```

## Setup

To set up the project, ensure you have Ruby installed on your machine. Then, navigate to the project directory and run:

```
bundle install
```

This will install the necessary dependencies specified in the `Gemfile`.

## Running Tests

To run the tests, use the following command:

```
ruby -Ilib:test test/test_pair_program.rb
```

Alternatively, if you have Rake installed, you can create a `Rakefile` to simplify the test running process.

## Contributing

Feel free to fork the repository and submit pull requests for any improvements or bug fixes.