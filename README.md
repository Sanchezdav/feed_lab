# FeedLab 🏥

> A Twitter-like Rails application intentionally designed with common production problems to serve as a teaching laboratory for real-world refactoring, performance optimization, and architecture improvements.

## ⚠️ WARNING

This application is **intentionally broken** in multiple ways. It contains:

- ❌ N+1 queries everywhere
- ❌ Fat models with business logic
- ❌ Missing database constraints
- ❌ No authorization checks
- ❌ Missing indexes
- ❌ No caching
- ❌ Race conditions
- ❌ Poor validation strategy
- ❌ No pagination
- ❌ Memory-inefficient queries

**DO NOT use this as a template for your production app!**

## 🛠 Tech Stack

- Ruby on Rails 8.1+
- PostgreSQL
- Tailwind CSS
- Devise (authentication)
- Minitest (testing framework)

## 📦 Setup
```bash
# Clone the repo
git clone https://github.com/sanchezdav/feed_lab.git
cd feed_lab

# Install dependencies
bundle install

# Setup database
rails db:create
rails db:migrate
rails db:seed

# Run the server
bin/dev
```

## 🔑 Login

After seeding, you can login with:

- Email: `user1@test.com` (or user1, user2, etc.)
- Password: `password`

## 🏗 Domain Model
```
User
├── has_many :posts
├── has_many :comments
├── has_many :likes
├── has_many :follows (as follower)
└── has_many :following (through follows)

Post
├── belongs_to :user
├── has_many :comments
└── has_many :likes

Follow
├── belongs_to :follower (User)
└── belongs_to :followed (User)

Like
├── belongs_to :user
└── belongs_to :post

Comment
├── belongs_to :user
└── belongs_to :post
```

## 🤝 Contributing

This is a teaching project. Issues and PRs are welcome, but remember:
- **Broken by design** - some "bugs" are intentional

## 📄 License

MIT - Use this mess to learn!

---

**Built with ❤️ and intentional bugs**
