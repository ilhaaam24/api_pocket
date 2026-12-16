import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/auth_config.dart';

class AuthEditorTab extends StatefulWidget {
  const AuthEditorTab({
    super.key,
    required this.auth,
    required this.onAuthTypeChanged,
    required this.onBearerTokenChanged,
    required this.onBasicUsernameChanged,
    required this.onBasicPasswordChanged,
  });

  final AuthConfig auth;
  final ValueChanged<AuthType> onAuthTypeChanged;
  final ValueChanged<String> onBearerTokenChanged;
  final ValueChanged<String> onBasicUsernameChanged;
  final ValueChanged<String> onBasicPasswordChanged;

  @override
  State<AuthEditorTab> createState() => _AuthEditorTabState();
}

class _AuthEditorTabState extends State<AuthEditorTab> {
  late final TextEditingController _bearerController;
  late final TextEditingController _usernameController;
  late final TextEditingController _passwordController;
  bool _obscureBearer = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _bearerController = TextEditingController(text: widget.auth.bearerToken);
    _usernameController = TextEditingController(text: widget.auth.username);
    _passwordController = TextEditingController(text: widget.auth.password);
  }

  @override
  void didUpdateWidget(covariant AuthEditorTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_bearerController.text != widget.auth.bearerToken) {
      _bearerController.text = widget.auth.bearerToken;
    }
    if (_usernameController.text != widget.auth.username) {
      _usernameController.text = widget.auth.username;
    }
    if (_passwordController.text != widget.auth.password) {
      _passwordController.text = widget.auth.password;
    }
  }

  @override
  void dispose() {
    _bearerController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(
          'AUTH TYPE',
          style: AppTypography.monoSmall.copyWith(
            color: AppColors.textMuted,
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: AuthType.values.map((type) {
            final selected = widget.auth.type == type;
            return ChoiceChip(
              selected: selected,
              selectedColor: AppColors.primaryContainer,
              backgroundColor: AppColors.surface,
              side: BorderSide(
                color: selected ? AppColors.primary : AppColors.border,
              ),
              label: Text(
                type.label,
                style: TextStyle(
                  color: selected ? AppColors.primary : AppColors.textPrimary,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              onSelected: (_) => widget.onAuthTypeChanged(type),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        if (widget.auth.type == AuthType.none)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                'This request does not attach an Authorization header.',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
        if (widget.auth.type == AuthType.bearer) ...[
          Text('Bearer Token', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          TextField(
            key: const Key('bearer_token_input'),
            controller: _bearerController,
            obscureText: _obscureBearer,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTypography.monoMedium,
            onChanged: widget.onBearerTokenChanged,
            decoration: InputDecoration(
              hintText: 'Paste token or {{api_token}}',
              suffixIcon: IconButton(
                key: const Key('toggle_bearer_visibility'),
                tooltip: _obscureBearer ? 'Show token' : 'Hide token',
                onPressed: () {
                  setState(() => _obscureBearer = !_obscureBearer);
                },
                icon: Icon(
                  _obscureBearer
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
        ],
        if (widget.auth.type == AuthType.basic) ...[
          Text('Username', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          TextField(
            key: const Key('basic_username_input'),
            controller: _usernameController,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTypography.monoMedium,
            onChanged: widget.onBasicUsernameChanged,
            decoration: const InputDecoration(
              hintText: 'Username',
            ),
          ),
          const SizedBox(height: 14),
          Text('Password', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          TextField(
            key: const Key('basic_password_input'),
            controller: _passwordController,
            obscureText: _obscurePassword,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTypography.monoMedium,
            onChanged: widget.onBasicPasswordChanged,
            decoration: InputDecoration(
              hintText: 'Password',
              suffixIcon: IconButton(
                key: const Key('toggle_password_visibility'),
                tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
        ],
        if (widget.auth.type != AuthType.none) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  size: 18,
                  color: AppColors.success,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Credentials stay on this device in secure storage and are masked in request history.',
                    style: textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
