"use client";

import Image from "next/image";
import { useEffect, useState } from "react";
import { API_URL } from "@/lib/constants";

// Names the diver in the invite; fetched on its own so the profile card above can stay optional.
export function BuddyInviteText({ id }: { id: string }) {
  const [name, setName] = useState<string>();
  const [open, setOpen] = useState(false);

  useEffect(() => {
    fetch(`${API_URL}/public-profiles/${encodeURIComponent(id)}`)
      .then((res) => (res.ok ? res.json() : Promise.reject(res.status)))
      .then((p: { name?: string; visible?: boolean }) => {
        setName(p.name || undefined);
        setOpen(Boolean(p.visible));
      })
      .catch(() => {});
  }, [id]);

  return (
    <div className={open ? "mt-10" : ""}>
      {!open && <Image src="/images/logo.png" alt="" width={72} height={72} className="mx-auto rounded-2xl shadow-lg" />}
      <h2 className={`font-serif text-3xl font-semibold ${open ? "" : "mt-6"}`}>
        {name ? `Dive with ${name}` : "Let's be dive buddies"}
      </h2>
      <p className="mt-3 text-white/75">
        Install DiveBubble and open this link again to add each other and link the dives you do together.
      </p>
    </div>
  );
}
