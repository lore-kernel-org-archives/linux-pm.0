Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903934;
	b=2W7WJGlAHijCbFd2wDPPrOgH8oWRKAQz1O0r1Qmh322ToRek4rczvjebAz0Bm0XVaDzv
	 anvsSynMRnMkQzs1MPGo/pUiFTyTAJkqm7+OQbY9ra5yzJSu6L+dFP3oiu5CyAweHiRzn
	 51obv2DcTyP5swmzeZwoseNaiJAsk5rl/y1ih6x8nhsryoitUlMvoxOuuNCDOruKSHcwJ
	 2JbsrIb82PDWkTVTIskUHiOwAcBtJxmihukMikoPUQy4ZGMbCr2TC3vOawIbpYBuKdyLB
	 HLFHjtDO353Ff8hsny0Ek+e+3fuLRSvYYudxmoqnPzkTziUVfdhwzSF699PKtXmyO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903934;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OL6uvadBb+piUCdvaGWuoks4WXE7iWG0bIawTNBWRG0=;
	b=F8TaGI28cvLwX+GEFKn7LFj3p8CIvD7Mj4zwg2mAV1RX3hHNUTz67TVwjh3/BC05M+QB
	 Rz98kSBjKZCXASqknBT1ZQGCQmUjNF09c7O3M202GfHAk7zH8o1T5zVBwocZikvsfotOS
	 iED0KQTpRNiqS90MuXLPu7p44GyZTXLd0+fBX9oV3qJfz/43kCtNVm4n0iytPqDHM8Izw
	 ZQFOCvBRm/c4CEEVsFrZqALJe8iNFyLLHUoqHn0fbnK/7JwsUkqQRRQO45uRyhCB3eOJN
	 AGR/r+UUrUTwVgv1iWaNZ45EUwjo+nyFhGu/oxLmA5p+apObiJeh+dhceI4LBz+p4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LXm3ELFR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hPNlFD2h;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD98606A31D;
	Thu, 10 Dec 2026 11:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LXm3ELFR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hPNlFD2h
Date: Thu, 10 Dec 2026 11:58:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903932;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OL6uvadBb+piUCdvaGWuoks4WXE7iWG0bIawTNBWRG0=;
	b=LXm3ELFRIJ3WrC3SdUaduoEr6ukJNmB3SlHvyrxTT2i+mK4fN3RQLRvt6UHGE5a8XotUzF
	ASSU8s5WQNyHp2iZ85S8DiK6GIMTKwX9LTRUbvHeVoxkkbdEIPXi26fAvvKN75th3NL3Cc
	BBN5Vd3rAgG6TCkpnOYaDQOpNbU5QCuA0hxva6F+zRAZ0fEAvWeys3ho4UWqvvDSzaRSwf
	O3aon4rnC4koZ/mfK4D6QEXsX/qP6jBtb8mJfDBktGJ4EAXryPvDVM5jyG9qZUlPS4n0lF
	rOaNR3EyIaOEt5jwP7p0R0NyYxMaJu/2rfZlIi3XMvUYp6fMNH+lyqJzW3F0vQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903932;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OL6uvadBb+piUCdvaGWuoks4WXE7iWG0bIawTNBWRG0=;
	b=hPNlFD2hlFDb/ZcUZ3mkmaMJtFQmKeCCz9Ag/hxBBvaXOkDfKN2nxlGe47Hbl10DdFwxur
	ujesiig6Ss9EeiCw==
From: "thermal-bot for Xiuqi Xu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: resource: Do IRQ override on
 MECHREVO GM6XG0X
Cc: stable@vger.kernel.org, Xiuqi Xu <cagedbird043@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
References: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393075.2286038.14472353298139022068.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     78abd53eeb28aa7fbef548bc74fc64bd7568a08e
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//78abd53eeb28aa7fbef548bc74fc64bd7568a08e
Author:        Xiuqi Xu <cagedbird043@gmail.com>
AuthorDate:    Mon, 23 Nov 2026 15:51:57 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 20:12:22 +01:00

ACPI: resource: Do IRQ override on MECHREVO GM6XG0X

The MECHREVO Jiaolong16S Series laptop (board name GM6XG0X) has the
same problem as the Jiaolong17KS (GM7XG0M) already listed: the DSDT
describes the keyboard IRQ as Edge, ActiveLow, Shared, so the internal
keyboard does not work.

Add it to irq1_edge_low_force_override[] to make the internal keyboard
work.

Tested on a GM6XG0X (AMD Ryzen 7 7840H, BIOS N.1.24MRO14) with a DSDT
override that changes the PS2K IRQ descriptor to Edge, ActiveHigh, which
is what this override does. The keyboard works with no other kernel
parameters.

Fixes: 9946e39fe8d0 ("ACPI: resource: skip IRQ override on AMD Zen platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Xiuqi Xu <cagedbird043@gmail.com>
Link: https://patch.msgid.link/20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad7645526=
7e@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/resource.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 0a944ba..e6cf910 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -560,6 +560,12 @@ static const struct dmi_system_id irq1_edge_low_force_ov=
erride[] =3D {
 		},
 	},
 	{
+		/* MECHREVO Jiaolong16S Series GM6XG0X */
+		.matches =3D {
+			DMI_MATCH(DMI_BOARD_NAME, "GM6XG0X"),
+		},
+	},
+	{
 		/* XMG APEX 17 (M23) */
 		.matches =3D {
 			DMI_MATCH(DMI_BOARD_NAME, "GMxBGxx"),
