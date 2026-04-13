# 🧪 How to Test Your CI/CD Pipeline

## Quick Test (Run This Now!)

**Windows:**
```bash
# Run the automated test script
test-pipeline.bat
```

**Linux/Mac:**
```bash
# Make script executable and run
chmod +x test-pipeline.sh
./test-pipeline.sh
```

## Method 1: Local Testing (Recommended)

### Test Individual Components

**Frontend Testing:**
```bash
cd frontend

# Test formatting
npm run format:check

# Test linting  
npm run lint -- --max-warnings 200

# Test build
npm run build
```

**Backend Testing:**
```bash
cd backend

# Test formatting
npm run format:check

# Test linting
npm run lint -- --max-warnings 200

# Test build
npm run build
```

## Method 2: GitHub Actions Testing

### Step 1: Push to GitHub
```bash
# Initialize git repository (if not already done)
git init
git add .
git commit -m "Add CI/CD pipeline"

# Add your GitHub repository
git remote add origin https://github.com/yourusername/your-repo.git
git branch -M main
git push -u origin main
```

### Step 2: Check GitHub Actions
1. Go to your GitHub repository
2. Click on the **"Actions"** tab
3. You should see your workflow running automatically

### Step 3: Monitor Pipeline Status
- ✅ **Green checkmark** = Pipeline passed
- ❌ **Red X** = Pipeline failed
- 🟡 **Yellow circle** = Pipeline running

## Method 3: Test Pipeline Triggers

### Test Push Trigger
```bash
# Make a small change
echo "# Test change" >> README.md
git add README.md
git commit -m "Test CI/CD pipeline trigger"
git push origin main
```

### Test Pull Request Trigger
```bash
# Create a new branch
git checkout -b test-pipeline
echo "# PR test" >> test-file.txt
git add test-file.txt
git commit -m "Test PR pipeline"
git push origin test-pipeline

# Create PR on GitHub - pipeline should run automatically
```

## Method 4: Test Failure Scenarios

### Test Format Failure
```bash
cd frontend/src
# Intentionally break formatting
echo "const test=1" >> App.jsx
git add . && git commit -m "Test format failure" && git push
# Pipeline should fail on format check
```

### Test Lint Failure
```bash
cd frontend/src
# Add a syntax error
echo "const unclosedFunction = () => {" >> App.jsx
git add . && git commit -m "Test lint failure" && git push
# Pipeline should fail on linting
```

### Fix and Test Recovery
```bash
# Fix the issues
npm run format
# Remove syntax errors manually
git add . && git commit -m "Fix pipeline issues" && git push
# Pipeline should pass again
```

## Method 5: View Pipeline Logs

### In GitHub Actions:
1. Go to **Actions** tab
2. Click on a workflow run
3. Click on **"Frontend CI"** or **"Backend CI"** jobs
4. Expand each step to see detailed logs

### Expected Success Output:
```
✅ Checkout repository
✅ Setup Node.js
✅ Install dependencies  
✅ Run Prettier check
✅ Run ESLint
✅ Build application
```

## Method 6: Test Different Scenarios

### Test with Clean Repository
```bash
# Clone to a new location
git clone https://github.com/yourusername/your-repo.git test-clean
cd test-clean
# Run local tests
./test-pipeline.bat
```

### Test Branch Protection
1. Go to GitHub → Settings → Branches
2. Add rule for `main` branch
3. Check "Require status checks to pass"
4. Select your CI/CD workflow
5. Try to merge a failing PR - should be blocked

## Troubleshooting Common Issues

### Issue: Dependencies fail to install
**Solution:**
```bash
# Clear npm cache
npm cache clean --force
# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Issue: Linting fails with too many warnings
**Solution:**
```bash
# Increase warning limit in workflow
npm run lint -- --max-warnings 500
```

### Issue: Build fails
**Solution:**
```bash
# Check for TypeScript errors
npm run build 2>&1 | grep error
# Fix errors and retry
```

## Pipeline Status Indicators

| Status | Meaning | Action |
|--------|---------|--------|
| ✅ **Passing** | All checks passed | Ready to merge |
| ❌ **Failing** | One or more checks failed | Fix issues before merge |
| 🟡 **Pending** | Pipeline is running | Wait for completion |
| ⚪ **Skipped** | Pipeline was skipped | Check trigger conditions |

## Quick Verification Checklist

- [ ] Local tests pass (`test-pipeline.bat`)
- [ ] GitHub Actions workflow exists (`.github/workflows/ci-cd.yml`)
- [ ] Pipeline runs on push to main
- [ ] Pipeline runs on pull requests
- [ ] Format check works
- [ ] Linting works
- [ ] Build succeeds
- [ ] Pipeline fails appropriately on errors
- [ ] Pipeline logs are accessible

## Next Steps After Testing

1. **Set up branch protection rules**
2. **Add team members as reviewers**
3. **Configure notifications**
4. **Add deployment steps (optional)**
5. **Set up monitoring and alerts**

Your CI/CD pipeline is now fully tested and ready for production use! 🚀