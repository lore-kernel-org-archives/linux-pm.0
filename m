Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982975;
	b=jvHe/f4AU1Zlf3J9P27vWv4aEgkc28CAvkS9f9kIYn0ihtCSfo1FYA+B//q/gtmmTOFV
	 i28bx2XpOizM5WRMVlVNG0QiaVnX9dpy0UYE+b4J4gOUjWi1eDjiWVTk6qIrogMP31+gE
	 JTObzsPMwxqH932RQESRoGV3ZkWb7eJzkWsEQGqGtfYsprN+yGd9Rgzf9FRPnRlJAjSBG
	 eycYNcleyLxRv0wun46EpoPIMHMIh+NXdUQHcG/8HsShqSFmyTVj7xVM37nYFyxRz5227
	 AUfifCfh4RTTbnhT+nq2pdmTyAxtsUzOz4jzCc/aFqYbhVjC7E13T1tv6ukTmwWHMCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982975;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=pVvAtZoRAwdaeUSTZXB+Yk8fhX7u76tphcHp47WHK6A=;
	b=hNN/AeFzG8V6/CtOpXBTZ6ZvXLxcdwVs0Yz5PTEh3E3LK9uRNpMTFedF8fI7koJY0rcJ
	 Ol+csw2mWbGLtYtZg2oDtcsKCo0oRjYJqlhCWWuW/WPd4/oenduQHjkpbqdbxOpnECoi/
	 eEOwqvgVNWaUxppq5ASpzri+4fIbHNG6YlwY5hnCEoW+3gmyKKenxpFj5l8ayes+adTlB
	 3yZO7P2R3rysryW+PN7CGniyq2CcSs8rm9wC2FVw81nIQ62ECoicWUVUlL6x6JHRQCXIF
	 bxKAnzNSOYtqNP8yX04zRJ80B1N1YDEqpm3PkKa3yaWCJVNS8qqumPMfER5IKWOGD+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IkLkGv2Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010003.outbound.protection.outlook.com [40.93.198.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E882606A680;
	Fri, 11 Dec 2026 09:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E882606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IkLkGv2Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5tXaMoOv2rvNGb0As+JKFkmY4gsS71BIijMGy5FHKTVDYPu3wmuDtlpTrRaGGCmp2PDNgzjtlf6tYygKhbjmouQ/13nwY0P6j9ze7ZRbTTQUGeNtvXVuYlBnGVLET8iSOfj5Ifjpbr8hMF1MHGbojx2ZE5/rnzNqPDyQh3yZZTaAibrixaqgq9N7d9ChOKyxNr/qMyM7vrD4+R5rYiLudoajNxQBBFv+kRcUJ6sLYQKhQJsylDGuRGv56WX/eylORADMsCwmTocIJFc5tn9syUBbrb9KMslXC4YdNNh4v3YGgtOYIoIw+23/PiD9atQBoxPez4gBeEfHrF9G+lAeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVvAtZoRAwdaeUSTZXB+Yk8fhX7u76tphcHp47WHK6A=;
 b=gD6VfGe7EapOG6mrf3NgrpPufodmwbYvbfGapMAvgL3aTy7zJgeQqyRzSsiXDrcAijJvYPUkWY626wOOqOh0cJ0ClO2VLnolPKCFHFsaagv0+p5TdxpjboAIMBQbRbm/vcSr8bc4Shwl4aKPvSRjdhBk38Y4iJk2XLY21nrKIKNS63r3xEiXpj7LWOBBisNWUMunggv1vTjakJSD7OWEiUvd1q+cfUWl8H0UjFbCFEpcBq+KpkgrK403t8z18VfaCbtmjoA0wcPim/nS97tEzR+rWhXDVt0xUevWeiTdguZydCSidr9JifPKoFJ1TjkgT7OYbpyll8TQiYBeLw1ehA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVvAtZoRAwdaeUSTZXB+Yk8fhX7u76tphcHp47WHK6A=;
 b=IkLkGv2Z3qIfq+2PwQl+QRZgevKsoNKtwCgacTOSf6bOXJJBjOEPxPMQyUcflcA54NpyFDlLrJ09ZtEyx9VrTH1Yya09yMA5C2yKpCcA7hWX3Nh3tvOFzraqhwPwRhSR0cDjTi/pN6D77zt+vfg5cuTbawbQDzKOTIv7nQylh44=
Received: from MW4PR03CA0086.namprd03.prod.outlook.com (2603:10b6:303:b6::31)
 by CH2PR12MB4261.namprd12.prod.outlook.com (2603:10b6:610:a9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:56:03 +0000
Received: from BY1PEPF00026956.namprd05.prod.outlook.com
 (2603:10b6:303:b6:cafe::6f) by MW4PR03CA0086.outlook.office365.com
 (2603:10b6:303:b6::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:56:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF00026956.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:56:02 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:55:55 -0600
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
Subject: [PATCH v4 0/3] cpufreq: amd-pstate: Capacity Aware Scheduling on hybrid platforms
Date: Fri, 11 Dec 2026 15:25:27 +0530
Message-ID: <20261211095530.241962-1-Vishal.Badole@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026956:EE_|CH2PR12MB4261:EE_
X-MS-Office365-Filtering-Correlation-Id: b82c0fcc-222c-432e-cbc9-08df576cf766
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|18002099003|921020|56012099006|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261102130727099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|10067099003|261009221227099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	cV+W7Ajwpg3fA0PDNtqO4uF0tph6cL/ZKCH/vmRX5yp+e0ZpdFM6ok1tTltaIxnOCVDnmzBLpHG6ra3t2jbuBbVTfBKtSp5jHMkAWAWnDLpOb6W20ekGmpGstOPO0q/e9KGjQb7Bp8SbT1jwL/mqxQkjmtXf6kay30xLPjS35MHRp0cMvlWk26dpz71/hivcob6JqhDc/EgbooK/Y40QRWUWJ6/7QBwfMySFlcUB0MSuh4yUmzjIND14E2CsUjU9++YCMc/+z4r3u3J+9P7mVOv2TLJ4zw72IWDUPUy1HUcoR4RsqsD45GHTbsdmrolkuO9IXM8IXJeBixLrClL/nrnnsU5q/261tnfzhhODfejg2x6cOYNyM+xhCcOfOq1ai8WL2b+BpThuOenuFQVq01+95kWDQ6U1aVZqk4kbytxr24cm+kdTO0EzMF+mnk5K2hcfkVPFcaa7s67xbHCPx8mm8kwb2bovIzPGMGFQbxSnfL9WJI+yEhzazXMx8AayNBiU0UOm74IXGUTtXVKv6r4sofv3nmN3CLlDhI1bcg+fTG7TovAGYO8BzTMNQOGmcGEQQ6Huk4JSbOmLx60rZWAatDrm1P0+mpgBEIgVojh5TFEz5dJNzSceoEUNOtpy7e71+hME98isY6NmG49APxHI8DZ24RRiKkPv+9irkr/PEVwJPQBjSZy5UukFoDn4Jf4RoEcBKFL1JYKKLSiCOg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(18002099003)(921020)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261102130727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DkqMqzdpgz3JltFOTO1jjTlm8Iu7f3C93NNWBSJn7aT3bUmVo/5vNxE1U1xuP8YUOVnW3aBrzHuR/mrLBujqgLdGwAGOYrdnH+B+XAOCtAP6fb+ihTJRKos3qgtq5S0t0xzyBcM9rBoXLoiSGysb24VfomO+igi4d6cmf0uTFSeIVb56EfGpuY2A8h9av0FhCAhjpSGo9tOxtGe8Q4ukWSjqT7bONoXiQUQDezVmtxwDW0vf9r6SIr7PL6xvFSG65oxERjI9bIVynyD44xE6r8ClOWfG0C9huU/uFkRmwwksqVEeyme19WGAIqg5v7SE2Mk5Dnt3wCLpAuGFxMEe4nyXo/4b2cp6qmV0vrRudCQEu66nUk/agUoRLI1y+4cf5BZlehfYKglvuyWSWx6H1h1xifUpoX6rJ25CeYdrqacNR6irNtWajmIAkBHJQe5l
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:56:02.7421
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b82c0fcc-222c-432e-cbc9-08df576cf766
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026956.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4261

This series enables Capacity Aware Scheduling (CAS) for AMD heterogeneous
processors.

amd-pstate does not export per-CPU capacity today, so the scheduler treats
all cores as equal and places tasks without regard to core strength.

Patch 1 moves the HFI check before amd-pstate driver registration, making
the preferred-core scheduling decision before per-CPU initialization.

Patch 2 makes amd-pstate publish asymmetric per-CPU capacities via the arch
hybrid capacity scaling interface. CAS is enabled by default on supported
hardware and can be turned off with the "amd_cas=disable" boot parameter.

Patch 3 makes amd-hfi stand down when CAS is active, preferring
capacity-aware scheduling over HFI-driven ITMT asymmetric packing.
HFI initialization is deferred until amd-pstate has established the CAS
state.

Changes since v3:
- Rename the x86 topology helper to sched_set_topology_updated().
- Select the reference from cached frequencies after driver registration.
- Remove the separate CAS-initialized flag.
- Update returning CPUs; rescale peers only if the reference increases.
- On CPU offline, rescan only when a reference-frequency CPU leaves.
- Retain scheduler-domain locking for runtime driver transitions.
- Reject bare amd_cas boot parameters before comparing their value.
- Document amd_cas=disable and the read-only cas sysfs attribute.
- Link to v3:
  https://lore.kernel.org/all/20261204132715.1668516-1-Vishal.Badole@amd.com/

Changes since v2:
- Select the reference by maximum frequency, with a CPPC fallback.
- Scale capacity using cached per-CPU maximum frequencies.
- Refresh the reference and online CPU capacities on hotplug.
- Add an SMP-safe topology helper and remove driver-side SMP checks.
- Link to v2:
  https://lore.kernel.org/all/20261125172031.741740-1-Vishal.Badole@amd.com/

Changes since v1:
- Add a preparation patch to finalize prefcore before driver registration.
- Select the reference CPU from all online CPUs instead of assuming CPU 0.
  Scale by maximum frequency when available for both CPUs, or by effective
  highest performance otherwise.
- Update the reference when a stronger CPU is initialized and rescale
  existing CPUs, including offline CPUs with retained policy data.
- Move the public AMD P-state header to arch/x86/include/asm/amd/.
- Defer HFI initialization to a late initcall for the CAS state check.
- Link to v1:
  https://lore.kernel.org/all/20261114150310.1377654-1-Vishal.Badole@amd.com/

Krishnamoorthi M (1):
  platform/x86/amd: hfi: Stand down when amd-pstate CAS is active

Vishal Badole (2):
  cpufreq: amd-pstate: Finalize prefcore before registration
  cpufreq: amd-pstate: Set asymmetric CPU capacity on hybrid platforms

 .../admin-guide/kernel-parameters.txt         |   8 +
 Documentation/admin-guide/pm/amd-pstate.rst   |  26 +++
 MAINTAINERS                                   |   1 +
 arch/x86/include/asm/amd/amd-pstate.h         |  16 ++
 arch/x86/include/asm/topology.h               |   6 +
 arch/x86/kernel/acpi/cppc.c                   |   4 +-
 drivers/cpufreq/amd-pstate.c                  | 208 +++++++++++++++++-
 drivers/platform/x86/amd/hfi/hfi.c            |   9 +-
 8 files changed, 264 insertions(+), 14 deletions(-)
 create mode 100644 arch/x86/include/asm/amd/amd-pstate.h

-- 
2.34.1

