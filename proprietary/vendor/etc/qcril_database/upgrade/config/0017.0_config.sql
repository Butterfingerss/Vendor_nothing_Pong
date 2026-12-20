/*
  Disable persist.vendor.radio.poweron_opt on Pong (MistOS / AOSP telephony).
  MistOS does not emit org.codeaurora.intent.action.RADIO_POWER_STATE, so
  QtiTelephony PowerUpOptimization never sends ATEL_UI_READY (0x0008001a) to
  qcrilNrd and MT SMS remain buffered indefinitely when poweron_opt=1.
*/

CREATE TABLE IF NOT EXISTS qcril_properties_table (property TEXT PRIMARY KEY NOT NULL, def_val TEXT, value TEXT);
INSERT OR REPLACE INTO qcril_properties_table(property, def_val) VALUES('qcrildb_version',17.0);
UPDATE qcril_properties_table SET def_val="0", value=NULL WHERE property="persist.vendor.radio.poweron_opt";
