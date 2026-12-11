Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982987;
	b=W9xB6cp9dY+RBOJLsnX+GcfYXwXhFKv8oKWlH9fDOaAXd0s8m2lFPPPZc7IZjFRCSy98
	 HIdR/XukRN/MY6KSi5EicZRvLaAPj7OKs1iIsh1ttuvj1Z4cT4GenPuhAL3qbv63DSurF
	 mKKSFC1pq2kRNIyAniP5UzEjnNN9conbUdDMmhfGQSif1+ecwDOHnvfrFB5PNAmOt7TCn
	 MwPg9GOWsmlBqnjiGdpIqvNtURE/SQOV0PK/EMFuucRr/iI2LEzykI2NO8j93sEpgrzuV
	 vgMyaIZqcua4shDyAYKvhwMQ+qKCWz9DMPG7Q74RFE9btMxzk2SjOE+SAIXl58yxk9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982987;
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
	bh=gbpRQPDgtjV04zIQAsnPT0vZyLKsMfuztsvD8RZZdh0=;
	b=QpJh547drTKcOIbqHJbHxnr4m1Dx8ekTYgktXAFa1ery9GqApxPj/StGp0y9iuL4iP2w
	 tHOPo9VFguSeZ+vDJSBzuvvf4i0W/8AHr0iC3hdKqeaDnu0UrKpqbKjPzfGpwaqxk/hKK
	 q/OZk3idm2avJb6G34ZZonbwiL6q8n8vdHlJhxf8bBbPdFQ6cLWNG0zUhl9pKbpuCp/O2
	 tGJanXAq8BOkffTj41D7ewzXfeSCXugAUOgCjLu5FejkV8VtVakmw5Bo/7mDd6vXR3vJw
	 4B9jFqofgsPJsSROJvCJ8YwnaS7U9RZHZu0wjeCxB7MC4H5gvqIgsZUmOH9JJo/+nqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wgLjOAQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.47
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010047.outbound.protection.outlook.com [52.101.201.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC2606A33C;
	Fri, 11 Dec 2026 09:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AC2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wgLjOAQ2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rbdoC5Ppd7Dqa4RlAqJZwLWyyBtXeE3pmKLZLZdLjlHAJzXJlJ2QLnApE5MGBEghoH0nFc+gvgNKyY0B/DBvwDD6nyz3xN5rqsgdpdDCbBHwHYyF/UclvxKeuEtrwY8iyjjGwOyqJD4NeoqOaUgXqzQHXn3ApVi+a+WshZm5V4Pf3uw+rQzNHjtJyzSD3xvo/BVo2StQ6Ei6nVzdHqEgkBIf7Pp5emVN9Y+cvOH2mNmOGtYHvmYwunUUxj99AUuamrkyOjqyMEI4LlsfzCHo3IxPPNUWAz5xBKg+xjEBf2cAK3F9vpH8Qp/1XTVDnzk7CJqkGRG9Ym2IIH2fiB5Z4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gbpRQPDgtjV04zIQAsnPT0vZyLKsMfuztsvD8RZZdh0=;
 b=fs90rWmugvKp3RLtTw1C9xV165MjVh5UAVGCcXWROdlH6fvy9AuOxIv9T73968xSrtfLR8obh+f6ogPFp+oqo7l4oUxZ8UJZfGkA58r6aNJr+jgR0thjRUhIRlbTCFOVb++sDFEkNs9J5Knas39T99EAQd1r0jIbh4ONhzu4gyqs0D4mAwsV+eAzXs0r4Drn25FyabOsTxOdSFhu/WHw1CUNUvXKlIjNr7uIP5YqsH3yUGLC+zAYb6+bVvEfLMBtCeBLBjC407c+tP3bIaEW18P+qsiq3ShZP3nsJDG4MaS20Y5lBFq9nQWVYWkzyPTgKhX2Xkmf1hjIRgquRkpg5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gbpRQPDgtjV04zIQAsnPT0vZyLKsMfuztsvD8RZZdh0=;
 b=wgLjOAQ2DTaoYx1i3hsqk4bPHqbeM3IdKcQH78dCF+e9RlttmWb/W4t8nUJOCNhQtmK8VE+AWtA+l06F/Q7nc9tJEfxCnMuuT2+EGeyQ/WugWKdCkN016mkq79VC+Oh6JVaPR9sPBX8BWxNo861VO5BPPzfo4nG0bg8MM/GSnWw=
Received: from MW4PR03CA0087.namprd03.prod.outlook.com (2603:10b6:303:b6::32)
 by LV3PR12MB9166.namprd12.prod.outlook.com (2603:10b6:408:19c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:56:12 +0000
Received: from BY1PEPF00026956.namprd05.prod.outlook.com
 (2603:10b6:303:b6:cafe::5f) by MW4PR03CA0087.outlook.office365.com
 (2603:10b6:303:b6::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:56:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF00026956.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:56:12 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:56:06 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <ray.huang@amd.com>, <mario.limonciello@amd.com>, <rafael@kernel.org>,
	<viresh.kumar@linaro.org>, <perry.yuan@amd.com>, <kprateek.nayak@amd.com>,
	<hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <lenb@kernel.org>, <peterz@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <x86@kernel.org>,
	<platform-driver-x86@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>
CC: Vishal Badole <Vishal.Badole@amd.com>
Subject: [PATCH v4 2/3] cpufreq: amd-pstate: Set asymmetric CPU capacity on hybrid platforms
Date: Fri, 11 Dec 2026 15:25:29 +0530
Message-ID: <20261211095530.241962-3-Vishal.Badole@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026956:EE_|LV3PR12MB9166:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c2fb7f6-b992-441d-b150-08df576cfd19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|7416014|11063799006|6133799003|3023799007|921020|22082099003|18002099003|261102130727099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|56012099006|261022105027099003|261009221227099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E8bmCaAJ7+AO2gLyNhPe5hYPx48bFjL7qIHjEWD4d3nAtGwIyBY+o9hsCDm++/AeiNMPsURLbaaxoeWv2U0dgSW3/LcTdXBexDorH3axDHUQq/d6LG91zszRy3LyFhgX57nAI6iqaAsA/5tH27kf6qA90QjR/cQf30SZc9z/Mt4qTgvWK2C6rl8m14wKx4DivcqWF6JgOTvjCc/G3yEpBZm0/DJ/FOyTTI8Z7pxDJSid6gxnR8RJPp7yc96sMnAEfzmrIOeFB0h1Qj1sh8ZisqGc7seEcwId5wHoUtd4BJk7oxRU5DMIAyASfvDzHkFOOGvzVF4k6/oOmv3T9ikaN3u/90pEuNE9ruudl2um921ZD89XMJw4DlKNoj85xfjsVxEjfUKOaKdVEe/COruVAXjOqfATXxS0thm5JdLIHvaPHUfOxbrK1b1JTcholp9ySOabuXOOQIBeLWumRs5IYxhC2ukRZyeHGoL8AE16bL06esIlaagIfIAwckDtNfkt6IIkCPPweqtwzfWet8zF41dwzIEX1DEFH+rPaPVxW9VaT5tNzV8tncSV+AUjz4J00+TZdnjuSU1JHsFgnUBDi3GQKFGuUiAfLj/NEL/bJENEQeiHdFq9Ug3qLnICr9cF6psSVI367ZumW9GObRtQfu9+3WQfEyfotoN1YydJcba7rTWySLOxMy7g/4JKxcZurmdtPRqwulROBAOkop6IvHS70U0cBasBMfMKDQvX5gXRPhzLskEGDObqzNpCWG0I
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(7416014)(11063799006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261102130727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(56012099006)(261022105027099003)(261009221227099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ckZuKIPOi2pg9CBBHblU51FZAspEEess6zOCMxV+H5hjkVoqcGVnxpH1pR8/Dv2ZjE3G3ASPjyelTnvA849734pV1Uz6FQNqvK7JoUMNLUmhc0pXM2rlqEp9j2RtW5ltHcDa6O8BHgAH7FzXtQZB5WKwKlbcyemxZKafAHuFKVhwi7ZukME/fw0C30RHwit8Npv+Gloe92Q/Ez+YFg51X+maG1ebCtapdTpCPWjPANXRf2u+rrdcICm9Nk2bS60mgDUEceMjAwDSf+I2vpWyj0RROS/z2Ua+JTDUsS4C6Tiy9j3wYOzBKZzSNMVSpffWjcaluQxn2z7bnzWrV71TJQ9WpKWDAAv1PsP8u5ctFVm1nYBp5Yz0NJMeinx61jk4zHO8eWoYuqpJkyr1OKHOIrd46F54l8qkArDT1zoSaSlICViAGMzvgLfV8HyY28Mc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:56:12.3036
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c2fb7f6-b992-441d-b150-08df576cfd19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026956.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9166

AMD heterogeneous processors combine multiple core types (e.g.
performance and efficiency cores) whose maximum sustained performance
and frequency differ. On such platforms the Linux scheduler relies on
per-CPU capacity values to place and balance tasks across cores.

Today amd-pstate does not export any per-CPU capacity information. As a
result the scheduler sees every CPU as having identical capacity and
treats performance and efficiency cores as interchangeable. Tasks are
therefore placed and balanced without regard to core strength, which
hurts both throughput and energy efficiency on hybrid systems.

This happens because the scheduler defaults to a uniform
SCHED_CAPACITY_SCALE when no arch- or driver-supplied capacity exists,
and amd-pstate never feeds the asymmetry it knows (via CPPC highest
frequency or the effective highest performance register) into the arch
hybrid capacity scaling interface.

Enable capacity aware scheduling by scaling each CPU's capacity using its
cached maximum frequency relative to the largest cached maximum among
online CPUs with initialized policies. Select the initial reference and
set capacities after CPUFreq driver registration, reusing the existing
frequency calculation and its CPPC-based fallback. If no valid initial
reference is available, leave CAS inactive without failing registration.

Capacity aware scheduling is enabled by default on supported hardware and
can be turned off with the "amd_cas=disable" boot parameter. Its effective
state is exposed through the "cas" sysfs attribute, and also exported via
amd_pstate_cas_active() so amd-hfi can stand down when capacity aware
scheduling owns the heterogeneous cores.

Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 .../admin-guide/kernel-parameters.txt         |   8 +
 Documentation/admin-guide/pm/amd-pstate.rst   |  26 +++
 MAINTAINERS                                   |   1 +
 arch/x86/include/asm/amd/amd-pstate.h         |  16 ++
 arch/x86/include/asm/topology.h               |   6 +
 arch/x86/kernel/acpi/cppc.c                   |   4 +-
 drivers/cpufreq/amd-pstate.c                  | 201 +++++++++++++++++-
 7 files changed, 254 insertions(+), 8 deletions(-)
 create mode 100644 arch/x86/include/asm/amd/amd-pstate.h

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c7461439..9117c227e9161 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -435,6 +435,14 @@ Kernel parameters
 			See Documentation/arch/arm64/asymmetric-32bit.rst for more
 			information.
 
+	amd_cas=	[X86,EARLY]
+			disable
+			  Disable amd-pstate capacity-aware scheduling (CAS).
+			  CAS is enabled by default on supported AMD
+			  heterogeneous processors. This does not disable CPU
+			  frequency scaling.
+			  See Documentation/admin-guide/pm/amd-pstate.rst.
+
 	amd_iommu=	[HW,X86-64]
 			Pass parameters to the AMD IOMMU driver in the system.
 			Possible values are:
diff --git a/Documentation/admin-guide/pm/amd-pstate.rst b/Documentation/admin-guide/pm/amd-pstate.rst
index 4c5d3d8acf645..3239f138e4daa 100644
--- a/Documentation/admin-guide/pm/amd-pstate.rst
+++ b/Documentation/admin-guide/pm/amd-pstate.rst
@@ -481,6 +481,19 @@ For systems that support ``amd-pstate`` preferred core, the core rankings will
 always be advertised by the platform. But OS can choose to ignore that via the
 kernel parameter ``amd_prefcore=disable``.
 
+Capacity-Aware Scheduling
+=========================
+
+On supported AMD heterogeneous processors, capacity-aware scheduling (CAS)
+allows the scheduler to account for differences in per-CPU capacity.
+``amd-pstate`` enables CAS by default when the required architecture support
+is available.
+
+Pass ``amd_cas=disable`` on the kernel command line to disable CAS. This
+option is processed during early boot; it does not disable ``amd-pstate``
+or CPU frequency scaling. The effective CAS state is exposed by the
+read-only ``cas`` global sysfs attribute described below.
+
 User Space Interface in ``sysfs`` - General
 ===========================================
 
@@ -526,6 +539,19 @@ control its functionality at the system level.  They are located in the
         This attribute is read-only to check the state of preferred core set
         by the kernel parameter.
 
+``cas``
+  Capacity-aware scheduling state: "enabled" or "disabled".
+
+  "enabled"
+    CAS is active.
+
+  "disabled"
+    CAS is not active.
+
+  This read-only attribute reports the effective CAS state at
+  ``/sys/devices/system/cpu/amd_pstate/cas``, not just the boot parameter
+  setting. It cannot be used to enable or disable CAS at runtime.
+
 ``cpupower`` tool support for ``amd-pstate``
 ===============================================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..a1cb8d152707d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1322,6 +1322,7 @@ R:	K Prateek Nayak <kprateek.nayak@amd.com>
 L:	linux-pm@vger.kernel.org
 S:	Supported
 F:	Documentation/admin-guide/pm/amd-pstate.rst
+F:	arch/x86/include/asm/amd/amd-pstate.h
 F:	drivers/cpufreq/amd-pstate*
 F:	tools/power/x86/amd_pstate_tracer/amd_pstate_trace.py
 
diff --git a/arch/x86/include/asm/amd/amd-pstate.h b/arch/x86/include/asm/amd/amd-pstate.h
new file mode 100644
index 0000000000000..1c0eb56c8f867
--- /dev/null
+++ b/arch/x86/include/asm/amd/amd-pstate.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Public interface for the AMD P-state driver.
+ */
+#ifndef _ASM_X86_AMD_PSTATE_H_
+#define _ASM_X86_AMD_PSTATE_H_
+
+#include <linux/types.h>
+
+#if IS_ENABLED(CONFIG_X86_AMD_PSTATE)
+bool amd_pstate_cas_active(void);
+#else
+static inline bool amd_pstate_cas_active(void) { return false; }
+#endif
+
+#endif /* _ASM_X86_AMD_PSTATE_H_ */
diff --git a/arch/x86/include/asm/topology.h b/arch/x86/include/asm/topology.h
index 1825691af9410..af89b449f0f14 100644
--- a/arch/x86/include/asm/topology.h
+++ b/arch/x86/include/asm/topology.h
@@ -264,6 +264,12 @@ void x86_pci_root_bus_resources(int bus, struct list_head *resources);
 
 extern bool x86_topology_update;
 
+static inline void sched_set_topology_updated(void)
+{
+	if (IS_ENABLED(CONFIG_SMP))
+		x86_topology_update = true;
+}
+
 #ifdef CONFIG_SCHED_MC_PRIO
 #include <asm/percpu.h>
 #include <linux/cache.h>
diff --git a/arch/x86/kernel/acpi/cppc.c b/arch/x86/kernel/acpi/cppc.c
index 1c6bf56c3215b..15590e9da2dca 100644
--- a/arch/x86/kernel/acpi/cppc.c
+++ b/arch/x86/kernel/acpi/cppc.c
@@ -248,8 +248,8 @@ int amd_get_effective_highest_perf(unsigned int cpu)
 	if (ret < 0)
 		return ret;
 
-	/* without preferred cores, return the highest perf register value */
-	if (!prefcore)
+	/* Reuse the cached value for homogeneous CPUs without preferred cores. */
+	if (!prefcore && !cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
 		return boost_numerator;
 
 	/*
diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 3e0308f644778..45b80457c567e 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -39,10 +39,12 @@
 #include <linux/power_supply.h>
 #include <linux/static_call.h>
 #include <linux/topology.h>
+#include <linux/cpuset.h>
 
 #include <acpi/processor.h>
 #include <acpi/cppc_acpi.h>
 
+#include <asm/amd/amd-pstate.h>
 #include <asm/msr.h>
 #include <asm/cpufeature.h>
 #include <asm/cpu_device_id.h>
@@ -86,6 +88,8 @@ static struct cpufreq_driver amd_pstate_driver;
 static struct cpufreq_driver amd_pstate_epp_driver;
 static int cppc_state = AMD_PSTATE_UNDEFINED;
 static bool amd_pstate_prefcore = true;
+static bool amd_pstate_cas = true;
+static u32 amd_pstate_ref_freq_khz;
 static struct quirk_entry *quirks;
 
 /*
@@ -933,13 +937,15 @@ static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
 		goto exit_err;
 	}
 
-	if (!(boost_val & MSR_K7_HWCR_CPB_DIS))
+	if (!(boost_val & MSR_K7_HWCR_CPB_DIS)) {
 		cpudata->boost_supported = true;
-
-	return 0;
+		return 0;
+	}
 
 exit_err:
 	cpudata->boost_supported = false;
+	WRITE_ONCE(cpudata->max_freq, min(READ_ONCE(cpudata->max_freq),
+					READ_ONCE(cpudata->nominal_freq)));
 	return ret;
 }
 
@@ -962,6 +968,150 @@ static void amd_pstate_init_prefcore(struct amd_cpudata *cpudata)
 	sched_set_itmt_core_prio((int)READ_ONCE(cpudata->prefcore_ranking), cpudata->cpu);
 }
 
+bool amd_pstate_cas_active(void)
+{
+	return READ_ONCE(amd_pstate_cas) && READ_ONCE(amd_pstate_ref_freq_khz);
+}
+EXPORT_SYMBOL_GPL(amd_pstate_cas_active);
+
+static bool amd_pstate_update_ref(int offline_cpu)
+{
+	u32 ref_max_freq = 0;
+	int cpu;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&sched_domains_mutex);
+
+	for_each_online_cpu(cpu) {
+		struct cpufreq_policy *policy;
+		struct amd_cpudata *cpudata;
+
+		if (cpu == offline_cpu)
+			continue;
+
+		policy = cpufreq_cpu_get_raw(cpu);
+		if (!policy || !policy->driver_data)
+			continue;
+
+		cpudata = policy->driver_data;
+		ref_max_freq = max(ref_max_freq, READ_ONCE(cpudata->max_freq));
+	}
+
+	if (!ref_max_freq || ref_max_freq == amd_pstate_ref_freq_khz)
+		return false;
+
+	WRITE_ONCE(amd_pstate_ref_freq_khz, ref_max_freq);
+
+	return true;
+}
+
+static void __init amd_pstate_prepare_cas(void)
+{
+	if (!amd_pstate_cas)
+		return;
+
+	amd_pstate_cas = false;
+	if (!cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
+		return;
+
+	amd_pstate_cas = arch_enable_hybrid_capacity_scale();
+}
+
+static unsigned int amd_pstate_scale_freq_ref(struct cpufreq_policy *policy)
+{
+	struct amd_cpudata *cpudata = policy->driver_data;
+
+	if (!amd_pstate_cas_active())
+		return 0;
+
+	return READ_ONCE(cpudata->max_freq);
+}
+
+static void amd_pstate_update_cpu_capacity(struct amd_cpudata *data)
+{
+	unsigned long max_freq = READ_ONCE(data->max_freq);
+	int cpu = data->cpu;
+
+	arch_set_cpu_capacity(cpu, max_freq, amd_pstate_ref_freq_khz,
+			      max_freq, READ_ONCE(data->nominal_freq));
+	topology_set_cpu_scale(cpu, arch_scale_cpu_capacity(cpu));
+}
+
+static void __amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata, bool refresh)
+{
+	int cpu;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&sched_domains_mutex);
+
+	if (cpudata) {
+		u32 max_freq = READ_ONCE(cpudata->max_freq);
+
+		if (max_freq > amd_pstate_ref_freq_khz) {
+			WRITE_ONCE(amd_pstate_ref_freq_khz, max_freq);
+			refresh = true;
+		}
+	}
+
+	if (refresh) {
+		for_each_online_cpu(cpu) {
+			struct cpufreq_policy *policy;
+
+			if (cpudata && cpu == cpudata->cpu)
+				continue;
+
+			policy = cpufreq_cpu_get_raw(cpu);
+			if (policy && policy->driver_data)
+				amd_pstate_update_cpu_capacity(policy->driver_data);
+		}
+	}
+
+	if (cpudata)
+		amd_pstate_update_cpu_capacity(cpudata);
+}
+
+static void amd_pstate_init_cas(void)
+{
+	if (!amd_pstate_cas)
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&sched_domains_mutex);
+
+		if (amd_pstate_update_ref(nr_cpu_ids)) {
+			__amd_pstate_set_cpu_capacity(NULL, true);
+			sched_set_topology_updated();
+		}
+	}
+
+	if (amd_pstate_cas_active())
+		rebuild_sched_domains();
+}
+
+static void amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata, bool notify)
+{
+	guard(mutex)(&sched_domains_mutex);
+
+	if (!amd_pstate_cas_active())
+		return;
+
+	__amd_pstate_set_cpu_capacity(cpudata, false);
+	if (notify)
+		sched_set_topology_updated();
+}
+
+static void amd_pstate_remove_cpu_capacity(struct amd_cpudata *cpudata)
+{
+	guard(mutex)(&sched_domains_mutex);
+
+	if (!amd_pstate_cas_active())
+		return;
+
+	if (READ_ONCE(cpudata->max_freq) == amd_pstate_ref_freq_khz &&
+	    amd_pstate_update_ref(cpudata->cpu))
+		__amd_pstate_set_cpu_capacity(NULL, true);
+}
+
 static void amd_pstate_update_limits(struct cpufreq_policy *policy)
 {
 	struct amd_cpudata *cpudata;
@@ -1179,6 +1329,8 @@ static int amd_pstate_cpu_init(struct cpufreq_policy *policy)
 	if (!current_pstate_driver->adjust_perf)
 		current_pstate_driver->adjust_perf = amd_pstate_adjust_perf;
 
+	amd_pstate_set_cpu_capacity(cpudata, true);
+
 	return 0;
 
 free_cpudata2:
@@ -1203,6 +1355,7 @@ static void amd_pstate_cpu_exit(struct cpufreq_policy *policy)
 	freq_qos_remove_request(&cpudata->req[0]);
 	policy->fast_switch_possible = false;
 	kfree(cpudata);
+	policy->driver_data = NULL;
 }
 
 static int amd_pstate_get_balanced_epp(struct cpufreq_policy *policy)
@@ -1758,6 +1911,8 @@ static int amd_pstate_register_driver(int mode)
 		return ret;
 	}
 
+	amd_pstate_init_cas();
+
 	/* Enable ITMT support once all CPUs have initialized their asym priorities. */
 	if (amd_pstate_prefcore)
 		sched_set_itmt_support();
@@ -1916,12 +2071,20 @@ static ssize_t prefcore_show(struct device *dev,
 	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_prefcore));
 }
 
+static ssize_t cas_show(struct device *dev,
+			struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_cas_active()));
+}
+
 static DEVICE_ATTR_RW(status);
 static DEVICE_ATTR_RO(prefcore);
+static DEVICE_ATTR_RO(cas);
 
 static struct attribute *pstate_global_attributes[] = {
 	&dev_attr_status.attr,
 	&dev_attr_prefcore.attr,
+	&dev_attr_cas.attr,
 	NULL
 };
 
@@ -2043,6 +2206,8 @@ static int amd_pstate_epp_cpu_init(struct cpufreq_policy *policy)
 
 	current_pstate_driver->adjust_perf = NULL;
 
+	amd_pstate_set_cpu_capacity(cpudata, true);
+
 	return 0;
 
 free_cpudata1:
@@ -2142,7 +2307,13 @@ static int amd_pstate_cpu_online(struct cpufreq_policy *policy)
 		return ret;
 
 	cached_floor_perf = freq_to_perf(perf, cpudata->nominal_freq, cpudata->floor_freq);
-	return amd_pstate_set_floor_perf(policy, cached_floor_perf);
+	ret = amd_pstate_set_floor_perf(policy, cached_floor_perf);
+	if (ret)
+		return ret;
+
+	amd_pstate_set_cpu_capacity(cpudata, false);
+
+	return 0;
 }
 
 static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
@@ -2151,6 +2322,8 @@ static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
 	union perf_cached perf = READ_ONCE(cpudata->perf);
 	int ret;
 
+	amd_pstate_remove_cpu_capacity(cpudata);
+
 	/*
 	 * Reset CPPC_REQ MSR to the BIOS value, this will allow us to retain the BIOS specified
 	 * min_perf value across kexec reboots. If this CPU is just onlined normally after this, the
@@ -2248,6 +2421,7 @@ static struct cpufreq_driver amd_pstate_driver = {
 	.resume		= amd_pstate_resume,
 	.set_boost	= amd_pstate_set_boost,
 	.update_limits	= amd_pstate_update_limits,
+	.scale_freq_ref	= amd_pstate_scale_freq_ref,
 	.name		= "amd-pstate",
 };
 
@@ -2263,6 +2437,7 @@ static struct cpufreq_driver amd_pstate_epp_driver = {
 	.resume		= amd_pstate_epp_resume,
 	.update_limits	= amd_pstate_update_limits,
 	.set_boost	= amd_pstate_set_boost,
+	.scale_freq_ref	= amd_pstate_scale_freq_ref,
 	.name		= "amd-pstate-epp",
 };
 
@@ -2431,8 +2606,10 @@ static int __init amd_pstate_init(void)
 			return ret;
 	}
 
-	if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
-	    IS_ENABLED(CONFIG_AMD_HFI))
+	amd_pstate_prepare_cas();
+
+	if ((cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
+	     IS_ENABLED(CONFIG_AMD_HFI)) || amd_pstate_cas)
 		amd_pstate_prefcore = false;
 
 	ret = amd_pstate_register_driver(cppc_state);
@@ -2481,8 +2658,20 @@ static int __init amd_prefcore_param(char *str)
 	return 0;
 }
 
+static int __init amd_cas_param(char *str)
+{
+	if (!str)
+		return -EINVAL;
+
+	if (!strcmp(str, "disable"))
+		amd_pstate_cas = false;
+
+	return 0;
+}
+
 early_param("amd_pstate", amd_pstate_param);
 early_param("amd_prefcore", amd_prefcore_param);
+early_param("amd_cas", amd_cas_param);
 
 MODULE_AUTHOR("Huang Rui <ray.huang@amd.com>");
 MODULE_DESCRIPTION("AMD Processor P-state Frequency Driver");
-- 
2.34.1

