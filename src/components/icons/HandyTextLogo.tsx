import React from "react";

// Mooni Voice wordmark (Komponentenname bleibt HandyTextLogo fuer Imports).
const HandyTextLogo = ({
  width,
  height,
  className,
}: {
  width?: number;
  height?: number;
  className?: string;
}) => {
  return (
    <svg
      width={width}
      height={height}
      className={className}
      viewBox="0 0 640 110"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
    >
      <text
        x="0"
        y="84"
        fontFamily="-apple-system, system-ui, Helvetica, Arial, sans-serif"
        fontSize="84"
        fontWeight="700"
        letterSpacing="-2"
        fill="var(--color-logo-primary)"
      >
        Mooni Voice
      </text>
    </svg>
  );
};

export default HandyTextLogo;
