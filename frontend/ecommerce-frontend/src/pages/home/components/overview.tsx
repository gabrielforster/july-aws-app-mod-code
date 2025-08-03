import React from 'react';
import Box from '@cloudscape-design/components/box';
import ColumnLayout from '@cloudscape-design/components/column-layout';
import Container from '@cloudscape-design/components/container';
import Header from '@cloudscape-design/components/header';

export default function Overview() {
  return (
    <>
      <Container header={<Header variant="h2">Overview</Header>}>
        <Box color="text-label" margin={{ bottom: 'xxxs' }}>
          <p>This is a sample frontend application representing an E-commerce domain</p>
          <p>It is used in the AppMod Journey workshop during the challenges to implement cloud native patterns</p>
          <p>This is not a real e-commerce nor aims to be.</p>
          <p>Use only for learning purposes</p>
        </Box>
      </Container>
      <br/>
      <Container header={<Header variant="h2">Instructions</Header>}>
      <Box color="text-label" margin={{ bottom: 'xxxs' }}>
        <p>Select one of the option on the left to execute some actions simulating an E-commerce.</p>
        <p>All actions are calling APIs on backend services</p>
      </Box>
    </Container>
  </>
  );
}
