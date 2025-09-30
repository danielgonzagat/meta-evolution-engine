# Meta Evolution Engine

The Meta Evolution Engine is a comprehensive framework for building and evolving AI systems with integrated multi-agent orchestration, memory management, auto-modification capabilities, and continuous learning.

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Meta Evolution Engine                    │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   AutoGen   │ │  LangGraph  │ │  CrewAI     │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│                                                             │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │ LlamaIndex  │ │   MemGPT    │ │   DSPy      │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│                                                             │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │    vLLM     │ │   Milvus    │ │   MLflow    │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│                                                             │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │Guardrails   │ │ SWE-agent   │ │ Langfuse    │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
└─────────────────────────────────────────────────────────────┘
```

## Quick Start

### Prerequisites

- Docker and Docker Compose
- NVIDIA GPU (recommended for LLM serving)
- At least 16GB RAM, 50GB disk space

### Setup

1. **Clone this repository:**
   ```bash
   git clone <repository-url>
   cd meta_evolution_engine
   ```

2. **Clone required repositories:**
   ```bash
   make clone-repos
   ```

3. **Configure environment:**
   ```bash
   cp .env.example .env
   # Edit .env with your API keys and configuration
   ```

4. **Build and start services:**
   ```bash
   make build
   make up
   ```

5. **Check health:**
   ```bash
   make health
   ```

## Services

### Core Services

- **Meta Engine** (Port 8080): Main orchestration API
- **vLLM** (Port 8000): High-performance LLM serving
- **Milvus** (Port 19530): Vector database for RAG
- **MLflow** (Port 5000): Experiment tracking

### Supporting Services

- **SWE-agent**: Auto-modification and code improvement
- **Guardrails**: Safety and alignment
- **Langfuse** (Port 3000): LLM observability
- **Data Pipeline**: Dataset processing with Dolma

## API Usage

### Health Check
```bash
curl http://localhost:8080/health
```

### Evolution Request
```bash
curl -X POST http://localhost:8080/evolve \
  -H "Content-Type: application/json" \
  -d '{
    "prompt": "Add symbolic reasoning capabilities",
    "agent": "meta_evolution_engine",
    "temperature": 0.1
  }'
```

### System Status
```bash
curl http://localhost:8080/status
```

## Development

### Local Development
```bash
make dev
```

### Testing
```bash
make test
```

### Evaluation
```bash
make eval
```

### Auto-Evolution
```bash
make evolve
```

## Configuration

### Environment Variables

See `.env.example` for all available configuration options.

Key variables:
- `OPENAI_API_KEY`: Your OpenAI API key
- `MODEL_NAME`: Default LLM model
- `VLLM_HOST/VLLM_PORT`: vLLM service location
- `MILVUS_HOST/MILVUS_PORT`: Vector database location

### Framework Integration

The engine integrates multiple frameworks:

1. **Multi-Agent Orchestration**
   - AutoGen: Multi-agent conversations
   - LangGraph: State-based workflows
   - CrewAI: Team-based task execution

2. **Memory & RAG**
   - LlamaIndex: Advanced RAG pipelines
   - MemGPT: Long-term memory management
   - Milvus/Chroma: Vector storage

3. **Auto-Modification**
   - SWE-agent: Code improvement
   - Open Interpreter: Tool execution
   - Smol Developer: Code generation

4. **Safety & Monitoring**
   - Guardrails: Content safety
   - Langfuse: Request tracing
   - MLflow: Experiment tracking

## Data Pipeline

Process datasets using Dolma:

```bash
make data-process
```

Configure data processing in `config/data_pipeline.yaml`.

## Auto-Evolution Loop

The system can automatically evolve itself:

1. Analyze current capabilities
2. Identify improvement opportunities
3. Generate evolution plans
4. Execute modifications
5. Test and validate changes

## Monitoring

### Logs
```bash
make logs          # All services
make logs-meta     # Meta engine only
make logs-vllm     # vLLM only
```

### Metrics
- MLflow UI: http://localhost:5000
- Langfuse UI: http://localhost:3000

### Health Checks
```bash
make health
```

## Troubleshooting

### Common Issues

1. **Out of Memory**: Increase Docker memory limits
2. **GPU Not Available**: Check NVIDIA drivers and CUDA
3. **Port Conflicts**: Modify ports in docker-compose.yml
4. **Model Download**: Ensure sufficient disk space for models

### Logs Location
- Meta Engine: `/logs/meta_engine.log`
- Services: `docker-compose logs <service-name>`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Roadmap

- [ ] Integrate OpenCog for symbolic reasoning
- [ ] Add meta-learning capabilities
- [ ] Implement curiosity-driven exploration
- [ ] Add multi-modal processing
- [ ] Enhance auto-modification safety
- [ ] Add distributed computing support

## Support

For questions and support:
- Create an issue on GitHub
- Check the documentation
- Review logs for error details