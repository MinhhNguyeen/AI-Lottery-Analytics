# Architecture

AI Lottery Analytics uses an initial modular monolith architecture. Entry points depend on application services, application services coordinate domain operations, and infrastructure adapters implement interfaces consumed by core modules.

Core analytical logic must remain independent of external systems and presentation frameworks.
