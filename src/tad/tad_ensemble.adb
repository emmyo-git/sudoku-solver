package body TAD_ensemble is

   -- Initialisation d'un ensemble vide
   function construireEnsemble return Type_Ensemble is
      e : Type_Ensemble;
   begin
      for i in 1..9 loop
         e(i) := False;
      end loop;
      return e;
   end construireEnsemble;

   -- Vérifie si l'ensemble est vide
   function ensembleVide (e : Type_Ensemble) return Boolean is
   begin
      for i in 1..9 loop
         if e(i) then
            return False;
         end if;
      end loop;
      return True;
   end ensembleVide;

   -- Vérifie si un chiffre appartient à l'ensemble
   function appartientChiffre (e : Type_Ensemble; v : Integer) return Boolean is
   begin
      return e(v);
   end appartientChiffre;

   -- Compte le nombre de chiffres dans l'ensemble
   function nombreChiffres (e : Type_Ensemble) return Integer is
      Count : Integer := 0;
   begin
      for i in 1..9 loop
         if e(i) then
            Count := Count + 1;
         end if;
      end loop;
      return Count;
   end nombreChiffres;

   -- Ajoute un chiffre à l'ensemble
   procedure ajouterChiffre (e : in out Type_Ensemble; v : Integer) is
   begin
      if appartientChiffre(e,v) then
         raise APPARTIENT_ENSEMBLE;
      end if;
      e(v):= true;

   end ajouterChiffre;

   -- Retire un chiffre de l'ensemble
   procedure retirerChiffre (e : in out Type_Ensemble; v : Integer) is
   begin
      if not appartientChiffre(e,v) then
         raise NON_APPARTIENT_ENSEMBLE;
      end if;
      e(v):= False;
   end retirerChiffre;

end TAD_Ensemble;
