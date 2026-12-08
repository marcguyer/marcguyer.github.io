---
title: "About"
date: 2019-08-03T09:42:49-04:00
draft: false
description: "About Marc Guyer — two-time technical cofounder and software architect with 25+ years of taking payment, SaaS, and cinema platforms from idea to production. Based in Philadelphia, PA."
---

For the short version, with numbers, see my [Resume](/resume).

## Personal

I have interests, it's true. In no particular order, here are a few:

* Solving problems
* Playing golf
* Sleeping
* Waking up
* More solving problems

I live in Philadelphia, PA, with [Kate](https://www.kategalvin.com/).

## Professional

I build things that work, and I keep them working. I've always cared more about the result than the tool, so I learn whatever the result calls for. Over the years that has meant payments, PCI compliance, cloud infrastructure, mobile apps, test automation, and most recently, running a crew of AI coding agents.

### The Past

{{< youtube 2IPAOxrH7Ro >}}

Way back in the year 2000, I cofounded [Resite Information Technology](http://resiteit.com/). Amazingly as of this writing, that site remains up. After selling the company in 2007, the name was changed to [Resite Online](http://www.resiteonline.com/). That's right, "online."

Resite was the very first to serve the multi-family industry with a system that let tenants set up automated rent payments by credit card and ACH. By 2006 it was serving thousands of large apartment complexes in 40 states. I wrote 90% of the code, starting in PHP3.

In 2009, as a cofounder of [SproutBox](http://sproutbox.com), I founded [GetCheddar, Inc](https://www.getcheddar.com) and served as its CTO through 2020. Cheddar (formerly CheddarGetter) was the first true software-as-a-service recurring billing platform with fully automated merchant self-signup and self-service, and it still serves subscription businesses today. Over eleven years I wrote 99% of the code, moved the whole platform from the Rackspace Cloud to a proprietary PCI-compliant environment with zero downtime, and eventually rewrote it as a pure REST API on [Mezzio](https://getlaminas.org/) with OAuth2.

### The Present

Since 2020 I've been helping startups and growing teams with architecture, infrastructure, and engineering leadership. Two engagements take most of my time.

#### Cineamo (2021–present)

[Cineamo](https://www.cineamo.com) is a German cinema platform. It runs a moviegoer app and website for showtimes, tickets, and ratings, plus the back-office tools cinemas use for programming, seat maps, lobby signage, analytics, and ticket-revenue payouts. I lead the architecture, infrastructure, CI, and end-to-end testing.

A few of the results:

- A Blue/Green deployment system with zero downtime and automated rollback, which cut AWS costs by more than 70%
- One PostgreSQL database in place of MySQL Aurora and OpenSearch, tuned for 2,000+ concurrent connections
- End-to-end tests that gate every change to the whole product suite: Playwright across 15 web apps, and Maestro flows for the native iOS app
- A fleet of 41 self-hosted build servers (about 770 vCPU), sized from measured demand rather than guesswork
- An agentic workflow the whole team uses, with an isolated environment per ticket, guardrails built into the repository, and agents that triage tickets and open pull requests. The same team now finishes about five times as many tickets a quarter as it did a year ago, and every change is still reviewed before it merges. I wrote about how that works in [Fourteen Worktrees](/posts/fourteen-worktrees/).

#### WellnessRated (2025–present)

WellnessRated is a verification-first review platform for the wellness industry. Its founder came to me with the idea and the funding, and I built the product alone, from a blank repository to launch. Every piece of infrastructure lives in Terraform, twenty-two decision records explain why it's built the way it is, and the local environment matches production. Those habits used to slow me down. With agents doing most of the typing, they're what makes one engineer this fast, which I wrote about in [Idealism Used to Be a Tax](/posts/idealism-used-to-be-a-tax/).

### The Future

You can help define this. I'm open to founder-funded builds, technical cofounder roles, and teams that want to work the way I do. I'm especially drawn to two areas. One is film exhibition, where I've spent five years building the software and now want to learn the business from the ground up. The other is software that meets the physical world: robotics, drones, and device fleets that need a cloud platform behind them for telemetry, remote commands, software updates, and operator dashboards.

[Contact me](/contact)
