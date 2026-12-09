# Todo App (Flutter & SQLite)

Applicazione mobile Flutter per la gestione di attività giornaliere con persistenza locale su SQLite, strutturata con separazione tra modelli, persistenza, controller reattivo e viste.

## Funzionalità attuali
- Creazione di nuovi task tramite modale dedicata (`AddTaskDialog`) con ID univoco generato tramite `uuid`.
- Visualizzazione dell'elenco attività con distinzione visiva tra task da completare e completati (`toBeDone`).
- Modifica dei task esistenti (titolo, descrizione e stato di completamento).
- Eliminazione dei task con aggiornamento sincronizzato su database e interfaccia.
- Persistenza locale su database SQLite (`to_dos.db`) tramite `sqflite`, con caricamento automatico all'avvio.

## Architettura e organizzazione del codice
Il progetto segue un'impostazione modulare ispirata a MVC con gestione reattiva dello stato tramite `ChangeNotifier` e `ListenableBuilder`:

- `lib/models/to_do_model.dart`: definizione dell'entità `ToDoModel` e serializzazione/deserializzazione (`toMap` / `fromMap`) con conversione `bool` ↔ `INTEGER` (`0` / `1`) per SQLite.
- `lib/services/db_service.dart`: layer di persistenza locale basato su `sqflite` e `path` con pattern Singleton, lazy initialization della connessione e query parametrizzate (`whereArgs`).
- `lib/controllers/to_do_controller.dart`: coordina le operazioni CRUD con `DBService`, mantiene la lista esposta in sola lettura (`List.unmodifiable`) e notifica la UI con `notifyListeners()`.
- `lib/views/home_view.dart`: osserva il controller tramite `ListenableBuilder` e gestisce la presentazione della lista, dello stato vuoto e delle azioni principali.
- `lib/views/add_task_dialog.dart`: interfaccia di creazione e modifica di un task.
- `lib/theme/app_design.dart`: token centralizzati per `seedColor`, colori di stato, spaziature e grandezze del testo.

## Scelte tecniche principali
- **Singleton & Lazy Initialization in `DBService`:** evita riaperture inutili della connessione al database e inizializza il file `to_dos.db` nella cartella standard di sistema solo al primo accesso.
- **Query parametrizzate:** `insert`, `query`, `update` e `delete` utilizzano `where` e `whereArgs` per evitare concatenazioni manuali di stringhe.
- **Unica fonte di verità nella UI:** `HomeView` non duplica lo stato della lista in memoria locale ma legge direttamente `controller.tasks` durante i rebuild triggerati da `ListenableBuilder`.
- **Design system interno minimale:** colori di stato tenui, gerarchia tipografica misurata e `ColorScheme.fromSeed` centralizzati per mantenere coerenza visiva senza appesantire i widget.

## Avvio in locale
1. Assicurati di avere l'SDK Flutter installato e configurato.
2. Installa le dipendenze:
   ```bash
   flutter pub get