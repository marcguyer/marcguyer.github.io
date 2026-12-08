---
title: "Resume"
date: 2019-08-03T09:42:49-04:00
draft: false
description: "Marc Guyer — two-time technical cofounder and software architect with 25+ years of taking payment, SaaS, and cinema platforms from idea to production. Based in Philadelphia, PA."
comments: false
---

[Download PDF](/marc-guyer-resume.pdf)

## Summary

I take products from an idea to production and keep them running. Over 25 years I've cofounded two software companies and written nearly all of their code, cut a client's cloud bill by more than 70%, and spent the last five years building software for the cinema industry. I pick up whatever skills the result calls for. Lately that means running many AI coding agents in parallel, held to standard by tests and CI, so that one person or a small team can ship what used to take a funded engineering org.

## Selected Results

- **First to market, twice.** Resite was the first platform to let apartment tenants pay rent automatically by card and ACH. GetCheddar was the first SaaS recurring-billing platform with fully self-service merchant signup.
- **Sold a company.** Resite served thousands of apartment complexes in 40 states before it was sold in 2007.
- **Cut AWS costs by more than 70%** for Cineamo with a zero-downtime Blue/Green deployment system.
- **Built a product alone, from a blank page to launch,** for a founder-funded venture in about a year.
- **Made testing a merge gate for an entire product suite:** 15 web apps and a native iOS app. The CI fleet behind it is sized from measured demand.
- **Helped the team finish five times as many tickets a quarter as a year earlier,** about 1,650 versus 300, with the same people. AI agents co-write most of the code, and every change is still reviewed before merge.

## Experience

### Lead Architect, DevOps & Test Infrastructure — Cineamo GmbH (2021–present)

Cineamo is a German cinema platform. It runs a moviegoer app and website for showtimes, tickets, and ratings, plus back-office tools that cinemas use for programming, seat maps, digital signage, analytics, and ticket-revenue payouts. I work with a distributed team based in Germany.

- Cut AWS spend by more than 70% by designing a Blue/Green deployment system with a 7-phase pipeline, automated rollback, and zero downtime
- Consolidated MySQL Aurora and OpenSearch Serverless into a single PostgreSQL database that handles 2,000+ concurrent connections
- Gave the team confidence to merge by building end-to-end tests for the whole product: Playwright across the web apps, including sign-in through Google, Apple, passkeys, and CineStar (one of Germany's largest cinema chains), and Maestro flows that gate every pull request to the iOS app
- Sized a Terraform-managed fleet of 41 self-hosted build servers (about 770 vCPU) from measured peak demand, then fixed the availability bugs that adding hosts had only papered over
- Set up the team's agentic workflow, with an isolated environment per ticket, repo-enforced guardrails, and 50+ decision records the agents follow. Co-built a pipeline that takes a Jira ticket through agent triage to an opened pull request.

### Solo Architect & Engineer — WellnessRated (2025–present)

WellnessRated is a verification-first review platform for the wellness industry, funded by its founder.

- Took the product from a blank repository to launch as the only engineer, under a fixed-fee contract, and now support it on a monthly retainer
- Made every infrastructure decision reproducible: all of it is in Terraform, and 22 decision records explain the choices to future engineers and to the coding agents
- Built a Docker-first local environment that matches production, so changes are verified before they ship

### CTO & Cofounder — GetCheddar, Inc. (2009–2020)

GetCheddar, founded out of the SproutBox studio, was the first true SaaS recurring-billing platform with fully automated merchant self-signup and self-service. It still serves subscription businesses today.

- Wrote 99% of the code over 11 years, carrying the platform from PHP5/Zend Framework 1 through a full rewrite as a REST API with OAuth2
- Moved the whole platform from Rackspace Cloud to a PCI-compliant environment with zero downtime

### CTO & Cofounder — Resite Information Technology (2000–2007)

- Built the first automated rent-payment platform for the US multi-family housing industry and wrote 90% of the code
- Grew it from a PHP3 prototype to thousands of apartment complexes in 40 states, leading to the company's sale in 2007

## Skills

**Building:** TypeScript, PHP (Laminas/Mezzio), Python, Node.js, React, Next.js, React Native (Expo), REST APIs, OAuth2/OIDC, passkeys

**Running:** AWS, Terraform, Docker, CI/CD (Bitbucket Pipelines, GitHub Actions), PostgreSQL, MySQL, Redis

**Testing:** Playwright, Maestro, PHPUnit, Jest, Pytest

**Working with AI:** Claude Code (hooks, skills, subagents), parallel agent workflows, ticket-to-PR automation

**Leading:** technical cofounder (2x), CTO, architecture decisions, mentoring

## What's Next

I'm open to founder-funded builds, technical cofounder roles, and teams that want to adopt agentic development. I'm especially drawn to two areas. One is film exhibition, where I've spent five years building the software and now want to learn the business from the ground up. The other is software that meets the physical world: robotics, drones, and device fleets that need a cloud platform behind them.

## Links

- **Website**: [marc.guyer.me](https://marc.guyer.me)
- **LinkedIn**: [linkedin.com/in/marcguyer](https://www.linkedin.com/in/marcguyer)
- **GitHub**: [github.com/marcguyer](https://github.com/marcguyer)
- **Contact**: [marc.guyer.me/contact](/contact)
