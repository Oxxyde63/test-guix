(define-module (mon-canal-perso test-impact)
  #:use-module (guix packages)
  #:use-module (gnu packages python-xyz)) ; Là où se trouve python2-dbus généralement

(define-public mon-paquet-cobaye
  (package
    (name "mon-paquet-cobaye")
    (version "1.0")
    (source #f)
    (build-system #f)
    (inputs
     (list python2-dbus)) ; <--- ICI : On crée la dépendance vers le paquet déprécié
    (synopsis "Un paquet pour tester le script de détection")
    (description "Ce paquet devrait être détecté comme 'Impact' car il utilise python2-dbus.")
    (home-page "https://example.org")
    (license #f)))

