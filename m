Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817200;
	b=aU9z1QNKXtyK2Nq4keP88nRTZuamsCUTAWU2aJpE9o5M/Rm3RX3O6aCJOFUOFoRezsEX
	 /cvNOM2LoWmGJhf8/mmmw3IFv+nQ3q/q+SMXq2QGxMQKI+36xgRbF3/tj3ylHZCIZ6dVx
	 HUNU++k0rscxQT7wpMmaF4LwmQ52oX1JJK4pz8XSYc8wbjBMmkgiysP+H8vV06srEmi8f
	 VirlpBglaOXAOgYcsZjU2fZotBmL0baWh22MPYuC9gTxPqo/FyjP/lMxPqeem/BcLpgiq
	 Wekhgf50NGSUE+zuDp/eLNqGl/dqMOjShE9u43T7vyJAZaik/bTghRsLhJxml6icYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817200;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=5ool4p2DpvvEfXpevNP/EYp6NNFvXyOuo2gN7f1lZXE=;
	b=OInAwEsbVE5y+Scix1mwtHvj0xR1LBqZ7M6fZ8njSsei16dv3Hn6Q8C3SvZL3GvU7yR+
	 /ASCAhDdj10DaYQjAdch0aW/oB2MkdV4Xr9/sq5hn7acNnAqhbLt6q9UCFvplzFAiO7zG
	 P4N/T6gnXZEyqXIfltQJLGj49t7v/I377enV30qWXJ0BQrGaXgRCtreRbpqP4Ly2RJvcn
	 u8UD894FT9sHPugJBo5Y4VwiT6dCXsF4yoonMaSQyfmkcho9sDHEs5Twhi3Q0SyGPPkqo
	 gN0P8eWm+6ggEbJ+kvTYtsUiJ7vL1mx+n/sfWMLiEAT6b1VFLqSTL75CH1SWiyjN+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=raaBXCD6;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4B4606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4B4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=raaBXCD6
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209115318euoutp01f3e845651d9b206b83c042d53be25184~vk7jG-Kwp1989219892euoutp01R
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209115318euoutp01f3e845651d9b206b83c042d53be25184~vk7jG-Kwp1989219892euoutp01R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796817198;
	bh=5ool4p2DpvvEfXpevNP/EYp6NNFvXyOuo2gN7f1lZXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=raaBXCD6NdYUHsQTWRzTslL+vePg2A2nKzCxWFSQOIuKgRVCNzk4Onejx6oWLjjGb
	 NCEoXjrrJgQlHmGhUECQ6sd26Bm4WG+zmGpOLjh2Flhy4wInmcKiAe6pk6vzLZwTEC
	 GtQCiBEcPTSZmg1KFY933p8vhoSdmhfBCNL9tfes=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209115317eucas1p213921433fecb7164eae435d59adcfc84~vk7i3ZPga1128111281eucas1p23;
	Wed,  9 Dec 2026 11:53:17 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209115317eusmtip1b5068a106f6c6a38e1c391012d429b75~vk7iQTsGr2713927139eusmtip1K;
	Wed,  9 Dec 2026 11:53:17 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v4 2/4] ARM: exynos: Preserve ARM core options across
 suspend
Date: Wed,  9 Dec 2026 12:53:00 +0100
Message-ID: <20261209115304.2507207-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209115304.2507207-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209115317eucas1p213921433fecb7164eae435d59adcfc84
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209115317eucas1p213921433fecb7164eae435d59adcfc84
X-EPHeader: CA
X-CMS-RootMailID: 20261209115317eucas1p213921433fecb7164eae435d59adcfc84
References: <20261209115304.2507207-1-m.szyprowski@samsung.com>
	<CGME20261209115317eucas1p213921433fecb7164eae435d59adcfc84@eucas1p2.samsung.com>

Exynos4210 loses the ARM_CORE_OPTION registers for secondary CPUs during
system sleep. This clears the USE_STANDBYWFI and USE_STANDBYWFE bits and
prevents coupled AFTR idle from working after resume.

Save the option registers for all possible CPUs before suspend and restore
them on resume so coupled cpuidle remains operational after system
suspend/resume cycle.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Cc: stable@vger.kernel.org # 4.4+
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

