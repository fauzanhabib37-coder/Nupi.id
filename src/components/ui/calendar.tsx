"use client";

import * as React from "react";

// Simplified Calendar placeholder
const Calendar = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className = '', ...props }, ref) => (
    <div ref={ref} className={`p-3 ${className}`} {...props}>
      <p className="text-sm text-muted-foreground">Calendar component</p>
    </div>
  )
);

Calendar.displayName = "Calendar";

export { Calendar };
