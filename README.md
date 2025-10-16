# Peer-to-Peer Music Lesson Platform

A decentralized marketplace connecting music students with qualified teachers for live video lessons, built on the Stacks blockchain using Clarity smart contracts.

## Overview

This platform enables direct connections between music students and teachers, eliminating middlemen and reducing costs while maintaining high quality through a reputation-based system. The platform handles:

- Scheduling and booking of lessons
- Secure payment escrow
- Transparent teacher credentials and ratings
- Dispute resolution mechanisms

## Smart Contracts

### 1. Lesson Booking & Escrow (`lesson-booking-escrow`)

This contract manages the entire lesson lifecycle:

- Students can browse available teachers and time slots
- Payments are held in escrow until lesson completion
- Automatic fund release after successful sessions
- Fair cancellation and rescheduling policies
- Dispute resolution mechanisms

### 2. Teacher Credential Registry (`teacher-credential-registry`)

This contract maintains the integrity of the teacher marketplace:

- Verification of teacher qualifications and certifications
- Storage of performance ratings from student feedback
- Tracking of lesson history and completion statistics
- Calculation of reputation scores to help students find quality instructors

## Benefits

For Students:
- Find qualified teachers with verified credentials
- Secure payments with escrow protection
- Access to teacher ratings and reviews
- Flexible scheduling and rescheduling

For Teachers:
- Build a verified reputation
- Access to a global student base
- Secure and timely payments
- Focus on teaching rather than administration

## Technical Implementation

This project is built using:

- Clarity smart contracts on the Stacks blockchain
- Clarinet for local development and testing
- Typescript for frontend integration tests

## Getting Started

```
# Install dependencies
npm install

# Run tests
npm test

# Check contract syntax
clarinet check
```