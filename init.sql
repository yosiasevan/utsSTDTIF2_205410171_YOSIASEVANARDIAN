-- Membuat pengguna yang digunakan untuk replikasi
CREATE USER replicator WITH REPLICATION ENCRYPTED PASSWORD 'replicator_password';

-- Mengizinkan koneksi dari subnet docker (tidak wajib, tapi baik untuk kejelasan)
ALTER SYSTEM SET listen_addresses TO '*';

-- Konfigurasi wal_level minimum untuk replikasi
ALTER SYSTEM SET wal_level TO 'replica';
ALTER SYSTEM SET max_wal_senders TO '10';
ALTER SYSTEM SET hot_standby TO 'on';
SELECT pg_reload_conf();