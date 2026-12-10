Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918467;
	b=TMkyBxhHJ8i70sYAeBJFekaLQH8o1aNj8LmlpeV+FBIoV55EGBrYEqNdWWw+Ie8ycgYE
	 WnWVI1pze/sznkyurptwcziv7yk9XtfguNKCtPUcZJSuP5+V59Zxt8ThDMB0VNetzzO8g
	 85Sx+euard/Rwe50VkG1lTMvTazWQrZg6Q66a8VZ9YnNGfiaPxv9V1/AJnYdJSkpiYNnL
	 jpWroqR0Yb5KrYRHQ37qR3os0Y6N+CHcnYNxPRMwAbyFHkRHprAMBGquso+48MWDAN6py
	 J1cVUu9UoeuHvPWf2sJbvDTWriusXCKQc6/8QPD7EZFxoCvWfKxRegJHMbULZEKG8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918467;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=diZHva2GeL/1ux4TOmQC2eF+nVOeQHsRjEKTu8ur/P8=;
	b=YyRkh0ebg8UBTqZcAdIRz45Eq7QYYiZHcQ+ZobhZb03Zf8bIctR5+r78XpWTnTGeBj/N
	 +Rgar7BJu61YfV0Fut1vF2tepGEB+dPJSVskvlUE3E+3X+A7ReUfH9/dgIrvp9+j6j06D
	 4gYbQTPWuNALJeW5Vm2OfC5w3XR0mj3PGJf0LCPOPPppqmvSQMSAMMQm7xNOTj42ONWy4
	 lojDhqnnOITpA/kJ6nKKGSQ+1g4g7k9L4TIf6jiQ+KnTzDNig1SeAW5orp8EzAaWNm3BI
	 AGw6i5QBb4cgSq17TZJDMoG17p7XLtOzM7dvSIzgBEV/6IJrmTbYbwr4rClQKnzSE9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hPkhipRN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xuE7IH4w;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25200606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hPkhipRN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xuE7IH4w
Date: Thu, 10 Dec 2026 16:01:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918466;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=diZHva2GeL/1ux4TOmQC2eF+nVOeQHsRjEKTu8ur/P8=;
	b=hPkhipRNTcvE2KKB5B/dlCo9yzCIl7vFbrIvP99lkwN+s4x6421WrYLbb+dZFN9/6YfPUh
	RBqCFjqVn6zU1bLm+Y2jiYFYw6ULAYJ+hSsh3fIJQ4ZCG3UEtzv6o/mK8i4EZHNyzbshUS
	FvVJcbQDl/Qc+1zkEvXBYjSF4GuAt0lp2Tse9f5vEj/FV+LMMSbRJYopEnr+9zVSqjGCu2
	re98fwz5YsMDyM4ATVrcmU3t7wrf3I2onEhN3f0zXaSlFjEOx7l5IBaIPSlPcp8Gq2TV9R
	HRuu/MZ11KmDrLGv/Po6zejXIV8MQtsYCOqoCENaMLdCaVhcUQd5sPh9CJnTOw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918466;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=diZHva2GeL/1ux4TOmQC2eF+nVOeQHsRjEKTu8ur/P8=;
	b=xuE7IH4wqStD/xa7Aht+vnR1AI34fnFzMAsFBuNHpIKdM/33301TSX8yLAZW0arHGnsvB3
	1bKQUOYTHimt5jDQ==
From: "thermal-bot for Magnus Leatti" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: intel_pch_thermal: Add
 200 series PCH-H device ID
Cc: Magnus Leatti <magnusleatti@kernelriot.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261118155313.2067857-1-magnusleatti@kernelriot.com>
References: <20261118155313.2067857-1-magnusleatti@kernelriot.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691846381.3153827.7500353467363102085.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     26c946b01198fd9eb381eeff22418e70eda03140
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//26c946b01198fd9eb381eeff22418e70eda03140
Author:        Magnus Leatti <magnusleatti@kernelriot.com>
AuthorDate:    Wed, 18 Nov 2026 12:53:13 -03:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 20:22:13 +01:00

thermal: intel: intel_pch_thermal: Add 200 series PCH-H device ID

The PCH thermal sensor on 200 series boards (Z270, Z370, X299, ...) is
8086:a2b1 and it's not in the ID table, so these boards, including mine,
get no PCH temperature at all. The 100 series (Skylake) and 300 series
(Cannon Lake) are there, Kaby belongs perfectly in between, I see no
reason to not have it there.

It's the same sensor. Intel's own datasheet (335193, chapter 21.2) has
the register layout the driver already uses, so just add the ID and
point it at PCH_BOARD_SKL like a131.

Tested on an ASRock X299 Taichi, Kernel @ 7.4-rc3 with this patch. The
driver loads by itself and the BIOS already turns the sensor on, so it
just reads it. The zone shows 66=C2=B0C / 115=C2=B0C Crit, the readings look
correct.

Adding the ID has one more effect. I am not going to call it a side
effect but more, an intended effect? AFAICS these boards were just
missing the s2idle cooling delay that the 100 and 300 series already
have, and now they get it. X299 usually runs above the 50 C threshold,
it would wait the full 60s. Meaning that the wait *WILL* be present.

The reason I am saying it *WILL* be present, is that I could not put
this specific box to suspend, due to the GPU not allowing it under Linux
and X299 not having onboard GPU on the CPU. But I manually followed the
path (intel_pch_thermal_suspend_noirq()) and it seems to be precisely
what will happen.

I am not the first to notice this. Henry Bent put a patch in bugzilla
back in 2024, and Jean Delvare asked about it on linux-pm last year.

Link: https://cdrdv2-public.intel.com/335193/200-series-chipset-pch-datasheet=
-vol-2.pdf
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D219197
Link: https://lore.kernel.org/linux-pm/20251222154444.496284d9@endymion/
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
Link: https://patch.msgid.link/20261118155313.2067857-1-magnusleatti@kernelri=
ot.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/intel_pch_thermal.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/thermal/intel/intel_pch_thermal.c b/drivers/thermal/inte=
l/intel_pch_thermal.c
index 074bc8c..7d88036 100644
--- a/drivers/thermal/intel/intel_pch_thermal.c
+++ b/drivers/thermal/intel/intel_pch_thermal.c
@@ -24,6 +24,7 @@
 #define PCH_THERMAL_DID_WPT	0x9CA4 /* Wildcat Point */
 #define PCH_THERMAL_DID_SKL	0x9D31 /* Skylake PCH */
 #define PCH_THERMAL_DID_SKL_H	0xA131 /* Skylake PCH 100 series */
+#define PCH_THERMAL_DID_KBL_H	0xA2B1 /* Kaby Lake PCH 200 series */
 #define PCH_THERMAL_DID_CNL	0x9Df9 /* CNL PCH */
 #define PCH_THERMAL_DID_CNL_H	0xA379 /* CNL-H PCH */
 #define PCH_THERMAL_DID_CNL_LP	0x02F9 /* CNL-LP PCH */
@@ -372,6 +373,8 @@ static const struct pci_device_id intel_pch_thermal_id[] =
=3D {
 		.driver_data =3D PCH_BOARD_SKL, },
 	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, PCH_THERMAL_DID_SKL_H),
 		.driver_data =3D PCH_BOARD_SKL, },
+	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, PCH_THERMAL_DID_KBL_H),
+		.driver_data =3D PCH_BOARD_SKL, },
 	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, PCH_THERMAL_DID_CNL),
 		.driver_data =3D PCH_BOARD_CNL, },
 	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, PCH_THERMAL_DID_CNL_H),
