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

; (define archeo-storage-url "rocks:///home-ceph/admin/archeo/enfield")
(define archeo-storage-url "rocks:///tmp/foo")
(define archeo-cogserver-url "cogserver://localhost")
(define archeo-cogserver-telnet-port 17002)
(define archeo-cogserver-web-port 18081)

; ---------------------------------------------------------------------------

(define archeo-cogserver (CogServerNode archeo-cogserver-url))
(cog-set-value! archeo-cogserver (Predicate "*-telnet-port-*") (FloatValue archeo-cogserver-telnet-port))
(cog-set-value! archeo-cogserver (Predicate "*-web-port-*") (FloatValue archeo-cogserver-web-port))
(cog-set-value! archeo-cogserver (Predicate "*-start-*") (VoidValue))

(define archeo-storage (RocksStorage archeo-storage-url))

(cog-set-value! archeo-storage (Predicate "*-open-*") (VoidValue))
(cog-set-value! archeo-storage (Predicate "*-load-atomspace-*") (cog-atomspace))


