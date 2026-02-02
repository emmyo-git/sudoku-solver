package body TAD_grilleSudoku is

   function construireGrille return Type_Grille is
      grille : Type_Grille;
   begin
      for x in 1 .. 9 loop
         for y in 1 .. 9 loop
            grille(x, y) := 0;
         end loop;
      end loop;
      return grille;
   end construireGrille;


   function caseVide
     (g : in Type_Grille;
      c : in Type_Coordonnee) return Boolean is
      ligne : Integer;
      colonne: Integer;
   begin
      ligne:=obtenirLigne(c);
      colonne:=obtenirColonne(c);
      return g(ligne,colonne)=0;
   end caseVide;

   function obtenirChiffre
     (g : in Type_Grille;
      c : in Type_Coordonnee) return Integer is
      ligne : Integer;
      colonne: Integer;
   begin
      ligne:=obtenirLigne(c);
      colonne:=obtenirColonne(c);
      if caseVide(g,c) then
         raise OBTENIR_CHIFFRE_NUL;
      end if;
      return g(ligne,colonne);
   end obtenirChiffre;

   function nombreChiffres (g : in Type_Grille) return Integer is
      c : Integer;
      coordonne : Type_Coordonnee;
   begin
      c := 0;
      for i in 1..9 loop
         for j in 1..9 loop
            coordonne := construireCoordonnees(i,j);
            if not caseVide(g,coordonne) then
               c:=c+1;
            end if;
         end loop;
      end loop;
      return c;
   end nombreChiffres;


   procedure fixerChiffre
     (g : in out Type_Grille;
      c : in     Type_Coordonnee;
      v : in     Integer;
      cpt : in out Integer) is
      ligne: Integer;
      Colonne: Integer;

   begin
      ligne:=obtenirLigne(c);
      colonne:=obtenirColonne(c);
      if not caseVide(g,c) then
         raise FIXER_CHIFFRE_NON_NUL;
      end if;
      g(ligne,colonne) := v;
      cpt := cpt + 1;
   end fixerChiffre;

   -- vide la case de coordonnee c de la grille g
   -- nécessite que la case c ne soit pas vide
   -- lève l'exception VIDER_CASE_VIDE si c est vide
   procedure viderCase (g : in out Type_Grille; c : in out Type_Coordonnee) is
      ligne: Integer;
      colonne: Integer;
   begin
      ligne:=obtenirLigne(c);
      colonne:=obtenirColonne(c);
      if caseVide(g,c) then
         raise VIDER_CASE_VIDE;
      end if;
      g(ligne,colonne):=0;
   end viderCase;


   -- retourne VRAI si la grille est totalement remplie et FAUX sinon
   function estRemplie (g : in Type_Grille) return Boolean is
      c : Type_Coordonnee;
   begin
      for i in 1..9 loop
         for j in 1..9 loop
            c := construireCoordonnees(i,j);
            if caseVide(g,c) then
               return false;
            end if;
         end loop;
      end loop;
      return True;
   end estRemplie;

   -- retourne la ligne l de la grille g
   function obtenirChiffresDUneLigne
     (g        : in Type_Grille;
      numLigne : in Integer) return Type_Ensemble is

      l : Type_Ensemble;
      c : Type_Coordonnee;
   begin
      l := construireEnsemble;
      for i in 1..9 loop
         c := construireCoordonnees(numLigne,i);
         if not caseVide(g,c) then
            ajouterChiffre(l,obtenirChiffre(g,c));
         end if;
      end loop;
      return l;
   end obtenirChiffresDUneLigne;

   -- retourne la colonne c de la grille g
   function obtenirChiffresDUneColonne
     (g          : in Type_Grille;
      numColonne : in Integer) return Type_Ensemble is
      col : Type_Ensemble;
      c : Type_Coordonnee;
   begin
      col := construireEnsemble;
      for i in 1..9 loop
         c := construireCoordonnees(i,numColonne);
         if not caseVide(g,c) then
            ajouterChiffre(col,obtenirChiffre(g,c));
         end if;
      end loop;
      return col;
   end obtenirChiffresDUneColonne;


   -- retourne le carre c de la grille g
   function obtenirChiffresDUnCarre
     (g        : in Type_Grille;
      numCarre : in Integer) return Type_Ensemble is
      carre : Type_Ensemble;
      c : Type_Coordonnee;
      iMin : Integer;
      jMin : Integer;
      indice : Integer;
   begin
      c := obtenirCoordonneeCarre(numCarre);
      iMin := obtenirLigne(c);
      jMin := obtenirColonne(c);
      carre := construireEnsemble;
      indice := 1;
      for i in iMin..iMin + 2 loop
         for j in jMin..jMin + 2 loop
            c := construireCoordonnees(i,j);
            if not caseVide (g,c) then
               ajouterChiffre( carre, obtenirChiffre(g,c));
            end if;
            indice := indice + 1;
         end loop;
      end loop;
      return carre;

   end obtenirChiffresDUnCarre;

end TAD_grilleSudoku;
















