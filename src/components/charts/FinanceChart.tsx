import { Transaction } from '../../utils/financeEngine';

interface FinanceChartProps {
  transactions: Transaction[];
}

export function FinanceChart({ transactions }: FinanceChartProps) {
  // Group by date
  const dataByDate = transactions.reduce((acc, t) => {
    const date = t.tanggal;
    if (!acc[date]) {
      acc[date] = { date, pemasukan: 0, pengeluaran: 0, saldo: 0 };
    }
    if (t.tipe === 'pemasukan') {
      acc[date].pemasukan += t.nominal;
    } else {
      acc[date].pengeluaran += t.nominal;
    }
    return acc;
  }, {} as Record<string, { date: string; pemasukan: number; pengeluaran: number; saldo: number }>);

  // Convert to array and calculate cumulative saldo
  let cumulativeSaldo = 0;
  const chartData = Object.values(dataByDate)
    .sort((a, b) => a.date.localeCompare(b.date))
    .map((item) => {
      cumulativeSaldo += item.pemasukan - item.pengeluaran;
      return {
        ...item,
        saldo: cumulativeSaldo,
        tanggal: new Date(item.date).toLocaleDateString('id-ID', { day: '2-digit', month: 'short' }),
      };
    });

  if (chartData.length === 0) {
    return (
      <div className="flex items-center justify-center h-64 text-gray-400">
        Belum ada data transaksi
      </div>
    );
  }

  // Calculate chart dimensions and scales
  const maxSaldo = Math.max(...chartData.map(d => Math.abs(d.saldo))) || 100;
  const maxValue = Math.max(...chartData.map(d => Math.max(d.pemasukan, d.pengeluaran))) || 100;
  const chartWidth = 800;
  const chartHeight = 250;
  const padding = { top: 20, right: 20, bottom: 40, left: 60 };
  const innerWidth = chartWidth - padding.left - padding.right;
  const innerHeight = chartHeight - padding.top - padding.bottom;

  // Create scales
  const xScale = (index: number) => padding.left + (index / (chartData.length - 1)) * innerWidth;
  const yScaleSaldo = (value: number) => padding.top + innerHeight - (value / maxSaldo) * innerHeight * 0.8;
  const yScaleBar = (value: number) => (value / maxValue) * innerHeight * 0.8;

  // Create line path
  const linePath = chartData
    .map((d, i) => `${i === 0 ? 'M' : 'L'} ${xScale(i)} ${yScaleSaldo(d.saldo)}`)
    .join(' ');

  return (
    <div className="space-y-8">
      {/* Cashflow Line Chart */}
      <div className="bg-white p-4 rounded-lg border">
        <p className="text-gray-700 mb-4">Tren Cashflow</p>
        <div className="overflow-x-auto">
          <svg width={chartWidth} height={chartHeight} className="w-full">
            {/* Grid lines */}
            {[0, 1, 2, 3, 4].map((i) => {
              const y = padding.top + (i * innerHeight) / 4;
              return (
                <g key={i}>
                  <line
                    x1={padding.left}
                    y1={y}
                    x2={chartWidth - padding.right}
                    y2={y}
                    stroke="#f0f0f0"
                    strokeDasharray="3,3"
                  />
                  <text
                    x={padding.left - 10}
                    y={y + 4}
                    textAnchor="end"
                    fontSize="11"
                    fill="#666"
                  >
                    {((maxSaldo * (4 - i)) / 4 / 1000).toFixed(0)}k
                  </text>
                </g>
              );
            })}

            {/* Line */}
            <path
              d={linePath}
              fill="none"
              stroke="#3b82f6"
              strokeWidth="3"
              strokeLinecap="round"
              strokeLinejoin="round"
            />

            {/* Dots */}
            {chartData.map((d, i) => (
              <g key={i}>
                <circle
                  cx={xScale(i)}
                  cy={yScaleSaldo(d.saldo)}
                  r="4"
                  fill="#3b82f6"
                />
                {/* X-axis labels */}
                <text
                  x={xScale(i)}
                  y={chartHeight - 10}
                  textAnchor="middle"
                  fontSize="11"
                  fill="#666"
                >
                  {d.tanggal}
                </text>
              </g>
            ))}
          </svg>
        </div>
        <div className="flex items-center justify-center gap-4 mt-4 text-sm">
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 rounded-full bg-blue-500"></div>
            <span className="text-gray-600">Saldo Kumulatif</span>
          </div>
        </div>
      </div>

      {/* Income vs Expense Bar Chart */}
      <div className="bg-white p-4 rounded-lg border">
        <p className="text-gray-700 mb-4">Pemasukan vs Pengeluaran</p>
        <div className="overflow-x-auto">
          <svg width={chartWidth} height={chartHeight} className="w-full">
            {/* Grid lines */}
            {[0, 1, 2, 3, 4].map((i) => {
              const y = padding.top + (i * innerHeight) / 4;
              return (
                <g key={i}>
                  <line
                    x1={padding.left}
                    y1={y}
                    x2={chartWidth - padding.right}
                    y2={y}
                    stroke="#f0f0f0"
                    strokeDasharray="3,3"
                  />
                  <text
                    x={padding.left - 10}
                    y={y + 4}
                    textAnchor="end"
                    fontSize="11"
                    fill="#666"
                  >
                    {((maxValue * (4 - i)) / 4 / 1000).toFixed(0)}k
                  </text>
                </g>
              );
            })}

            {/* Bars */}
            {chartData.map((d, i) => {
              const barWidth = Math.max(20, innerWidth / chartData.length - 10);
              const xPos = xScale(i);
              const pemasukanHeight = yScaleBar(d.pemasukan);
              const pengeluaranHeight = yScaleBar(d.pengeluaran);

              return (
                <g key={i}>
                  {/* Pemasukan bar */}
                  <rect
                    x={xPos - barWidth / 2 - 3}
                    y={padding.top + innerHeight - pemasukanHeight}
                    width={barWidth / 2 - 2}
                    height={pemasukanHeight}
                    fill="#10b981"
                    rx="4"
                  />
                  {/* Pengeluaran bar */}
                  <rect
                    x={xPos + 3}
                    y={padding.top + innerHeight - pengeluaranHeight}
                    width={barWidth / 2 - 2}
                    height={pengeluaranHeight}
                    fill="#ef4444"
                    rx="4"
                  />
                  {/* X-axis labels */}
                  <text
                    x={xPos}
                    y={chartHeight - 10}
                    textAnchor="middle"
                    fontSize="11"
                    fill="#666"
                  >
                    {d.tanggal}
                  </text>
                </g>
              );
            })}
          </svg>
        </div>
        <div className="flex items-center justify-center gap-6 mt-4 text-sm">
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 rounded bg-green-500"></div>
            <span className="text-gray-600">Pemasukan</span>
          </div>
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 rounded bg-red-500"></div>
            <span className="text-gray-600">Pengeluaran</span>
          </div>
        </div>
      </div>
    </div>
  );
}
