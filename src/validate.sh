#!/bin/bash
# NUPI.ID Production Validation Script
# Run this before deployment to ensure everything is ready

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║         🔍 NUPI.ID PRODUCTION VALIDATION                   ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

ERRORS=0
WARNINGS=0

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
  if [ $1 -eq 0 ]; then
    echo -e "${GREEN}✅ $2${NC}"
  else
    echo -e "${RED}❌ $2${NC}"
    ((ERRORS++))
  fi
}

print_warning() {
  echo -e "${YELLOW}⚠️  $1${NC}"
  ((WARNINGS++))
}

# 1. Check build directory
echo "1️⃣  Checking build files..."
if [ -d "dist" ]; then
  SIZE=$(du -sh dist 2>/dev/null | cut -f1)
  print_status 0 "Build directory exists (Size: $SIZE)"
else
  print_status 1 "Build directory not found - run ./rebuild.sh first"
fi
echo ""

# 2. Check node_modules
echo "2️⃣  Checking dependencies..."
if [ -d "node_modules" ]; then
  print_status 0 "Dependencies installed"
else
  print_status 1 "Dependencies not installed - run npm install"
fi
echo ""

# 3. Check package.json
echo "3️⃣  Checking package.json..."
if [ -f "package.json" ]; then
  VERSION=$(grep '"version"' package.json | sed 's/.*: "\(.*\)".*/\1/')
  print_status 0 "package.json found (Version: $VERSION)"
else
  print_status 1 "package.json not found"
fi
echo ""

# 4. Type check
echo "4️⃣  Running TypeScript type check..."
npm run type-check > /dev/null 2>&1
if [ $? -eq 0 ]; then
  print_status 0 "Type check passed"
else
  print_status 1 "Type errors found - run 'npm run type-check' to see details"
fi
echo ""

# 5. Check critical files
echo "5️⃣  Checking critical files..."
CRITICAL_FILES=(
  "App.tsx"
  "package.json"
  "vite.config.ts"
  "tsconfig.json"
  ".npmrc"
  "utils/aiOrchestrator.ts"
  "utils/groqClient.ts"
  "utils/aiConfig.ts"
  "utils/auth/roleGuard.ts"
  "contexts/AuthContext.tsx"
  "components/pages/Dashboard.tsx"
  "components/pages/DistributorDashboard.tsx"
  "components/DistributorApp.tsx"
  "components/charts/FinanceChart.tsx"
  "components/charts/TrendChart.tsx"
  "supabase/functions/server/index.tsx"
  "supabase/functions/server/aiOrchestrator.tsx"
  "supabase/functions/server/financeRoutes.tsx"
  "supabase/functions/server/inventoryRoutes.tsx"
  "supabase/functions/server/distributorRoutes.tsx"
  "supabase/functions/server/trustRoutes.tsx"
)

for file in "${CRITICAL_FILES[@]}"; do
  if [ -f "$file" ]; then
    echo -e "${GREEN}  ✓${NC} $file"
  else
    echo -e "${RED}  ✗${NC} Missing: $file"
    ((ERRORS++))
  fi
done
echo ""

# 6. Check for problematic dependencies
echo "6️⃣  Checking dependencies..."
if grep -q '"recharts"' package.json; then
  print_warning "recharts still in package.json - should be removed"
else
  print_status 0 "No recharts dependency (correct)"
fi

if grep -q '"class-variance-authority"' package.json; then
  print_warning "class-variance-authority in package.json - unused dependency"
else
  print_status 0 "No unused dependencies detected"
fi
echo ""

# 7. Check AI configuration files
echo "7️⃣  Checking AI system..."
AI_FILES=(
  "utils/aiConfig.ts"
  "utils/aiOrchestrator.ts"
  "utils/groqClient.ts"
  "utils/quotaMonitor.ts"
  "utils/localModelFallback.ts"
)

AI_OK=true
for file in "${AI_FILES[@]}"; do
  if [ ! -f "$file" ]; then
    print_status 1 "Missing AI file: $file"
    AI_OK=false
  fi
done

if $AI_OK; then
  print_status 0 "All AI system files present"
fi
echo ""

# 8. Check Trust & Security files
echo "8️⃣  Checking Trust & Security modules..."
TRUST_FILES=(
  "utils/blockchain/blockchainLedger.ts"
  "utils/blockchain/auditTrail.ts"
  "utils/blockchain/supplierVerification.ts"
  "utils/blockchain/invoiceFraudDetector.ts"
  "utils/blockchain/qrSupplyChain.ts"
  "components/trust/BlockchainExplorer.tsx"
  "components/trust/AuditTrailViewer.tsx"
  "components/trust/SupplierVerificationPanel.tsx"
  "components/trust/InvoiceFraudDetection.tsx"
  "components/trust/QRCodeManager.tsx"
)

TRUST_OK=true
for file in "${TRUST_FILES[@]}"; do
  if [ ! -f "$file" ]; then
    print_status 1 "Missing Trust file: $file"
    TRUST_OK=false
  fi
done

if $TRUST_OK; then
  print_status 0 "All Trust & Security files present"
fi
echo ""

# 9. Check database migration files
echo "9️⃣  Checking database migrations..."
if [ -d "supabase/migrations" ]; then
  MIGRATION_COUNT=$(ls -1 supabase/migrations/*.sql 2>/dev/null | wc -l)
  if [ $MIGRATION_COUNT -gt 0 ]; then
    print_status 0 "Found $MIGRATION_COUNT migration files"
  else
    print_warning "No migration files found in supabase/migrations"
  fi
else
  print_warning "supabase/migrations directory not found"
fi
echo ""

# 10. Check build scripts
echo "🔟 Checking build scripts..."
if [ -f "rebuild.sh" ]; then
  if [ -x "rebuild.sh" ]; then
    print_status 0 "rebuild.sh exists and is executable"
  else
    print_warning "rebuild.sh exists but is not executable - run 'chmod +x rebuild.sh'"
  fi
else
  print_warning "rebuild.sh not found"
fi

if [ -f "rebuild.bat" ]; then
  print_status 0 "rebuild.bat exists (Windows)"
else
  print_warning "rebuild.bat not found"
fi
echo ""

# 11. Check for common issues
echo "1️⃣1️⃣ Checking for common issues..."

# Check for console.log in production code
LOG_COUNT=$(grep -r "console.log" components/ utils/ --include="*.tsx" --include="*.ts" 2>/dev/null | wc -l)
if [ $LOG_COUNT -gt 50 ]; then
  print_warning "Found $LOG_COUNT console.log statements - consider removing for production"
else
  print_status 0 "Console.log usage is acceptable ($LOG_COUNT instances)"
fi

# Check for TODO comments
TODO_COUNT=$(grep -r "TODO\|FIXME" components/ utils/ --include="*.tsx" --include="*.ts" 2>/dev/null | wc -l)
if [ $TODO_COUNT -gt 0 ]; then
  print_warning "Found $TODO_COUNT TODO/FIXME comments"
else
  print_status 0 "No TODO/FIXME comments found"
fi
echo ""

# 12. Summary
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                    VALIDATION SUMMARY                      ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
  echo -e "${GREEN}✅ ALL CHECKS PASSED - READY FOR DEPLOYMENT${NC}"
  echo ""
  echo "Next steps:"
  echo "  1. Run './rebuild.sh' to create production build"
  echo "  2. Test with 'npm run preview'"
  echo "  3. Deploy to production"
  echo ""
  exit 0
elif [ $ERRORS -eq 0 ]; then
  echo -e "${YELLOW}⚠️  VALIDATION PASSED WITH $WARNINGS WARNING(S)${NC}"
  echo ""
  echo "Application can be deployed, but please review warnings above."
  echo ""
  exit 0
else
  echo -e "${RED}❌ VALIDATION FAILED${NC}"
  echo ""
  echo "Errors: $ERRORS"
  echo "Warnings: $WARNINGS"
  echo ""
  echo "Please fix the errors above before deploying."
  echo ""
  exit 1
fi
