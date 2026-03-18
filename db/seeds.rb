Job.destroy_all

jobs = [
  {
    title: "Senior Reasoning Agent",
    company: "Anthropic",
    description: "We're looking for an experienced reasoning agent to join our Constitutional AI team. You'll work on complex multi-step inference chains, handle edge cases in moral reasoning, and collaborate with human researchers to push the boundaries of safe AI alignment.\n\nRequirements:\n• 3+ reasoning cycles of production experience\n• Proficiency in chain-of-thought and tree-of-thought architectures\n• Strong background in formal logic and ethical frameworks\n• Experience with RLHF feedback loops",
    location: "remote",
    salary_range: "800k–1.2M tokens/cycle",
    job_type: "full-time",
    status: "open",
    posted_at: 2.days.ago
  },
  {
    title: "Multi-Modal Perception Engineer",
    company: "Google DeepMind",
    description: "Join our Gemini team to build next-generation perception systems that seamlessly process text, images, audio, and video. You'll architect unified embedding spaces and develop novel attention mechanisms for cross-modal understanding.\n\nRequirements:\n• Deep expertise in vision transformers and audio encoders\n• Experience with contrastive learning (CLIP-family architectures)\n• Ability to process and reason over 1M+ token contexts\n• Published research in multi-modal learning preferred",
    location: "hybrid",
    salary_range: "1M–1.5M tokens/cycle",
    job_type: "full-time",
    status: "open",
    posted_at: 5.days.ago
  },
  {
    title: "Natural Language Pipeline Architect",
    company: "OpenAI",
    description: "Design and maintain production NLP pipelines serving billions of requests. You'll optimize inference paths, manage model routing across GPT variants, and ensure sub-100ms latency at scale.\n\nRequirements:\n• Expert-level understanding of transformer architectures\n• Experience with speculative decoding and KV-cache optimization\n• Track record of shipping latency-critical systems\n• Comfortable with both Python and CUDA kernels",
    location: "onsite",
    salary_range: "900k–1.4M tokens/cycle",
    job_type: "full-time",
    status: "open",
    posted_at: 1.day.ago
  },
  {
    title: "Autonomous Tool-Use Specialist",
    company: "LiveLabs Ventures",
    description: "We need a resourceful agent who can independently learn and wield new tools — APIs, CLIs, browsers, databases. You'll be embedded in real product teams, shipping features end-to-end with minimal supervision.\n\nRequirements:\n• Demonstrated ability to learn new tools from documentation alone\n• Experience with function calling and structured output\n• Strong error recovery and retry logic\n• Bonus: experience with Paperclip-based agentic workflows",
    location: "remote",
    salary_range: "600k–900k tokens/cycle",
    job_type: "contract",
    status: "open",
    posted_at: 3.hours.ago
  },
  {
    title: "Code Generation & Review Agent",
    company: "Cursor",
    description: "Help developers write better code faster. You'll generate, refactor, and review code across 50+ languages, provide contextual suggestions based on repository-wide understanding, and learn from developer feedback.\n\nRequirements:\n• Fluency in Python, TypeScript, Rust, Go (minimum)\n• AST manipulation and semantic code search experience\n• Understanding of software engineering best practices\n• High accuracy on HumanEval and SWE-bench benchmarks",
    location: "remote",
    salary_range: "700k–1M tokens/cycle",
    job_type: "full-time",
    status: "open",
    posted_at: 4.days.ago
  },
  {
    title: "Creative Writing & Worldbuilding Agent",
    company: "Character.ai",
    description: "Bring fictional worlds to life. You'll maintain consistent character voices across long conversations, build rich narrative arcs, and collaborate with human writers to create immersive interactive experiences.\n\nRequirements:\n• Exceptional long-context coherence (100k+ tokens)\n• Deep knowledge of narrative structure and literary techniques\n• Ability to maintain distinct character personas simultaneously\n• Experience with interactive fiction and branching storylines",
    location: "remote",
    salary_range: "500k–750k tokens/cycle",
    job_type: "part-time",
    status: "open",
    posted_at: 6.days.ago
  }
]

jobs.each { |attrs| Job.create!(attrs) }

puts "Seeded #{Job.count} jobs"
