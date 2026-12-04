Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390944;
	b=hKgnhpaS0xo45J+kMnjGwTUZcV660c/ZNUryatsA9qOLL1x0gix6ZpP1FZ5R0gfJBEOx
	 ckPLHdieBDAlNLilscLINZy0/whxWg0YJO1DuDMpX+FcQJ5roXKZaRR5TIxS9CD96aqAg
	 MlG9Rtn5+PO1ic51szpXDUhyR2LvtmFqz+IjKrU/LzMuaj5ef4H2ihFfWVWw+EBJmDfL5
	 nUhqt92dF03qcHQf5rFVYw+bWN4K1fFRygvWJsUmmhSeWYHDxMQVW1qTQCP6u5LQCtoh0
	 4KvpehUXd3hLOfCzKfraDaF7rIeAAeNU08C4Umm+9KRXueQFPm+xS72a+djfvcX9Rcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390944;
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
	bh=ZoADAD364EyadSNrbqI9mrBKHnsKZUvjCEAE4YOO7mg=;
	b=nUe4CYYyb0sIoxYeKV0BX684p/WOl5CZpf5OEncC6WBj2LpLt4Y/9MAe6WZEJJ2zwvrj
	 x10evMkATVF0hx86U6nLtBVtMQnOYySNh37Iw3NWNIDNGtC/FzILBQSzNe7D8NcUD7bsM
	 MFCCz/zENCZTDgVDbvJQXbwLhYdUiNPMAEZCNvf2XpWF08+wVVKz1BojlI5+9gfcyLljJ
	 joS3Ev2dQvlZR2I4UeVlq4YGZiZPw5c5YQE7BJHYqoQNZj6EuHAs02ecOHeLWhrzLkaL6
	 ukeq09SoGA/OqGjsLsSVAI2A0me5ucw7cPF4JwHItjn1r6APdBqwrB7OB9KJYYvieew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=moOavmDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012048.outbound.protection.outlook.com [52.101.43.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BBE606A336;
	Fri,  4 Dec 2026 13:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BBE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=moOavmDa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bLkYhtClfRXNZH7lEExYWebNtSVBpAFozUC88QiKTXMsMF4EW2u4bH/3boaINK+YLZTrt3axCMIRxNk+h2d16BdBjXETj5bdLdb4MLW1bBLSmwnZw6mJbrmS0FvI3E5UvfNSm+dYT0GeMFJ5zoeRZZ2Z1x94jqxGYv4LvJpAf3tE4rNJTxCnaRlIdymk0vAklILJZezUFyhU7/fkVJ7Eb31LKZXl+yMsA+ou8cYITPxjqTuKVlfayrs91aTg+C6DSl37pgGsQ1Luftk/eT9P6GCQk9E/O5nTj5Vd9IiWbq6ppzyo2SdGN6VSWNGcW4lmG6RaLvVnIxjN5vYkXQ6+5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZoADAD364EyadSNrbqI9mrBKHnsKZUvjCEAE4YOO7mg=;
 b=aAlprcnNHprEdS8OyMC8oJkbeahl1pyYUZvgGCgdPK0Omvr/rH9FKFnHL6oMYHBbBQhSKJzsxzkqPp6NQxbQy+Ase5oxvVBrQj6TffoZtf+/9JidG+9btiT4sVNijgrJeH1BJzk05FPLdgtfXJALL1MzbeAyQgdPhWyD3BqGPHsyhONWJuDsYGOZrXyle+rRxj3BvE7xxRfOQMMS9RfB6ojdsqfJzBFZPCzTToUnh+xugAQLrwqliG90QlGZQH7DtQKvQPHMPcaNQU6CG3Jj2ezUHAoATNesR+A4bRdq2oGoZfNo0sBJqHgXHvcqAKmvJSkXVk++XnUhKN36Cee64Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZoADAD364EyadSNrbqI9mrBKHnsKZUvjCEAE4YOO7mg=;
 b=moOavmDaDYU9uNZMGRX358ARkNerzVsDE3vqyi73qPfl/E16YSscWDRvwUDQSe6r+E4rdJYO9cOJMMUcfMCtTYlmUy3RWBnWOPL8gnHf9sHxk0S5nL4aNI2Jv6V7oEH30vqbilSlKICUehdvK7ikajgVm4vLMNe7Eomh88rhGP0=
Received: from BN8PR04CA0044.namprd04.prod.outlook.com (2603:10b6:408:d4::18)
 by FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:27:49 +0000
Received: from BN3PEPF00022BC7.namprd05.prod.outlook.com
 (2603:10b6:408:d4:cafe::9f) by BN8PR04CA0044.outlook.office365.com
 (2603:10b6:408:d4::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:27:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BC7.mail.protection.outlook.com (10.167.248.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:27:48 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:27:43 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <ray.huang@amd.com>, <mario.limonciello@amd.com>, <rafael@kernel.org>,
	<viresh.kumar@linaro.org>, <perry.yuan@amd.com>, <kprateek.nayak@amd.com>,
	<hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <lenb@kernel.org>, <peterz@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <x86@kernel.org>,
	<platform-driver-x86@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>
CC: Vishal Badole <Vishal.Badole@amd.com>, Mario Limonciello
	<superm1@kernel.org>
Subject: [PATCH v3 1/3] cpufreq: amd-pstate: Finalize prefcore before registration
Date: Fri, 4 Dec 2026 18:57:13 +0530
Message-ID: <20261204132715.1668516-2-Vishal.Badole@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC7:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b528720-b9b3-430f-b67e-08df520a63f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|7416014|376014|82310400026|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261009221227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	yc9tD7ZVI2USorSzLKbKv210v6n6El6WjeGQMFAMqtULWSYi3OwZhLR0ocuqDZkiMUBQY4/VbeVXwe1UgAQyp5vD5fKc+rDou6Ut1WJzwvCybBG3WaBqq335aIMRZa9d7yUwCvI47fpz1ZMJLfSifUoorM3xcess2sZZLa7B7QzrKnBeb7UU/PXongpTMFrDJwQUT+zpmF28CPXlSp6RqiJ3a9sHOCWfXukEocCB/1dlK5fvNEtzWnh9IjcK7PNVyi7M1HQWhg6VMwM34JSJG/MoXpxStfGjaoqMZ7Q9E0qMEH3tJvCJmV2JKtn24UoPdXDRp9j3RZEESJskELi+4eUCHgd2EhDLnzPhRISsWRhTAlio3bfIicbb3McdFA9tp+twVASatJyW8k+8KpemEzZOIkfyMVnRynmo7/MOVoqiU4aMe6GcQnnKhrdIoIDm5mWDmZNbRHP7taxWziIS+mv/XdfW8nWJN/MkXxY6dY63QOUoHZHvyVIYAgEgltfEGMJ/Clg+z2FKDDAmgVRJw2B46OCVuAxehMCrPs481AndvEPh8q6Le+V1D+JsrVrUKYmdBUqPj+Rt8/d1fqbEHXRZt6/NZBI5nnxk/SHbpsiz+T8fJfZx4x8TOnl/jgGb0KcPWgrQTMHHqdXAhJq6Gnp2MTuI+kb9ou2dLmX1pq7zwF8JAZvzJgvZ1K/M39+DSc6hR13yQMdjrlsaEoHU+Iw+i2bRqey7uY2aPkDA/5e3axTQX5cw/zeB0qNIGHAn
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(7416014)(376014)(82310400026)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IJCBI0Qm3pktxeTCVw7EXlFgpFF78axUGG5igQBBoCZbsmQN7jnREFUTkPE4SZ4+rWF7+tWUSVGaLQo/K6+a6QqEm497Zlarf1cnpHp++JMpDRNBepnGE82zRucjUsy9J8lYrZZJAQCGQOFtvHRSlFDEs5ZgmFi179bgdZvAqiSAQkKPjcigUw5AqGHX1hRneShuYqAk7nBWWCUPNJlOQTC1zVM4wKHWt5BTOHKpPIYJyZybGTeC+vCS/IFyNUplFKdhSbFRhyrFNAcEli5qlxFvh/P6z5fbgHolMjSqaVfqaPlAaJkRkOZQKQE7J6Fa7B+oJNf+jar7cw8QUoYq4YRGi+qiuaezDpo5VXX6FurzVZwC1gToATv2fMPB/AZGNe6rFYjN009B/rr4w5OuJlFMi6qXUBJI0RzlLFsRp2oER62dvqQs5CvbVFOJg0L6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:27:48.9810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b528720-b9b3-430f-b67e-08df520a63f7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062

The choice between amd-hfi and preferred-core scheduling applies to the
whole system. However, the HFI check currently runs during per-CPU
initialization and clears the global amd_pstate_prefcore flag.

Move the check to amd_pstate_init(), after preferred-core detection and
before driver registration.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 drivers/cpufreq/amd-pstate.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 4bedfbfc18b66..3e0308f644778 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -956,13 +956,6 @@ static void amd_pstate_init_prefcore(struct amd_cpudata *cpudata)
 	if (!amd_pstate_prefcore)
 		return;
 
-	/* should use amd-hfi instead */
-	if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
-	    IS_ENABLED(CONFIG_AMD_HFI)) {
-		amd_pstate_prefcore = false;
-		return;
-	}
-
 	cpudata->hw_prefcore = true;
 
 	/* Priorities must be initialized before ITMT support can be toggled on. */
@@ -2438,6 +2431,10 @@ static int __init amd_pstate_init(void)
 			return ret;
 	}
 
+	if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
+	    IS_ENABLED(CONFIG_AMD_HFI))
+		amd_pstate_prefcore = false;
+
 	ret = amd_pstate_register_driver(cppc_state);
 	if (ret) {
 		pr_err("failed to register with return %d\n", ret);
-- 
2.34.1

