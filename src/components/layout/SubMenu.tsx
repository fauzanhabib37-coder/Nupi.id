import { TrendingUp, Package, LineChart, Instagram, FileText, MessageCircle, X } from 'lucide-react@0.487.0';

export type SubMenuType = 'finance' | 'inventory' | 'trend' | 'socialmedia' | 'legalitas' | 'assistant';

interface SubMenuProps {
  type: 'operasional' | 'ai-tools';
  activeSubMenu: SubMenuType | null;
  onSelectSubMenu: (menu: SubMenuType) => void;
  onClose: () => void;
}

export function SubMenu({ type, activeSubMenu, onSelectSubMenu, onClose }: SubMenuProps) {
  const operasionalMenus: { id: SubMenuType; label: string; icon: any }[] = [
    { id: 'finance', label: 'Keuangan', icon: TrendingUp },
    { id: 'inventory', label: 'Inventory', icon: Package },
    { id: 'trend', label: 'Trend Forecaster', icon: LineChart },
  ];

  const aiToolsMenus: { id: SubMenuType; label: string; icon: any }[] = [
    { id: 'socialmedia', label: 'Social Media AI', icon: Instagram },
    { id: 'legalitas', label: 'Legalitas AI', icon: FileText },
    { id: 'assistant', label: 'AI Assistant', icon: MessageCircle },
  ];

  const menus = type === 'operasional' ? operasionalMenus : aiToolsMenus;

  return (
    <div className="w-64 bg-white border-r border-gray-200 flex flex-col">
      {/* Header */}
      <div className="p-6 border-b border-gray-200 flex items-center justify-between">
        <h3 className="text-gray-900" style={{ fontWeight: 600 }}>
          {type === 'operasional' ? 'Operasional' : 'AI Tools'}
        </h3>
        <button
          onClick={onClose}
          className="p-1 hover:bg-gray-100 rounded-lg transition-colors"
        >
          <X className="w-5 h-5 text-gray-500" />
        </button>
      </div>

      {/* Menu Items */}
      <div className="flex-1 p-4 space-y-2">
        {menus.map((menu) => {
          const Icon = menu.icon;
          const isActive = activeSubMenu === menu.id;
          
          return (
            <button
              key={menu.id}
              onClick={() => onSelectSubMenu(menu.id)}
              className={`w-full px-4 py-3 rounded-xl flex items-center gap-3 transition-all ${
                isActive
                  ? 'bg-indigo-50 text-indigo-600'
                  : 'text-gray-700 hover:bg-gray-50'
              }`}
            >
              <Icon className="w-5 h-5" />
              <span style={{ fontWeight: isActive ? 600 : 400 }}>
                {menu.label}
              </span>
            </button>
          );
        })}
      </div>
    </div>
  );
}
