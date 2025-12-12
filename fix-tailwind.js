import { existsSync, mkdirSync, writeFileSync } from 'fs';
import { join, dirname } from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

// Create .vscode directory if it doesn't exist
const vscodeDir = join(__dirname, '.vscode');
if (!existsSync(vscodeDir)) {
  mkdirSync(vscodeDir, { recursive: true });
}

// Create or update settings.json
const settings = {
  "css.lint.unknownAtRules": "ignore",
  "tailwindCSS.emmetCompletions": true,
  "editor.quickSuggestions": {
    "strings": true
  },
  "files.associations": {
    "*.css": "tailwindcss"
  },
  "tailwindCSS.includeLanguages": {
    "plaintext": "html"
  }
};

writeFileSync(
  join(vscodeDir, 'settings.json'),
  JSON.stringify(settings, null, 2)
);

console.log('✅ VS Code settings for Tailwind CSS have been configured.');
console.log('Please reload your VS Code window for changes to take effect.');
