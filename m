Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383055;
	b=OhBf9JeBOr6qfHnLWMD9Visr59Jw4Di/dMC2YLva2emAwF/JtMxjdmhQj/COf/wmVZYj
	 R7faRBHLagAD6+FsnMeuNphKjICM+jynV2PvFNxwkTVr+8jWFC9RKt0C0hcaVlUnIMC6u
	 iHPTaMyLv7Jck1JmqcsBjYn/aJskGMxHQlf7LCIx8NnALoMuFAeCfctNTPFuCqRNJQP90
	 J8zo2aX/ctZVvTZcTqQfAY07+Z6f7yEhYJgjT5+UUheWMwRkONjKSGSs6HV6+7X3iPx6t
	 XQde4oi3ZIvlQFjSBHQkToeV9lg8LIresda5PsRb2HJT0FstVB6zSC4Ui+h7VAy9eOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383055;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	b=TjjiMCGqJO6Sk4wQXaFjJc7RCSGgaikevaB2Q45bA5fyS3Eapyzz3qIDlJAD6ZvyBfQp
	 FUPxBMNA5fCUSh1vI3pRkcF+g7sZw/P0UT8jihIagCDx2Di2ghtDjv4nW1NA3/3d0Cl35
	 WsAadb6R21d5+D0Me5T/fKHiLA0otfZ8E5v03Z4QM+kjq5dowRD44PJeiRCWtEAFhMCKm
	 d2Cx6fb2Zp7ZsiVDqcBnM/nnC0Z3ifEgGxSmHWGD//jgc7yxtyeoukiAEw/bztYiydyTU
	 Ctxrxjnkcnc2MCFRGHR0P9X6nT6AVj/KbfGcEd3gnAH97ROr1pu8T6niDamvoy/x10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=tzldU8vw;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB00606A68C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB00606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=tzldU8vw
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204111732euoutp023c83431fb0801d6bbfdc5fd82f9c823e~uCN5s26W-2390923909euoutp02R
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204111732euoutp023c83431fb0801d6bbfdc5fd82f9c823e~uCN5s26W-2390923909euoutp02R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796383052;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tzldU8vwo0RPgKXvgKHnXzrXmWC8NegGbLFBuRa7ZT2S9DL8qqqjpNE/GdlrjOMf0
	 yN6X2Zo/Mo/aeixX0ZEwjKYGCnjkm1arCImemdD1eprQeF46IZFj7q86vQCRkWcl9e
	 xHNVu/d1CH9AXS/+eQbQvQY/6EaXwGwaTDbZbWh0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111731eucas1p2169b219892268e3f873afbf641dab061~uCN427Fo01491314913eucas1p2L;
	Fri,  4 Dec 2026 11:17:31 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111730eusmtip2fb1f8ade5fc9474dccf73da9ded7982f~uCN371KrV1384813848eusmtip2K;
	Fri,  4 Dec 2026 11:17:30 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v3 2/4] ARM: exynos: Preserve ARM core options across
 suspend
Date: Fri,  4 Dec 2026 12:17:19 +0100
Message-ID: <20261204111722.1354682-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111722.1354682-1-m.szyprowski@samsung.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
X-EPHeader: CA
X-CMS-RootMailID: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111731eucas1p2169b219892268e3f873afbf641dab061@eucas1p2.samsung.com>

Exynos4210 loses the ARM_CORE_OPTION registers for secondary CPUs during
system sleep. This clears the USE_STANDBYWFI and USE_STANDBYWFE bits and
prevents coupled AFTR idle from working after resume.

Save the option registers for all possible CPUs before suspend and restore
them on resume so coupled cpuidle remains operational after system
suspend/resume cycle.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/suspend.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 22d723553f62..6a436c64020a 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -375,9 +375,36 @@ static void exynos5420_pm_prepare(void)
 	pmu_raw_writel(tmp, EXYNOS5420_PSGEN_OPTION);
 }
 
+/*
+ * The ARM_CORE_OPTION registers of the secondary CPUs are not retained
+ * across the system sleep on Exynos4210. The coupled AFTR mode relies on
+ * the USE_STANDBYWFI and USE_STANDBYWFE bits set there, so save and restore
+ * them.
+ */
+static u32 exynos_core_option[CONFIG_NR_CPUS];
+
+static void exynos_pm_save_core_option(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < num_possible_cpus(); i++)
+		exynos_core_option[i] =
+			pmu_raw_readl(EXYNOS_ARM_CORE_OPTION(i));
+}
+
+static void exynos_pm_restore_core_option(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < num_possible_cpus(); i++)
+		pmu_raw_writel(exynos_core_option[i],
+			       EXYNOS_ARM_CORE_OPTION(i));
+}
 
 static int exynos_pm_suspend(void *data)
 {
+	exynos_pm_save_core_option();
+
 	exynos_pm_central_suspend();
 
 	/* Setting SEQ_OPTION register */
@@ -412,6 +439,8 @@ static void exynos_pm_resume(void *data)
 {
 	u32 cpuid = read_cpuid_part();
 
+	exynos_pm_restore_core_option();
+
 	if (exynos_pm_central_resume())
 		goto early_wakeup;
 
-- 
2.43.0

