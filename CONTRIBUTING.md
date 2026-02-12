# Contributing to Sign Language Recognition

Thank you for your interest in contributing! Here's how you can help.

## Getting Started

1. **Fork the repository**
   - Click "Fork" on GitHub

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Sign-Language-Recognition-Using-Mediapipe-and-React-main.git
   cd Sign-Language-Recognition-Using-Mediapipe-and-React-main
   ```

3. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Making Changes

### For React App
```bash
npm install
npm start
# Make your changes
npm test
```

### For Flutter App
```bash
cd flutter_sign_language_app
flutter pub get
flutter run
# Make your changes
flutter test
```

## Commit Guidelines

Use clear, descriptive commit messages:

```
feat: Add Tamil gesture training guide
fix: Resolve camera permission issue
docs: Update Flutter setup instructions
style: Format code according to standards
test: Add unit tests for gesture detection
chore: Update dependencies
```

## Pull Request Process

1. **Ensure your branch is up to date**
   ```bash
   git fetch origin
   git rebase origin/main
   ```

2. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

3. **Submit Pull Request**
   - Clear title and description
   - Reference any related issues (#123)
   - Explain changes and benefits

4. **Respond to reviews**
   - Address feedback promptly
   - Request re-review when ready

## Code Standards

### React/JavaScript
- Use ES6+ syntax
- Components as functional components with hooks
- Meaningful variable names
- Comments for complex logic

### Dart/Flutter
- Follow Dart style guide
- Use meaningful names
- Add documentation comments
- Test coverage required

### General
- No unnecessary comments
- DRY principle
- SOLID principles
- Performance considered

## Testing

**Before submitting PR:**

### React
```bash
npm test
npm run build
```

### Flutter
```bash
flutter test
flutter analyze
flutter build apk --debug
```

## Documentation

- Update `README.md` if adding features
- Add inline code comments for complex logic
- Update relevant guide files
- Include examples for new features

## Issue Types

- **Bug Report**: Something isn't working
- **Feature Request**: Request for new capability
- **Enhancement**: Improve existing feature
- **Documentation**: Missing or unclear docs

## Areas for Contribution

### Code
- [ ] Bug fixes
- [ ] Performance improvements
- [ ] New features
- [ ] Code refactoring

### Documentation
- [ ] README improvements
- [ ] Guide updates
- [ ] Code examples
- [ ] Troubleshooting tips

### Models & Data
- [ ] Train new gesture models
- [ ] Add language translations
- [ ] Collect training data
- [ ] Improve accuracy

### Testing
- [ ] Unit tests
- [ ] Integration tests
- [ ] UI tests
- [ ] Performance testing

## Communication

- **Questions**: Open a discussion or issue
- **Bug reports**: Create an issue with details
- **Feature ideas**: Start a discussion first
- **Help needed**: Comment on relevant issues

## Community Guidelines

- Be respectful and inclusive
- Provide constructive feedback
- Help answer questions
- Share knowledge and experience

## License

Contributions are licensed under MIT License.

## Recognition

Contributors will be acknowledged in:
- CONTRIBUTORS.md file
- Release notes
- GitHub contributors page

---

**Thank you for contributing! 🎉**
