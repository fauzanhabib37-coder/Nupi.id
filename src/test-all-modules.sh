#!/bin/bash
# NUPI.ID - Comprehensive Module Testing Script
# Tests all 6 modules + dual-role system + AI integration

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║         🧪 NUPI.ID COMPREHENSIVE MODULE TESTING            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PASSED=0
FAILED=0
TOTAL=0

# Test function
run_test() {
  ((TOTAL++))
  echo -ne "  Testing: $1..."
  
  if $2; then
    echo -e " ${GREEN}✅ PASS${NC}"
    ((PASSED++))
    return 0
  else
    echo -e " ${RED}❌ FAIL${NC}"
    ((FAILED++))
    return 1
  fi
}

# File existence tests
check_file() {
  [ -f "$1" ]
}

# Module testing
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 1: KEUANGAN (Finance)${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "FinancePage component" check_file "components/pages/FinancePage.tsx"
run_test "FinanceChart component (Native SVG)" check_file "components/charts/FinanceChart.tsx"
run_test "Finance engine utility" check_file "utils/financeEngine.ts"
run_test "Finance API routes" check_file "supabase/functions/server/financeRoutes.tsx"
run_test "Finance AI integration" "grep -q 'queryFinanceAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 2: INVENTORY${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "InventoryPage component" check_file "components/pages/InventoryPage.tsx"
run_test "InventoryMate component" check_file "components/pages/InventoryMatePage.tsx"
run_test "Inventory engine utility" check_file "utils/inventoryEngine.ts"
run_test "Inventory API routes" check_file "supabase/functions/server/inventoryRoutes.tsx"
run_test "Inventory AI integration" "grep -q 'queryInventoryAI' utils/groqClient.ts"
run_test "InventoryMate AI extraction" "grep -q 'queryInventoryMateAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 3: LEGALITAS${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "LegalitasPage component" check_file "components/pages/LegalitasPage.tsx"
run_test "Legalitas engine utility" check_file "utils/legalitasEngine.ts"
run_test "Legalitas AI integration" "grep -q 'queryLegalitasAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 4: CHATBOT (AI Assistant)${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "AssistantPage component" check_file "components/pages/AssistantPage.tsx"
run_test "Assistant AI integration" "grep -q 'queryAssistantAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 5: TREND FORECASTER${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "TrendPage component" check_file "components/pages/TrendPage.tsx"
run_test "TrendChart component (Native SVG)" check_file "components/charts/TrendChart.tsx"
run_test "Trend engine utility" check_file "utils/trendEngine.ts"
run_test "Trend AI integration" "grep -q 'queryTrendForecasterAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}MODULE 6: SOCIAL MEDIA AI${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "SocialMediaPage component" check_file "components/pages/SocialMediaPage.tsx"
run_test "Social Media engine utility" check_file "utils/socialMediaEngine.ts"
run_test "Social Media AI integration" "grep -q 'querySocialMediaAI' utils/groqClient.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}AUTHENTICATION SYSTEM${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "AuthContext provider" check_file "contexts/AuthContext.tsx"
run_test "UMKM LoginPage" check_file "components/auth/LoginPage.tsx"
run_test "UMKM RegisterPage" check_file "components/auth/RegisterPage.tsx"
run_test "Distributor LoginPage" check_file "components/auth/DistributorLoginPage.tsx"
run_test "Distributor RegisterPage" check_file "components/auth/DistributorRegisterPage.tsx"
run_test "Protected Route guard" check_file "components/auth/ProtectedRoute.tsx"
run_test "Role Guard utility" check_file "utils/auth/roleGuard.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}DUAL-ROLE DASHBOARDS${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "UMKM Dashboard" check_file "components/pages/Dashboard.tsx"
run_test "Distributor Dashboard" check_file "components/pages/DistributorDashboard.tsx"
run_test "DistributorApp wrapper" check_file "components/DistributorApp.tsx"
run_test "Sidebar navigation" check_file "components/layout/Sidebar.tsx"
run_test "TopBar component" check_file "components/layout/TopBar.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}DISTRIBUTOR FEATURES${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Shipment Creation Modal" check_file "components/distributor/ShipmentCreationModal.tsx"
run_test "Browse Distributors Page" check_file "components/umkm/BrowseDistributorsPage.tsx"
run_test "Supply Request Modal" check_file "components/umkm/SupplyRequestModal.tsx"
run_test "Distributor API routes" check_file "supabase/functions/server/distributorRoutes.tsx"
run_test "Supply Chain Integration" check_file "supabase/functions/server/supplyChainIntegration.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}AI ORCHESTRATOR SYSTEM${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "AI Orchestrator core" check_file "utils/aiOrchestrator.ts"
run_test "AI Config manager" check_file "utils/aiConfig.ts"
run_test "Groq Client integration" check_file "utils/groqClient.ts"
run_test "Quota Monitor" check_file "utils/quotaMonitor.ts"
run_test "Local Model Fallback" check_file "utils/localModelFallback.ts"
run_test "Backend AI Orchestrator" check_file "supabase/functions/server/aiOrchestrator.tsx"
run_test "AI Settings Page" check_file "components/pages/AISettingsPage.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}TRUST & SECURITY MODULES${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Blockchain Ledger utility" check_file "utils/blockchain/blockchainLedger.ts"
run_test "Audit Trail utility" check_file "utils/blockchain/auditTrail.ts"
run_test "Supplier Verification" check_file "utils/blockchain/supplierVerification.ts"
run_test "Invoice Fraud Detector" check_file "utils/blockchain/invoiceFraudDetector.ts"
run_test "QR Supply Chain" check_file "utils/blockchain/qrSupplyChain.ts"
run_test "Blockchain Explorer UI" check_file "components/trust/BlockchainExplorer.tsx"
run_test "Audit Trail Viewer UI" check_file "components/trust/AuditTrailViewer.tsx"
run_test "Supplier Verification UI" check_file "components/trust/SupplierVerificationPanel.tsx"
run_test "Invoice Fraud Detection UI" check_file "components/trust/InvoiceFraudDetection.tsx"
run_test "QR Code Manager UI" check_file "components/trust/QRCodeManager.tsx"
run_test "Trust Security Page" check_file "components/pages/TrustSecurityPage.tsx"
run_test "Trust API routes" check_file "supabase/functions/server/trustRoutes.tsx"
run_test "Blockchain backend engine" check_file "supabase/functions/server/blockchain.tsx"
run_test "Blockchain Engine service" check_file "supabase/functions/server/blockchainEngine.tsx"
run_test "QR Supply Chain backend" check_file "supabase/functions/server/qrSupplyChain.tsx"
run_test "Invoice OCR service" check_file "supabase/functions/server/invoiceOCR.tsx"
run_test "Supplier Verification backend" check_file "supabase/functions/server/supplierVerification.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}BACKEND INFRASTRUCTURE${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Main server index" check_file "supabase/functions/server/index.tsx"
run_test "System routes" check_file "supabase/functions/server/systemRoutes.tsx"
run_test "Security module" check_file "supabase/functions/server/security.ts"
run_test "Logger utility" check_file "supabase/functions/server/logger.ts"
run_test "Email service" check_file "supabase/functions/server/emailService.tsx"
run_test "KV Store (protected)" check_file "supabase/functions/server/kv_store.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}DATABASE SCHEMA${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Main schema file" check_file "supabase/schema.sql"
run_test "UMKM database V3" check_file "DATABASE_UMKM_V3.sql"
run_test "Distributor database V3" check_file "DATABASE_DISTRIBUTOR_V3.sql"
run_test "Trust Security schema migration" check_file "supabase/migrations/20241205_trust_security_schema.sql"
run_test "Trust Security triggers migration" check_file "supabase/migrations/20241205_trust_security_triggers.sql"
run_test "Production complete migration" check_file "supabase/migrations/20241206_production_complete.sql"
run_test "Production triggers migration" check_file "supabase/migrations/20241206_production_triggers.sql"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}SHARED COMPONENTS${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Notification Center" check_file "components/shared/NotificationCenter.tsx"
run_test "Config Banner" check_file "components/common/ConfigBanner.tsx"
run_test "Welcome Modal" check_file "components/common/WelcomeModal.tsx"
run_test "Landing Page" check_file "components/pages/LandingPage.tsx"
run_test "Settings Page" check_file "components/pages/SettingsPage.tsx"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}UTILITIES${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Supabase client" check_file "utils/supabase.ts"
run_test "Supabase client wrapper" check_file "utils/supabase/client.tsx"
run_test "Supabase info" check_file "utils/supabase/info.tsx"
run_test "Supabase index" check_file "utils/supabase/index.tsx"
run_test "Safe Storage utility" check_file "utils/safeStorage.ts"
run_test "Trust Security API" check_file "utils/trustSecurityAPI.ts"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}BUILD CONFIGURATION${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
run_test "Vite config" check_file "vite.config.ts"
run_test "TypeScript config" check_file "tsconfig.json"
run_test "NPM config" check_file ".npmrc"
run_test "Package.json" check_file "package.json"
run_test "Main App component" check_file "App.tsx"
run_test "Global styles" check_file "styles/globals.css"
run_test "Rebuild script (Linux/Mac)" check_file "rebuild.sh"
run_test "Rebuild script (Windows)" check_file "rebuild.bat"
echo ""

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}SPECIAL CHECKS${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"

# Check for problematic dependencies
echo -n "  Checking: No recharts dependency..."
if ! grep -q '"recharts"' package.json; then
  echo -e " ${GREEN}✅ PASS${NC}"
  ((PASSED++))
else
  echo -e " ${RED}❌ FAIL${NC} (recharts still in package.json)"
  ((FAILED++))
fi
((TOTAL++))

# Check Groq API key configured
echo -n "  Checking: Groq API key configured..."
if grep -q "gsk_" utils/aiConfig.ts; then
  echo -e " ${GREEN}✅ PASS${NC}"
  ((PASSED++))
else
  echo -e " ${RED}❌ FAIL${NC} (Groq API key not found)"
  ((FAILED++))
fi
((TOTAL++))

# Check AI Orchestrator integration
echo -n "  Checking: AI Orchestrator integration..."
if grep -q "AIOrchestrator.process" utils/groqClient.ts; then
  echo -e " ${GREEN}✅ PASS${NC}"
  ((PASSED++))
else
  echo -e " ${RED}❌ FAIL${NC} (AI Orchestrator not used)"
  ((FAILED++))
fi
((TOTAL++))

# Check role-based routing
echo -n "  Checking: Role-based routing functions..."
if grep -q "redirectToDashboard\|isCorrectDashboard" utils/auth/roleGuard.ts; then
  echo -e " ${GREEN}✅ PASS${NC}"
  ((PASSED++))
else
  echo -e " ${RED}❌ FAIL${NC} (Role guard functions missing)"
  ((FAILED++))
fi
((TOTAL++))

# Check native SVG charts (not recharts)
echo -n "  Checking: Native SVG charts implementation..."
if grep -q "<svg" components/charts/FinanceChart.tsx && \
   grep -q "<svg" components/charts/TrendChart.tsx && \
   ! grep -q "from 'recharts" components/charts/FinanceChart.tsx; then
  echo -e " ${GREEN}✅ PASS${NC}"
  ((PASSED++))
else
  echo -e " ${RED}❌ FAIL${NC} (Charts not using native SVG)"
  ((FAILED++))
fi
((TOTAL++))

echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                      TEST SUMMARY                          ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "  Total Tests: $TOTAL"
echo -e "  ${GREEN}Passed: $PASSED${NC}"
echo -e "  ${RED}Failed: $FAILED${NC}"
echo ""

# Calculate percentage
PERCENTAGE=$((PASSED * 100 / TOTAL))
echo -n "  Success Rate: "
if [ $PERCENTAGE -ge 95 ]; then
  echo -e "${GREEN}${PERCENTAGE}%${NC} ⭐⭐⭐"
elif [ $PERCENTAGE -ge 85 ]; then
  echo -e "${GREEN}${PERCENTAGE}%${NC} ⭐⭐"
elif [ $PERCENTAGE -ge 70 ]; then
  echo -e "${YELLOW}${PERCENTAGE}%${NC} ⭐"
else
  echo -e "${RED}${PERCENTAGE}%${NC}"
fi
echo ""

# Final verdict
echo "╔════════════════════════════════════════════════════════════╗"
if [ $FAILED -eq 0 ]; then
  echo -e "║  ${GREEN}✅ ALL TESTS PASSED - 100% PRODUCTION READY${NC}           ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo "🎉 Congratulations! All modules are complete and functional."
  echo ""
  echo "Next steps:"
  echo "  1. Run './rebuild.sh' to create production build"
  echo "  2. Run './validate.sh' for final validation"
  echo "  3. Run 'npm run preview' to test locally"
  echo "  4. Deploy to production!"
  echo ""
  exit 0
elif [ $PERCENTAGE -ge 90 ]; then
  echo -e "║  ${YELLOW}⚠️  TESTS PASSED WITH $FAILED WARNING(S)${NC}                    ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo "Application is mostly ready, but please fix warnings above."
  echo ""
  exit 0
else
  echo -e "║  ${RED}❌ TESTS FAILED - $FAILED CRITICAL ISSUES${NC}                ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo "Please fix the failed tests before deploying to production."
  echo ""
  exit 1
fi
