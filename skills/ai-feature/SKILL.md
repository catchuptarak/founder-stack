---
name: ai-feature
version: 1.0.0
description: "Design and implement AI-powered features including LLM integration, RAG, agents, and AI evaluation. Use for: add AI, build AI feature, LLM integration, chatbot, AI assistant, RAG, vector search, prompt engineering, AI evaluation."
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
triggers:
  - ai-feature
  - add AI
  - build AI feature
  - LLM integration
  - chatbot
  - RAG
  - vector search
  - prompt engineering
---

## Purpose

Design and implement AI-powered features following engineering best practices for reliability, cost management and output quality.

Covers:
- LLM API integration (Anthropic Claude, OpenAI)
- Retrieval-Augmented Generation (RAG)
- AI agents and tool use
- Prompt design and optimization
- AI output validation
- Cost monitoring

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

---

## Step 2 — Understand the AI feature

Ask:

1. **What should the AI do?** (One sentence — be specific)
2. **What input does it receive?** (Text, documents, structured data, voice?)
3. **What output should it produce?** (Text, structured data, actions?)
4. **How often will it run?** (Per user request, background job, real-time?)
5. **Is accuracy critical or is "good enough" acceptable?**

---

## Step 3 — Choose the AI approach

Based on requirements, recommend one of:

### Simple LLM call
*Best for: text generation, classification, summarization, Q&A with known context*

No retrieval. Send prompt → get response. Use when:
- Input fits in a single prompt
- No external knowledge base needed
- Response time < 5 seconds acceptable

### RAG (Retrieval-Augmented Generation)
*Best for: Q&A over documents, knowledge bases, up-to-date information*

Embed documents → store in vector DB → retrieve relevant chunks → include in prompt.
Use when:
- Large knowledge base that doesn't fit in a prompt
- Need to cite sources
- Need up-to-date information

### AI Agent with tools
*Best for: multi-step tasks, taking actions, integrating multiple systems*

LLM decides what tools to call → executes tools → synthesizes result.
Use when:
- Task requires multiple steps or decisions
- Need to interact with external APIs
- Task is too complex for a single prompt

---

## Step 4 — Design the AI integration

```markdown
## AI Feature Design: [Feature Name]

### Approach
[Simple LLM / RAG / Agent]

### Model Selection
| Provider | Model | Use Case | Why |
|---|---|---|---|
| Anthropic | claude-sonnet-4-6 | Main tasks | Best reasoning, good cost |
| Anthropic | claude-haiku-4-5 | Classification/filtering | Fastest and cheapest |
| OpenAI | gpt-4o | Alternative | If Anthropic unavailable |

### Prompt Design
[System prompt structure — do not write full prompts here, just the structure]
- System role: [What the AI should be]
- Input format: [How user data is formatted]
- Output format: [How to get structured output]
- Constraints: [What the AI must not do]

### Reliability Pattern
- Primary: [Main model]
- Fallback: [Backup if primary fails]
- Retry: [Retry on rate limit / timeout]

### Cost Estimate
| Component | Calls/Day | Tokens/Call | Cost/Day |
|---|---|---|---|
| [Component] | [N] | [N] | $[N] |

### Output Validation
[How to verify the AI output is correct before using it]
```

---

## Step 5 — Implementation standards

### LLM API calls

Always use the latest Claude models. Prefer `claude-sonnet-4-6` for most tasks:

```python
import anthropic

client = anthropic.Anthropic()  # reads ANTHROPIC_API_KEY from env

message = client.messages.create(
    model="claude-sonnet-4-6",
    max_tokens=1024,
    system="You are a helpful assistant.",
    messages=[{"role": "user", "content": user_input}]
)
response_text = message.content[0].text
```

### Structured output

Request JSON output for reliable parsing:

```python
# Ask for JSON in the prompt, then validate
import json
from pydantic import BaseModel

class AnalysisResult(BaseModel):
    summary: str
    score: int
    recommendations: list[str]

# Parse and validate
result = AnalysisResult.model_validate_json(response_text)
```

### Error handling (always implement)

```python
from anthropic import RateLimitError, APIError
import time

def call_llm_with_retry(prompt: str, max_retries: int = 3) -> str:
    for attempt in range(max_retries):
        try:
            response = client.messages.create(...)
            return response.content[0].text
        except RateLimitError:
            wait = 2 ** attempt  # exponential backoff
            time.sleep(wait)
        except APIError as e:
            if attempt == max_retries - 1:
                raise
            time.sleep(1)
    raise RuntimeError("LLM call failed after retries")
```

### RAG pattern

```python
# 1. Chunk documents
def chunk_text(text: str, chunk_size: int = 500, overlap: int = 50) -> list[str]:
    words = text.split()
    chunks = []
    for i in range(0, len(words), chunk_size - overlap):
        chunks.append(" ".join(words[i:i + chunk_size]))
    return chunks

# 2. Embed chunks (use provider's embedding API)
# 3. Store in vector DB (Qdrant, Pinecone, pgvector)
# 4. At query time: embed query, find similar chunks, include in prompt
```

### Prompt injection protection

Always separate user input from system instructions:

```python
# SAFE: user content in its own message
messages = [
    {"role": "user", "content": f"Analyze this text:\n\n---\n{user_text}\n---"}
]

# UNSAFE: direct string interpolation in system prompt
system = f"You are an assistant. The user asked about {user_input}"  # DON'T DO THIS
```

---

## Step 6 — Cost and monitoring

Always log AI calls with:
- Model used
- Input/output token counts
- Latency
- Success/failure

```python
import logging
logger = logging.getLogger(__name__)

logger.info(
    "ai_call",
    extra={
        "model": message.model,
        "input_tokens": message.usage.input_tokens,
        "output_tokens": message.usage.output_tokens,
        "feature": "feature_name",
    }
)
```

---

## Founder Mode guidance

Explain AI costs:
> "AI costs money every time it runs. With Claude Sonnet, a typical request costs roughly $0.001–0.01 depending on how much text is involved. For 1,000 users per day, that's about $1–10/day. I'll help you keep these costs predictable."

Explain reliability:
> "AI APIs can sometimes be slow or temporarily unavailable. I'll build in automatic retries and a backup plan so your app stays working even when the AI service has issues."

---

## Constraints

- **Always use environment variables for API keys.** Never hardcode them.
- **Always validate AI output before using it in your app.** AI can return unexpected formats.
- **Always handle rate limits and errors gracefully.** Users should see a helpful message, not a crash.
- **Document model choices.** Write to `tech-decisions.md` which models are used and why.
- **Cost awareness.** Flag any implementation that could unexpectedly cost more than $50/month at current scale.
