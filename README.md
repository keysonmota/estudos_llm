# Ollama + Open WebUI

Este repositório tem como objetivo facilitar testes locais com LLMs utilizando Ollama e Open WebUI.

## Como usar

1. Suba os serviços:

```bash
make up
```

2. Acesse as interfaces:
- Ollama API: http://localhost:11434
- Open WebUI: http://localhost:3000

3. Para parar os serviços:

```bash
make down
```

## Comandos úteis
- `make up` - Sobe os containers em segundo plano
- `make down` - Para e remove os containers
- `make logs` - Mostra os logs dos serviços
- `make ps` - Mostra o status dos containers
- `make restart` - Reinicia os containers

## Customizando os modelos LLM

O comando `make run` lê a variável MODELS do arquivo `.env` (se existir). Você pode definir os modelos desejados no arquivo `.env` assim:

```
MODELS="llama2 mistral"
```

Também é possível sobrescrever via linha de comando:

```bash
make run MODELS="llama2 mistral"
```

Os modelos definidos serão inicializados no container Ollama.

## Documentação

Mais informações podem ser encontradas na pasta `docs/`.


## Referencias

* https://hub.asimov.academy/tutorial/rodando-modelos-de-linguagem-natural-localmente-com-ollama/#introducao-a-ollama
* https://github.com/open-webui/openapi-servers
* https://www.reddit.com/r/ollama/comments/1ibhxvm/guide_to_installing_and_locally_running_ollama/
* https://www.reddit.com/r/LocalLLaMA/comments/1mllt5x/imagine_an_open_source_code_model_that_in_the/
* https://www.reddit.com/r/ChatGPTCoding/comments/1m8523s/is_it_worth_it_for_me_to_use_local_models/



# Notas de rodapé

> Meus modelos de referência

* mistral:7b
* codellama:7b
* qwen2.5-coder:7b
* deepseek-coder:6.7b
* codegemma:7b
* startcoder:7b
* codegeex4:9b
* codeqwen:7b
* stable-code:3b
* yi-coder:9b
* granite3-dense:8b
* codeup:13b
* magicoder:7b