package body TAD_CasPossible is

   -- Construit une instance de cas possible
   -- signifiant que la case c a comme valeur possible v
   function construireCasPossible (c : Type_Coordonnee; v : Integer) return Type_CasPossible is
      cas : Type_CasPossible;
   begin
      cas.caseGrille := c;
      cas.valeurPossible := v;
      return cas;
   end construireCasPossible;

   -- Retourne la coordonnée du cas possible cp
   function obtenirCoordonne (cp : Type_CasPossible) return Type_Coordonnee is
   begin
      return cp.caseGrille;
   end obtenirCoordonne;

   -- Retourne la valeur du cas possible cp
   function obtenirValeur (cp : Type_CasPossible) return Integer is
   begin
      return cp.valeurPossible;
   end obtenirValeur;

end TAD_CasPossible;
