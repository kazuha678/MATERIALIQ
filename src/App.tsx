import { useState } from 'react';
import { AppShell } from './components/AppShell';
import { SplashScreen } from './components/SplashScreen';
import { InspectionsScreen } from './screens/InspectionsScreen';
import { MaterialsScreen } from './screens/MaterialsScreen';
import { MoreMenuScreen } from './screens/MoreMenuScreen';
import { NotificationsScreen } from './screens/NotificationsScreen';
import { OperationsDashboardScreen } from './screens/OperationsDashboardScreen';
import { PackingInstructionsScreen } from './screens/PackingInstructionsScreen';
import { QrScannerScreen } from './screens/QrScannerScreen';
import { ReportsScreen } from './screens/ReportsScreen';
import { SettingsScreen } from './screens/SettingsScreen';
import { ShipmentsScreen } from './screens/ShipmentsScreen';
import {
  SupplierHomeScreen,
  SupplierOrdersScreen,
  SupplierProfileScreen,
  SupplierShipmentsScreen,
} from './screens/SupplierPortalScreens';
import { SuppliersScreen } from './screens/SuppliersScreen';
import { WarehouseScreen } from './screens/WarehouseScreen';
import { AppStateProvider, useAppState } from './state/AppStateContext';

function MaterialiqRouter() {
  const { activeScreen, currentUser } = useAppState();

  if (currentUser.role === 'supplier') {
    switch (activeScreen) {
      case 'supplier_orders':
        return <SupplierOrdersScreen />;
      case 'supplier_shipments':
        return <SupplierShipmentsScreen />;
      case 'supplier_instructions':
        return <PackingInstructionsScreen />;
      case 'supplier_profile':
        return <SupplierProfileScreen />;
      case 'supplier_home':
      default:
        return <SupplierHomeScreen />;
    }
  }

  switch (activeScreen) {
    case 'shipments':
      return <ShipmentsScreen />;
    case 'scan':
      return <QrScannerScreen />;
    case 'inspections':
      return <InspectionsScreen />;
    case 'more':
      return <MoreMenuScreen />;
    case 'materials':
      return <MaterialsScreen />;
    case 'suppliers':
      return <SuppliersScreen />;
    case 'packing':
      return <PackingInstructionsScreen />;
    case 'warehouse':
      return <WarehouseScreen />;
    case 'reports':
      return <ReportsScreen />;
    case 'notifications':
      return <NotificationsScreen />;
    case 'settings':
      return <SettingsScreen />;
    case 'home':
    default:
      return <OperationsDashboardScreen />;
  }
}

export default function App() {
  const [entered, setEntered] = useState(() => {
    if (typeof window !== 'undefined') {
      const params = new URLSearchParams(window.location.search);
      return params.get('autostart') === '1';
    }
    return false;
  });

  if (!entered) {
    return <SplashScreen onEnter={() => setEntered(true)} />;
  }

  return (
    <AppStateProvider>
      <AppShell>
        <MaterialiqRouter />
      </AppShell>
    </AppStateProvider>
  );
}
