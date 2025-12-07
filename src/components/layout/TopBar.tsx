import React, { useState, useEffect } from 'react';
import { Search, Bell, User, Sparkles, LogOut, Building } from 'lucide-react@0.487.0';
import { NotificationCenter } from '../shared/NotificationCenter';

interface TopBarProps {
  user?: { name: string; email: string; businessName: string; businessType: string } | null;
  onLogout?: () => void;
  currentTitle?: string;
  currentDescription?: string;
}

export function TopBar({ user, onLogout, currentTitle, currentDescription }: TopBarProps) {
  const [aiInputOpen, setAiInputOpen] = useState(false);
  const [aiInput, setAiInput] = useState('');
  const [userMenuOpen, setUserMenuOpen] = useState(false);
  const inputRef = React.useRef<HTMLInputElement>(null);

  useEffect(() => {
    if (aiInputOpen && inputRef.current) {
      inputRef.current.focus();
    }
  }, [aiInputOpen]);

  const handleAISearch = (e: React.FormEvent) => {
    e.preventDefault();
    if (aiInput.trim()) {
      // Navigate to AI assistant would happen here
      setAiInputOpen(false);
      setAiInput('');
    }
  };

  // Close user menu when clicking outside
  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (userMenuOpen && !(e.target as Element).closest('[data-user-menu]')) {
        setUserMenuOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, [userMenuOpen]);

  return (
    <header className="h-16 bg-white border-b border-gray-200 flex items-center justify-between px-6">
      {/* Left Section - Page Title */}
      <div className="flex-1">
        {currentTitle && (
          <div>
            <h2 className="text-lg text-gray-900" style={{ fontWeight: 600 }}>{currentTitle}</h2>
            {currentDescription && (
              <p className="text-sm text-gray-500">{currentDescription}</p>
            )}
          </div>
        )}
      </div>

      {/* Right Section */}
      <div className="flex items-center gap-4">
        {/* AI Search Button */}
        <button
          onClick={() => setAiInputOpen(!aiInputOpen)}
          className="flex items-center gap-2 px-3 py-2 bg-gradient-to-r from-blue-600 to-purple-600 hover:from-blue-700 hover:to-purple-700 text-white rounded-lg transition-all"
        >
          <Sparkles className="w-4 h-4" />
          <span className="text-sm hidden sm:inline" style={{ fontWeight: 500 }}>AI Assistant</span>
        </button>

        {/* Notifications */}
        <NotificationCenter />

        {/* User Profile */}
        <div className="relative pl-4 border-l border-gray-200" data-user-menu>
          <button
            onClick={() => setUserMenuOpen(!userMenuOpen)}
            className="flex items-center gap-3 hover:bg-gray-50 rounded-xl p-2 transition-colors"
          >
            <div className="text-right hidden sm:block">
              <p className="text-gray-900 text-sm" style={{ fontWeight: 500 }}>{user?.name || 'Pemilik UMKM'}</p>
              <p className="text-xs text-gray-500">{user?.businessName || 'UMKM Saya'}</p>
            </div>
            <div className="w-10 h-10 bg-gradient-to-br from-blue-600 to-blue-700 rounded-xl flex items-center justify-center">
              <User className="w-5 h-5 text-white" />
            </div>
          </button>

          {/* User Dropdown Menu */}
          {userMenuOpen && (
            <div className="absolute right-0 top-full mt-2 w-64 bg-white rounded-xl shadow-lg border border-gray-200 py-2 z-50">
              <div className="px-4 py-3 border-b border-gray-100">
                <p className="text-gray-900" style={{ fontWeight: 500 }}>{user?.name}</p>
                <p className="text-gray-500 text-sm">{user?.email}</p>
                <div className="flex items-center gap-2 mt-2 text-gray-600 text-xs">
                  <Building className="w-3.5 h-3.5" />
                  <span>{user?.businessType}</span>
                </div>
              </div>
              <button
                onClick={() => {
                  setUserMenuOpen(false);
                  onLogout?.();
                }}
                className="w-full flex items-center gap-3 px-4 py-2.5 hover:bg-red-50 transition-colors text-red-600 mt-1"
              >
                <LogOut className="w-4 h-4" />
                <span className="text-sm" style={{ fontWeight: 500 }}>Logout</span>
              </button>
            </div>
          )}
        </div>
      </div>

      {/* AI Search Modal */}
      {aiInputOpen && (
        <div className="fixed inset-0 bg-black/20 z-50 flex items-start justify-center pt-20">
          <div className="bg-white rounded-2xl shadow-2xl w-full max-w-2xl mx-4 p-6">
            <form onSubmit={handleAISearch}>
              <div className="relative">
                <Sparkles className="absolute left-4 top-1/2 transform -translate-y-1/2 w-5 h-5 text-blue-600" />
                <input
                  ref={inputRef}
                  type="text"
                  value={aiInput}
                  onChange={(e) => setAiInput(e.target.value)}
                  placeholder="Tanya AI tentang keuangan, inventory, atau legalitas..."
                  className="w-full pl-12 pr-4 py-3 border border-blue-200 bg-blue-50 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 placeholder-gray-500"
                />
              </div>
              <div className="flex justify-end gap-2 mt-4">
                <button
                  type="button"
                  onClick={() => {
                    setAiInputOpen(false);
                    setAiInput('');
                  }}
                  className="px-4 py-2 text-gray-600 hover:text-gray-900 transition-colors"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  className="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
                  style={{ fontWeight: 500 }}
                >
                  Tanya AI
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </header>
  );
}