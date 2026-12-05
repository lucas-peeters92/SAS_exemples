/* cap input rows for the captured run */
options obs=100;
/* stand-in libraries and a few mock rows shaped like the Fideli individual files */
libname fideli ".";
libname verif  ".";
data fideli.fideli_individu17_diff_1;
  length type_fisc $2 type_fisc2016 $2 anais 8 id_log2016 8 id_log 8 id_foy 8 id_foy2016 8
         lien_familial $2 lien_familial2016 $2 situf_deb $1 situf_fin $1 sexe $1 andec $4
         zoxyzd2 $2 dacoed2 $2 resid_anchang 8 pres_ind 8 biloc $1 biloc2016 8 csdep2016 $2 csdep $2 reg $2;
  input type_fisc $ type_fisc2016 $ anais id_log2016 id_log id_foy id_foy2016 lien_familial $ lien_familial2016 $
        situf_deb $ situf_fin $ sexe $ andec $ resid_anchang pres_ind biloc $ biloc2016 csdep2016 $ csdep $ reg $;
  zoxyzd2="x"; dacoed2="x";
  datalines;
01 1 1960 101 101 11 11 10 10 M M 1 . 2010 3 1 0 75 75 11
02 2 1962 101 101 11 11 21 21 M M 2 . 2010 3 1 0 75 75 11
A  A  2005 101 101 11 11 30 30 C C 1 . 2010 3 1 0 75 75 11
03 3 1990 102 102 12 12 10 10 O O 2 . 2012 3 1 0 13 13 93
;
run;
data fideli.fideli_individu17_diff_2;
  set fideli.fideli_individu17_diff_1;
  anais = anais - 5; id_log2016 = id_log2016 + 100; id_log = id_log + 100; csdep2016="97"; 
run;
data fideli.fideli_individu17_diff_3;
  set fideli.fideli_individu17_diff_1;
  anais = anais + 10; id_log2016 = .; andec = "2017"; id_log = id_log + 200;
run;
