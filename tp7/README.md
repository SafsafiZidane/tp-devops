# TP ELK — logs Apache

Cette version Docker réalise le même TP que le document, sans nécessiter une VM Ubuntu :

```
Apache (http://localhost:8080) → logs partagés → Logstash → Elasticsearch → Kibana (http://localhost:5601)
                                                ↘ Filebeat → Elasticsearch
```

## Démarrer

1. Ouvrir **Docker Desktop** et attendre l'état *Engine running*.
2. Depuis ce dossier, lancer les téléchargements un par un (plus adapté aux machines avec peu de mémoire), puis démarrer :

   ```powershell
   $env:COMPOSE_PARALLEL_LIMIT=1
   docker compose pull
   docker compose up -d
   ```
3. Attendre environ une minute, puis générer des requêtes :

   ```powershell
   1..20 | ForEach-Object { Invoke-WebRequest http://localhost:8080/ -UseBasicParsing | Out-Null }
   try { Invoke-WebRequest http://localhost:8080/not-found -UseBasicParsing } catch { }
   ```

4. Vérifier les index : `curl http://localhost:9200/_cat/indices?v`
5. Ouvrir Kibana : http://localhost:5601.

## Résultats dans Kibana

Dans **Stack Management → Index Patterns**, créez `apache-*` avec le champ temporel `@timestamp`, puis ouvrez **Discover**. Les champs principaux sont `clientip`, `verb`, `request`, `response`, `bytes` et `agent`.

Pour la partie Filebeat, créez aussi le pattern `filebeat-*`. Filebeat expédie les mêmes accès Apache directement à Elasticsearch.

Visualisations à créer dans **Dashboard** :

- Metric : *Unique count* de `host.name.keyword` (ou `host.keyword` selon les champs proposés) ;
- Area : moyenne de `bytes` avec un histogramme de dates sur `@timestamp` ;
- Data table : `Count`, regroupé par `request.keyword`, avec le filtre `response != 200`.

## Arrêter

`docker compose down` conserve les données Elasticsearch. Pour repartir de zéro, utilisez `docker compose down -v`.
