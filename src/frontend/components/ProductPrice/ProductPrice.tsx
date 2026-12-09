
 // Copyright The OpenTelemetry Authors
 // SPDX-License-Identifier: Apache-2.0

import { Money } from '../../protos/demo';
import { CypressFields } from '../../utils/Cypress';

interface IProps {
  price: Money;
}

const ProductPrice = ({ price: { units, nanos } }: IProps) => {
  const total = units + nanos / 1000000000;

  return (
    <span data-cy={CypressFields.ProductPrice}>
      $ {total.toFixed(2)}
    </span>
  );
};

export default ProductPrice;

