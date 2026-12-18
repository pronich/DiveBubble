"use client";

import { useEffect, useState } from "react";
import { API_URL } from "@/lib/constants";

type SharedDive = {
  name: string;
  divedAt: string;
  utcOffsetMinutes?: number;
  country?: string;
  siteName?: string;
  maxDepthM?: number;
  durationMinutes?: number;
  photoUrl?: string;
  depths?: [number, number][];
};

// The dive's own wall clock, so the date reads as it did at the site.
function localDate(d: SharedDive): string {
  const instant = new Date(d.divedAt);
  const offset = d.utcOffsetMinutes ?? -instant.getTimezoneOffset();
  const wall = new Date(instant.getTime() + offset * 60_000);
  return wall.toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric", timeZone: "UTC" });
}

function DepthCurve({ points }: { points: [number, number][] }) {
  const w = 358;
  const h = 110;
  const maxT = Math.max(...points.map((p) => p[0]), 1);
  const maxD = Math.max(...points.map((p) => p[1]), 1);
  const path = points
    .map(([t, d], i) => `${i ? "L" : "M"}${((t / maxT) * w).toFixed(1)} ${(8 + (d / maxD) * (h - 16)).toFixed(1)}`)
    .join(" ");
  return (
    <svg viewBox={`0 0 ${w} ${h}`} className="block w-full" role="img" aria-label="Dive profile">
      <defs>
        <linearGradient id="water" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0" stopColor="#1479D1" />
          <stop offset="1" stopColor="#061F4A" />
        </linearGradient>
      </defs>
      <rect width={w} height={h} fill="url(#water)" />
      <path d={path} fill="none" stroke="#fff" strokeWidth="2" strokeLinejoin="round" />
    </svg>
  );
}

function Metric({ value, label }: { value: string; label: string }) {
  return (
    <div>
      <p className="font-serif text-2xl font-semibold">{value}</p>
      <p className="text-sm text-[#536985]">{label}</p>
    </div>
  );
}

// Fetched in the browser: the page stays static and only dives someone shared are served.
export function SharedDiveCard({ id }: { id: string }) {
  const [dive, setDive] = useState<SharedDive | null>(null);
  const [failed, setFailed] = useState(false);

  useEffect(() => {
    fetch(`${API_URL}/shared-dives/${encodeURIComponent(id)}`)
      .then((res) => (res.ok ? res.json() : Promise.reject(res.status)))
      .then(setDive)
      .catch(() => setFailed(true));
  }, [id]);

  if (failed) {
    return <p className="rounded-2xl bg-white/10 p-6 text-center text-white/80">This dive isn&apos;t available.</p>;
  }
  if (!dive) {
    return <div className="h-80 animate-pulse rounded-2xl bg-white/10" aria-label="Loading" />;
  }

  const title = dive.siteName ?? dive.country ?? "A dive";
  const where = [dive.siteName ? dive.country : undefined, localDate(dive)].filter(Boolean).join(" · ");
  return (
    <section className="overflow-hidden rounded-2xl bg-white text-left text-[#0C1F3F] shadow-lg">
      {dive.photoUrl && (
        // eslint-disable-next-line @next/next/no-img-element
        <img src={dive.photoUrl} alt="Dive photo" className="h-44 w-full object-cover" />
      )}
      <div className="px-5 pb-5 pt-4">
        <p className="text-sm font-semibold text-[#536985]">{dive.name ? `${dive.name} shares a dive` : "A shared dive"}</p>
        <h1 className="mt-1 text-2xl font-bold">{title}</h1>
        <p className="mt-1 text-[#536985]">{where}</p>
        <div className="mt-4 grid grid-cols-2 gap-3">
          {dive.maxDepthM != null && <Metric value={`${dive.maxDepthM} m`} label="Max depth" />}
          {dive.durationMinutes != null && <Metric value={`${dive.durationMinutes} min`} label="Dive time" />}
        </div>
      </div>
      {dive.depths && dive.depths.length > 1 && <DepthCurve points={dive.depths} />}
    </section>
  );
}
