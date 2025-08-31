up:
	docker-compose up -d

down:
	docker-compose down

logs:
	docker-compose logs -f

ps:
	docker-compose ps

restart:
	docker-compose restart

run:
	@eval $$(grep -v '^#' .env | xargs); \
	if [ -z "$$MODELS" ]; then \
		echo "Por favor, defina a variável MODELS no .env ou via linha de comando. Exemplo: make run MODELS=\"llama2 mistral\""; \
		exit 1; \
	fi; \
	for model in $$MODELS; do \
		docker exec ollama ollama run $$model; \
	done

run_model:
	docker exec ollama ollama run $(model)

pull_model:
	docker exec ollama ollama pull $(model)