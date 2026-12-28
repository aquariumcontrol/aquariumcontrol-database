==================================
Database Verification & Test Plan
==================================

Component Test Plan for :need:`MOD__database` (``aquariumcontrol-database``).
For the system-wide verification strategy, see :doc:`/system/test_plan`.

Scope & Test Levels
===================

``aquariumcontrol-database`` owns the MariaDB schema DDL (``aquarium.sql``),
the interactive initialization script (``aquariumcontrol_database_setup.sh``),
and the automated retention event setup script
(``aquariumcontrol_database_cleanup_setup.sh``). Verification combines:

#. **Indirect Automated Schema & Query Verification:** Every integration test
   run in ``aquariumcontrol-core`` (``tests/database.rs`` and subsystem suites)
   and ``aquariumcontrol-api`` (9 Hurl suites) imports ``aquarium.sql`` into
   MariaDB and exercises all 13 tables, column types, constraints, and version
   checks automatically.
#. **Manual Provisioning & Retention Verification:** Manual test cases
   (``TC__database_manual__*``) verifying clean schema import on a fresh
   MariaDB instance, ``version`` metadata compatibility, interactive setup
   script validation, and scheduled MariaDB retention events.

Test Methodologies & Tools
==========================

* **Schema Contract Testing (Automated via Consumers):** Importing
  ``aquarium.sql`` via ``import_databases.sh`` and running the Rust Core
  ``SqlInterface`` startup precondition checks
  (:need:`SW_REQ__database__startup_preconditions`) and PHP API Hurl suites
  (:doc:`/_components/api/verification`) catches missing tables, renamed
  columns, or type regressions immediately.
* **Interactive & Event Inspection (Manual):** Running
  ``aquariumcontrol_database_setup.sh`` and
  ``aquariumcontrol_database_cleanup_setup.sh`` against a test MariaDB instance
  and inspecting ``SHOW TABLES``, ``SHOW VARIABLES LIKE 'event_scheduler'``,
  and ``SHOW EVENTS`` via the MariaDB CLI.

Test Environment & Execution
============================

Test database provisioning is documented in :doc:`/development/dev_environment`
and production MariaDB setup in :doc:`/operations/sql_database` and
:doc:`/operations/db_event_cleanup`:

.. code-block:: bash

   # 1. Verify clean import of schema DDL into a fresh test database
   cd aquariumcontrol-database
   sudo mysql < create_databases.sql
   sudo bash import_databases.sh
   sudo mysql < grant_access_rights.sql

   # 2. Verify consumer compatibility
   cd ../aquariumcontrol-core && cargo nextest run --features test-utils --test database
   cd ../aquariumcontrol-api  && hurl --test --jobs 1 --variables-file tests/vars.env tests/*.hurl

   # 3. Verify event scheduler and scheduled retention events
   sudo mysql aquarium -e "SHOW VARIABLES LIKE 'event_scheduler'; SHOW EVENTS\G"

Quality Gates & Known Limitations
=================================

* **Schema change gate:** Any modification to ``aquarium.sql`` must pass both
  the ``aquariumcontrol-core`` integration suite and all 9 ``aquariumcontrol-api``
  Hurl test suites before merging.
* **Known limitations:** The interactive bash scripts
  (``aquariumcontrol_database_setup.sh`` and
  ``aquariumcontrol_database_cleanup_setup.sh``) are not covered by automated
  shell tests and are verified manually when modified.

Traceable Test Cases
====================

.. test_case:: Verify Clean Schema Import and Consumer Compatibility
   :id: TC__database_manual__schema_definition
   :repo: aquariumcontrol-database
   :test_level: manual
   :framework: manual
   :file: aquarium.sql
   :result: not_run
   :fully_verifies: SW_REQ__database__schema_definition
   :tags: database_manual
   :version: 1

   Import ``aquarium.sql`` into an empty MariaDB database, confirm all 13
   required tables (``version``, ``users``, ``data``, ``heating_stats``,
   ``refill_log``, ``feed_log``, ``balling_log``, ``heating_set_vals``,
   ``ventilation_set_vals``, ``balling_set_vals``, ``schedule``,
   ``feed_profiles``, ``feed_schedule``) are created without errors — including
   the ``aborted`` (``tinyint(1) NOT NULL DEFAULT 0``) column on
   ``refill_log``, ``feed_log``, and ``balling_log`` — and verify
   ``aquariumcontrol-core`` startup table checks and ``aquariumcontrol-api``
   Hurl suites pass against the imported schema.

.. test_case:: Verify Version Table Schema Compatibility Check
   :id: TC__database_manual__version_table
   :repo: aquariumcontrol-database
   :test_level: manual
   :framework: manual
   :file: aquarium.sql
   :result: not_run
   :fully_verifies: SW_REQ__database__version_table
   :tags: database_manual
   :version: 1

   Inspect ``DESC version;`` in MariaDB to confirm ``major``, ``minor``,
   ``build``, and ``hash`` columns exist, insert the output of
   ``aquarium_control --version``, and confirm ``aquarium_control`` accepts the
   matching version on startup while flagging an intentionally mismatched entry.

.. test_case:: Verify Automated Daily Retention Cleanup Events
   :id: TC__database_manual__daily_retention_events
   :repo: aquariumcontrol-database
   :test_level: manual
   :framework: manual
   :file: aquariumcontrol_database_cleanup_setup.sh
   :result: not_run
   :fully_verifies: SW_REQ__database__daily_retention_events
   :tags: database_manual
   :version: 1

   Run ``aquariumcontrol_database_cleanup_setup.sh``, verify via
   ``SHOW VARIABLES LIKE 'event_scheduler';`` that the scheduler is ``ON``, and
   confirm via ``SHOW EVENTS`` that all five ``ON COMPLETION PRESERVE`` daily
   cleanup events exist with retention windows of 30 days (``data``), 60 days
   (``balling_log``, ``refill_log``), 90 days (``feed_log``), and 1,000 days
   (``heating_stats``).
