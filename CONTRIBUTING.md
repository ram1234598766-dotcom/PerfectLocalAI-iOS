# Contributing to Perfect Local AI - iOS

:+1::tada: First off, thanks for taking the time to contribute! :tada::+1:

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues as you might find out that you don't need to create one. When you are creating a bug report, please include as many details as possible:

* Use a clear and descriptive title
* Describe the exact steps to reproduce the problem
* Provide specific examples to demonstrate the steps
* Describe the behavior you observed and what behavior you expected
* Include screenshots if possible
* Include device information (iPhone/iPad model, iOS version, RAM)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please include:

* Use a clear and descriptive title
* Provide a detailed description of the suggested enhancement
* Explain why this enhancement would be useful
* List some examples of how this enhancement would be used

### Pull Requests

* Fill in the required template
* Follow the Swift style guide
* Include tests if applicable
* Update documentation as needed
* Reference any related issues

## Development Setup

1. Fork the repository
2. Clone your fork: `git clone https://github.com/ram1234598766-dotcom/PerfectLocalAI-iOS.git`
3. Create a branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Test thoroughly on multiple devices (iPhone & iPad)
6. Commit and push: `git commit -m "Add your feature"` and `git push origin feature/your-feature-name`
7. Open a Pull Request

## Code Style

* Follow [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
* Use meaningful variable and function names
* Add DocC comments for public APIs
* Keep functions small and focused
* Use meaningful error messages
* Prefer `let` over `var` when possible
* Use trailing closures for better readability

## Testing

* Test on multiple iOS versions (iOS 16+)
* Test on both iPhone and iPad
* Test on devices with different RAM configurations (3GB, 4GB, 6GB, 8GB+)
* Test offline functionality
* Test model download and selection
* Test error handling
* Test background downloads
* Test memory usage (ensure no leaks)

## Specific iOS Guidelines

### llama.cpp Integration
* Document which version of llama.cpp you tested with
* Ensure SPM package integration works smoothly
* Test with both SPM and XCFramework approaches

### SwiftUI Best Practices
* Use `@StateObject` and `@ObservedObject` correctly
* Avoid unnecessary state updates
* Use `LazyVStack` for long lists
* Support both Light and Dark mode
* Test on different screen sizes (iPhone SE to iPad Pro)

### Performance
* Monitor memory usage (iOS has stricter limits than Android)
* Use Instruments to detect leaks
* Optimize for Apple Neural Engine when possible
* Test on older devices (iPhone SE, iPhone 12) for performance baseline

## Questions?

Feel free to open an issue for any questions!

## Thank You

Your contributions make Perfect Local AI better for everyone in the iOS community! :heart: