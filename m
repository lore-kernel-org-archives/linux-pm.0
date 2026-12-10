Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903876;
	b=sUYDUzziWtOFZAoNRZOUatkKV7KNAtY2GhzuKXTIJOOhfr7cVzYRi6BaOVZrgX8MoiD+
	 UFADXOlbEEesX+2l5KEbjUE8139irWj7198csDKmrF0Dd8LWvyfo6MeBW9zNiSS8yYKHK
	 VF2HGL1/6/sYp69ntLyM9q/F3PZUH3TZQQSKbSBpM8EBRS8egrXPjbLhRq6a71cl8ptSk
	 U5G/trMsUHiqoQqrx4liGXpC2q05wBGNQ4s7kre2BC3CVImU0oyCoxotiCATPuyNJ5TTy
	 yfpTGVMplpx9Lu0wVHRpyhYXEZbUphpDjgj3kSCKm1zkIkOOnimlDpaHsatFt+pEQLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903876;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cO1ksIuWYfA2YnrVAr1cZ2MbI5yS/WKkBixOr0VGv5Q=;
	b=bPkpmDbS/F6dooC5Tu1H84zr1XEuIjhiOOBfNrxH5WC0tzkAY8DUL4j1DIiIL3aQwSNU
	 ajcC2bqJKs/tALwewmmfMp2X/Lenjcjv2moDnJcEMkDMUCZ0bX3QGrcGXsJqu4qltyqLi
	 JDkEGYZp7M/LSgisyz8UYmY3P8JhXS5j8gwG57GhlUCUuPhYUv9HOHOhm4sd4DeFcLIEl
	 pDfA07pAOgV2mftkfRqN+nEuRk59xV8zAgrD4S+DgAoaZuiomIrmKoakcO2U9QMigvirF
	 8C88pjICWKENcSKs93zO14Xl1Qerv20pUPZ6mA4A0u06GuUtjNR8/XTrh77dvxPioIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n0nTburf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="ob0LnxP/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6429606A331
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6429606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n0nTburf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ob0LnxP/
Date: Thu, 10 Dec 2026 11:57:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903874;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cO1ksIuWYfA2YnrVAr1cZ2MbI5yS/WKkBixOr0VGv5Q=;
	b=n0nTburfUZPpieadKk+IgM3lRoVatqHJv8EZ5Pl4PS0iO7pBwEiXhewiGhOviRetbeZ9fN
	hHR9AoXNUYeojk1NraHSafPhhxFl+JUMU2ZmdMdfl/ovZSHQzqGGWquwZWfZV05i2rIg7d
	E+/E5WLrq67IQ2PiOMeIup/KNZ3cDaf67kaaneVFv99S6B53LcKTiPPZQOapleUWTj3VhW
	9AghK75aBpiwHmMJ9B7573b+UTIY3h14eSHFxwYIwYSSV6cCQBom1AUEBq03GZF+QVXLru
	l3acejUKrOGp1HvhIQBnnaUS2VFTX5vyPxPAUNEGK36bEupKFtL4Up0g2R2dvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903874;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cO1ksIuWYfA2YnrVAr1cZ2MbI5yS/WKkBixOr0VGv5Q=;
	b=ob0LnxP/YHYd3Ae4+9pRHJzHJlToES3FUHW3j29ZaG7vsiXGEgyPjOAh9DR0PYvIYWDDRZ
	MUD8GOuBrHPTJZAA==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: Select
 REGMAP_MMIO for EXYNOS_ACPM_THERMAL
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-1-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-1-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387265.2286038.10128200416336968845.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     185ea6794f3fbfad7ddf0be78be4a53e6e7317ec
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//185ea6794f3fbfad7ddf0be78be4a53e6e7317ec
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:18=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMAL

The Exynos ACPM TMU driver calls devm_regmap_init_mmio() in
acpm_tmu_probe(), which requires CONFIG_REGMAP_MMIO.

When ARCH_EXYNOS is enabled, REGMAP_MMIO is selected transitively via
EXYNOS_PMU. However, both the Samsung thermal menu and
EXYNOS_ACPM_PROTOCOL allow COMPILE_TEST builds with ARCH_EXYNOS disabled
(COMPILE_TEST && !ARCH_EXYNOS), where nothing in EXYNOS_ACPM_THERMAL's
dependency chain selects REGMAP_MMIO, resulting in build failures when
REGMAP_MMIO is not enabled by another driver.

Select REGMAP_MMIO under config EXYNOS_ACPM_THERMAL.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-1-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/samsung/Kconfig b/drivers/thermal/samsung/Kconfig
index f63eeae..18ab4ff 100644
--- a/drivers/thermal/samsung/Kconfig
+++ b/drivers/thermal/samsung/Kconfig
@@ -16,6 +16,7 @@ config EXYNOS_ACPM_THERMAL
 	depends on THERMAL_OF
 	depends on HAS_IOMEM
 	depends on EXYNOS_ACPM_PROTOCOL
+	select REGMAP_MMIO
 	default ARCH_EXYNOS
 	help
 	  Support for the Thermal Management Unit (TMU) on Samsung Exynos SoCs
