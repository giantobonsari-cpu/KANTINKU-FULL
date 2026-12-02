'use client';

import { useState, type ChangeEvent } from 'react';
import type { Menu } from '@/lib/data';
import { useStore } from '@/lib/store';

export default function FormPesan({ menu }: { menu: Menu }) {
  const { add } = useStore();
  const [qty, setQty] = useState(1);
  const [catatan, setCatatan] = useState('');
  const [ok, setOk] = useState(false);

  const handleQtyChange = (event: ChangeEvent<HTMLInputElement>) => {
    const nextQty = Number(event.target.value);
    setQty(Math.min(menu.stok, Math.max(1, nextQty || 1)));
  };

  const handleAdd = () => {
    for (let i = 0; i < qty; i += 1) {
      add(menu);
    }
    setOk(true);
    setTimeout(() => setOk(false), 2000);
  };

  return (
    <div className="card" style={{ padding: 20 }}>
      <label>
        Jumlah
        <input
          type="number"
          min={1}
          max={menu.stok}
          value={qty}
          onChange={handleQtyChange}
          className="input"
        />
      </label>

      <label style={{ display: 'block', marginTop: 10 }}>
        Catatan (opsional)
        <input
          value={catatan}
          onChange={(event: ChangeEvent<HTMLInputElement>) =>
            setCatatan(event.target.value)
          }
          className="input"
          placeholder="Contoh: tanpa pedas, tidak pakai MSG"
        />
      </label>

      <button
        className="btn"
        style={{ width: '100%', marginTop: 12 }}
        onClick={handleAdd}
      >
        Tambah {qty} ke Keranjang
      </button>

      {ok && (
        <p style={{ color: '#A3E635', marginTop: 8 }}>
          ✅ Masuk keranjang! {catatan ? `Catatan: ${catatan}` : ''}
        </p>
      )}

      <a
        href="/keranjang"
        className="btn2"
        style={{ display: 'block', textAlign: 'center', marginTop: 10 }}
      >
        Lihat Keranjang →
      </a>
    </div>
  );
}