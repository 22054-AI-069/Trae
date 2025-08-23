import 'package:flutter/material.dart';
import 'package:student_essentials/features/ai_assistant/domain/models/chat_message.dart';
import 'package:student_essentials/features/ai_assistant/presentation/widgets/message_bubble.dart';
import 'package:student_essentials/features/ai_assistant/presentation/widgets/suggestion_chip.dart';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  final List<String> _suggestions = [
    'Help me with my math homework',
    'Explain quantum computing',
    'Summarize this article',
    'Write a study plan for finals',
    'Generate practice questions',
  ];

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    setState(() {
      _messages.add(
        ChatMessage(
          id: '0',
          text: 'Hello! I\'m your AI study assistant. How can I help you today?',
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMessage);
      _messageController.clear();
      _isTyping = true;
    });

    _scrollToBottom();

    // Simulate AI response after a delay
    Future.delayed(const Duration(seconds: 1), () {
      _generateAIResponse(text);
    });
  }

  void _generateAIResponse(String userMessage) {
    // TODO: Replace with actual AI integration
    String response;
    
    if (userMessage.toLowerCase().contains('math')) {
      response = 'I can help with math problems! Please share the specific question or topic you\'re working on.';
    } else if (userMessage.toLowerCase().contains('quantum')) {
      response = 'Quantum computing uses quantum mechanics principles like superposition and entanglement to process information in ways classical computers cannot. Would you like me to explain a specific aspect of quantum computing?';
    } else if (userMessage.toLowerCase().contains('summarize')) {
      response = 'I\'d be happy to summarize an article for you. Please share the text or a link to the article you\'d like me to summarize.';
    } else if (userMessage.toLowerCase().contains('study plan')) {
      response = 'Creating a study plan is a great idea! To make an effective plan for your finals, I\'ll need to know: \n1. What subjects are you studying for?\n2. When are your exams?\n3. How much time can you dedicate to studying each day?';
    } else if (userMessage.toLowerCase().contains('practice')) {
      response = 'I can generate practice questions for you. What subject and topic would you like to focus on?';
    } else {
      response = 'I understand you\'re asking about "$userMessage". Could you provide more details about what you\'d like to know or how I can help you with this topic?';
    }

    final aiMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: response,
      isUser: false,
      timestamp: DateTime.now(),
    );

    setState(() {
      _isTyping = false;
      _messages.add(aiMessage);
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _useSuggestion(String suggestion) {
    _messageController.text = suggestion;
    _sendMessage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Study Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showInfo,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? _buildEmptyState()
                : _buildChatList(),
          ),
          if (_messages.isNotEmpty && _messages.length <= 2)
            _buildSuggestions(),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.smart_toy_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 16),
          Text(
            'Your AI Study Assistant',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Ask me anything about your studies!',
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 24),
          _buildSuggestions(),
        ],
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: _messages.length + (_isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _messages.length) {
          // Show typing indicator
          return MessageBubble(
            message: ChatMessage(
              id: 'typing',
              text: 'Typing...',
              isUser: false,
              timestamp: DateTime.now(),
            ),
            isTyping: true,
          );
        }
        return MessageBubble(message: _messages[index]);
      },
    );
  }

  Widget _buildSuggestions() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _suggestions.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: SuggestionChip(
              text: _suggestions[index],
              onTap: () => _useSuggestion(_suggestions[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Ask me anything...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: _sendMessage,
            elevation: 0,
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: Icon(
              Icons.send,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  void _showInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About AI Assistant'),
        content: const Text(
          'This AI assistant can help you with your studies by answering questions, explaining concepts, creating study plans, and more. The responses are currently simulated for demonstration purposes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}