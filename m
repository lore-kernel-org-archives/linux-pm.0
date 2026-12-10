Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903875;
	b=2OTld4mDoHNAa5iKZKH0MVfB55gHFMPsfEp2k6Rz1KgpgI0PdGo3PFwSTiOqyZ2B7kg0
	 w2H0Nz4AG+MPnVteN6MxtZ1VyJEj5A+Hmysrl0rLmkGhydxOfUQ7BromHjI2xCD+b0kky
	 QyI4QSOFUNEBdeiNLxIjQAzADEMH5lFeHSdWkPRd05dvFskoqwjUrn+aMUGA2zldYhXFS
	 bq6ENiMnYyOoRT3c4cJeLc7yYLniXmIx1pC/QzPLb/WJFb43tTledVhidvXTOHGzGeI3X
	 Q+reqScgd9zC7WgBNbJASozaQrVbrUduti89pNrZ8QEKBNYpKdyNOYW/T9H08s627LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903875;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=IOWRuWnTqxhLzE6H8dci0T+ZO2ypebgYl3OSjuI/yNo=;
	b=lumF+O5l1n+ZYJXyobdLEBuhbeFAoXbi1lIdla2sor9uNIrLGY/PNsZXf8/v3rVA89+Y
	 AVnaQPeUue8C1RoaN5p5I99pBtx1HJRHvKdi/av1UwxFEAynRdd4YVIgU8HG0PMTjRYmp
	 g0MeckqmhQ6ShgPsnrTe4GgNXWvFTvhcH/lDcDcBquqZHGeuXDEZvs/cP6x0Lp2fRiVf/
	 /eAEawmCbHwUDVqGcFMY0BF94tqnUvDbbyG77pKB82PYpHD3Ho5B6fGamPCMi730i4VJA
	 BXco4X5V854DlLjAx29tcXmNLnyh5Xs8Z1vaRGuW9pTS1lvyX4FOSDz6/OueJv/d2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="im5/AtR9";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="452QnO/s";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5474606A331
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5474606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=im5/AtR9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=452QnO/s
Date: Thu, 10 Dec 2026 11:57:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903872;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IOWRuWnTqxhLzE6H8dci0T+ZO2ypebgYl3OSjuI/yNo=;
	b=im5/AtR9saB8tpvC0n8XGOpDoyNqriNFEWHy5Vaf3GRRaVHpp6E4vJTm5RlOioTUWw4hLH
	Z1xQNylQ4X9XUO3wnlhKSnRPJE2U1SskahoGFeFc7Q4lXPbVhQ4/B96SfLSV8FDU43Ij6/
	FLyGPD6Gu+1+77ZHnf2NEx2o/0SWlf5G8SHK22MCCJvT148CGP7O3qIAKzM4y/v6EdfA2g
	OhokTDvBxOJ4uuh90+urZ7XqjHG7DJf/C760VC+egVjkYcVBCVwx7q+WdhtyJQuBkwkMwz
	WPrQb8gJMtkWWwOwp73fKOdsT63oYpd8PsotOkOLMFxdJbbSQOfgqNe/FORzsg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903872;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IOWRuWnTqxhLzE6H8dci0T+ZO2ypebgYl3OSjuI/yNo=;
	b=452QnO/s+XXlC7VPsuL1b04Ds4Njx/bSthhhLeoB/QUngTPxI9Q6UO7HpcKrzBwrYfrEse
	SP5twX8m7ILaZTBg==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: Depend on PM
 for EXYNOS_ACPM_THERMAL
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-2-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-2-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387113.2286038.6240882519864776720.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e5b9a146cade53a2a00f87aeb7879d598c7a9b39
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e5b9a146cade53a2a00f87aeb7879d598c7a9b39
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:19=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL

The Exynos ACPM TMU driver only prepares and enables its APB clock
(priv->clk) from its runtime PM resume callback
(acpm_tmu_runtime_resume()).

Neither ARM64 nor ARCH_EXYNOS selects CONFIG_PM. When CONFIG_PM is
disabled, pm_runtime_resume_and_get() is a stub returning 0 without
invoking acpm_tmu_runtime_resume(), leaving the APB clock gated when
acpm_tmu_thread_fn() reads the memory-mapped INTPEND registers.

Add a PM dependency to EXYNOS_ACPM_THERMAL.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-2-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/samsung/Kconfig b/drivers/thermal/samsung/Kconfig
index 18ab4ff..b879a63 100644
--- a/drivers/thermal/samsung/Kconfig
+++ b/drivers/thermal/samsung/Kconfig
@@ -15,6 +15,7 @@ config EXYNOS_ACPM_THERMAL
 	tristate "Exynos ACPM thermal management unit driver"
 	depends on THERMAL_OF
 	depends on HAS_IOMEM
+	depends on PM
 	depends on EXYNOS_ACPM_PROTOCOL
 	select REGMAP_MMIO
 	default ARCH_EXYNOS
