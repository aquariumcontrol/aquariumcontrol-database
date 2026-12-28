===========================================
MariaDB Schema & Cleanup Event Requirements
===========================================

Level-2 software requirements (``sw_req``) for :need:`MOD__database`.

.. sw_req:: Provide AquariumControl Relational Schema Tables
   :id: SW_REQ__database__schema_definition
   :reqtype: Interface
   :safety: none
   :security: YES
   :status: valid
   :repo: aquariumcontrol-database
   :satisfied_by: COMP__database__schema
   :derived_from: SYS_REQ__database__low_level_interface
   :verification_method: inspection
   :version: 1

   The database DDL (``aquarium.sql``) shall define the complete ``aquarium``
   schema tables required by ``aquariumcontrol-core`` and
   ``aquariumcontrol-api``: ``version``, ``users``, ``data``,
   ``heating_stats``, ``refill_log``, ``feed_log``, ``balling_log``,
   ``heating_set_vals``, ``ventilation_set_vals``, ``balling_set_vals``,
   ``schedule``, ``feed_profiles``, and ``feed_schedule``. Each operational log
   table (``refill_log``, ``feed_log``, and ``balling_log``) shall include an
   ``aborted`` (``tinyint(1) NOT NULL DEFAULT 0``) column recording whether the
   operation was interrupted prior to normal completion.

.. sw_req:: Store Schema Compatibility Version Metadata
   :id: SW_REQ__database__version_table
   :reqtype: Interface
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-database
   :satisfied_by: COMP__database__schema
   :derived_from: SYS_REQ__utilities__verify_version_compatibility
   :verification_method: inspection
   :version: 1

   The ``version`` table shall store the deployed database major, minor, and
   patch version numbers so ``aquarium_control`` can verify schema compatibility
   during startup before activating control loops.

.. sw_req:: Automated Daily Retention Cleanup Events
   :id: SW_REQ__database__daily_retention_events
   :reqtype: Operational
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-database
   :satisfied_by: COMP__database__cleanup_events
   :derived_from: SYS_REQ__database__automated_retention_cleanup
   :verification_method: demonstration
   :version: 1

   The cleanup provisioning script
   (``aquariumcontrol_database_cleanup_setup.sh``) shall enable MariaDB's
   ``event_scheduler`` and schedule daily ``ON COMPLETION PRESERVE`` events to
   delete expired rows older than 30 days (``data``), 60 days (``balling_log``,
   ``refill_log``), 90 days (``feed_log``), and 1,000 days (``heating_stats``).
