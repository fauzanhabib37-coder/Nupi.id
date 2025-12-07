"use client";

import * as React from "react";

interface AspectRatioProps extends React.HTMLAttributes<HTMLDivElement> {
  ratio?: number;
}

const AspectRatio = React.forwardRef<HTMLDivElement, AspectRatioProps>(
  ({ className = '', ratio = 16 / 9, style, ...props }, ref) => (
    <div
      ref={ref}
      style={{ paddingBottom: `${100 / ratio}%`, position: 'relative', ...style }}
      className={className}
      {...props}
    />
  )
);

AspectRatio.displayName = "AspectRatio";

export { AspectRatio };
