"use client";

import { useEffect, useState } from "react";
import { API_URL } from "@/lib/constants";

type Certification = { name: string; agency?: string };

type WebProfile = {
  name: string;
  visible: boolean;
  avatarUrl?: string;
  location?: string;
  languages?: string;
  certificationLevel?: string;
  certificationAgency?: string;
  certifications?: Certification[];
  diveCount?: number;
  maxDepthM?: number;
  lastDiveAt?: string;
};

// Same short names as the app; the list of certifications below keeps the full ones.
const LEVEL_SHORT: Record<string, string> = {
  "Open Water": "OWD",
  "Advanced Open Water": "AOWD",
  "Rescue Diver": "Rescue",
  "Master Scuba Diver": "MSD",
  Divemaster: "Dive Master",
  Instructor: "Instructor",
};

function Tile({ value, label }: { value: string; label: string }) {
  return (
    <div className="rounded-2xl bg-white px-2 py-4 text-center text-[#0C1F3F] shadow-lg">
      <p className="truncate text-2xl font-semibold leading-tight">{value}</p>
      <p className="mt-0.5 text-sm text-[#536985]">{label}</p>
    </div>
  );
}

function InfoRow({ label, value }: { label: string; value: string }) {
  return (
    <div className="flex items-center justify-between gap-3 px-5 py-3.5">
      <span className="text-[#536985]">{label}</span>
      <span className="text-right font-semibold">{value}</span>
    </div>
  );
}

function Avatar({ profile }: { profile: WebProfile }) {
  if (profile.avatarUrl) {
    // eslint-disable-next-line @next/next/no-img-element
    return <img src={profile.avatarUrl} alt="" className="h-[76px] w-[76px] flex-none rounded-full object-cover" />;
  }
  return (
    <span className="flex h-[76px] w-[76px] flex-none items-center justify-center rounded-full bg-[#1F7A63] text-3xl font-semibold text-white">
      {profile.name.charAt(0).toUpperCase() || "?"}
    </span>
  );
}

// Fetched in the browser; the server sends only the name unless the diver opened their profile to link holders.
export function DiverProfileCard({ id, onName }: { id: string; onName?: (name: string) => void }) {
  const [profile, setProfile] = useState<WebProfile | null>(null);
  const [failed, setFailed] = useState(false);

  useEffect(() => {
    fetch(`${API_URL}/public-profiles/${encodeURIComponent(id)}`)
      .then((res) => (res.ok ? res.json() : Promise.reject(res.status)))
      .then((p: WebProfile) => {
        setProfile(p);
        onName?.(p.name);
      })
      .catch(() => setFailed(true));
  }, [id, onName]);

  if (failed || (profile && !profile.visible)) return null;
  if (!profile) {
    return <div className="h-72 animate-pulse rounded-2xl bg-white/10" aria-label="Loading" />;
  }

  const place = profile.location;
  const lastDive = profile.lastDiveAt
    ? new Date(profile.lastDiveAt).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" })
    : undefined;
  const certifications: Certification[] = [
    ...(profile.certificationLevel ? [{ name: profile.certificationLevel, agency: profile.certificationAgency }] : []),
    ...(profile.certifications ?? []),
  ];

  return (
    <section className="text-left">
      <div className="flex items-center gap-4">
        <Avatar profile={profile} />
        <div>
          <h1 className="text-3xl font-bold leading-tight">{profile.name}</h1>
          {place && <p className="mt-1 text-white/75">{place}</p>}
        </div>
      </div>

      <div className="mt-5 grid grid-cols-2 gap-3">
        <Tile value={String(profile.diveCount ?? 0)} label="Dives" />
        <Tile
          value={profile.certificationLevel ? (LEVEL_SHORT[profile.certificationLevel] ?? profile.certificationLevel) : "—"}
          label="Level"
        />
      </div>

      <div className="mt-3 divide-y divide-[#E3EAF4] overflow-hidden rounded-2xl bg-white text-[#0C1F3F]">
        <InfoRow label="Languages" value={profile.languages || "—"} />
        {profile.maxDepthM != null && <InfoRow label="Max depth" value={`${Math.round(profile.maxDepthM)} m`} />}
        {lastDive && <InfoRow label="Last dive" value={lastDive} />}
      </div>

      {certifications.length > 0 && (
        <>
          <h2 className="mt-6 text-lg font-semibold">Certifications</h2>
          <ul className="mt-2 divide-y divide-[#E3EAF4] overflow-hidden rounded-2xl bg-white text-[#0C1F3F]">
            {certifications.map((c, i) => (
              <li key={i} className="px-5 py-3">
                <p className="font-semibold">{c.name}</p>
                {c.agency && <p className="text-sm text-[#536985]">{c.agency}</p>}
              </li>
            ))}
          </ul>
        </>
      )}
      <p className="mt-4 text-sm text-white/60">Shared by the diver. DiveBubble doesn&apos;t verify it.</p>
    </section>
  );
}
