# Build logger

Build logger is a tool to create build logs.

## Glossary

- **Build Log** - A document designed to record thoughts and ideas during the building of a project
- **blit** - **B**uild **L**og g**it** - the CLI tool which facilitates the creation of build logs.

## Installation

1. Clone the repo somewhere
1. Add `<blit repo>` to your path

## Design

We basically want Build Logger to be a wrapper around git, with the ability to:

1. Create markdown files to document thoughts and ideas during the build process
1. Reference code changes in the build log itself

We don't want to create a markdown file and add things to it as we go through a project - this allows the file to be created in a non-linear way. I want to enforce a linear approach. A compiled build log should read like a chain of thoughts.

To facilitate this, blit will create a directory in the project root and write plain text files to this with timestamped filenames.