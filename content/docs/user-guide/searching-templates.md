---
lastUpdated: "12/23/2026"
title: "Search Your Templates"
description: "Find any template on the Templates page by name, ID, description, status, subaccount or date, and share a search with a link."
---

Use the search box on the [Templates page](https://app.sparkpost.com/templates) ([EU](https://app.eu.sparkpost.com/templates)) to find any template in your account, however many you have. You can search by name, ID, description, status and date, and share a search with a link.

These instructions are for the new Templates page, which shows a **New Templates page** banner at the top.

![The new Templates page, with the banner, Recent Activity, and the search box above the table](media/searching-templates/templates-page.png)

## Search for a template

1. Open the [Templates page](https://app.sparkpost.com/templates) ([EU](https://app.eu.sparkpost.com/templates)).
1. In the search box above the table, type a word, part of a name, or part of an ID.

![Typing welcome in the search box, and the table narrowing to three templates](media/searching-templates/search-templates.gif)

The table updates a moment after you stop typing. It shows every template that has your word in its name, ID or description. On a primary account, a word also searches subaccount IDs.

Searches ignore upper and lower case. A word also matches inside longer text, so `welc` finds `Welcome Email` and `prewelcome-v2`.

Each row shows the template's name, with its ID below. The part that matches your search is highlighted. A template can also match on its description, which the table does not show, so some results have no highlight.

![Three templates that match welcome, with the matching part of each name and ID highlighted](media/searching-templates/templates-search-results.png)

If the search box cannot read your search, a message above the box tells you what to fix. For example, `welcome AND` shows `AND needs a term after it`.

## Filter by status

1. Above the table, click **Status**.
1. Tick one or more of **Draft**, **Published** and **Unpublished changes**.

![Ticking Draft and then Unpublished changes, which writes a status search into the search box](media/searching-templates/filter-by-status.gif)

**Published** finds templates whose latest version is published. A published template with newer edits that you have not published yet is under **Unpublished changes**.

When you tick a box, the page writes the filter into the search box, such as `status:draft,published`. You can edit it there, or add words to narrow the results.

![The search payment status:published, with Published ticked in the open Status filter](media/searching-templates/templates-status-filter.png)

It works the other way too. If you type a status filter in the search box, the page ticks the matching boxes. The checkboxes cannot show every search. For one they cannot show, such as `welcome OR status:draft`, the button reads **Status: Custom**.

## Filter by subaccount

If your account has subaccounts, the table has a **Subaccount** column, which shows who owns each template: **Primary account**, **Shared with all subaccounts**, or a subaccount's name and ID.

To see the templates of one owner:

1. Above the table, click the **Subaccount** box.
1. Type part of a subaccount's name or its ID, then select the subaccount. To see the primary account's templates, select **Primary account**.

![The Subaccount filter set to Retail Store, with subaccount:1 in the search box](media/searching-templates/templates-subaccount-filter.png)

The page writes the filter into the search box, such as `subaccount:1`. **Primary account** writes `subaccount:0`, and its results include the templates that the primary account shares with all subaccounts. To remove the filter, click **Clear**.

When you work as one subaccount, the page does not show this filter.

## Sort and page through results

![The end of the table, with the paging arrows, the result count, the per-page buttons and Save As CSV](media/searching-templates/templates-search-controls.png)

* **Last Updated** sorts the table by the date each template was last changed, newest first. Click it to reverse the order.
* The text below the table shows where you are, such as **1–25 of 4,321 results**. At 10,000 matches or more, it shows **10,000+ results**.
* The arrows go to the first page, the previous page and the next page. To reach the oldest templates, reverse the sort.
* **Per Page** sets how many templates a page shows: 10, 25, 50 or 100.
* **Save As CSV** downloads your account's templates, up to 50,000. It ignores your search.
* **Recent Activity**, above the table, always shows the four templates that were updated last.

When you create, duplicate, edit or delete a template in the app, the list shows the change at once. A change made somewhere else, such as through the API, can take a few seconds to appear.

## Share a search

The page's URL holds your search and the sort order. To save a search or send it to a colleague, copy the URL from your browser's address bar. The link opens on the first page of results.

## Examples

**Published templates about a topic.** Find published templates that mention `welcome`.

`welcome status:published`

**A template by its exact ID.** Find the template with the ID `welcome`, and not `welcome-v2`.

`id:=welcome`

**Two words together.** Find templates with `welcome email`, the two words side by side and in that order.

`"welcome email"`

**Either of two names.** Find drafts with `welcome` or `onboarding` in the name.

`(name:welcome OR name:onboarding) status:draft`

**Everything except drafts.** Find templates that have a published version.

`-status:draft`

**Recently changed templates.** Find templates last updated on or after 1 January 2026.

`last_updated:>=2026-01-01`

**Templates changed in a date range.** Find templates last updated in the first half of 2026, both days included.

`last_updated:2026-01-01..2026-06-30`

**One subaccount's templates.** On a primary account, find the templates that belong to subaccount 5.

`subaccount:5`

## Search syntax

A search is one or more words and filters, separated by spaces. A filter is a field name, a colon and a value, with no spaces between them, such as `status:draft`.

| Syntax | Usage | Description | Example |
|---|---|---|---|
| `:` | `field:value` | Matches part of a name, ID or description, and the whole value of any other field | `name:welc` |
| `:=` | `field:=value` | Matches the whole value | `id:=welcome` |
| space or `AND` | `term term` | Matches templates that match both | `welcome status:published` |
| `OR` | `term OR term` | Matches templates that match either | `name:welcome OR name:onboarding` |
| `-` or `NOT` | `-term` | Excludes templates that match | `-status:draft` |
| `( )` | `(term OR term) term` | Groups terms | `(name:welcome OR name:onboarding) status:draft` |
| `,` | `field:value,value` | Matches any of the values | `status:draft,published` |
| `" "` | `field:"value"` | Groups a value that has a space or a special character | `name:"Re: your order"` |
| `>`, `>=`, `<`, `<=` | `field:>=date` | Compares a date | `last_updated:>=2026-01-01` |
| `..` | `field:date..date` | Matches a date range, both days included | `last_updated:2026-01-01..2026-06-30` |

Write `AND`, `OR` and `NOT` in capitals. In lowercase, they are ordinary words. When you mix `OR` with other terms, put the `OR` part in parentheses to make the grouping clear.

Put text in double quotes when:

* it has a space, or one of the characters `"`, `\`, `(`, `)` and `:`
* it is a filter value that has `,`, `<`, `>`, `*`, `?`, `/` or `..`, or starts with `~`, such as `name:"a/b test"`
* it is a word that starts with `-`, `.` or `,`, or ends with `,`, such as `".com"`
* it is the word `AND`, `OR` or `NOT` in capitals, such as `name:"AND"`
* it is the filter value `null`, such as `name:"null"`. Without quotes, `null` means that the field has no value

Inside the quotes, write `\"` for a double quote and `\\` for a backslash. For example, `name:"Say \"Hi\""` finds `Say "Hi"`.

Quotes keep words together. They do not make a search exact:

* A quoted value still matches inside longer text, so `name:"welcome email"` also finds `New welcome emails`.
* A quoted value still ignores case, so `"Welcome Email"` and `"welcome email"` find the same templates.

To match a whole name or ID, use `:=`.

Write a date as `YYYY-MM-DD`. A date is a whole day in UTC, so `last_updated:>2026-06-30` finds templates updated after the end of 30 June.

## Fields you can search

| Field | Usage | Matches |
|---|---|---|
| `name` | `name:welc` | part of the template name |
| `id` | `id:summer` | part of the template ID |
| `description` | `description:receipt` | part of the description |
| `status` | `status:draft` | `draft`, `published`, or `published_with_draft`, which the **Status** filter calls **Unpublished changes** |
| `subaccount` | `subaccount:5` | the subaccount ID, on a primary account. `0` is the primary account |
| `published` | `published:true` | `true` when the latest version is published, or `false` |
| `has_draft` | `has_draft:true` | `true` when the template has a draft, or `false` |
| `has_published` | `has_published:false` | `true` when the template has a published version, or `false` |
| `shared_with_subaccounts` | `shared_with_subaccounts:true` | `true` or `false`, for a primary account's templates |
| `last_updated` | `last_updated:2026-06-30` | the date the template was last changed |
| `created_at` | `created_at:>=2026-01-01` | the date the template was created |

A word with no field in front of it searches `name`, `id` and `description`, and `subaccount` on a primary account.

## Search with the API

The search box sends your text to the Templates API unchanged, so a search that works here also works in the API. See [Search](https://developers.sparkpost.com/api/search/) in the API reference.
