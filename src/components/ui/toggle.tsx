"use client";

import * as React from "react";

interface ToggleProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  pressed?: boolean;
  variant?: 'default' | 'outline';
  size?: 'default' | 'sm' | 'lg';
}

const Toggle = React.forwardRef<HTMLButtonElement, ToggleProps>(
  ({ className = '', variant = 'default', size = 'default', pressed, ...props }, ref) => {
    const baseStyles = "inline-flex items-center justify-center rounded-md text-sm font-medium transition-colors hover:bg-muted hover:text-muted-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50";
    
    const variants = {
      default: "bg-transparent",
      outline: "border border-input bg-transparent shadow-sm hover:bg-accent hover:text-accent-foreground",
    };
    
    const sizes = {
      default: "h-9 px-3",
      sm: "h-8 px-2",
      lg: "h-10 px-3",
    };
    
    const pressedStyles = pressed ? "bg-accent text-accent-foreground" : "";
    
    return (
      <button
        ref={ref}
        className={`${baseStyles} ${variants[variant]} ${sizes[size]} ${pressedStyles} ${className}`}
        aria-pressed={pressed}
        {...props}
      />
    );
  }
);

Toggle.displayName = "Toggle";

export { Toggle };
