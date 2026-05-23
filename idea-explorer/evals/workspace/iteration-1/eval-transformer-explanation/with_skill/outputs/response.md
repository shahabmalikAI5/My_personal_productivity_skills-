## How Transformer Attention Mechanisms Work

**The Core Problem**

When processing a sequence (e.g., a sentence), a model needs to know which other tokens are relevant to understanding each token. In "The animal didn't cross the street because it was too tired," understanding that "it" refers to "animal" — not "street" — requires attending to the right context. Attention lets the model dynamically compute those relationships.

**Scaled Dot-Product Attention**

Every attention operation takes three inputs derived from the input sequence:

- **Q (Query)** — "What am I looking for?"
- **K (Key)** — "What do I have to offer?"
- **V (Value)** — "What information do I pass along?"

The formula:

```
Attention(Q, K, V) = softmax(QKᵀ / √dₖ) · V
```

Step by step:

1. **QKᵀ** — dot product of queries and keys. Entry (i, j) scores how relevant token j is to token i.
2. **/ √dₖ** — scale by the square root of the key dimension. Prevents dot products from growing so large that softmax gradients vanish.
3. **softmax(...)** — converts raw scores into a probability distribution (weights summing to 1 per row).
4. **· V** — weighted sum of value vectors. Each output is a blend of all values, weighted by relevance.

**Multi-Head Attention**

Instead of one attention pass, transformers run several in parallel — each with its own Q, K, V projection matrices:

```
MultiHead(Q, K, V) = Concat(head₁, ..., headₕ) · Wₒ
```

Each head attends to different aspects simultaneously — one might capture syntax, another semantics. Outputs are concatenated and projected back to the model dimension.

**Self-Attention vs. Cross-Attention**

- **Self-attention**: Q, K, V all come from the same sequence. Every token attends to every other token in that sequence. Used in encoder layers and decoder self-attention.
- **Cross-attention**: Q comes from one sequence (the decoder's state), K and V from another (the encoder's output). This is how a translation model's decoder "reads" the source sentence.

**Positional Encodings**

Attention is inherently order-agnostic — it treats the input as a set. Positional encodings are added to embeddings before attention to inject position information. The original transformer used sinusoidal functions; modern models use learned or rotary (RoPE) embeddings.

**Masking**

- **Padding mask**: ignores padding tokens in batched inputs.
- **Causal mask** (decoder self-attention): prevents each position from attending to future positions, enabling autoregressive generation. Implemented by setting future positions to -∞ before softmax.

**Complexity**

Standard attention is O(n²) in sequence length — every token attends to every other. This is the primary bottleneck for long contexts, motivating efficient variants like Flash Attention, sparse attention, and linear attention approximations.

**The Big Picture**

Transformers stack attention + feedforward blocks. Attention gathers context globally (each token can see all others); feedforward layers transform each token independently. Together they let the model route and process information at each layer, building richer representations as depth increases.
