# Threat Radar data model

PostgreSQL with Prisma 7. The database grows one episode at a time, with one section per episode.

## Episode 3: Vulnerability

One row per CVE from the CISA KEV catalog.

| Field             | Type                                     | Why                                                                                     |
| ----------------- | ---------------------------------------- | --------------------------------------------------------------------------------------- |
| `cveId`           | `String`, primary key                    | The CVE ID is already unique, so it guarantees one row per CVE without a separate `id`. |
| `vendor`          | `String`                                 | Shown in the table and used by the vendor filter.                                       |
| `product`         | `String`                                 | Shown under the vendor and used by search.                                              |
| `name`            | `String`                                 | Not a column on screen, but the search box promises search by name.                     |
| `dateAdded`       | `DateTime` as `DATE`                     | The "Added" column; the feed gives a day with no time.                                  |
| `dueDate`         | `DateTime` as `DATE`                     | Drives the "Due" badge and the 14-day filter.                                           |
| `ransomwareKnown` | `Boolean`                                | `true` means the feed says "Known"; `false` means "Unknown", not "no ransomware".       |
| `firstSeenAt`     | `DateTime` as `TIMESTAMPTZ`, default now | The exact moment our app first inserted the row.                                        |

### Sync rules

- **Upsert on `cveId`.** Insert new CVEs and update existing ones, since CISA can revise an entry.
- **Never update `firstSeenAt`.** Leave it out of the update part, or every sync will overwrite it.
- **The first import is a baseline.** All existing CVEs get that day's `firstSeenAt`, so don't label them as new.

### Left out on purpose

- "Overdue" and "in N days" change daily, so they are calculated from `dueDate`.
- Vendors stay a plain string until a later episode needs its own table.
- Description, required action, notes and CWEs can be added when a screen uses them.
- No extra indexes for now, as the catalog is small.
