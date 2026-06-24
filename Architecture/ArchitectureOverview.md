# Architecture Overview

## Purpose

The capstone architecture separates the engineering workspace from the live Azure environment.

- GitHub stores source code, documentation, scripts, labs, evidence, and architecture notes.
- Azure hosts the working infrastructure and, eventually, the public-facing portal website.

## Planned Azure Components

- Resource group for capstone resources
- Virtual network and subnet
- Virtual machine for portal hosting or administration practice
- Network security rules for controlled access
- Monitoring or logging tools for operational visibility
- Storage or backup resources if required by the final design

## Portal Deployment Plan

The static files in `Portal/` can later be deployed to an Azure VM web server or another approved Azure hosting service.

Deployment documentation should be added after the hosting method is selected and tested.

## Evidence Plan

Real screenshots, diagrams, and validation notes should be saved in `Evidence/` as the project is built. Architecture diagrams should be saved in `Architecture/diagrams/`.
