<p align="center">
  <img src=".github/assets/repository-banner.gif" alt="Microsoft Foundry IQ: Retrieval-Augmented Generation. From your data to grounded answers." width="1280">
</p>

# Retrieval-Augmented Generation with Microsoft Foundry IQ

A starting point for exploring retrieval-augmented generation (RAG) with
Microsoft Foundry IQ.

RAG grounds a language model's responses in information retrieved from external
knowledge sources, helping it answer questions using relevant context rather
than relying only on its training data.

## Project status

This repository contains starter notebooks for setup, RAG, agentic RAG, graph
RAG, and multimodal RAG. They currently contain introductory text only.
Bicep infrastructure for Microsoft Foundry, one project, model deployments, and
Azure AI Search is included. Application code, dependency definitions, and
runnable retrieval examples have not yet been added.

## Intended workflow

The planned example will demonstrate how to:

1. Connect a knowledge source through Microsoft Foundry IQ.
2. Retrieve relevant information for a user's question.
3. Use the retrieved context to generate a grounded answer.
4. Include source references so users can review supporting information.

These steps describe the project's intended direction, not implemented features.

## Getting started

Clone the repository and enter its directory:

```powershell
git clone https://github.com/NicoGrassetto/retrieval-augmented-generation-with-microsoft-foundry-iq.git
Set-Location retrieval-augmented-generation-with-microsoft-foundry-iq
```

Azure resource requirements, authentication instructions, and execution steps
will be documented here when an implementation is available.

## Scope skill

Use `/scope` followed by repository-relative files, folders, or glob patterns
to restrict which files the agent may change:

```text
/scope src, tests/**/*.py, "docs/user guide.md"
Your task prompt goes here.
```

You can also send the scope first and the task in the next message. Files
outside the allowlist may be read, but changing them requires your approval.
A new `/scope` replaces the previous allowlist; it otherwise lasts for the
task and its follow-ups. For folders that do not exist yet, include a trailing
slash. This is an instruction-based restriction, not a filesystem sandbox.

The repository skill lives in `.github/skills/scope/SKILL.md`. If it is not
available yet, start a new session to load it.
