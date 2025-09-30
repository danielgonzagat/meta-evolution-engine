#!/usr/bin/env bash
set -euo pipefail

repos=(
  # Núcleo simbólico / cognitivas
  "https://github.com/opencog/opencog"
  "https://github.com/opencog/atomspace"
  "https://github.com/opencog"
  "https://github.com/opennars/opennars"
  "https://github.com/opennars/OpenNARS-for-Applications"
  "https://github.com/SoarGroup/Soar"
  "https://github.com/aimacode/aima-python"
  "https://github.com/pcarbonn/pyDatalog"
  "https://github.com/pyro-ppl/pyro"
  "https://github.com/pyprob/pyprob"
  "https://github.com/probcomp/Gen.jl"
  "https://github.com/jakobovrum/pyactr"

  # Meta-learning / continual / evolução
  "https://github.com/learn2learn/learn2learn"
  "https://github.com/facebookresearch/higher"
  "https://github.com/ContinualAI/avalanche"
  "https://github.com/RobertTLange/evosax"
  "https://github.com/google/evojax"
  "https://github.com/facebookresearch/nevergrad"
  "https://github.com/DEAP/deap"
  "https://github.com/microsoft/nni"
  "https://github.com/optuna/optuna"
  "https://github.com/automl/auto-sklearn"
  "https://github.com/automl/Auto-PyTorch"
  "https://github.com/uber-research/poet"

  # Auto-modificação / agentes dev
  "https://github.com/OpenDevin/OpenDevin"
  "https://github.com/princeton-nlp/SWE-agent"
  "https://github.com/princeton-nlp/SWE-bench"
  "https://github.com/smol-ai/developer"
  "https://github.com/AntonOsika/gpt-engineer"
  "https://github.com/OpenInterpreter/open-interpreter"
  "https://github.com/Significant-Gravitas/AutoGPT"
  "https://github.com/yoheinakajima/babyagi"
  "https://github.com/geekan/MetaGPT"

  # Motivação / curiosity
  "https://github.com/pathak22/noreward-rl"
  "https://github.com/openai/large-scale-curiosity"
  "https://github.com/DLR-RM/stable-baselines3"
  "https://github.com/cleanrl/cleanrl"
  "https://github.com/tianshou-org/tianshou"
  "https://github.com/deepmind/acme"
  "https://github.com/alex-petrenko/sf_sample_factory"

  # Ambientes
  "https://github.com/Farama-Foundation/Gymnasium"
  "https://github.com/Farama-Foundation/PettingZoo"
  "https://github.com/deepmind/meltingpot"
  "https://github.com/openai/procgen"
  "https://github.com/minerllabs/minerl"
  "https://github.com/openai/neural-mmo"
  "https://github.com/google/miniwob-plusplus"
  "https://github.com/browsergym/BrowserGym"
  "https://github.com/deepmind/mujoco"
  "https://github.com/google/brax"
  "https://github.com/NVIDIA-Omniverse/IsaacGymEnvs"
  "https://github.com/facebookresearch/habitat-lab"
  "https://github.com/facebookresearch/habitat-sim"
  "https://github.com/cyberbotics/webots"
  "https://github.com/Unity-Technologies/ml-agents"
  "https://github.com/microsoft/playwright-python"
  "https://github.com/SeleniumHQ/selenium"

  # Modelos de mundo
  "https://github.com/danijar/dreamerv3"
  "https://github.com/danijar/dreamer"

  # Orquestração multi-agente
  "https://github.com/microsoft/autogen"
  "https://github.com/langchain-ai/langchain"
  "https://github.com/langchain-ai/langgraph"
  "https://github.com/run-llama/llama_index"
  "https://github.com/joaomdmoura/crewai"
  "https://github.com/microsoft/graphrag"
  "https://github.com/stanfordnlp/dspy"
  "https://github.com/BerriAI/litellm"

  # Memória / RAG / KG
  "https://github.com/facebookresearch/faiss"
  "https://github.com/milvus-io/milvus"
  "https://github.com/weaviate/weaviate"
  "https://github.com/chroma-core/chroma"
  "https://github.com/lancedb/lancedb"
  "https://github.com/cpacker/MemGPT"
  "https://github.com/RDFLib/rdflib"
  "https://github.com/neo4j/neo4j"

  # LLMs / treino / inferência
  "https://github.com/huggingface/transformers"
  "https://github.com/huggingface/trl"
  "https://github.com/CarperAI/trlx"
  "https://github.com/OpenRLHF/OpenRLHF"
  "https://github.com/NVIDIA/Megatron-LM"
  "https://github.com/microsoft/Megatron-DeepSpeed"
  "https://github.com/EleutherAI/gpt-neox"
  "https://github.com/meta-llama/llama"
  "https://github.com/state-spaces/mamba"
  "https://github.com/BlinkDL/RWKV-LM"
  "https://github.com/vllm-project/vllm"
  "https://github.com/huggingface/text-generation-inference"
  "https://github.com/ggerganov/llama.cpp"
  "https://github.com/NVIDIA/TensorRT-LM"
  "https://github.com/microsoft/DeepSpeed"
  "https://github.com/hpcaitech/ColossalAI"
  "https://github.com/facebookresearch/xformers"
  "https://github.com/Dao-AILab/flash-attention"
  "https://github.com/ray-project/ray"
  "https://github.com/skypilot-org/skypilot"
  "https://github.com/google/jax"
  "https://github.com/google/flax"
  "https://github.com/deepmind/optax"
  "https://github.com/deepmind/dm-haiku"
  "https://github.com/Lightning-AI/pytorch-lightning"
  "https://github.com/mosaicml/composer"

  # Data engine
  "https://github.com/EleutherAI/the-pile"
  "https://github.com/togethercomputer/RedPajama-Data"
  "https://github.com/HuggingFaceFW/fineweb"
  "https://github.com/LAION-AI/laion5B"
  "https://github.com/LAION-AI/Open-Assistant"
  "https://github.com/allenai/dolma"
  "https://github.com/allenai/OLMo"
  "https://github.com/yizhongw/self-instruct"
  "https://github.com/huggingface/datasets"
  "https://github.com/huggingface/tokenizers"

  # Avaliação / segurança
  "https://github.com/EleutherAI/lm-evaluation-harness"
  "https://github.com/stanford-crfm/helm"
  "https://github.com/openai/evals"
  "https://github.com/google/BIG-bench"
  "https://github.com/hendrycks/test"
  "https://github.com/THUDM/AgentBench"
  "https://github.com/NVIDIA/NeMo-Guardrails"
  "https://github.com/guardrails-ai/guardrails"
  "https://github.com/unitaryai/detoxify"
  "https://github.com/pytest-dev/pytest"
  "https://github.com/HypothesisWorks/hypothesis"
  "https://github.com/google/atheris"
  "https://github.com/google/nsjail"
  "https://github.com/netblue30/firejail"
  "https://github.com/open-policy-agent/opa"

  # Observabilidade / MLOps
  "https://github.com/mlflow/mlflow"
  "https://github.com/aimhubio/aim"
  "https://github.com/facebookresearch/hydra"
  "https://github.com/kubernetes/kubernetes"
  "https://github.com/langfuse/langfuse"
  "https://github.com/Arize-ai/phoenix"

  # Código / agentes de programação
  "https://github.com/bigcode-project/starcoder2"
  "https://github.com/facebookresearch/codellama"
  "https://github.com/openai/human-eval"
)

mkdir -p repos && cd repos
for url in "${repos[@]}"; do
  name=$(basename "$url")
  if [[ -d "$name" ]]; then
    echo "Atualizando $name ..."
    git -C "$name" pull --ff-only || true
  else
    echo "Clonando $url ..."
    git clone --depth 1 "$url" || true
  fi
done

echo "Concluído. Total de repositórios listados: ${#repos[@]}"