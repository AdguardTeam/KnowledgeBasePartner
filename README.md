# Website

This website is built using [Docusaurus v3](https://docusaurus.io/), a modern static website generator.

`master` branch is published automatically to https://kb-partner.pages.dev/.

## How to contribute

You can help by contributing to the Partner Knowledge Base, all details are described [in this article](https://adguardpartner.com/kb/miscellaneous/update-kb/).

## How to develop

### Prepare

First of all, you need to install the following:

- [git](https://github.com/git-guides/install-git)
- [pnpm](https://pnpm.io/installation)

Second, clone this repo to your local computer:

- `git clone git@github.com:AdguardTeam/KnowledgeBasePartner.git`

Alternatively, you can use the [Github app](https://desktop.github.com/) to do that.

Then you should open Terminal on your computer, navigate to the directory where you cloned this repo and run this command to install the local dependencies:

- `pnpm install`

### Lint markdown

This command lints the markdown and outputs any errors to the console:

- `pnpm lint:md`

Some of errors can be fixed automatically:

- `pnpm lint:md --fix`

VSCode users can install the [markdownlint extension][vscode-markdownlint] to see the errors in the editor.

### Run it locally

- `pnpm start`

This command [lints markdown syntax](#lint-markdown),
and if there is no markdownlint errors starts a local development server and opens up a browser window.
Most changes are reflected live without having to restart the server.

## How to build

- `pnpm build`

This command generates static content into the `build` directory and can be served using any static contents hosting service.

## How to translate

Translations are managed on [Weblate](https://weblate.service.agrd.dev/projects/partner-kb/) in the *AdGuard Partner Knowledge Base* project. The [sync workflow](.github/workflows/weblate.yml) keeps both sides in sync:

- English source strings live in this repository: article content in `docs`, UI strings in `i18n/en`. After changing UI strings or adding new files, run `pnpm write-translations` and commit the generated JSON files. Pushes to `master` trigger Weblate to pull the new strings automatically.
- Translators work on Weblate. Committed translations are merged back into this repository by a pull request from the sync workflow (runs every 4 hours, or on demand via `workflow_dispatch`). Don't edit `i18n/<lang>` files by hand.
- To fetch translations locally, use the Weblate git export, for example: `git fetch https://weblate.service.agrd.dev/git/partner-kb/code/ master`.
- Project terminology is maintained in the glossary on Weblate.

[vscode-markdownlint]: https://marketplace.visualstudio.com/items?itemName=DavidAnson.vscode-markdownlint
