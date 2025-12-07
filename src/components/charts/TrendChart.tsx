interface TrendChartProps {
  dates: string[];
  historicalSales: (number | null)[];
  predictedSales: (number | null)[];
  movingAverage: (number | null)[];
  activeTab?: 'historical' | 'forecast';
}

export function TrendChart({ dates, historicalSales, predictedSales, movingAverage, activeTab = 'historical' }: TrendChartProps) {
  // Prepare data
  const chartData = dates.map((date, index) => ({
    date: new Date(date).toLocaleDateString('id-ID', { day: 'numeric', month: 'short' }),
    historical: historicalSales[index],
    predicted: predictedSales[index],
    ma: movingAverage[index],
  }));

  // Filter data based on active tab
  const filteredData = activeTab === 'historical'
    ? chartData.filter(d => d.historical !== null)
    : chartData;

  if (filteredData.length === 0) {
    return (
      <div className="flex items-center justify-center h-96 text-gray-400">
        Belum ada data penjualan
      </div>
    );
  }

  // Calculate chart dimensions and scales
  const allValues = filteredData.flatMap(d => [d.historical, d.predicted, d.ma].filter(v => v !== null)) as number[];
  const maxValue = Math.max(...allValues, 100);
  const minValue = Math.min(...allValues, 0);
  const valueRange = maxValue - minValue;
  
  const chartWidth = 900;
  const chartHeight = 350;
  const padding = { top: 30, right: 40, bottom: 50, left: 70 };
  const innerWidth = chartWidth - padding.left - padding.right;
  const innerHeight = chartHeight - padding.top - padding.bottom;

  // Create scales
  const xScale = (index: number) => padding.left + (index / (filteredData.length - 1)) * innerWidth;
  const yScale = (value: number | null) => {
    if (value === null) return padding.top + innerHeight / 2;
    return padding.top + innerHeight - ((value - minValue) / valueRange) * innerHeight;
  };

  // Create paths
  const createPath = (dataKey: 'historical' | 'predicted' | 'ma') => {
    const points = filteredData
      .map((d, i) => {
        const value = d[dataKey];
        if (value === null) return null;
        return { x: xScale(i), y: yScale(value) };
      })
      .filter(p => p !== null);
    
    if (points.length === 0) return '';
    
    return points.map((p, i) => `${i === 0 ? 'M' : 'L'} ${p!.x} ${p!.y}`).join(' ');
  };

  const createAreaPath = (dataKey: 'historical' | 'predicted') => {
    const points = filteredData
      .map((d, i) => {
        const value = d[dataKey];
        if (value === null) return null;
        return { x: xScale(i), y: yScale(value) };
      })
      .filter(p => p !== null);
    
    if (points.length === 0) return '';
    
    const linePath = points.map((p, i) => `${i === 0 ? 'M' : 'L'} ${p!.x} ${p!.y}`).join(' ');
    const baseY = padding.top + innerHeight;
    const closePath = `L ${points[points.length - 1]!.x} ${baseY} L ${points[0]!.x} ${baseY} Z`;
    
    return linePath + ' ' + closePath;
  };

  const historicalPath = createPath('historical');
  const predictedPath = createPath('predicted');
  const maPath = createPath('ma');
  const historicalAreaPath = createAreaPath('historical');
  const predictedAreaPath = createAreaPath('predicted');

  return (
    <div className="bg-white p-4 rounded-lg border">
      <div className="overflow-x-auto">
        <svg width={chartWidth} height={chartHeight} className="w-full">
          {/* Gradients */}
          <defs>
            <linearGradient id="colorHistorical" x1="0" y1="0" x2="0" y2="1">
              <stop offset="5%" stopColor="#3B82F6" stopOpacity={0.3} />
              <stop offset="95%" stopColor="#3B82F6" stopOpacity={0} />
            </linearGradient>
            <linearGradient id="colorPredicted" x1="0" y1="0" x2="0" y2="1">
              <stop offset="5%" stopColor="#10B981" stopOpacity={0.3} />
              <stop offset="95%" stopColor="#10B981" stopOpacity={0} />
            </linearGradient>
          </defs>

          {/* Grid lines */}
          {[0, 1, 2, 3, 4].map((i) => {
            const y = padding.top + (i * innerHeight) / 4;
            const value = maxValue - (i * valueRange) / 4;
            return (
              <g key={i}>
                <line
                  x1={padding.left}
                  y1={y}
                  x2={chartWidth - padding.right}
                  y2={y}
                  stroke="#E5E7EB"
                  strokeDasharray="3,3"
                />
                <text
                  x={padding.left - 10}
                  y={y + 4}
                  textAnchor="end"
                  fontSize="12"
                  fill="#6B7280"
                >
                  {(value / 1000).toFixed(0)}k
                </text>
              </g>
            );
          })}

          {/* Historical Area */}
          {activeTab === 'historical' && historicalAreaPath && (
            <path
              d={historicalAreaPath}
              fill="url(#colorHistorical)"
            />
          )}

          {/* Forecast Areas */}
          {activeTab === 'forecast' && (
            <>
              {historicalAreaPath && (
                <path
                  d={historicalAreaPath}
                  fill="url(#colorHistorical)"
                />
              )}
              {predictedAreaPath && (
                <path
                  d={predictedAreaPath}
                  fill="url(#colorPredicted)"
                />
              )}
            </>
          )}

          {/* Historical Line */}
          {activeTab === 'historical' && historicalPath && (
            <path
              d={historicalPath}
              fill="none"
              stroke="#3B82F6"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
            />
          )}

          {/* Forecast Lines */}
          {activeTab === 'forecast' && (
            <>
              {historicalPath && (
                <path
                  d={historicalPath}
                  fill="none"
                  stroke="#3B82F6"
                  strokeWidth="2"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                />
              )}
              {predictedPath && (
                <path
                  d={predictedPath}
                  fill="none"
                  stroke="#10B981"
                  strokeWidth="2"
                  strokeDasharray="5,5"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                />
              )}
            </>
          )}

          {/* Moving Average Line */}
          {maPath && (
            <path
              d={maPath}
              fill="none"
              stroke="#F59E0B"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
            />
          )}

          {/* X-axis labels */}
          {filteredData.map((d, i) => {
            // Show every nth label to avoid crowding
            const showLabel = filteredData.length <= 10 || i % Math.ceil(filteredData.length / 10) === 0;
            if (!showLabel) return null;
            
            return (
              <text
                key={i}
                x={xScale(i)}
                y={chartHeight - 15}
                textAnchor="middle"
                fontSize="12"
                fill="#6B7280"
              >
                {d.date}
              </text>
            );
          })}

          {/* Dots for data points */}
          {filteredData.map((d, i) => {
            const x = xScale(i);
            return (
              <g key={i}>
                {d.historical !== null && (
                  <circle cx={x} cy={yScale(d.historical)} r="3" fill="#3B82F6" />
                )}
                {activeTab === 'forecast' && d.predicted !== null && (
                  <circle cx={x} cy={yScale(d.predicted)} r="3" fill="#10B981" />
                )}
              </g>
            );
          })}
        </svg>
      </div>

      {/* Legend */}
      <div className="flex items-center justify-center gap-6 mt-6 text-sm">
        {activeTab === 'historical' ? (
          <>
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-blue-500"></div>
              <span className="text-gray-600">Penjualan Aktual</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-amber-500"></div>
              <span className="text-gray-600">Moving Average</span>
            </div>
          </>
        ) : (
          <>
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-blue-500"></div>
              <span className="text-gray-600">Penjualan Aktual</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-3 h-0.5 bg-green-500" style={{ width: '16px', height: '2px', borderTop: '2px dashed' }}></div>
              <span className="text-gray-600">Prediksi 30 Hari</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-amber-500"></div>
              <span className="text-gray-600">Moving Average</span>
            </div>
          </>
        )}
      </div>
    </div>
  );
}
