# Flutter AI Agent (OpenRouter + Zapier MCP)

This is a starter project for building an AI Agent in Flutter that has access to your tools via **OpenRouter** and **Zapier MCP (NLA)**.

## Features
- **OpenRouter Integration**: Access 300+ AI models through a single API.
- **Zapier MCP Support**: Connect your AI agent to 6,000+ apps using Zapier Natural Language Actions.
- **Flutter UI**: A clean, cross-platform chat interface.

## Getting Started

### Prerequisites
1. [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your machine.
2. An [OpenRouter API Key](https://openrouter.ai/keys).
3. A [Zapier NLA API Key](https://nla.zapier.com/get-started/).

### Setup
1. **Clone this repository**:
   ```bash
   git clone https://github.com/nevo435365765/flutter-ai-mcp-agent.git
   cd flutter-ai-mcp-agent
   ```
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Create a `.env` file**: 
   Duplicate the `.env.example` file in the root of the project and rename it to `.env`.
   ```bash
   cp .env.example .env
   ```
4. **Add your API Keys**: 
   Open the newly created `.env` file and replace the placeholder values with your actual API keys:
   ```
   OPENROUTER_API_KEY=YOUR_OPENROUTER_API_KEY
   ZAPIER_NLA_API_KEY=YOUR_ZAPIER_NLA_API_KEY
   ```
   **Important**: Do not commit your `.env` file to version control. It's already included in `.gitignore`.

5. **Run the app**:
   ```bash
   flutter run
   ```

## How it works
The agent uses **OpenRouter** to process user intent. If the user asks to perform an action (like sending an email or adding a row to Google Sheets), the agent can call the **Zapier MCP** service to execute that action.

## Project Structure
- `lib/services/openrouter_service.dart`: Handles communication with OpenRouter.
- `lib/services/mcp_service.dart`: Handles communication with Zapier NLA.
- `lib/screens/chat_screen.dart`: The main chat interface.
- `lib/main.dart`: Entry point of the application.

## License
MIT
