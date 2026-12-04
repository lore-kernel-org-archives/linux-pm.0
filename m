Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390887;
	b=Rcn9J+GmGihayYK0S50BQpaqB7nYAKiNGzTyuul6NMLUjxPPnIJsXdVZFowO+R3D364K
	 pdWXduUIzq2mR9341OBuKQwMoedCmraXWUqIpYFBpOSSqbFlFzymnvG6mKrwoMN/rVrNz
	 25+Nhl7yiE0Zesr4zrTNy7MVyprgiUH1j8DnOHfFCxwPjKu44KvvtfxbprmHyGYPDqwDR
	 n/ovqvJjQVdEW/NJ+TeipU96ux5I0w+CLN6AiLoZW3BMakz4XPpClT9U73CPYiNylAZZV
	 jRoArh9XwhIHZ41cHMwcdBQLgfH854ba99gdomQjdrUgHaj/86izz+juT454pBEXN+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390887;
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
	bh=sLxeEd0jr/AUqjAm42TmEP4KgnQXuvbcd5xSlVPFM3E=;
	b=i13Q/ZTSLTyqj3JkaD8wRPMpicHZ06FvFx0b9DO5Wlq2jOltPpfTjr42ae+prjH9wAtR
	 FPLmCaUYN+HvDg91QPR7JIVZ4N6fNyI23vPLLtXvWZNDxVajDpLImOsIi9Mbc6NMXDJQ2
	 MvsM/6PpxEDDQDmQO5AxsjZmhf5DYBtNcGuG4bHoEDj+UgGg8sZ7/nkAFddriin5hIqQ3
	 BIGRTWiEOp5boSiqIHr0MoUj2Jhkwue8I/vQ7PJ7VdpYe18aWlbFJIhkFNKv1TIIZVa3d
	 9XUWCLaGGZERmv3ZlcZqv5o8Su+SDpV3OAUoS5jyIvoqsAvCbZ/LZcEXjhWCG9MH1gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CZOma9Kq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012002.outbound.protection.outlook.com [52.101.43.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F00606A322;
	Fri,  4 Dec 2026 13:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CZOma9Kq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzuxKRnt4ts4JjwDkUF1geo6PXOVbpk7GVolHK1+GS090Niq+4XNsmZnyFZY2yKUMXDj3EBB0wm0ISkmHlm2YSnQSw7mCoYUH+KxNJNnI5wXNQYStOz13lyKqtItNfnuWIipBSpGfRLjPPgXoi4qKtV7tMfkiYOhJ4LpwWIWHBTaFwFuqsNglWSfNVkR7l61iTWQAA+8RiXJOdgGSFeIbvwvpuFM8hyRssuAeuDr8Ocj7srg9i27KnDlngP4nap5uXOIT1HymdL4xz9jSMPy+jojpD5Ivn6g52m59/nU2a9AS5zyq34AKoSC92VHdtFVHP6RSDAB3Qpx0rNncnvU0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sLxeEd0jr/AUqjAm42TmEP4KgnQXuvbcd5xSlVPFM3E=;
 b=Wlr3gMHwxDf2+FuWNJI/DYIo/8R3oym2KyMrATT73zT6slGUePOuMUmB1GGs4owUZrpjwtvhCTP8zTO0MZCSidFBx4UwwGI4gMFsLz+7LJxiLfVVHgpkJLpNtIpGdHguH8y8XRIQJDKfm8u9cR0795f0pl5w2YcasAnHGUCW+iYlLp4fDFtqyNAqQGTtuus76deRodDDGMPwRCrqQ47y8WbsIW/kLR9LCeViY7arYqLx7Au1HDBfjxFqzMW6hfxPORXLX3qpjX5tXkwu5He4EqJoS/WJSEyz5v+lGxjYJ3W7uGDpnv/lsK0gednHnq44z6oYAV3PmQYl8t8/lmQffg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sLxeEd0jr/AUqjAm42TmEP4KgnQXuvbcd5xSlVPFM3E=;
 b=CZOma9KqqCrKDaxiqfvJAh4qaMXzynjZZq4Q13LO4Mie+DBw/uiOzZyZ7vgsl/AxtJ7IBh9e/MmA1vY7aFeSAapMJNkuGM8D+lGvLuIkHyieTI8sUAobbVDYtKOrb3T3hwEFQYH28SHSkbay3vJodjY9VZv0nFFjwaNhCIcQIJk=
Received: from CH2PR20CA0017.namprd20.prod.outlook.com (2603:10b6:610:58::27)
 by SAVPR12MB999121.namprd12.prod.outlook.com (2603:10b6:806:4e7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 13:28:03 +0000
Received: from BN3PEPF00022BC4.namprd05.prod.outlook.com
 (2603:10b6:610:58:cafe::4d) by CH2PR20CA0017.outlook.office365.com
 (2603:10b6:610:58::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:28:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BC4.mail.protection.outlook.com (10.167.248.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:28:02 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:27:54 -0600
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
Subject: [PATCH v3 3/3] platform/x86/amd: hfi: Stand down when amd-pstate CAS is active
Date: Fri, 4 Dec 2026 18:57:15 +0530
Message-ID: <20261204132715.1668516-4-Vishal.Badole@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132715.1668516-1-Vishal.Badole@amd.com>
References: <20261204132715.1668516-1-Vishal.Badole@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC4:EE_|SAVPR12MB999121:EE_
X-MS-Office365-Filtering-Correlation-Id: 44f5e6ca-5a51-47f5-efa7-08df520a6c24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	X7r8yqYh38SLTDKPiodxPq+Lclp8zRXAMWFqwuCy6yIg46D9XxCipvyuuO3g+13Ig0DGhzekFRkqRrvvYAeTPJ10Q9oQ+E9jw17Tkcf81NxonhubmuADf3LQU5sXH2k/YjVx5chGuoXBTmGkHrSiD8wdiatAd8/yvUuWnABEpKNC4VGEBVNmB3nhqfVPaF8e8mZ0neJAbxFFeosmXRLl6Y3n9T/2zIcezBvOvoOYdlHIlhPnfmxjKSyObJH0BHbyaXz3xcxTYhx6WFb57ONc57t/KJ+QRuAa5WAnltUJcr06XcaPBU/kaKOD1o3KWtgQbHyRu2pmnP8HvBv/vmI6qkBxbfw2JI4gQ7rZaSfLEBEDp4bsePvP5eNJsxVsej7XefzdbIt7u6vUGcEmSRWkTcpkOvQRTMJy8cGt68aFarRl89qlLdC0NABY5kG0r5va/jxjf2X9T9RA/IU1vfBBqHiIkWDib3R0yaWl08UwZ1sxbJHZAzIHEpBjRG6bFt0YeWtn/t67TvoRfkKDrj/+ipAPfWFLql+dfq1HoeL2vNjwAZ/CXrQj2PlZqfrLrWbAa5VoGyqmz2Nw4L5I0GGVnYWQFd4AjWwJMgLK8jBylHfTcXhEKktNKmqaRQT1mfDyGzsA3emtXO1ZgHy0ZTxnAaf2UqcY1dl3Z5vnLVjazaJpCbeld+6MltnqM86pudzdUg+KOQc5/xvkMCMuyb9fIwyH2iiYUMFLULYlwcxmmcv7o9egOaetlp/hamtypbhN
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0pjVEgFi8vhMIXsJF2dj/DjsCiOyOdavAftnbF2HV8c9DURirqBWiFMZ050ZD89rVdIw2vuACP+1Ry8I3njXMJxFUIRPelIkIg3S8ZVjYM7kI1kOTvfrRjCi++FbQYCwVuQJlNkXYji+ib8IetT1U+C+O+hGGMr92DfRA5AKBXpkAfPylkw08Ruu+VU2xc1SKxQ8cnlfuuCGmmeZeeYWrXvE/FrRMVxTETpMWApudTYikW0kXI5ke4Qg+UTHnpBCYiemWIMW1DsU4TYB1nYzPIDWHRDXBWA03Stx0h773lEhegR2SixdtBZoON/rPQpUvfps93r5eUkORJhdrNSWwJow7wnQgjSDtIXirAREw0gaDBVJfzh7tL7WEFV/ZEqZ+pzTqWJvlFDZVze7sp005AT2Kth/O9Is49eiXUgiozoJnuhSOtOpzkDFdZ/DiZxB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:28:02.6974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44f5e6ca-5a51-47f5-efa7-08df520a6c24
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999121

From: Krishnamoorthi M <krishnamoorthi.m@amd.com>

When amd-pstate CAS is active, it takes ownership of per-CPU capacity
values that the scheduler uses to distinguish performance and efficiency
cores. amd-hfi manages the same scheduler state through its ranking
mechanism. Running both simultaneously would cause them to overwrite
each other's settings, leading to unpredictable task placement on hybrid
platforms.

Avoid loading amd-hfi if CAS is enabled. Defer HFI driver initialization
to a late initcall so amd-pstate completes initialization before HFI
checks whether CAS is active.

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

