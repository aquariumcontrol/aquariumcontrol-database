===================================
aquariumcontrol-database Components
===================================

Software module (``sw_mod`` / ``MOD__``) and component inventory
(``comp`` / ``COMP__``) for ``aquariumcontrol-database``.

.. sw_mod:: AquariumControl MariaDB Database
   :id: MOD__database
   :repo: aquariumcontrol-database
   :language: sql
   :status: valid
   :safety: none
   :security: YES
   :consists_of: COMP__database__schema, COMP__database__cleanup_events
   :implements: INT__mariadb_schema
   :version: 1

   Relational MariaDB database schema, provisioning scripts, and scheduled
   retention cleanup events shared by ``aquariumcontrol-core`` and
   ``aquariumcontrol-api``.

.. comp:: Relational Schema & Access Provisioning
   :id: COMP__database__schema
   :repo: aquariumcontrol-database
   :language: sql
   :status: valid
   :safety: none
   :security: YES
   :belongs_to: FEAT__system_infrastructure
   :implements: INT__mariadb_schema
   :version: 1

   DDL definition (``aquarium.sql``) and provisioning scripts
   (``create_databases.sql``, ``grant_access_rights.sql``,
   ``aquariumcontrol_database_setup.sh``) defining the 13 tables of the
   ``aquarium`` schema.

.. comp:: Scheduled Retention Cleanup Events
   :id: COMP__database__cleanup_events
   :repo: aquariumcontrol-database
   :language: bash
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__system_infrastructure
   :uses: INT__mariadb_schema
   :version: 1

   MariaDB event scheduler configuration script
   (``aquariumcontrol_database_cleanup_setup.sh``) that creates daily pruning
   events for telemetry and operational log tables.
