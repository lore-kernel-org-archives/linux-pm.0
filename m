Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903917;
	b=HRClVrH9ddMHSGRPW3ChVkXA5uG520G9D+B2WXH3g0kkCE5v6y7puQ+X7xavJk0bAie7
	 KM5PbL5rsDW5rW35vRUED2VaetTFF+oH0nwntv3Gq+/QA+BKL4BVjLzRgarPBH28s1lBk
	 xnBVZlB73Whgdlv4bHYNhVPXj5NwRRp7Viu8js6SSsCy+K5FaM81T2cMfEXiZU1Is+gaM
	 +l1wDSZ+2Lieb2Ym0h3+nUgN9dLtFZkPvWQ7aETj0z7qktUWRbPM6fe+G4/KMDvDTiiQi
	 jF6E4ENo89lQQpppFlDm5k7Aqwa3qWYIv4diOqmvYS8VmRTgJcl047HlsKOIL7x339w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903917;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qbZ9trZQDT21TrmEygm/6jdr9JjbJscFYg58s4Mg/rE=;
	b=HZ5VFAUnZQM06mBv3MAqrpTGjSO/QkTf3bnU43E+rz/997zcq7zw2OmWCuMRwCjwZu7p
	 JKhuC5IPZPqj8F4fy/X+VbJR1vBL+s7IHsjimGuoV6gtN21YUaPfAJpXooN0UZt0e18MN
	 gRAUAtM7WWVgPLmxRxjuvz1gLAqNtX/xYlkFmGl6nXGUji0ItLAbkGFpJImyxSedrY81V
	 XFQyNsdvTg4g3h2bMgkYMCPpRLcM1gAkTbikxq9tqGBOHqpdcQNY0T748hL3CYZKoRtZY
	 XADGncZn1UxK87VtM6E+jASEwPxteUumEfe+wxMFblv7dBLzaJQBTRVXsdMxva0UGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HPe32aMK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YvXFA+gn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A451B606A336
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A451B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HPe32aMK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YvXFA+gn
Date: Thu, 10 Dec 2026 11:58:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903915;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qbZ9trZQDT21TrmEygm/6jdr9JjbJscFYg58s4Mg/rE=;
	b=HPe32aMKaGciNN1dQ802hTyTJZfRyaDBoWZoH/670q/EkD3y7VmK0wqx1UhDrvs4NCpM9D
	bPqxbcYU5J2ALqIREEQf9cOQOW7iUb6UGqDWLuBY+huFSziLULsKeDh3kMrrCuKzUTsm40
	258u476gOpECMOcG4HEpl0vGFzBmMuhTSv1/8shOgNseRIe1HXzN0Q5Sbfa6XGyqDxXrkK
	ByAej7aEHID0CZ39eDkPLtcBE0yOgaN4aBG6ZrDTUJe3lRFPc/A1CDeaYYTqA6tiV8SnUf
	F5shtCk1nTMVqj1XIsxII6jnGB7mb/ANPW7twTEvxOWx0uZMDdAHyJ3/Zsa3sg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903915;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qbZ9trZQDT21TrmEygm/6jdr9JjbJscFYg58s4Mg/rE=;
	b=YvXFA+gn7Z/8JSZq+/JOyLgRr037yPnBFyNBKqIUi1rZTlowKVTcWCehO2OKVu9hNOAJT8
	udsmg1M1nPycX8BQ==
From: "thermal-bot for kagaminehaku" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: resource: Add IRQ1 override quirk
 for MECHREVO Jiaolong15 GM5RGEE
Cc: kagaminehaku <blomaway@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261203123607.10945-1-blomaway@gmail.com>
References: <20261203123607.10945-1-blomaway@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690391337.2286038.13099883009553110656.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     b167597f38d5df7a39851a6a0208245995ea38b1
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//b167597f38d5df7a39851a6a0208245995ea38b1
Author:        kagaminehaku <blomaway@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 19:36:07 +07:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 19:48:08 +01:00

ACPI: resource: Add IRQ1 override quirk for MECHREVO Jiaolong15 GM5RGEE

The MECHREVO Jiaolong15 Series (board name GM5RGEE, AMD Ryzen 5 6600H)
has a DSDT that describes the keyboard IRQ1 as Edge, ActiveLow, Shared.
Since the kernel skips the IRQ1 override on AMD Zen, this setting is
used as-is and the built-in keyboard does not work: atkbd reports
"Failed to deactivate keyboard" / "Failed to enable keyboard" and IRQ1
receives no interrupts.

Add the laptop to irq1_edge_low_force_override, like the similar
MECHREVO Jiaolong17KS and Infinity E15-5A305-1M (GM5RGEE0016COM)
boards. The sys_vendor match keeps the plain "GM5RGEE" substring from
matching other GM5RGEE-based boards.

Tested with a patched DSDT (IRQ1 changed to Edge, ActiveHigh) loaded via
ACPI table upgrade, which makes the internal keyboard work.

DMI info:
  sys_vendor:    MECHREVO
  product_name:  Jiaolong15 Series GM5RGEE
  board_name:    GM5RGEE
  bios_version:  N.1.21MRO18

Signed-off-by: kagaminehaku <blomaway@gmail.com>
Link: https://patch.msgid.link/20261203123607.10945-1-blomaway@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/resource.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index e6cf910..2df9940 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -653,6 +653,13 @@ static const struct dmi_system_id irq1_edge_low_force_ov=
erride[] =3D {
 		},
 	},
 	{
+		/* MECHREVO Jiaolong15 Series GM5RGEE */
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_MATCH(DMI_BOARD_NAME, "GM5RGEE"),
+		},
+	},
+	{
 		/* Lunnen Ground 15 / AMD Ryzen 5 5500U */
 		.matches =3D {
 			DMI_MATCH(DMI_SYS_VENDOR, "Lunnen"),
