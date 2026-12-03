Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318261;
	b=jO+D+crSbCT1QOb1lNlkp5gAeKPRj2DMiQ15f1WkoJG7QG6+GSBN1dgWaxYSk23QDniA
	 IhI2pKK1ORqMUBuwBX0gCG1uOg57mYiarSxtnbX50PdP1VA4VNnDcmJtNdnoNhGX0GnML
	 /B2/IpcyL8mdydkQaApKN1+LDuLa0YHBOZ7IhRVeq0jKCIb21EX5rvAoNWYmRpbTMjefw
	 E5Zx//olnfUAuEbiwTm8jUVE/jOkiU9wPWlKLYoX49bs99uErGUJJkPbezwqs4x8gfSlA
	 2M0hexG5Rd9uBvBSFYu7aU/M2QbI31qw0FU857oWcZI2+uvc+QXeTrpL2SGBxabE1dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318261;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pjgC4Ra7+emEjKuM0vzX5a8GGg7g4F1BBze4C4N7PWI=;
	b=0q+8OgJExVSMMBPl8pvqJfvyRSBkd0NSOK3JTQWsY4tNARMCbnM9QYCWt9BcGECROpC0
	 60/5qAkFmAyuyeERlKa/lKSkudvtFOtoaVELbJOQKGP8BwD0TK3HySSoVReXs/4F0uXPZ
	 /Y+e/2qmNYGYl4jpT3GQbcaePgVCvzE6fu/+GTiSaFBRI2Fpq79Ot9B5rn3/VuMcdYL7h
	 3MxxgNz0IAkr0AN2cwpyxs+xerrfR1vIVRWJBRcqwhES5sRHMe4rUGbLOouv+h2dnf8ho
	 p8K6mjeIjfkBMpqGey7HIDkAmRz25Rne+BuVsriqAmtSwaCx9DCvO1AK4iuOk+C107Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RUJLl7Kc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.9
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013009.outbound.protection.outlook.com [40.107.159.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D20B606A6AD;
	Thu,  3 Dec 2026 17:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D20B606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RUJLl7Kc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mL1+ftJkMM1VNEK7ooro78O7H06I9PxEc2ujNzkp6hEwKIf4GTKRsHGBW+NV4HJcL/dSQj3s/t+iEKj0IOpm+mPnWhLF4+TU2bSlN5Uz3CjkbsXFmBaosqPD6qh7+QpuidYXCK7UnMsxqVIfUtapqbci7jUoMefpQkUoiETSemjFL7OllrS+Ew9ktGPhj/uZVZAUo7y5aSRCx7vGK5789OaKWVY6YjBNi91f0igpYMmLlqtHZt4IX6YEBwMxwYTGQdfHjy0obWfgRvvn/bifKk846/8C0PM0x9VPA+LJ3FpvDUehz7WlG/xMLGRyem5X4KvHOwlrDIGcvngrqmBOYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pjgC4Ra7+emEjKuM0vzX5a8GGg7g4F1BBze4C4N7PWI=;
 b=A76Si1ZQlD7LmqNlKGzoTsUHx409xtW/ln8R1SSmuRyF2LHg7fEssndOeiftQIAq/QkoM0mwcfSQhTx1tRQFgBE9cI1aG1rxu9yzXmGRcD1RjVJEu42pFD9m2Y90+FG51U40BqJvxHJLGvBEraoortcO00EnjWC4EQWwh8zRRttsBDhtISVi/FT+XNzXKqLCr6l9BfYdGZKOk2Ce4g7LTUT1SD6MwwUkVZxTNFT/9Uu6iXbGInUKiTZK/9ga2g8/D1KmcdecCuWzBKbBErzsolSnNQ9KGJw8rFPA/rBWp5ZSKPwysQuCYmCTCH6LlKwEf5v0CsSfs+9/oTY9eTLuWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pjgC4Ra7+emEjKuM0vzX5a8GGg7g4F1BBze4C4N7PWI=;
 b=RUJLl7KcN4LmDADncOm+RcF31UCTKapZVvzI9dxOPA4jBH1LKJ3I5ks4nFxShGkLxaS3fptVCmvFTPv0QMJf3qyupbyIKrdbNwcpJmtOiBFfalCw/NCvR7M5ZznH3ULrvc84zXgqNZ6wnK3XfwC/ytX7lqUTurKyY1uAKBp8DzIsk/DWsHjqFJXOKsjglhhUo1ii/vBIA5S0UjS+aBxldjpIZyyN2GFUoKUq4uucPGXLowuBnSYyYHhjiBkwAPLgHRrg61U/5q8o6tDY4bc3IghWT1SGkDT7uJLn5hsZZjdnBMbne87PkIShAdiwo4YYQ+zF9dEip8If1AWlGjwDnA==
Received: from AS4P190CA0025.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5d0::12)
 by AM4PR10MB9422.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 17:17:36 +0000
Received: from AMS1EPF00000098.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d0:cafe::90) by AS4P190CA0025.outlook.office365.com
 (2603:10a6:20b:5d0::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Thu, 3
 Dec 2026 17:17:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF00000098.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:34 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:41 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:33 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Patrick Delaunay
	<patrick.delaunay@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 2/7] pmdomain: st: add STM32MP power domain
Date: Thu, 3 Dec 2026 18:16:00 +0100
Message-ID: <20261203181556.v3.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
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
Content-Type: text/plain
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000098:EE_|AM4PR10MB9422:EE_
X-MS-Office365-Filtering-Correlation-Id: 93498bc9-532f-49da-7a5b-08df51615268
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|56012099006|10067099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261021135927099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006|3023799007|44046007;
X-Microsoft-Antispam-Message-Info:
	GVV+QGZVe2BsGwRwAjFutg4Pvh8cnyEGMaDzpL56kjFp+KKzFyPv8iBLND6MjJG5vfIuBgfq4CLWdWJSe4DHr3Pvvus9iI1/WW6LoJWqHGweapQEhgpUDJqkb4QfvNV/NtCv6IgAUH/JdmUhXWXzJWRZ5dRTUWOvR5QxpADR3h4ThN5MelzPUJnY4LN+KOcnroU+pn5fLY9OCaXye2n8sudPNJ7tgl0HwNnrPDCGWfJ84Z0xLLF8qIsA95Hqj8KLfC5LvQtHrOdgVL5Mko+80g+pFXosguIbS256f2OgpvslE6etIpUhK8YfT3et3j4US5+p9WdMWOuo+NQEjpUSEhCxT93mftlt4xP1TQKzd1k/i77MrjWB5nQpnc0oIrlLezjtqk17IbhDcKG8UQwTtTPggKZ7I4aG86Y0YcYzPK+dgPQAS2Mqn/2nCxdl+cfUK5VW5oZx7Mw0xMBBIFtY0NgH9QDD6YH/BojNn28Npqn1t1TmjYEN8YtF7tJnmTTcb03ReYo7RLcpBFANVw09oemkks6g24nDRbqWTYPP8ewcCKJOpb+CzgyImofL+so1EctmGouJQKovVgp1vXSPwbWEl0TTHeEZSyN/MRPZ4sHr7IkyLG5ccPwzkx+2lq4r1cLUAMmfaTF/EkMLhG3UQ+fZ5f1CZFMOen45eF4O+Z5CMkf2BhmF6tPZOrAxgPpU+PJtLrZRyOnPVRbjgLd5ONK8XTlYAUKfM7RnWbs+2LQrwbAxu5aIvzLpNav1vzIs
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(3023799007)(44046007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CDjjNm+g5XTkZDGaM8syTrdX54N7VrlqKpH6NnRN5/030tCRXnqS8Ud9T3u0XzA5V1ds2e/i8dZQM1woabownkl5qzwUfdbUWn57ftr+KBo2qg6hEG9oLqIB5V34bkM4HSD+w4ORf+ODfpuB+lsSzpzs+UTXAPGrcH8V4I+OPbkSmbazeifaemwHLD8OkZjnDSO961EYE3AIvCH0ZFZp7AIkvyGUA3E6MbY174MVvykd3DbfCyeWvChqEGeoYb6LftwDOA6Zc26xfrRrUVAcmssGownQt+fWRwmLw5v5HJu9enqYW33DRheqiIYyDckv4hcVFrfckMCZfLHsns6f0Ro7/LFUbHdi8lkcBHNpNDUn2vFqNpoJ/mlERrbxUKv1WIGlrfq2LboxsNec8M9zaGwmps+T/vEWZi4xAIm4jXSl3Enxk1or31mzkNPQ6jWd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:34.5398
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93498bc9-532f-49da-7a5b-08df51615268
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000098.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM4PR10MB9422

Register the STM32MP D1 functional-dependency domain as a generic
power domain below the PSCI cluster domain.

Devices attached to D1 require the cluster to remain active while they
need their RCC clocks. D1 has no hardware power-switch operations and
does not propagate active-wakeup constraints; wakeup routing is handled
separately by EXTI1 and the retention domain.

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---

Changes in v3:
- update Kconfig dependencies to solve an issue reported by
  kernel test robot and sashiko
- in the added domain: remove GENPD_FLAG_PM_CLK, devm_pm_runtime_enable
  and add call of pm_genpd_remove_device and replace
  pm_genpd_add_subdomain by of_genpd_add_subdomain

Changes in v2:
- update commit message

 drivers/pmdomain/st/Kconfig             |  16 +++
 drivers/pmdomain/st/Makefile            |   1 +
 drivers/pmdomain/st/stm32mp-pm-domain.c | 132 ++++++++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c

diff --git a/drivers/pmdomain/st/Kconfig b/drivers/pmdomain/st/Kconfig
index a77a70211f61..c677aaee2b8e 100644
--- a/drivers/pmdomain/st/Kconfig
+++ b/drivers/pmdomain/st/Kconfig
@@ -1,4 +1,20 @@
 # SPDX-License-Identifier: GPL-2.0-only
+
+config STM32MP_PM_DOMAIN
+	tristate "STM32MP PM domain"
+	depends on ARCH_STM32 || COMPILE_TEST
+	depends on PM && OF
+	select PM_GENERIC_DOMAINS
+	select PM_GENERIC_DOMAINS_OF
+	default y
+	help
+	  Enable support for the STM32MP Power Management (PM) domain driver.
+	  This driver implements a generic PM domain for STM32MP SoCs, allowing
+	  the kernel to manage power domains for various hardware blocks using
+	  the generic power management framework. It is typically used to
+	  control the power state of devices and peripherals on STM32MP
+	  platforms. If unsure, say Y.
+
 config UX500_PM_DOMAIN
 	bool "ST-Ericsson ux500 Power Domain"
 	depends on ARCH_U8500 || COMPILE_TEST
diff --git a/drivers/pmdomain/st/Makefile b/drivers/pmdomain/st/Makefile
index 6d8b617eb834..0e8131b7fe9d 100644
--- a/drivers/pmdomain/st/Makefile
+++ b/drivers/pmdomain/st/Makefile
@@ -1,2 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_STM32MP_PM_DOMAIN)		+= stm32mp-pm-domain.o
 obj-$(CONFIG_UX500_PM_DOMAIN)		+= ste-ux500-pm-domain.o
diff --git a/drivers/pmdomain/st/stm32mp-pm-domain.c b/drivers/pmdomain/st/stm32mp-pm-domain.c
new file mode 100644
index 000000000000..45852587c374
--- /dev/null
+++ b/drivers/pmdomain/st/stm32mp-pm-domain.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Implements PM domain using the generic PM domain for STM32MP SoC.
+ *
+ * Copyright (C) STMicroelectronics 2026
+ * Author(s): Patrick Delaunay <patrick.delaunay@foss.st.com>
+ */
+
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+
+struct stm32mp_pm_subdomain_link {
+	struct of_phandle_args domain;
+	struct of_phandle_args subdomain;
+};
+
+static void stm32mp_pm_domain_genpd_remove(void *data)
+{
+	struct generic_pm_domain *genpd = data;
+
+	pm_genpd_remove(genpd);
+}
+
+static void stm32mp_pm_domain_genpd_remove_subdomain(void *data)
+{
+	struct stm32mp_pm_subdomain_link *link = data;
+
+	of_genpd_remove_subdomain(&link->domain, &link->subdomain);
+}
+
+static void stm32mp_pm_domain_genpd_del_provider(void *data)
+{
+	struct device_node *np = data;
+
+	of_genpd_del_provider(np);
+}
+
+static int stm32mp_pm_domain_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *np = dev->of_node;
+	struct generic_pm_domain *pd;
+	struct stm32mp_pm_subdomain_link *link;
+	int ret;
+
+	if (!np)
+		return -ENODEV;
+
+	pd = devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
+	if (!pd)
+		return -ENOMEM;
+
+	link = devm_kzalloc(dev, sizeof(*link), GFP_KERNEL);
+	if (!link)
+		return -ENOMEM;
+
+	/* The OF node must specify us as a power-domain provider. */
+	if (!of_property_present(np, "#power-domain-cells"))
+		return dev_err_probe(dev, -EINVAL, "%pOF lacks #power-domain-cells\n", np);
+
+	if (of_parse_phandle_with_args(np, "power-domains", "#power-domain-cells", 0,
+				       &link->domain))
+		return dev_err_probe(dev, -EINVAL, "%pOF lacks power-domain\n", np);
+
+	link->subdomain.np = np;
+	link->subdomain.args_count = 0;
+
+	pd->name = "power-domain-d1";
+
+	/*
+	 * Domain based only on GENPD framework, without GENPD_FLAG_ACTIVE_WAKEUP
+	 * support, the wake-up path is handled by interrupt driver with its
+	 * power domain. Use GENPD_FLAG_NO_STAY_ON as domain no required sync state,
+	 * domain allow low power modes even if devices are not probed
+	 */
+	pd->flags = GENPD_FLAG_IRQ_SAFE | GENPD_FLAG_NO_STAY_ON;
+
+	ret = pm_genpd_init(pd, NULL, false);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to init power domain\n");
+
+	ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_remove, pd);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add action\n");
+
+	ret = of_genpd_add_provider_simple(np, pd);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add power domain provider\n");
+
+	ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_del_provider, np);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add action\n");
+
+	ret = of_genpd_add_subdomain(&link->domain, &link->subdomain);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add subdomain\n");
+
+	ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_remove_subdomain, link);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add action\n");
+
+	/*
+	 * Do not participate in regular PM.
+	 * parent power domain is handled via the genpd hierarchy.
+	 */
+	pm_genpd_remove_device(dev);
+
+	return 0;
+}
+
+static const struct of_device_id stm32mp_pm_domain_matches[] = {
+	{ .compatible = "st,stm32mp-pm-domain", },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, stm32mp_pm_domain_matches);
+
+static struct platform_driver stm32mp_pm_domain_driver = {
+	.driver = {
+		.name = "stm32mp_pm_domain",
+		.of_match_table = stm32mp_pm_domain_matches,
+	},
+	.probe  = stm32mp_pm_domain_probe,
+};
+
+module_platform_driver(stm32mp_pm_domain_driver);
+
+MODULE_AUTHOR("Patrick Delaunay <patrick.delaunay@foss.st.com>");
+MODULE_DESCRIPTION("ST STM32MP power domain driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

