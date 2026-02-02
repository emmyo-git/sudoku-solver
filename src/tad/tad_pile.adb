package body TAD_Pile is

   -- construit une pile vide
   function construirePile return Type_Pile is
      pile : Type_Pile;
   begin
      pile.nb_elements := 0;
      return pile;

   end construirePile;


   -- retourne VRAI si une pile est vide
   function estVide (pile : in Type_Pile) return Boolean is
   begin
        return pile.nb_elements=0;
   end estVide;


   -- retourne l'element le plus récent de la pile
   function dernier (pile : in Type_Pile) return T is
   begin
      if pile.nb_elements /= 0 then
         return pile.elements(pile.nb_elements);
      else
         raise PILE_VIDE;
      end if;
   end dernier;



   -- ajoute un élément à la pile
   function empiler (pile : in  Type_Pile ; e : in T) return Type_Pile is
      x : Type_Pile;
   begin
      x := pile;
      if x.nb_elements < TAILLE_MAX then
         x.nb_elements := x.nb_elements + 1;
         x.elements(x.nb_elements) := e;
      else
         raise PILE_PLEINE;
      end if;

      return x;
   end empiler;


   -- supprime l'element le plus recent de la pile
   function depiler (pile : in Type_Pile) return Type_Pile is
      x : Type_Pile;
   begin
      x := pile;
      if x.nb_elements = 0 then
         raise PILE_VIDE;
      else
         x.nb_elements := x.nb_elements - 1;
      end if;

      return x;

   end depiler;

   function taille(pile : Type_Pile) return Integer is
   begin
      return pile.nb_elements;
   end taille;





end TAD_Pile;
