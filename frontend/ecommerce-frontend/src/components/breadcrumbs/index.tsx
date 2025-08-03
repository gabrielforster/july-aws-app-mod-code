import React from 'react';
import BreadcrumbGroup, { BreadcrumbGroupProps } from '@cloudscape-design/components/breadcrumb-group';

const isDevEnv = (import.meta.env.VITE_IS_DEV_ENV === 'true');
const items: BreadcrumbGroupProps.Item[] = [{ text: 'E-commerce', href: (isDevEnv == true) ? '/home/index.html' : '/home' }];

export interface BreadcrumbsProps {
  active: BreadcrumbGroupProps.Item;
}

export default function Breadcrumbs({ active }: BreadcrumbsProps) {
  return <BreadcrumbGroup items={[...items, active]} />;
}
