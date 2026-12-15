# TP2 - Cluster Haute Disponibilite

## Informations

- Etudiante : DJAMEN Daniele Andrea Calix
- Ecole : IPSSI Lille
- Formation : Bachelor 2 Reseaux et Cybersecurite
- Date : 15 decembre 2026

## Objectif

Mettre en place un cluster haute disponibilite
avec Pacemaker et Corosync afin de garantir
la reprise automatique du service Nginx.

## Architecture reseau

| Machine | Adresse IP | Role |
|---|---|---|
| ADM | 192.168.56.10 | Administration |
| N1 | 192.168.56.11 | Noeud du cluster |
| N2 | 192.168.56.12 | Noeud du cluster |
| VIP | 192.168.56.200 | Adresse virtuelle |

La VIP .200 remplace la VIP .100 car cette
derniere etait deja utilisee sur le reseau.

## Technologies utilisees

- Debian 12
- VirtualBox
- Pacemaker 2.1.5
- Corosync 3.1.7
- PCS 0.11.5
- Nginx
- Bash et Python
- SSH, Git et GitHub

## Configuration du cluster

- Nom : oreade-ha
- Nombre de noeuds : 2
- Groupe : oreade_web
- Ressources : oreade_vip et oreade_nginx
- STONITH : false
- No-quorum-policy : ignore
- Resource-stickiness : 100
- Migration-threshold : 2
- Failure-timeout : 120 secondes
- Monitoring VIP : 10 secondes
- Monitoring Nginx : 15 secondes

La desactivation du fencing est reservee
a cet environnement pedagogique.
Elle presente un risque de split-brain.

## Resultats des tests

| Test | Temps de reprise | Echecs HTTP |
|---|---|---|
| Standby | 3.002 s | 5 |
| Move | 3.007 s | 5 |
| Panne Nginx 1 | 10.920 s | 21 |
| Panne Nginx 2 | 10.948 s | 21 |
| Panne materielle | 6.044 s | 7 |

Temps moyen de reprise : 6.784 secondes.

Les durees sont estimees a partir des
horodatages du script de surveillance.

## Analyse

Les cinq tests montrent une reprise HTTP.
Les pannes applicatives sont les plus longues.

La panne materielle de N1 a provoque
le transfert automatique des ressources vers N2.

La migration lors de la deuxieme panne Nginx
reste a confirmer avec les journaux du cluster.

## Conclusion

Le cluster Pacemaker et Corosync permet
la reprise automatique du service web
apres une interruption.

Les tests confirment la recuperation HTTP
et le fonctionnement de la haute disponibilite
dans notre environnement de laboratoire.
