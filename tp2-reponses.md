# Reponses aux questions du TP2
## Mission 1.3 - Quorum
two_node: 1 maintient le quorum avec un seul noeud, mais presente un risque de split-brain sans fencing.
## Mission 2.4 - Ressources
Le groupe garantit l'ordre de demarrage et la colocalisation de la VIP et de Nginx.
resource-stickiness=100 favorise le maintien du service sur le noeud actif.
migration-threshold=2 permet la migration apres deux echecs comptabilises.
## Mission 3.1 - Contraintes
pcs resource clear supprime les contraintes temporaires deplacement ou ban. Sans nettoyage, elles peuvent bloquer une future bascule.
