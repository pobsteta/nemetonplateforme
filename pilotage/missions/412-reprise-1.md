# Mission 412, reprise 1 : ce que l'inventaire laisse passer (PR 460)

Relecture du 2026-12-30 sur aaa65e97 : **à reprendre**, court. Même branche. Plafond cumulé **2 $** (1,48 $ dépensé) : fais dans l'ordre, lis par extraits, et si le budget manque, écris le reste dans les limites de la PR.

1. **« tenement » sans accent dans 8 textes français** : `ug_cannot_split_single`, `ug_map_click_hint`, `ug_create_confirm`, `ug_map_select_tenements_first`, `ug_undo_split_hint`, `ug_move_desc`, `ug_move_success`, `ug_split_success`. Écris « tènement », et une règle : « tenement » interdit en français.
2. **Citations entre guillemets droits `"…"`** : la règle les lit aussi. Corrige les deux erreurs : `marculus_choix_rien` cite « Download to Marculus » (le libellé est « Download for Marculus ») ; `validation_trend_params_note` cite en anglais « Alertes FAST » (libellé : « FAST alerts »). Admis par liste motivée : « RSQLite », « traversable », « not defendable », « probable cut ».
3. **Textes en dur** : descends dans les branches `if`/`else` ; ajoute `glue`, `tags$*`, `a`, `tagList`, `fileInput`, `sliderInput`, `dateInput`, `textAreaInput`, `checkboxGroupInput`, `input_switch`, et le mot seul en minuscules. `HTML()` : laissé de côté, dis-le. Une entrée périmée de la liste figée est signalée.
4. **`{n}` ou `%s` brut** : un `i18n$t("cle")` sans argument, placé directement dans une fonction d'affichage, pour un texte à trou, est rouge.
5. **« 165 clés jamais appelées »** devient « sans appel littéral trouvé ; des clés sont construites par le code (`r5_appl_*`, `a5_appl_*`) : ne rien supprimer sur cette seule liste ».

Chaque règle neuve vue rouge sur un cas fabriqué, puis verte. Rejoue seulement l'inventaire et les tests des fichiers touchés, puis `.claude/test-command`. Mêmes règles que la fiche ; n'attends pas la CI.
