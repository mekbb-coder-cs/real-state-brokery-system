export type UserRole = 'customer' | 'seller' | 'delivery_agent' | 'support' | 'admin';

export type OrderStatus =
  | 'pending'
  | 'confirmed'
  | 'ready'
  | 'assigned'
  | 'picked_up'
  | 'in_transit'
  | 'delivered'
  | 'cancelled';

/**
 * Converts whole ETB (or string like "1500.50") into integer santim without floating-point drift.
 */
export function etbToSantim(amountEtb: string | number): number {
  const normalized = String(amountEtb).trim();
  if (!/^\d+(\.\d{1,2})?$/.test(normalized)) {
    throw new RangeError(`Invalid ETB amount: ${normalized}`);
  }
  const [birrPart = '0', santimPart = ''] = normalized.split('.');
  const birr = Number.parseInt(birrPart, 10);
  const santim = Number.parseInt(santimPart.padEnd(2, '0'), 10);
  return birr * 100 + santim;
}

export function santimToEtb(santim: number): string {
  if (!Number.isSafeInteger(santim) || santim < 0) {
    throw new RangeError(`Santim must be a non-negative integer, got ${String(santim)}`);
  }
  const birr = Math.floor(santim / 100);
  const rem = santim % 100;
  return `${String(birr)}.${String(rem).padStart(2, '0')}`;
}
