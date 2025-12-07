"use client";

import * as React from "react";

// Simplified Chart placeholder - actual charts use recharts directly
const ChartContainer = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className = '', ...props }, ref) => (
    <div ref={ref} className={`${className}`} {...props} />
  )
);
ChartContainer.displayName = "ChartContainer";

const ChartTooltip = ({ children }: { children?: React.ReactNode }) => <>{children}</>;
const ChartTooltipContent = ({ children }: { children?: React.ReactNode }) => <>{children}</>;
const ChartLegend = ({ children }: { children?: React.ReactNode }) => <>{children}</>;
const ChartLegendContent = ({ children }: { children?: React.ReactNode }) => <>{children}</>;

export {
  ChartContainer,
  ChartTooltip,
  ChartTooltipContent,
  ChartLegend,
  ChartLegendContent,
};
