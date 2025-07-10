# Hello World - Rails Score Tracker

A simple Rails application for tracking player scores with real-time updates and score history. Built with Rails 8, Stimulus.js, and Tailwind CSS.

## Features

- **Player Management**: Add and delete players with unique names
- **Score Tracking**: Update player scores with increment/decrement controls
- **Quick Score Actions**: Fast score updates with preset buttons (-10, -5, +5, +10)
- **Score History**: View detailed history of all score changes for each player
- **Leader Display**: Shows current leading player on the main page
- **Real-time Updates**: Instant UI updates using Stimulus.js
- **Responsive Design**: Clean, modern UI built with Tailwind CSS

## Technology Stack

- **Backend**: Ruby on Rails 8.0.2
- **Database**: SQLite3
- **Frontend**: ERB templates with Tailwind CSS (CDN)
- **JavaScript**: Stimulus.js for interactive components
- **Styling**: Tailwind CSS utility classes
- **Testing**: Built-in Rails testing framework

## Models

### Player

- `name`: String (required, unique)
- `score`: Integer (default: 0, must be >= 0)
- Has many score histories

### ScoreHistory

- `player_id`: Foreign key to Player
- `score_change`: Integer (can be positive or negative)
- `previous_score`: Integer
- `new_score`: Integer
- `description`: String (auto-generated description of the change)
- `created_at`: Timestamp

## Getting Started

### Prerequisites

- Ruby 3.2 or higher
- Rails 8.0 or higher
- SQLite3

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd hello_world
```

2. Install dependencies:

```bash
bundle install
```

3. Set up the database:

```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the development server:

```bash
rails server
```

5. Open your browser and navigate to `http://localhost:3000`

## Usage

### Adding Players

1. Click the "+" button in the top right
2. Enter a unique player name
3. Optionally set an initial score (defaults to 0)
4. Click "Add Player"

### Updating Scores

1. Click on any player's name/score
2. Use the increment/decrement buttons or quick action buttons
3. Click "Apply" to save changes
4. All score changes are automatically tracked in history

### Viewing Score History

1. Open the score update modal for any player
2. Click "Show History"
3. View all score changes with timestamps and descriptions

### Deleting Players

- Click the "Delete" button next to any player
- This will remove the player and all their score history

## Development

### Running Tests

```bash
rails test
```

### Code Style

The project uses Rubocop with Rails Omakase configuration:

```bash
bundle exec rubocop
```

### Security Scanning

```bash
bundle exec brakeman
```

## Project Structure

```
app/
├── controllers/
│   └── welcome_controller.rb    # Main controller handling all player operations
├── models/
│   ├── player.rb               # Player model with validations
│   └── score_history.rb        # Score change tracking
├── views/
│   └── welcome/
│       └── index.html.erb      # Main UI with modals and JavaScript
└── javascript/
    └── controllers/
        ├── add_player_controller.js  # Stimulus controller for player form
        └── hello_controller.js       # Stimulus test controller
```

## API Endpoints

- `GET /` - Main application page
- `POST /players` - Create a new player
- `DELETE /players/:id` - Delete a player
- `PATCH /players/:id/update_score` - Update player score
- `GET /players/:id/score_history` - Get player's score history (JSON)

## Stimulus Controllers

### AddPlayerController

- Handles auto-capitalization of player names
- Provides real-time input validation feedback

### HelloController

- Test controller to verify Stimulus is working correctly

## Deployment

The application includes Docker support and Kamal deployment configuration:

```bash
# Using Docker
docker build -t hello-world-rails .
docker run -p 3000:3000 hello-world-rails

# Using Kamal (for production)
kamal setup
kamal deploy
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Future Enhancements

- [ ] User authentication and multi-user support
- [ ] Export score data to CSV/JSON
- [ ] Real-time multiplayer updates with Action Cable
- [ ] Score analytics and charts
- [ ] Mobile app using Rails API mode
- [ ] Integration with external scoring systems
