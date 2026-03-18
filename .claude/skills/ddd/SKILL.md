---
name: ddd
description: Evaluate and refactor code using Domain-Driven Design (DDD) principles. Use when reviewing code architecture, designing models, refactoring towards bounded contexts, improving domain language, or when asked about DDD patterns like aggregates, value objects, repositories, services, or entities. Triggers on mentions of DDD, domain model, bounded context, aggregate root, value object, ubiquitous language, repository pattern, domain events, anti-corruption layer, or architectural review.
---

# Domain-Driven Design Evaluation & Refactoring

Evaluate and improve code using DDD methodology. Apply these principles pragmatically — DDD is a tool, not a religion. Small apps need less ceremony; complex domains need more.

## Evaluation Checklist

When reviewing code, assess each area and rate as ✅ good, ⚠️ needs work, or ❌ missing:

### 1. Ubiquitous Language
- Do class/method/variable names reflect the business domain?
- Would a domain expert recognize the terminology?
- Are there generic names (`Manager`, `Handler`, `Processor`, `Utils`) that should be domain-specific?
- Flag: ActiveRecord models named after DB tables rather than domain concepts.

### 2. Domain Model Richness
- Do models contain business logic, or are they anemic data bags?
- Are validations expressing domain rules, not just DB constraints?
- Do models enforce invariants (rules that must always be true)?
- Flag: Business logic scattered in controllers or service objects that belongs on the model.

### 3. Value Objects
- Are there primitives (`String`, `Integer`) that represent domain concepts?
- Candidates: money, email, address, date range, coordinates, slugs, identifiers.
- In Rails: use `composed_of`, custom types, or plain Ruby classes with `value_semantics`.

### 4. Aggregates & Boundaries
- Is there a clear aggregate root that controls access to child objects?
- Can child records be modified without going through the root? (They shouldn't.)
- Are database transactions aligned with aggregate boundaries?

### 5. Repositories
- Is data access cleanly separated from domain logic?
- In Rails: use scopes and query objects rather than raw `where` chains in controllers.
- Avoid: N+1 queries, controller-level SQL, ActiveRecord calls in views.

### 6. Domain Services
- Operations that don't belong to a single entity — are they in well-named service objects?
- Naming: `PostJob`, `SearchJobs`, `MatchCandidate` — verb + noun, domain language.
- Avoid: `JobService`, `JobManager` — too generic.

### 7. Application Services (Controllers)
- Controllers should orchestrate, not contain logic. Thin controllers, rich models.
- Flow: receive request → call domain → return response. Nothing more.

### 8. Domain Events
- Are there implicit events that should be explicit? ("When a job is posted, notify subscribers")
- In Rails: use `ActiveSupport::Notifications`, callbacks (sparingly), or Solid Queue jobs.

### 9. Anti-Corruption Layer
- When integrating external systems, is there a translation layer?
- External API responses should be mapped to domain objects, not leaked through the codebase.

## Refactoring Patterns

### Extract Value Object
```ruby
# Before: primitive obsession
class Job < ApplicationRecord
  validates :salary_min, :salary_max, numericality: true
  def salary_display
    "$#{salary_min}-$#{salary_max}"
  end
end

# After: value object
class SalaryRange
  attr_reader :min, :max, :currency
  def initialize(min:, max:, currency: "USD")
    raise ArgumentError, "min must be <= max" if min > max
    @min, @max, @currency = min, max, currency
  end
  def to_s = "#{currency} #{min}-#{max}"
end
```

### Extract Domain Service
```ruby
# Before: fat controller
class JobsController < ApplicationController
  def create
    @job = Job.new(job_params)
    @job.posted_at = Time.current
    @job.status = "open"
    @job.slug = @job.title.parameterize
    # ... 20 more lines of logic
  end
end

# After: domain service
class PostJob
  def call(params:, posted_by:)
    job = Job.new(params)
    job.mark_as_posted(by: posted_by)
    job.save!
    job
  end
end
```

### Enrich Anemic Model
```ruby
# Before: anemic — model is just data
class Job < ApplicationRecord
  scope :open_jobs, -> { where(status: "open") }
end

# Controller does all the work
class JobsController
  def close
    @job.update!(status: "closed", closed_at: Time.current)
  end
end

# After: rich domain model
class Job < ApplicationRecord
  def close!
    raise "Already closed" if closed?
    update!(status: "closed", closed_at: Time.current)
  end

  def closed? = status == "closed"
  def open? = status == "open"
end
```

## Output Format

When evaluating, produce:

```
## DDD Assessment: [Component/Feature Name]

### Summary
One paragraph overall assessment.

### Scores
| Area | Rating | Notes |
|------|--------|-------|
| Ubiquitous Language | ✅/⚠️/❌ | ... |
| Domain Model Richness | ✅/⚠️/❌ | ... |
| Value Objects | ✅/⚠️/❌ | ... |
| Aggregates | ✅/⚠️/❌ | ... |
| Repositories | ✅/⚠️/❌ | ... |
| Domain Services | ✅/⚠️/❌ | ... |
| Application Services | ✅/⚠️/❌ | ... |

### Priority Refactors
1. [Highest impact change]
2. [Next highest]
3. [...]
```

## Rails-Specific Guidance

- **Don't fight Rails.** DDD in Rails means enriching ActiveRecord models, not replacing them. Use `composed_of` for value objects, scopes for repository patterns, concerns for shared domain logic.
- **Service objects** should be plain Ruby classes in `app/services/` or `app/domains/`.
- **Form objects** handle multi-model operations that cross aggregate boundaries.
- **Query objects** in `app/queries/` replace complex scope chains.
- **Avoid over-engineering.** A CRUD app with 3 models doesn't need bounded contexts. Apply DDD proportionally to domain complexity.
