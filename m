Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982992;
	b=JSbBulkR/22YFmDQ8cNZgqsz1wi49j8LFJCgwJ3zTd1u4ifAuETl0SEHnnobmq4IlSsB
	 MiEjJwvPbVuOk9MPyp/HwlHzwuKZliioTRPnE7z60RaU+vKolHazz7DYInlB3ik0oCJO9
	 Yxm8S0M/MybzBxM3PAmQGXW2CZPzfQDILm0J/CXQ56WZew3KqGTmtZn4ZXjleIIkCzyBy
	 bpaHEKW3Q8pAK7aPD8KPOB4AWkP3A3vMEZsvQipqIu/yl9kGMU1G49R3/5q1qc+pSTkeQ
	 Ox99FZJFSGEms5ImXotNP3bvaSVpDH5Ltdhtnf4mX1PPuV75KAmnW1PMQoPhFk3EBwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982992;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=smqGAu17BaPKTTcewAHJ0o/n+S8YOcDXjW+ZA2ZLJ0E=;
	b=JZoGImZTdVnWxe5rLQswM5wiUM6Gng9bT3pcuxVFeENulHDJisA01RMzuXN1ytF1g3kP
	 gCNc1LaRdTg0S2QKwpOkl9cvjhZyAUzk5S6Bk80Vy2v0tZCg5XSOR3NGNuzGW9yVNxJ1n
	 j47p85FFt53rrRWmpoo739zjU7poK/H0YmOEEcVcHR5cvAmrjPwpdzHnEKQ5BwyS+BWS6
	 rZcSMTSzh/XJe+Vzf3GWViKK95Krg0khJxfAh5K2WaLwfwDO/N/f+0imNuxFTR7z+9M9F
	 uqsUrfu2kArPOjUAkTeYPdiWplefVLaiJ3yFVCtYvPGqqrIWZk32a2A9DBgdNHfQRow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=REk29Gdp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C6B606A687;
	Fri, 11 Dec 2026 09:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C6B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=REk29Gdp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RqbLn3i0sWyGRwwyi58jtBHIYQ6+MTavCjk220MtNbrZ6Gm8yPfnLhO1xlKVCP+uxWenlM1UqILFxCNdbhH3Eph0jJwA9aQGU3uis2pbBajDVj/kHdkQ8xms8X/rc9m92Tu0fdjhyYuUMrcwrbnVa/kdHO8QECsDDTWKDqjL0cRRrKisFtagq3/SCL5TIQNfOkRtc1Dfyp8/l5pHPF52h9CojMfhrjgYPXo7xfr7ydM/LbGhhQjG6gxHFeRFp6FXPfUchq6lVNtkCYsv3XfExLXTGiU+iiUh8xdprix5Hkhi5S8+E51uProDyvMq2O8AWTAfPZhqGwBUFa48DqLbJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=smqGAu17BaPKTTcewAHJ0o/n+S8YOcDXjW+ZA2ZLJ0E=;
 b=wh34pn9dGuaRKrLsxEkEFLd/+s+qCoRxCp/D7Ptb7kSTZ7gg9oejacIxcwJ3i8rTcCKtpFuMOhyxKWm1MnBweHxNFZ7ggbVlqAGG5y2TjumpdT0z3pLYE34r4JMaNei/j+pBk1CasA+Onrm4/DCee1k7t+QJE7udRJURUNWVHIuUdF4LoKzHtCwEfmO9XtMFn2qXQoj6QRyCu6b7sP5G7wvKyFevnbpGw2PXRkMcnfvXsAO8Z9+7Ss9ZdRVoXyQjT6/Cv+FTIWoJsSFmW0HuaiKeAthReHk33uw7s8HZqB1lYzyNTrfXIjuFVfmRSuHldFBLfKk7czKJbd/PSKyc/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=smqGAu17BaPKTTcewAHJ0o/n+S8YOcDXjW+ZA2ZLJ0E=;
 b=REk29GdpwvqZB+j9N9KO6F9WbJU17GvbnlxzwsrIBVn/Fl3aEELMUZ89Gv7gKxVxydCqLsng/qZ5EJ+cahTb2p2Pj54lGOQBJYfcPe+qnZtnQDRj0Viv7DoSIf7rK4Gnfnp13THipBPcgkQGSuckJq8G+L8QpQSvf2VS2lg21VM=
Received: from SJ0PR05CA0164.namprd05.prod.outlook.com (2603:10b6:a03:339::19)
 by SN7PR12MB7954.namprd12.prod.outlook.com (2603:10b6:806:344::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:56:18 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:a03:339:cafe::a8) by SJ0PR05CA0164.outlook.office365.com
 (2603:10b6:a03:339::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Fri, 11
 Dec 2026 09:56:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:56:18 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:56:12 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <ray.huang@amd.com>, <mario.limonciello@amd.com>, <rafael@kernel.org>,
	<viresh.kumar@linaro.org>, <perry.yuan@amd.com>, <kprateek.nayak@amd.com>,
	<hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <lenb@kernel.org>, <peterz@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <x86@kernel.org>,
	<platform-driver-x86@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>
CC: Krishnamoorthi M <krishnamoorthi.m@amd.com>, Mario Limonciello
	<superm1@kernel.org>, Vishal Badole <Vishal.Badole@amd.com>
Subject: [PATCH v4 3/3] platform/x86/amd: hfi: Stand down when amd-pstate CAS is active
Date: Fri, 11 Dec 2026 15:25:30 +0530
Message-ID: <20261211095530.241962-4-Vishal.Badole@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211095530.241962-1-Vishal.Badole@amd.com>
References: <20261211095530.241962-1-Vishal.Badole@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|SN7PR12MB7954:EE_
X-MS-Office365-Filtering-Correlation-Id: 2af72a00-d770-4c88-e099-08df576d00bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|82310400026|36860700016|11063799006|6133799003|261021121427099003|261009223027099003|261021123027099003|22082099003|921020|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ACa8rZvUjZEZaIKlUbWdqQyXPfl5WT86RmcrLbeNUi117J5ukqTtrLO2ykUHJSIWCD8XDih0LitOIq9dsF5PnDawGZuBJxREj71ljCL/XAxIkMaxn8f87FT7W1PQhdO9+kQ/2xb/5Rr6eCJa30Ia5ObMwZIcp/J+HVVjivsiLhq8SdH8L8/VOiMbZaO8A5O7QbaO0AYOOxC09PmVKZQ6eA0hvXZ1VS2nv0yvijS6cWZIYIElAzQJBYsNkuHnJi8S5H7OIYn2xyQXxvuKv4fX8EnAvdMiOuENZM1Ttek22MEUXx49KFKalcSwUumJETcCr6RYiqmCrXfkBP+nOfrvNFFtakGlWUwhCv1HLS6WJngF0oUiulKqfII+C36KxPDXQar0786ys54qXQCNaCxj4RIzmqOem3xA2Tjc9iy5mSORwUZBmA1ELkgAyCIcnGGz3rqRUzQ6HuVIZV3uj6EATwVGA8n1oYFMMn0nHabAHO7BwQri9UNTkTtsCpikjX4LlSoL6z5F40beaejEl8+GNs4FVSYRhGYstPIdsZnFT0/gUY0cb92pM7KzcReeY0aOOSkPhuVOS0CqYfPweWnNLCNqFaFXlkeP+NbwUc7vqdFHalikaJysEjpXZx01UoKqdP2BebEKHd6X+2WUepfCAo90NZCIpkU5zUu8rEz1QFvNKhKr5uQbagpa61jd8W0Wkbp7A0uqQg2KJ1E/go1bXC0/iUzm8Jnbd3b4NCtwYUpyu6/IqwMicNU4U4mblL8D
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(82310400026)(36860700016)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(261021123027099003)(22082099003)(921020)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ppwSRQpA0PixipNXcezLji08M4yizvEv7VVt0z/Zw18/qHpPjDgTHtaEYkxlcmTvUdWxBNSq5yUeTJimbu3AWqPOM3PuX3dLV6Jqe+wV+0Qs/yB7pE/U8/ChNS+ThCxah9PZ4+7Vqhs8k6sd0ZNVJ4kcaD8UyPGscoTNQl84qkjFFSAnecF3D14PpsK+MR/ZYCIH/PQCzvMzQbqhIxlZbfia1fgZE+xN9rp8I+Xx3DeAIAYxbLofcnmsJNVuIoche6e4RU/E36B1X7fa/3I3LExOLxJCwg51nzViDrzqXdGjiqrWaOdQirVom/Sg8aFBJl+d+o1xetf3jUsbWOrSLvQoebsuyCWDJbJVRZ6iP7JONcxo2GYrwm78JNTyZJqc1QgD392ZP47sig5nux7t2/ab+rkxgtq0eulnEMQpBYigEWVN7xfvc99ViIgKiZMn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:56:18.4061
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2af72a00-d770-4c88-e099-08df576d00bd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7954

From: Krishnamoorthi M <krishnamoorthi.m@amd.com>

amd-pstate CAS publishes per-CPU capacities through
arch_set_cpu_capacity() and topology_set_cpu_scale(), allowing the
scheduler to use SD_ASYM_CPUCAPACITY for domains spanning CPUs with
different capacities.

amd-hfi instead sets ITMT core priorities and enables SD_ASYM_PACKING
through sched_set_itmt_support(). It does not modify the capacity values
published by amd-pstate. Running both would combine HFI-driven
priority-based packing with capacity-aware scheduling.

Prefer capacity-aware scheduling when amd-pstate CAS is active by
preventing amd-hfi from enabling its ITMT-based packing. Defer HFI driver
initialization to a late initcall so amd-pstate establishes the CAS state
before HFI checks whether it is active.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Krishnamoorthi M <krishnamoorthi.m@amd.com>
Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 drivers/platform/x86/amd/hfi/hfi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/amd/hfi/hfi.c b/drivers/platform/x86/amd/hfi/hfi.c
index 86a7f4332c35a..73e53203a838c 100644
--- a/drivers/platform/x86/amd/hfi/hfi.c
+++ b/drivers/platform/x86/amd/hfi/hfi.c
@@ -27,6 +27,7 @@
 #include <linux/topology.h>
 #include <linux/workqueue.h>
 
+#include <asm/amd/amd-pstate.h>
 #include <asm/cpu_device_id.h>
 
 #include <acpi/pcc.h>
@@ -536,6 +537,12 @@ static int __init amd_hfi_init(void)
 	    !cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS))
 		return -ENODEV;
 
+	/* amd-pstate CAS owns heterogeneous core scheduling when enabled. */
+	if (amd_pstate_cas_active()) {
+		pr_debug("amd-pstate CAS is active, not loading amd-hfi\n");
+		return -ENODEV;
+	}
+
 	ret = platform_driver_register(&amd_hfi_driver);
 	if (ret)
 		pr_err("failed to register HFI driver\n");
@@ -547,7 +554,7 @@ static __exit void amd_hfi_exit(void)
 {
 	platform_driver_unregister(&amd_hfi_driver);
 }
-module_init(amd_hfi_init);
+late_initcall(amd_hfi_init);
 module_exit(amd_hfi_exit);
 
 MODULE_LICENSE("GPL");
-- 
2.34.1

