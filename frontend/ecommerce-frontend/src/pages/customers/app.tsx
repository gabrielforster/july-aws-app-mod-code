/* eslint-disable @typescript-eslint/no-explicit-any */
import React from 'react';
import { ReactNode, useState, useEffect } from 'react';

import ContentLayout from '@cloudscape-design/components/content-layout';
import Header from '@cloudscape-design/components/header';
import HelpPanel from '@cloudscape-design/components/help-panel';
import SpaceBetween from '@cloudscape-design/components/space-between';
import Button from '@cloudscape-design/components/button';
import ColumnLayout from '@cloudscape-design/components/column-layout';
import Container from '@cloudscape-design/components/container';
import FormField from '@cloudscape-design/components/form-field';
import Input from '@cloudscape-design/components/input';
import Form from '@cloudscape-design/components/form';

import { useCollection } from '@cloudscape-design/collection-hooks';
import CollectionPreferences, {CollectionPreferencesProps,} from '@cloudscape-design/components/collection-preferences';
import Table, { TableProps } from '@cloudscape-design/components/table';
import Box from '@cloudscape-design/components/box';
import Pagination from '@cloudscape-design/components/pagination';
import { TextFilter } from '@cloudscape-design/components';

import Navigation from '../../components/navigation';
import Breadcrumbs from '../../components/breadcrumbs';
import Shell from '../../layouts/shell';
import { Customer } from './model/customer';

export interface CustomersTableProps {
  customers: Customer[];
}

const getFilterCounterText = (count = 0) => `${count} ${count === 1 ? 'match' : 'matches'}`;

const getHeaderCounterText = (items: readonly Customer[] = [], selectedItems: readonly Customer[] = []) => {
  return selectedItems && selectedItems.length > 0 ? `(${selectedItems.length}/${items.length})` : `(${items.length})`;
};

const columnDefinitions: TableProps<Customer>['columnDefinitions'] = [
  {
    header: 'Customer Id',
    cell: ({ id }) => id,
    sortingField: 'id',
    minWidth: 160,
  },
  {
    header: 'Name',
    cell: ({ name }) => name,
    sortingField: 'name',
    minWidth: 175,
  },  
  {
    header: 'Email',
    cell: ({ email }) => email,
    sortingField: 'email',
    minWidth: 160,
  },
  {
    header: 'Country',
    cell: ({ country }) => country,
    sortingField: 'country',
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

  const [userName, setUserName] = useState('');
  const [userEmail, setUserEmail] = useState('');
  const [userCountry, setUserCountry] = useState('');
  const [customers, setCustomers] = useState([]);

  useEffect(() => {
    cleanUpForm();
    getCustomers();
  }, []);

  const getCustomers = async () => {
    try {
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/customers');
      const result = await response.json();
      setCustomers(result);
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  };

  const saveCustomer = async () => {
    try {
      const payload = {
        name: userName,
        email: userEmail,
        country: userCountry
      }

      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/customers', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(payload)
      });
      const result = await response.json();
      console.log('Customer saved:', result);
      await cleanUpForm();
      await getCustomers();
    } catch (error) {
      console.error('Error saving customer:', error);
    }
  };

  const cleanUpForm = async () => {
    setUserName('');
    setUserEmail('');
    setUserCountry('');
  };

  const handleSubmit = (e: any) => {
    e.preventDefault();
    saveCustomer();
  };

  const [preferences, setPreferences] = useState<CollectionPreferencesProps['preferences']>({ pageSize: 20 });
  const { items, filterProps, actions, filteredItemsCount, paginationProps, collectionProps } = useCollection<Customer>(
    customers,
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
          <EmptyState title="No customers" subtitle="No customers to display." action={<Button>Create Customer</Button>} />
        ),
      },
      pagination: { pageSize: preferences?.pageSize },
      sorting: { defaultState: { sortingColumn: columnDefinitions[0] } },
      selection: {},
    }
  );

  return (
    <>
      <Shell
        contentType="form"
        breadcrumbs={<Breadcrumbs active={{ text: 'Customers', href: (isDevEnv == true) ? '/customers/index.html' : '/customers' }} />}
        navigation={<Navigation />}
        tools={<HelpPanel header={<h2>Help panel</h2>} />}
      >
        <ContentLayout
          header={
            <Header 
              variant="h1" 
              description="Manage the creation of new customers and list existing ones to be used in the e-commerce. This is not intended to work as a productive e-commerce application."
            >
              Customers
            </Header>
          }
        >
          <SpaceBetween size='m'>
            <form onSubmit={handleSubmit}>
              <Form
                actions={
                  <SpaceBetween direction="horizontal" size="xs">
                    <Button href="/home/index.html" variant="link">
                      Cancel
                    </Button>
                    <Button formAction="submit" variant="primary">
                      Create Customer
                    </Button>
                  </SpaceBetween>
                }
              >
                <SpaceBetween size="l">
                <Container>
                    <FormField label="Add new customer" description="Fill up the fields below to create a new customer">
                      <SpaceBetween direction="vertical" size="l">
                        <ColumnLayout columns={1}>
                          <FormField
                            label="Name"
                            stretch={true}
                            i18nStrings={{
                              errorIconAriaLabel: 'Error',
                            }}
                          >
                            <Input
                              value={userName}
                              onChange={({ detail }) => setUserName(detail.value)}
                              type="text"
                            />
                          </FormField>
                          <FormField
                            label="Email"
                            stretch={true}
                            i18nStrings={{
                              errorIconAriaLabel: 'Error',
                            }}
                          >
                            <Input
                              value={userEmail}
                              onChange={({ detail }) => setUserEmail(detail.value)}
                              type="text"
                            />
                          </FormField>
                          <FormField
                            label="Country"
                            stretch={true}
                            i18nStrings={{
                              errorIconAriaLabel: 'Error',
                            }}
                          >
                            <Input
                              value={userCountry}
                              onChange={({ detail }) => setUserCountry(detail.value)}
                              type="text"
                            />
                          </FormField>
                        </ColumnLayout>
                      </SpaceBetween>
                    </FormField>
                  </Container>
                </SpaceBetween>
              </Form>
            </form>
          </SpaceBetween>        

          <SpaceBetween size='m'>            
            <Table<Customer>     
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
                  const isItemSelected = selectedItems.filter(i => i.name === item.name).length;
                  return `${item.name} is ${isItemSelected ? '' : 'not '}selected`;
                },
                tableLabel: 'Customers table',
              }}            
              header={
                <Header
                  variant="awsui-h1-sticky"
                  counter={getHeaderCounterText(customers, collectionProps.selectedItems)}
                >
                  Customers
                </Header>
              }
              pagination={<Pagination {...paginationProps} />}
              filter={
                <TextFilter
                  {...filterProps}
                  filteringPlaceholder="Find customers"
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
      </Shell>
    </>
  );
}
