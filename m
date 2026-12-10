Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903991;
	b=x+tuJktX93zd3t+6T+ABVsdRrZ/RdTYboVwA2d0WgomzIlxEx45/jHIwmRBfhrZMd2n8
	 PUWJtXjYQ0edA5AiH3IhCoPowD++YKNViIf8oR71863GO3ppTA5H2lswppSNKUVRVq9ng
	 FIs7o/XSu5JscG7aVLQonkoKsSzOFape/6ds8G6yGR4MNuRvExJirJNVzaNTYhCDqYZ4k
	 FnZhp2ukXyuxL2P1xKlP89jdxBuEX3gvRPrsh7LSKgDErUatKYfJmY7l6n8jC6u9dxvWX
	 we9KbnOqbtZo91JH5N5/Kc8vIH+3+Wy0xuKomzRfHNcNz4YvpOdnjZGP/xqPGpRRNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=poWCtFGYQMjtSBW0hZTyO8XNPMubaLpY73R+QXCrjiM=;
	b=k2RGoaiYKgN5l8fyARKSWSVIsvc9tBtka3LltcTOPn/kZQgJoHcw5mglQC0y1hWaftO9
	 wZY/rrb1fIznXfq99D9ffOx2vEcPDg8Sx1YZg8UfFUkkAnNPfnpP29bGGYO2DInlzUvsl
	 W/38abtk6e/la7ycUGRxcMG/rznj8cxI0J808FkmEt4RjBIcSOAnPLuxlghaaqLj7jqJ+
	 VIHNC8mmv4xn8C1wcbfGdq/D11yf3wxrsKlQAAdsWTcqvgt8mGZh5ypNmZUOSjvMzQzMl
	 0s6rILqmZHd8QJE7CVWslNDTEKsELsHHyq3SydJToEWvZlqwlKwnwgJYS4bR73CvgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=k3QD1SPk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0MwiCwej;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128EB606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128EB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=k3QD1SPk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0MwiCwej
Date: Thu, 10 Dec 2026 11:59:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903989;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=poWCtFGYQMjtSBW0hZTyO8XNPMubaLpY73R+QXCrjiM=;
	b=k3QD1SPkoHImpHtwcfn0rBfB8o/L0wuDrvzBn08Sffs+1Qe5PFAgQVPN6CGCBVOnxHYp2d
	rNwuskfMG/ksNtSFwOJcVK0qn20O+hanwGJV0K1CLbTfksy96+wnxL3U4vaagr8IbC63U3
	cX5OGyIC0SvJFM3ZAGzt6Gml/GV3FfC30t0AePIb9/uasgTeyYPeGj9ItcUm41uWhztm/k
	liXvSQ6XAP4W3XslOei6JU2Db5e7qq0A6/wqdyv4h7YMLAmwDGNUo1IKT1vGdFqYXH9qc0
	H7yTF7aLXItoQX/fSgdTRMVF/XD+LV9VT6CEIVAcL21J5s7ZJ1hOWdlNFT+wFw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903989;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=poWCtFGYQMjtSBW0hZTyO8XNPMubaLpY73R+QXCrjiM=;
	b=0MwiCwej3njSAouLNgQ45dESOHpBxE2Xac97etzCObZyQ6NunH8/zvhHrxE7LX7St3zfis
	LPAXGOSIE0EVGSCA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: events: Add missing event mutex
 to AcpiEvClearGpeDispatchByOwner()
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C8fa96a3a40ac4e7f19679ace75ab3ccde1517bfe=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C8fa96a3a40ac4e7f19679ace75ab3ccde1517bfe=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690398812.2286038.14389433010499679915.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     ec725d1bc3be3f3c9dc2244b5cad66ffb8ee4d4a
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//ec725d1bc3be3f3c9dc2244b5cad66ffb8ee4d4a
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:52 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: events: Add missing event mutex to AcpiEvClearGpeDispatchByOwner()

While AcpiEvClearGpeDispatchByOwner() holds the global spinlock there
are other GPE related functions that work on GPE blocks and they acquire
the ACPI_MTX_EVENTS mutex.

Acquire the same mutex around handling GPE blocks to avoid any races
between the different functions.

Link: https://github.com/acpica/acpica/commit/fa543fc1bab6
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/8fa96a3a40ac4e7f19679ace75ab3ccde1517bfe.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/evgpe.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/acpica/evgpe.c b/drivers/acpi/acpica/evgpe.c
index 93e205c..f748055 100644
--- a/drivers/acpi/acpica/evgpe.c
+++ b/drivers/acpi/acpica/evgpe.c
@@ -576,6 +576,11 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 		return_ACPI_STATUS(AE_OK);
 	}
=20
+	status =3D acpi_ut_acquire_mutex(ACPI_MTX_EVENTS);
+	if (ACPI_FAILURE(status)) {
+		return_ACPI_STATUS(status);
+	}
+
 	flags =3D acpi_os_acquire_lock(acpi_gbl_gpe_lock);
=20
 	/* Walk all GPE interrupt blocks */
@@ -629,6 +634,7 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_owne=
r_id owner_id)
 	}
=20
 	acpi_os_release_lock(acpi_gbl_gpe_lock, flags);
+	(void)acpi_ut_release_mutex(ACPI_MTX_EVENTS);
 	return_ACPI_STATUS(status);
 }
=20
