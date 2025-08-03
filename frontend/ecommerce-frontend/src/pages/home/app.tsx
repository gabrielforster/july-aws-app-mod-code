import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import ContentLayout from '@cloudscape-design/components/content-layout';
import Grid from '@cloudscape-design/components/grid';
import Header from '@cloudscape-design/components/header';
import Link from '@cloudscape-design/components/link';
import HelpPanel from '@cloudscape-design/components/help-panel';

import Navigation from '../../components/navigation';
import Breadcrumbs from '../../components/breadcrumbs';
import Shell from '../../layouts/shell';

import Overview from './components/overview';

import Customers from '../customers/app';
import Orders from '../orders/app';
import Payments from '../payments/app';
import Shipments from '../shipments/app';

export default function App() {
  const isDevEnv = (import.meta.env.VITE_IS_DEV_ENV === 'true');
  return (
    <>
      <Router>
        <Routes>            
          <Route exact path="/customers" element={<Customers/>} />
          <Route exact path="/orders" element={<Orders/>} />
          <Route exact path="/payments" element={<Payments/>} />
          <Route exact path="/shipments" element={<Shipments/>} />  
        </Routes>      
      </Router>

    <Shell
      breadcrumbs={<Breadcrumbs active={{ text: 'Home', href: (isDevEnv == true) ? '/home/index.html' : '/home' }} />}
      navigation={<Navigation />}
      tools={<HelpPanel header={<h2>Help panel</h2>} />}
    >
      <ContentLayout
        header={
          <Header variant="h1" info={<Link variant="info">Info</Link>}>
            Home
          </Header>
        }
      >
        <Grid gridDefinition={[{ colspan: 12 }, { colspan: 8 }, { colspan: 4 }]} disableGutters={false}>
          <Overview />
        </Grid>
      </ContentLayout>
    </Shell>
    </>
  );
}
