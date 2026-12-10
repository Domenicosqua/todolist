# Todo App (Flutter & SQLite)

Applicazione mobile Flutter per la gestione di attività giornaliere con persistenza locale su SQLite, strutturata con separazione tra modelli, persistenza, controller reattivo e viste.

## Funzionalità attuali
- Creazione di nuovi task tramite modale dedicata (`AddTaskDialog`) con ID univoco generato tramite `uuid`.
- Navigazione tramite barra inferiore (`BottomNavBar`) per separare i task da completare (`HomeView`) da quelli completati (`CompletedView`).
- Filtraggio reattivo delle attività in base allo stato (`toBeDone` vero o falso).
- Cambio rapido di stato tramite gesto di scorrimento (`Dismissible`) sulla card.
- Modifica dei task esistenti (titolo, descrizione e stato di completamento).
- Eliminazione dei task con aggiornamento sincronizzato su database e interfaccia.
- Persistenza locale su database SQLite (`to_dos.db`) tramite `sqflite`, con caricamento automatico all'avvio.

## Architettura e organizzazione del codice
Il progetto segue un'impostazione modulare ispirata a MVC con gestione reattiva dello stato tramite `ChangeNotifier` e `ListenableBuilder`:

- `lib/models/to_do_model.dart`: definizione dell'entità `ToDoModel` e serializzazione/deserializzazione (`toMap` / `fromMap`) con conversione `bool` ↔ `INTEGER` (`0` / `1`) per SQLite.
- `lib/services/db_service.dart`: layer di persistenza locale basato su `sqflite` e `path` con pattern Singleton, lazy initialization della connessione e query parametrizzate (`whereArgs`).
- `lib/controllers/to_do_controller.dart`: coordina le operazioni CRUD con `DBService`, aggiorna i task tramite `id`, mantiene la lista esposta in sola lettura (`List.unmodifiable`) e notifica la UI con `notifyListeners()`.
- `lib/views/home_view.dart`: osserva il controller tramite `ListenableBuilder`, filtra i task con `toBeDone == true` e gestisce lista, stato vuoto e creazione task.
- `lib/views/completed_view.dart`: osserva il controller tramite `ListenableBuilder`, filtra i task con `toBeDone == false` e mostra l'elenco dei task completati.
- `lib/views/components/to_do_list_widget.dart`: widget condiviso (`StatelessWidget`) con `ListView.builder`, `Dismissible` per il cambio stato e azioni rapide di modifica/eliminazione.
- `lib/views/components/bottom_app_bar.dart`: barra di navigazione inferiore per passare tra la vista dei task da fare e quella dei completati.
- `lib/views/components/add_task_dialog.dart`: interfaccia di creazione e modifica di un task.
- `lib/theme/app_design.dart`: token centralizzati per `seedColor`, colori di stato, spaziature e grandezze del testo.

## Scelte tecniche principali
- **Singleton & Lazy Initialization in `DBService`:** evita riaperture inutili della connessione al database e inizializza il file `to_dos.db` nella cartella standard di sistema solo al primo accesso.
- **Query parametrizzate:** `insert`, `query`, `update` e `delete` utilizzano `where` e `whereArgs` per evitare concatenazioni manuali di stringhe.
- **Aggiornamento basato su `id`:** le operazioni di modifica e cambio stato individuano il task tramite `id` nel controller, evitando disallineamenti quando la vista mostra una lista filtrata.
- **Unica fonte di verità nella UI:** le viste non duplicano lo stato della lista in memoria locale ma leggono `controller.tasks` filtrandolo durante i rebuild triggerati da `ListenableBuilder`.
- **Design system interno minimale:** colori di stato tenui, gerarchia tipografica misurata e `ColorScheme.fromSeed` centralizzati per mantenere coerenza visiva senza appesantire i widget.

## Avvio in locale
1. Assicurati di avere l'SDK Flutter installato e configurato.
2. Installa le dipendenze:
   ```bash
   flutter pub get