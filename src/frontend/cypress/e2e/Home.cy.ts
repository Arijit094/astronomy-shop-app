
// Copyright The OpenTelemetry Authors
// SPDX-License-Identifier: Apache-2.0

import SessionGateway from '../../gateways/Session.gateway';
import { CypressFields, getElementByField } from '../../utils/Cypress';

describe('Home Page', () => {
  beforeEach(() => {
    cy.visit('/');
  });

  it('should validate the home page', () => {
    getElementByField(CypressFields.HomePage).should('exist');

    getElementByField(
      CypressFields.ProductCard,
      getElementByField(CypressFields.ProductList)
    ).should('have.length', 10);

    getElementByField(CypressFields.SessionId).should(
      'contain',
      SessionGateway.getSession().userId
    );
  });
});

