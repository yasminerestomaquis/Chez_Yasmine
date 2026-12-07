-- Autorise le statut 'inactive' pour les produits.
--
-- ProductsService.remove() désactive (status = 'inactive') un produit qui ne
-- peut pas être supprimé physiquement parce qu'il est référencé par des
-- ventes/achats/mouvements de stock historiques. La contrainte d'origine
-- n'acceptait que 'active' et 'archived', ce qui faisait échouer cette
-- désactivation en production (violation de products_status_check).
-- 'archived' est conservé (utilisé par les DTO de création/mise à jour).
-- Le statut 'reserved' des tables n'est volontairement PAS ajouté : il est
-- dérivé des réservations côté application et jamais persisté.
alter table public.products drop constraint products_status_check;
alter table public.products
  add constraint products_status_check
  check (status in ('active', 'archived', 'inactive'));
