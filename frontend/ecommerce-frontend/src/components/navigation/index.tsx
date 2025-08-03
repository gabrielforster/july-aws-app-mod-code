import React from 'react';
import SideNavigation, { SideNavigationProps } from '@cloudscape-design/components/side-navigation';

export default function Navigation() {  
  const isDevEnv = (import.meta.env.VITE_IS_DEV_ENV === 'true');

  const items: SideNavigationProps['items'] = [
    { type: 'link', text: 'Home', href: (isDevEnv == true) ? '/home/index.html' : '/home' },
    { type: 'link', text: 'Customers', href: (isDevEnv == true) ? '/customers/index.html' : '/customers' },
    { type: 'link', text: 'Orders', href: (isDevEnv == true) ? '/orders/index.html' : '/orders' },
    { type: 'link', text: 'Payments', href: (isDevEnv == true) ? '/payments/index.html' :  '/payments' },
    { type: 'link', text: 'Shipments', href: (isDevEnv == true) ? '/shipments/index.html' :  '/shipments' },
  ];

  return (
    <>      
      <SideNavigation
        activeHref={location.pathname}
        header={{ href: (isDevEnv == true) ? '/home/index.html' : '/home', text: 'AppMod Journey' }}
        items={items}
      />
    </>
  );
}
