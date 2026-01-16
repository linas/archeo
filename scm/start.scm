#! /usr/bin/env guile
-l
!#
;
; start.scm
;
; Start the CogServer and load the Archeo witness database from RocksDB.
;
; Usage:
;   guile -l start.scm
;
; Configuration:
;   Edit the storage path and port below as needed.
;

(use-modules (opencog) (opencog persist) (opencog persist-rocks) (opencog cogserver))

; ---------------------------------------------------------------------------
; Configuration

(define archeo-storage-url "rocks:///home-ceph/admin/archeo/enfield")
(define archeo-cogserver-url "cogserver://localhost:17002:18081:0")

; ---------------------------------------------------------------------------

(define archeo-cogserver (CogServerNode archeo-cogserver-url))

(define archeo-storage (RocksStorage archeo-storage-url))

(cog-set-value! archeo-storage (Predicate "*-open-*") (VoidValue))
(cog-set-value! archeo-storage (Predicate "*-load-atomspace-*") (cog-atomspace))


