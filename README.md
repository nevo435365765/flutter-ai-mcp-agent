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
1. Clone this repository.
2. Run `flutter pub get` to install dependencies.
3. Update the API keys in `lib/screens/chat_screen.dart` (or use `flutter_dotenv`).
4. Run the app: `flutter run`.

## How it works
The agent uses **OpenRouter** to process user intent. If the user asks to perform an action (like sending an email or adding a row to Google Sheets), the agent can call the **Zapier MCP** service to execute that action.

## Project Structure
- `lib/services/openrouter_service.dart`: Handles communication with OpenRouter.
- `lib/services/mcp_service.dart`: Handles communication with Zapier NLA.
- `lib/screens/chat_screen.dart`: The main chat interface.
- `lib/main.dart`: Entry point of the application.

## License
MIT
