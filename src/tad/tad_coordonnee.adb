package body TAD_Coordonnee is

   ---------------------------
   -- construireCoordonnees --
   ---------------------------

   function construireCoordonnees
     (ligne : Integer; colonne : Integer) return Type_Coordonnee
   is
      coordonne : Type_Coordonnee;
   begin
      coordonne.ligne := ligne;
      coordonne.colonne := colonne;
      return coordonne;
   end construireCoordonnees;

   ------------------
   -- obtenirLigne --
   ------------------

   function obtenirLigne (c : Type_Coordonnee) return Integer is
   begin
        return c.ligne;
   end obtenirLigne;

   --------------------
   -- obtenirColonne --
   --------------------

   function obtenirColonne (c : Type_Coordonnee) return Integer is
   begin
     return c.colonne;
   end obtenirColonne;

   ------------------
   -- obtenirCarre --
   ------------------

   function obtenirCarre (c : Type_Coordonnee) return Integer is
      a : Integer;
      b : Integer;
   begin
      a := (integer(obtenirLigne(c))-1)/3;
      b := (integer(obtenirColonne(c))-1)/3;
      return (3*a)+b+1;
   end obtenirCarre;

   ----------------------------
   -- obtenirCoordonneeCarre --
   ----------------------------

    function obtenirCoordonneeCarre (numCarre : Integer) return Type_Coordonnee is
      iMin : Integer;
      jMin : Integer;

    begin

      if numCarre < 4 then
         iMin := 1;
      elsif numCarre < 7 then
         iMin := 4;
      else
         iMin := 7;
      end if;
      if numCarre = 1 or numCarre= 4 or numCarre = 7 then
         jMin := 1;
      elsif numCarre = 2 or numCarre= 5 or numCarre = 8 then
         jMin := 4;
      else
         jMin := 7;
      end if;
      return construireCoordonnees(iMin, jMin);




   end obtenirCoordonneeCarre;

end TAD_Coordonnee;
