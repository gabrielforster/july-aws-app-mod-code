/* eslint-disable @typescript-eslint/no-explicit-any */
import React from 'react';
import { ReactNode, useState, useEffect } from 'react';
import ContentLayout from '@cloudscape-design/components/content-layout';
import Header from '@cloudscape-design/components/header';
import HelpPanel from '@cloudscape-design/components/help-panel';

import { useCollection } from '@cloudscape-design/collection-hooks';
import CollectionPreferences, {CollectionPreferencesProps,} from '@cloudscape-design/components/collection-preferences';
import Table, { TableProps } from '@cloudscape-design/components/table';
import Box from '@cloudscape-design/components/box';
import Pagination from '@cloudscape-design/components/pagination';
import { TextFilter } from '@cloudscape-design/components';
import Button from '@cloudscape-design/components/button';
import SpaceBetween from '@cloudscape-design/components/space-between';
import Modal from "@cloudscape-design/components/modal";

import Navigation from '../../components/navigation';
import Breadcrumbs from '../../components/breadcrumbs';
import Shell from '../../layouts/shell';
import { Payment } from './model/payment';

export interface PaymentsTableProps {
  payments: Payment[];
}

const getFilterCounterText = (count = 0) => `${count} ${count === 1 ? 'match' : 'matches'}`;

const getHeaderCounterText = (items: readonly Payment[] = [], selectedItems: readonly Payment[] = []) => {
  return selectedItems && selectedItems.length > 0 ? `(${selectedItems.length}/${items.length})` : `(${items.length})`;
};

const columnDefinitions: TableProps<Payment>['columnDefinitions'] = [
  {
    header: 'Payment Id',
    cell: ({ id }) => id,
    sortingField: 'id',
    minWidth: 160,
  },
  {
    header: 'Order Id',
    cell: ({ orderId }) => orderId,
    sortingField: 'orderId',
    minWidth: 175,
  },  
  {
    header: 'Customer Id',
    cell: ({ customerId }) => customerId,
    sortingField: 'customerId',
    minWidth: 160,
  },
  {
    header: 'Status',
    cell: ({ status }) => status,
    sortingField: 'status',
    minWidth: 150,
  },
  {
    header: 'Total',
    cell: ({ total }) => total,
    sortingField: 'total',
    minWidth: 150,
  },
];

const EmptyState = ({ title, subtitle, action }: { title: string; subtitle: string; action: ReactNode }) => {
  return (
    <Box textAlign="center" color="inherit">
      <Box variant="strong" textAlign="center" color="inherit">
        {title}
      </Box>
      <Box variant="p" padding={{ bottom: 's' }} color="inherit">
        {subtitle}
      </Box>
      {action}
    </Box>
  );
};

export default function App() {
  const ecommerceDns = import.meta.env.VITE_ECOMMERCE_DNS;
  const ecommerceProtocol = import.meta.env.VITE_ECOMMERCE_PROTOCOL;
  const isDevEnv = (import.meta.env.VITE_IS_DEV_ENV === 'true');

  const [payments, setPayments] = useState([]);
  const [visible, setVisible] = React.useState(false);
  const [data, setData] = useState([]);

  useEffect(() => {
    getPayments();
  }, []);
  
  const getPayments = async () => {
    try {
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/payments');
      const result = await response.json();
      setPayments(result);
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  };

  const getPaymentDetail = async (paymentId:any) => {
    try {
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/payments/' + paymentId);
      const result = await response.json();
      setData(result);
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  }; 
  
  const setPayDetail = async () => {
    await getPaymentDetail(collectionProps.selectedItems[0].id);
    setVisible(true);
  }

  const handleSubmit = (e: any) => {
    e.preventDefault();
    setPayDetail();
  };

  const handleClose = (e: any) => {
    e.preventDefault();
    setVisible(false);
  };

  const [preferences, setPreferences] = useState<CollectionPreferencesProps['preferences']>({ pageSize: 20 });
  const { items, filterProps, actions, filteredItemsCount, paginationProps, collectionProps } = useCollection<Payment>(
    payments,
    {
      filtering: {
        noMatch: (
          <EmptyState
            title="No matches"
            subtitle="We can’t find a match."
            action={<Button onClick={() => actions.setFiltering('')}>Clear filter</Button>}
          />
        ),
        empty: (
          <EmptyState title="No payments" subtitle="No payments to display." action={<Button>Create Payment</Button>} />
        ),
      },
      pagination: { pageSize: preferences?.pageSize },
      sorting: { defaultState: { sortingColumn: columnDefinitions[0] } },
      selection: {},
    }
  );

  return (
    <Shell
      breadcrumbs={<Breadcrumbs active={{ text: 'Payments', href: (isDevEnv == true) ? '/home/payments.html' : '/payments' }} />}
      navigation={<Navigation />}
      tools={<HelpPanel header={<h2>Help panel</h2>} />}
    >
      <ContentLayout
        header={
          <Header 
            variant="h1" 
            description="Manages all the payments done in the e-commerce. This is not intended to work as a productive e-commerce application."
          >
            Payments
          </Header>
        }
      >
        <SpaceBetween size='m'>            
          <Table<Payment>     
            {...collectionProps}
            enableKeyboardNavigation={false}
            items={items}
            columnDefinitions={columnDefinitions}
            stickyHeader={true}
            resizableColumns={true}
            variant="full-page"
            selectionType="single"
            ariaLabels={{
              selectionGroupLabel: 'Items selection',
              itemSelectionLabel: ({ selectedItems }, item) => {
                const isItemSelected = selectedItems.filter(i => i.id === item.id).length;
                return `${item.id} is ${isItemSelected ? '' : 'not '}selected`;
              },
              tableLabel: 'Payments table',
            }}            
            header={
              <Header
                variant="awsui-h1-sticky"
                counter={getHeaderCounterText(payments, collectionProps.selectedItems)}
                actions={
                  <SpaceBetween size="xs" direction="horizontal">
                    <Button onClick={handleSubmit} variant="primary">
                      Details
                    </Button>
                  </SpaceBetween>
                }
              >
                Payments
              </Header>
            }
            pagination={<Pagination {...paginationProps} />}
            filter={
              <TextFilter
                {...filterProps}
                filteringPlaceholder="Find payments"
                countText={getFilterCounterText(filteredItemsCount)}
              />
            }
            preferences={
              <CollectionPreferences
                preferences={preferences}
                pageSizePreference={{
                  title: 'Select page size',
                  options: [
                    { value: 10, label: '10 resources' },
                    { value: 20, label: '20 resources' },
                    { value: 50, label: '50 resources' },
                    { value: 100, label: '100 resources' },
                  ],
                }}
                onConfirm={({ detail }) => setPreferences(detail)}
                title="Preferences"
                confirmLabel="Confirm"
                cancelLabel="Cancel"
              />
            }
          />
          </SpaceBetween>  
      </ContentLayout>
      <Modal
        onDismiss={() => setVisible(false)}
        visible={visible}
        footer={
          <Box float="right">
            <SpaceBetween direction="horizontal" size="xs">
              <Button onClick={handleClose} variant="primary">Ok</Button>
            </SpaceBetween>
          </Box>
        }
        header="Payment detail"
      >
        <p><b>ID:</b> {data.id}</p>
        <p><b>Customer:</b> {data.customerId}</p>
        <p><b>Order:</b> {data.orderId}</p>      
        <p><b>Status:</b> {data.status}</p>
        <p><b>Total:</b> $ {data.total}</p>
      </Modal>
    </Shell>
  );
}
