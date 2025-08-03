import { ping } from '../../src/services/health.service';

/**
 * Unit test for health service ping const. 
 */
describe('testing ping on health service', () => {
  test('checking ping is up', async () => {
    let expectedResp = {
      "status": "up"
    };
    expect(await ping()).toEqual(expectedResp);
  });
});
