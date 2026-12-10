Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903963;
	b=L6am48YJBPUGeVBuewPkvtTUwmXF2k+Mjy6jYC5x8Hz9qEku/Qqdo7M1lkPibL4FeAlZ
	 D3k7aDveIKDm5QI8N0kiPtrT8B28/NsRip4/o2YT16AL4g/nAXWy2ktShTt2pAP8lHztB
	 OPUHR1OMvMATjMVTJqFw7ItHoGnWoXfc0RNbPw8xgUQsYtBrHqLuL8y/VCdPDzrnLtAet
	 QJ/DU5mfqzHxbgK9fyyIhbi2EKgyl/QX/Guq2F97gqLgyB548Nj5JAw2py+uXqPIEtk/C
	 nK8VMsgFPD/7YsBlkAbRcf52MjH7WPidfr0baQ7TMcLgIG4qB4L/Ry0SkV1Ed+fCAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903963;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ftlq16Bxg4owlaSPPQVJp+MfepG/TaclfPEzMP4zh/w=;
	b=Dcfxoz3zIcXmAABTtog7jMbHoHvZ9ymYggasToYg6fjLbYYCY3gEv7xZaMgcgKWyMa1e
	 rFQ52jPV2oTBznSM+HcmoKj7pK5oBa0TF4e+Dlxh7rCQL9aQOTgmUWGiahgtRbYtRus3x
	 vWvtExl9WZIcXNS1awpIGv8F/175svvxj+nAfnjeCLxJ1wo43vRi+1KOX120FFLsl/vDn
	 ECN37k7QrhNGQNzj+Z4fI78LXC8vPPz5ErvWW2HTUSBfMBz7/eCjuiWHfq7kEy/WNN+nK
	 d8z+QVwVVLF+MFcOEtKeAAfoZZwCTH0o7f1CM0I11IyBOtxBuWYN0e+Dr+qjy8PKyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FUs9QP6W;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6xiUt938;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89F9606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FUs9QP6W;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6xiUt938
Date: Thu, 10 Dec 2026 11:59:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903961;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ftlq16Bxg4owlaSPPQVJp+MfepG/TaclfPEzMP4zh/w=;
	b=FUs9QP6WqFQIsUdlnouxkzgnHwEdyWiDo8j6C59v8SPtCfcCH2Uu9Ot3djhxdktSIrnvEH
	TbIXVXpQh4bAikSt0T5V9ycvEZXGHpfR57B6iiKKS8heur/deuhq5LN+uSsn2mq0zj8e4b
	/DFl5xAqNHxsnPqH5iuUcpVRRUSFCXkwYSNzK0KZDh8hGks+QhuCjMLkNOrLIzMEgeUBQf
	AKrJ9Z32rbzNnYjxtuDQGe+eLCGE12GXuJkEX9S6+RouCnfufY1W98psZpBb3hORtWjndJ
	mFYJBVX2j1DNY/lGpMfslcBZGMyaaYA9V1hZFppJ6LRuh3QT6R81gXf8aIdE6w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903961;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ftlq16Bxg4owlaSPPQVJp+MfepG/TaclfPEzMP4zh/w=;
	b=6xiUt938v7epSyZo0Fz+TTV5ATUA+5f8zRksAC63KjyX5W+NuG8pZO8wUYWL9OWCwZ797N
	bgQG/8TOgIADzuDw==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] ACPI: fan: Adjust driver removal code ordering
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Armin Wolf <W_Armin@gmx.de>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <3445012.aeNJFYEL58@rafael.j.wysocki>
References: <3445012.aeNJFYEL58@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395979.2286038.16201671192911524050.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     686c678f0a2efea584fc046c2b14d9fa082c9a14
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//686c678f0a2efea584fc046c2b14d9fa082c9a14
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:08:48 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 15:15:08 +01:00

ACPI: fan: Adjust driver removal code ordering

Change the ordering of acpi_fan_remove() code so that it reflects the
ordering of the rollback path in acpi_fan_probe() where the sysfs
attributes are removed when the thermal class cooling device is not
there.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/3445012.aeNJFYEL58@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/fan_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/fan_core.c b/drivers/acpi/fan_core.c
index d4f1d9a..d000bf0 100644
--- a/drivers/acpi/fan_core.c
+++ b/drivers/acpi/fan_core.c
@@ -560,10 +560,10 @@ static void acpi_fan_remove(struct platform_device *pde=
v)
 {
 	struct acpi_fan *fan =3D platform_get_drvdata(pdev);
=20
+	thermal_cooling_device_unregister(fan->cdev);
+
 	if (fan->has_fst)
 		acpi_fan_delete_attributes(fan);
-
-	thermal_cooling_device_unregister(fan->cdev);
 }
=20
 #ifdef CONFIG_PM_SLEEP
