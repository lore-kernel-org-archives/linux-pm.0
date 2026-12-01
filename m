Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137836;
	b=mdwRq6MWcJJjXstRPr9BsJ+WFFN15xCU/HY8BBYxvJbKVK9fG5+BAU0YjCM9Yo30lC2g
	 mgRThcdGiqVqVLC8daN5n1wICoxMU1N8wDx08LhTqkDGkrd1BbU2kZlzU1IxGelVVXaiM
	 GuLLvRjE0ynB4wNQOleBDvARt8AOczdKY5HMzOzUPZIwI5joKSeVChqM/My2AuugPtlr0
	 OaxsBcO+nBmH4QYEQRCS6OgSegdZgiK0+FMho2AyUxql7bQmzoaCuqhcstxsbAOwXMVIP
	 4l5aPMlzUjUv6bokZ4BVhXlLrPaj9V9n/xrP2vv/PubwqnzLj/BnnVvv+PT/s0alJBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137836;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CQfoNGJiEs8q666SNS+GlkmdErdO/NgPAEVsWzC+f+E=;
	b=UbuwHVNbBD0keQIn0CTZFELsgs5xCjxs5ktm/ajvoL2V6ZoA04ib2Yy44bvxegJM+xzb
	 QTK6kQfxxEEPabBswetgqCpOKY6ZdJonvB5AZsHx0vCYIy/3kRa5BzBBENCd4hJj3lZXe
	 6VXO0xzLiMj9BeoUG2moHJfFzk/kpknSEWuPrDGodeATbwNbnEufspTyXbgE5TMYfstRS
	 p+9SfMe+7LF2JwfINHMkQo189oJogRfdp5cqT2QIRGIlQiH4bQRJn9lPbVC43HcxxSfMP
	 NUVuJpCC136xvDNtQogpmHNMAHme/vOIrEEEoma3UOfyqGI8UQKHzfWZlad45oVOqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XR7GWiZx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010055.outbound.protection.outlook.com [52.101.69.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6735E606A31A;
	Tue,  1 Dec 2026 15:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6735E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XR7GWiZx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cKOqQ4Pzc/6ZNdgg45p3UXYUM+ABnsqRRVTR8exZ8lf42aOtMzl1VvKXFR/XpP1vUb+v2i3WoW7eIBJZKpWF3w48KeXKaopT8WJJf888MDV0sRdjz/fZmKV3ZhHU0pnc7/ht2aZa9E3/KuzBKotI86uuq4HekwOi3tAguioOK/Al4M4vNRnIoBawE0TNMx+25xgh54MG3MQJA0JVLXnwS6y/qBFTXmIC3Nfg/DCSzLmW659lSJclP7C9A2ZFMZW1EN+MscuDjZs++J/D7uXpKq7VwmSpzOidg75I45SX5kPF2lMef4oz7Yu6zRXy9kuF269zvsYDSvDz+0S6Fjn7fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CQfoNGJiEs8q666SNS+GlkmdErdO/NgPAEVsWzC+f+E=;
 b=i2c1bBasTscotdjQlTKv+jFCNXlaAToxwK8wf3ePKYQ2gc1LsB6hwqr1gBU6wiCFJyBQ/xQnD9UrqHUBBXqjb0dT8Dq2KTcM21chDyuGvGcseGR3fUW24pzoJ3Mj3HcQTk4XE0Brw7fuLZ7JsmGVarmPGo867UN/kVRD5X/ualWO8C3cd3KW5cz885ouiwsf1OGwxn6BUXoZ3UmmXibBEqDdefrvX81bKbyeUrRf2q/lJKZLTQnU6rxiJfNno5L9azcOt6dH14cIDI98MPgv2H/XUbATN3ZFlCjD1TRFpKvbam75UWrtNjDioRfNpFfBi0Av6hfusEZ+sKcrzfEH6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CQfoNGJiEs8q666SNS+GlkmdErdO/NgPAEVsWzC+f+E=;
 b=XR7GWiZxFzLMNEOeWm6x1UETPKRVYRZRq0Ybhr76cl1FCZfXe394kINT+YFMF9Srr7rRDHzJCU/caBCxsKmOUsdYshwOL6eHAU2AsiwlHsRhd4Sb6nU83o2jtW3+syqmVaDOfLc4C/w9tpYnlrCEpFcDxaqkrV+APPgamNS4Xl3t+ium3nVs/FZ26GDhU/Qaieq7zdopCd+umqNBt5VXzTpzGtt7qG+dRJSugMZrkmABWVFPGHUewJMJllRDSFOcGyJP3m8YJhr2DhEewqPC2WnvyqAQo1RHWXrQQP7mhXBfUfBIakzWqzIonBmXBEB7JPauFearro2ETNU0ZqLxZQ==
Received: from AS9PR04CA0118.eurprd04.prod.outlook.com (2603:10a6:20b:531::14)
 by GV1PR10MB6267.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:91::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:10:22 +0000
Received: from AMS1EPF00000090.eurprd05.prod.outlook.com
 (2603:10a6:20b:531:cafe::44) by AS9PR04CA0118.outlook.office365.com
 (2603:10a6:20b:531::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:10:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF00000090.mail.protection.outlook.com (10.167.242.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 15:10:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 16:11:22 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 16:10:16 +0100
Message-ID: <a8cd82fa-feb2-440a-972f-2e9f21d186dc@foss.st.com>
Date: Tue, 1 Dec 2026 16:10:15 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
CC: Ulf Hansson <ulfh@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	<linux-pm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com>
 <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
 <CAPx+jO-Dqw94c5xbT3f10bcwS5pzzsNcsT7RU43KCmp=STpDhQ@mail.gmail.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <CAPx+jO-Dqw94c5xbT3f10bcwS5pzzsNcsT7RU43KCmp=STpDhQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000090:EE_|GV1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: b07d285e-a7df-482e-5558-08df4fbd37a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|10067099003|56012099006|261026140227099003|261021135927099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	mwT/PzdtZhZMIA0EgxymBD1wpP7lkjKuHO6add5Rusn4Vklx/NhiO2ahMlRn/c9kPn248lckhmI95KSm2IuCy6ytGRn9N1ofkgRt+YVgwzToSHM9XQVFj9GVrb7JaXaSRZgMmdITBIDimQvKJfC2gC6Co5YeeelZRxh9Ovqvca+a6dEy1cqzB/9e9K7S3cABH2gsvtdIGByqwr+YGBxs+Hnw2E8ntpaJ74oI/P9DWZdVbRpKPVRUZloK0SGWk3aznroYjVwNSblBrsv6ScDnK3q610/c/jz0WIW5Xo6YBkKcoqNcBiSW1qtEsXmloHsXosbnW2VVf3gMpBxT5YJ+28ZmGJG/6TmTRcmhHAKk6mdt/dX0UJF4C70QlJsbYb1iy9V+fD0lDgtDMTJ2da7t6QvY1ksl+sbfi1/l2lgsPzU5hIrbCi0KYRBTXo6Py7r/D4jatia1uz0zgk4MzX16Sr7/z+KhC2rtFL9QFjNMQiZS6bClri3Lbx8epcpOohxyzHAE/zzNE38gmAOk67H0F081VHDZZAK1n+oRd63D/4brK/WLnNEQo7LQRncnUqehRWRXNcSfxX1p7WNPVyV20IuDlneXMZ5atWElNrafd29aB/0jwqQdHJ9u+GfCfFArPwirgowlY2MBdBX/+Rm6g1RQR8U5uE1oSXxIglbDUW9uQ73nW0h3Qx/r9IDVygDNrOwFzdZSLrihtk/5n28OtQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sOFHhQYhSfPiLl+QVKEO9OeJF68Am3MMR5J+cZn1/oVY6njW/Dh2H5upadBR+YioGPEP7HNOLu93PIC/RUpWvIbIRukVnZh035UsCv0GkZJDhPs4Sv1k9e8nW9d/dkNRuXGnOV1LSrkInG8pWC/DFmxewyJY1dszy6QmMOHCKU5nHuAZF4DFdjR9duEDlCyAwkl5huLIaVqs2ksr+Ju47xKNRUkvab9a4DITroHh8SMe3H2pW7su4FAGK77XlyQnL4tAX2Y7UYbgL2EefiJ1evnOlH9mCaRza2DbFATRTtPVnjrgM3tOkHPYnyIyDxJAdCPXF6U6YORliUaCYJkMsEDLTNpgsG+uO5JROy7fa7D2JWdglKMXANBASRBn4LlJB3OvOOH0icoPnSRUts8wLYhx9mGDMegVGXPQUorWQv1qoEmtXUWoydbRD+A9x8ZN
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:10:20.9734
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b07d285e-a7df-482e-5558-08df4fbd37a0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000090.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6267

Hi,

On 12/1/26 11:03, Ulf Hansson wrote:
> On Fri, Nov 27, 2026 at 7:20 PM Patrick Delaunay
> <patrick.delaunay@foss.st.com> wrote:
>> Register the STM32MP D1 functional-dependency domain as a generic
>> power domain below the PSCI cluster domain.
>>
>> Devices attached to D1 require the cluster to remain active while they
>> need their RCC clocks. D1 has no hardware power-switch operations and
>> does not propagate active-wakeup constraints; wakeup routing is handled
>> separately by EXTI1 and the retention domain.
>>
>> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
>> ---
>>
>> Changes in v2:
>> - update commit message
>>
>>   drivers/pmdomain/st/Kconfig             |  14 +++
>>   drivers/pmdomain/st/Makefile            |   1 +
>>   drivers/pmdomain/st/stm32mp-pm-domain.c | 128 ++++++++++++++++++++++++
>>   3 files changed, 143 insertions(+)
>>   create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c
>>
>> diff --git a/drivers/pmdomain/st/Kconfig b/drivers/pmdomain/st/Kconfig
>> index a77a70211f61..da8a54d44158 100644
>> --- a/drivers/pmdomain/st/Kconfig
>> +++ b/drivers/pmdomain/st/Kconfig
>> @@ -1,4 +1,18 @@
>>   # SPDX-License-Identifier: GPL-2.0-only
>> +
>> +config STM32MP_PM_DOMAIN
>> +       tristate "STM32MP PM domain"
>> +       depends on ARCH_STM32 || COMPILE_TEST
>> +       select PM_GENERIC_DOMAINS
>> +       default y
>> +       help
>> +         Enable support for the STM32MP Power Management (PM) domain driver.
>> +         This driver implements a generic PM domain for STM32MP SoCs, allowing
>> +         the kernel to manage power domains for various hardware blocks using
>> +         the generic power management framework. It is typically used to
>> +         control the power state of devices and peripherals on STM32MP
>> +         platforms. If unsure, say Y.
>> +
>>   config UX500_PM_DOMAIN
>>          bool "ST-Ericsson ux500 Power Domain"
>>          depends on ARCH_U8500 || COMPILE_TEST
>> diff --git a/drivers/pmdomain/st/Makefile b/drivers/pmdomain/st/Makefile
>> index 6d8b617eb834..0e8131b7fe9d 100644
>> --- a/drivers/pmdomain/st/Makefile
>> +++ b/drivers/pmdomain/st/Makefile
>> @@ -1,2 +1,3 @@
>>   # SPDX-License-Identifier: GPL-2.0-only
>> +obj-$(CONFIG_STM32MP_PM_DOMAIN)                += stm32mp-pm-domain.o
>>   obj-$(CONFIG_UX500_PM_DOMAIN)          += ste-ux500-pm-domain.o
>> diff --git a/drivers/pmdomain/st/stm32mp-pm-domain.c b/drivers/pmdomain/st/stm32mp-pm-domain.c
>> new file mode 100644
>> index 000000000000..1a6393840f56
>> --- /dev/null
>> +++ b/drivers/pmdomain/st/stm32mp-pm-domain.c
>> @@ -0,0 +1,128 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Implements PM domain using the generic PM domain for STM32MP SoC.
>> + *
>> + * Copyright (C) STMicroelectronics 2026
>> + * Author(s): Patrick Delaunay <patrick.delaunay@foss.st.com>
>> + */
>> +
>> +#include <linux/device.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/pm_domain.h>
>> +#include <linux/pm_runtime.h>
>> +
>> +struct stm32mp_pm_subdomain_link {
>> +       struct generic_pm_domain *domain;
>> +       struct generic_pm_domain *subdomain;
>> +};
>> +
>> +static void stm32mp_pm_domain_genpd_remove(void *data)
>> +{
>> +       struct generic_pm_domain *genpd = data;
>> +
>> +       pm_genpd_remove(genpd);
>> +}
>> +
>> +static void stm32mp_pm_domain_release_subdomain(void *data)
>> +{
>> +       struct stm32mp_pm_subdomain_link *link = data;
>> +
>> +       pm_genpd_remove_subdomain(link->domain, link->subdomain);
>> +}
>> +
>> +static void stm32mp_pm_domain_release_genpd_provider(void *data)
>> +{
>> +       struct device_node *np = data;
>> +
>> +       of_genpd_del_provider(np);
>> +}
>> +
>> +static int stm32mp_pm_domain_probe(struct platform_device *pdev)
>> +{
>> +       struct device *dev = &pdev->dev;
>> +       struct device_node *np = dev->of_node;
>> +       struct generic_pm_domain *pd;
>> +       struct stm32mp_pm_subdomain_link *link;
>> +       int ret;
>> +
>> +       if (!np)
>> +               return -ENODEV;
>> +
>> +       /* The OF node must specify us as a power-domain provider. */
>> +       if (!of_property_present(np, "#power-domain-cells")) {
>> +               dev_warn(dev, "%pOF lacks #power-domain-cells\n", np);
>> +               return 0;
>> +       }
>> +
>> +       pd = devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
>> +       if (!pd)
>> +               return -ENOMEM;
>> +
>> +       pd->name = dev_name(dev);
>> +
>> +       /*
>> +        * Domain based only on PM clk framework, no GENPD_FLAG_ACTIVE_WAKEUP
>> +        * support, the wake-up path is handled by interrupt driver with its
>> +        * power domain. GENPD_FLAG_NO_STAY_ON as domain no required sync state,
>> +        * domain allow low power modes even if devices are not probed
>> +        */
>> +       pd->flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_IRQ_SAFE | GENPD_FLAG_NO_STAY_ON;
> Do we really need to use all these flags? I can see that the
> GENPD_FLAG_NO_STAY_ON makes sense, but can you elaborate on why the
> rest are needed here?

GENPD_FLAG_PM_CLK: no more need, with dev_pm_domain_detach(), dropped in V3

GENPD_FLAG_IRQ_SAFE: just inform that the domain D1 can be switched off in IRQ context

it is requiredfor some IP (at least I2C and SPI) because the domain is not stopped if 
flag IRQ_SAFE is not set in D1 domain

>> +
>> +       ret = pm_genpd_init(pd, NULL, false);
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to init power domain\n");
>> +
>> +       ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_remove, pd);
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to add action\n");
>> +
>> +       link = devm_kzalloc(dev, sizeof(*link), GFP_KERNEL);
>> +       if (!link)
>> +               return -ENOMEM;
>> +       link->domain = pd_to_genpd(dev->pm_domain);
>> +       link->subdomain = pd;
>> +
>> +       ret = pm_genpd_add_subdomain(link->domain, link->subdomain);
> Rather than using pm_genpd_add_subdomain(), I prefer if we could use
> of_genpd_add_subdomain() for cases like this.


OK


>
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to add subdomain\n");
>> +
>> +       ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_release_subdomain, link);
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to add action\n");
>> +
>> +       ret = of_genpd_add_provider_simple(np, pd);
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to add power domain provider\n");
>> +
>> +       ret = devm_add_action_or_reset(dev, stm32mp_pm_domain_release_genpd_provider, np);
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to add action\n");
>> +
>> +       ret = devm_pm_runtime_enable(dev);
> Instead of enabling runtime PM, I suggest we call
> dev_pm_domain_detach() here instead.

I will do it in V3,

I lost this remark and associated update when I prepare the V2

>
>> +       if (ret)
>> +               return dev_err_probe(dev, ret, "failed to enable pm-runtime\n");
>> +
>> +       return 0;
>> +}
>> +
>> +static const struct of_device_id stm32mp_pm_domain_matches[] = {
>> +       { .compatible = "st,stm32mp-pm-domain", },
>> +       { }
>> +};
>> +MODULE_DEVICE_TABLE(of, stm32mp_pm_domain_matches);
>> +
>> +static struct platform_driver stm32mp_pm_domain_driver = {
>> +       .driver = {
>> +               .name = "stm32mp_pm_domain",
>> +               .of_match_table = stm32mp_pm_domain_matches,
>> +       },
>> +       .probe  = stm32mp_pm_domain_probe,
>> +};
>> +
>> +module_platform_driver(stm32mp_pm_domain_driver);
>> +
>> +MODULE_AUTHOR("Patrick Delaunay <patrick.delaunay@foss.st.com>");
>> +MODULE_DESCRIPTION("ST STM32MP power domain driver");
>> +MODULE_LICENSE("GPL");
>> --
>> 2.43.0
>>
> Kind regards
> Uffe
