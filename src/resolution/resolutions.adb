pragma Ada_2012;

package body resolutions is

   -----------------------
   -- estChiffreValable --
   -----------------------

   function estChiffreValable
     (g : in Type_Grille; v : Integer; c : Type_Coordonnee) return Boolean
   is
      eligne : Type_Ensemble;
      ecolonne : Type_Ensemble;
      ecarre : Type_Ensemble;
   begin
      -- levée de l'exception
      if not caseVide(g,c) then
         raise CASE_NON_VIDE;
      end if;
      -- création des ensembles de chiffres qui ne pourront pas être fixer dans la case
      ecolonne := obtenirChiffresDUneColonne(g,obtenirColonne(c));
      eligne := obtenirChiffresDUneLigne(g,obtenirLigne(c));
      ecarre := obtenirChiffresDUnCarre(g,obtenirCarre(c));
      return not appartientChiffre(ecolonne,v) and not appartientChiffre(eligne,v) and not appartientChiffre(ecarre,v);
   end estChiffreValable;

   -------------------------------
   -- obtenirSolutionsPossibles --
   -------------------------------

   function obtenirSolutionsPossibles
     (g : in Type_Grille; c : in Type_Coordonnee) return Type_Ensemble
   is
      solutions : Type_Ensemble;
   begin
      -- levée de l'exception
      if not caseVide(g,c) then
         raise CASE_NON_VIDE;
      end if;
      -- solutions est l'ensemble de tous les chiffres...
      -- ...qui ne sont pas déjà fixés dans la colonne, la ligne ou le carré correspondant
      solutions := construireEnsemble;
      for v in 1 .. 9 loop
         if estChiffreValable(g,v,c) then
            ajouterChiffre(solutions,v);
         end if;
      end loop;
      return solutions;
   end obtenirSolutionsPossibles;

   ------------------------------------------
   -- rechercherSolutionUniqueDansEnsemble --
   ------------------------------------------

   function rechercherSolutionUniqueDansEnsemble
     (resultats : in Type_Ensemble) return Integer

   is
     compteur : Integer;
     valeur   : Integer;
   begin
      -- compteur compte le nombre de solutions possibles appartenant à l'ensemble resultats
      -- valeur est la valeur unique, si elle existe, à retourner
      compteur := 0;
      valeur := 0;
      -- on compte le nombre de d'éléments que contient l'ensemble resultats
      for v in 1 .. 9 loop
         if appartientChiffre(resultats,v) then
            compteur := compteur + 1;
            valeur := v;
         end if;
      end loop;
      -- levée des exceptions
      if compteur = 0 then
         raise ENSEMBLE_VIDE;
      elsif compteur > 1 then
         raise PLUS_DE_UN_CHIFFRE;
      end if;
      return valeur;

   end rechercherSolutionUniqueDansEnsemble;

   --------------------------
   -- ObtenirPileSolutions --
   --------------------------

   procedure ObtenirPileSolutions
     (p : in out Type_Pile; c : in Type_Coordonnee; e : in Type_Ensemble)
   is
   begin
      -- on parcourt les valeurs de solutions possibles à empiler
      for valeur_pile in 1 .. 9 loop
         if appartientChiffre(e,valeur_pile) then
            -- on empile les valeurs si elles appartiennet à l'ensemble de solutions
            p := empiler (p,construireCasPossible(c,valeur_pile));
         end if;
      end loop;
   end ObtenirPileSolutions;

   -----------------------
   -- AllerCaseSuivante --
   -----------------------
   function AllerCaseSuivante
     (c : in Type_Coordonnee) return Type_Coordonnee
   is
      coordonnees : Type_Coordonnee;
   begin
      -- si la case est la dernière de la grille alors on revient à la première
      -- sinon on continue d'avancer
      if obtenirColonne(c) = 9 then
         if obtenirLigne(c) = 9 then
            coordonnees := construireCoordonnees(1,1);
         else
            coordonnees := construireCoordonnees(obtenirLigne(c)+1,1);
         end if;
      else
         coordonnees := construireCoordonnees(obtenirligne(c),obtenirColonne(c)+1);
      end if;
      return coordonnees;
   end AllerCaseSuivante;

   -----------------
   -- BackTraking --
   -----------------

   procedure BackTracking
     (g : in Type_Grille ; grille : in out Type_Grille; c : in out Type_Coordonnee)
   is
      coordonnees_c : Type_Coordonnee;
   begin
      -- on utilise une variable copie de c pour ne pas perdre c
      coordonnees_c := c;
      viderCase(grille, c);

      -- tant que la grille n'a pas été entièrement parcourue
      while not (obtenirLigne(coordonnees_c)=9 and obtenirColonne(coordonnees_c)=9) loop

         -- si la grille et la copie de la grille n'ont pas les mêmes cases vides alors on vide les case de la copie de grille
         if caseVide(g, coordonnees_c) and not caseVide(grille, coordonnees_c) then
            viderCase(grille, coordonnees_c);
         end if;

         -- on passe à la case suivante
         coordonnees_c := AllerCaseSuivante(coordonnees_c);

      end loop;

   end BackTracking;

   --------------------
   -- resoudreSudoku --
   --------------------

   procedure resoudreSudoku
     (g : in out Type_Grille; trouve : out Boolean ; cpt : out Integer)
   is
      resultat_case : Type_Ensemble;
      resultats : Type_Ensemble;

      c_case : Type_Coordonnee;
      coordonnee : Type_Coordonnee;

      pile : Type_Pile;
      copie_grille : Type_Grille;
      cas_pos  : type_CasPossible;

      maj : Boolean := True;
   begin
      cpt := 0;

      while maj loop
         maj := False;

         -- parcours de la grille
         for ligne in 1 .. 9 loop
            for colonne in 1 .. 9 loop
               coordonnee := construireCoordonnees(ligne, colonne);

               -- si la case est vide alors on trouve les solutions possibles et, si possible, la solution unique de la case
               if caseVide(g, coordonnee) then
                  resultats := obtenirSolutionsPossibles(g, coordonnee);

                  if nombreChiffres(resultats) = 1 then
                     maj := True;
                     fixerChiffre (g, coordonnee, rechercherSolutionUniqueDansEnsemble(resultats), cpt);
                  end if;
               end if;

            end loop;
         end loop;

      end loop;

      trouve := estRemplie(g);

      -- si la grille n'est pas remplie alors on copie la grille initiale et on revient à la première case
      if not trouve then
         cpt := 0;
         copie_grille := g;
         pile := construirePile;
         c_case := construireCoordonnees(1, 1);

         -- tant que la copie de la grille n'est pas remplie
         while not estRemplie(copie_grille) loop

            -- si la case est vide alors on cherche les solutions possibles qu'on empile dans la pile
            if caseVide(g, c_case) then
               if caseVide(copie_grille, c_case) then
                  resultat_case := obtenirSolutionsPossibles(copie_grille, c_case);
                  ObtenirPileSolutions(pile, c_case, resultat_case);
                  cas_pos:= dernier(pile);
                  c_case  := obtenirCoordonne(cas_pos);

                  -- s'il n'y a pas de solution pour la case alors on revient en arrière
                  if ensembleVide(resultat_case) then
                     BackTracking(g, copie_grille, c_case);
                  end if;

                  -- on modifie la case initiale
                  fixerChiffre(copie_grille, c_case, obtenirValeur(cas_pos), cpt);
                  pile := depiler(pile);
               end if;
            end if;

            -- on passe à la case suivante
            c_case := AllerCaseSuivante(c_case);
         end loop;

         -- si la copie de la grille est remplie alors trouve est à VRAI
         g := copie_grille;
         trouve := estRemplie(g);
      end if;
   end resoudreSudoku;

end resolutions;
