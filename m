Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982972;
	b=Ft0H1A4ag2ru9CehEJNqeXAwtR+j4m5/lWEmsDS11pegj/4kRwPGtjhbVvWU9L6AJWpA
	 OKGQ+/EG3HobpxpTJl0Uc+TK4zo1jcx1q+gO7OoItkm28sITd/00dlUteguHyDSqplVw1
	 oeQ/ga1x+jGQKNxINyXcqbH2a+9szXvzy1iBqhNj4wbyVIsi4OYZttGQIrjCXYdOtjyY2
	 TDFptKBV+JDHjKDY41u8/pHXsXaS/fwBgNXzEl5Y68pFk+flZ8Xd4XlpIO/t0WEzLSTyG
	 1UETNPxMuHfIrK7xGWn+CRjLDJZqZxj3e0tlGWA2bVQXHX+gygquqePO5+OiFlhwRZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982972;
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
	b=V9IhS9msdlUv08S0/XaGIaiuLzoA2ZFK77JfSYTVYl0y3dO5G1PZ8hQi8kNDiDUJhBU1
	 NEsfSNqtcV4WUqSrQx0rHJAVHDKL4yGDoUgcxnjFhvOBvt2TLNfwp0ZchBcwMp+k+aL06
	 sPi8Cu9KwjervvjPz9+p5ddiXMrACyf4d122TJcPRcmwQIk09e0wEPgAM9fhCuBcXM8K1
	 e+UKbZehZ2L175UuqOexSXU57foJo/YdedyWgR9ZEhVprTAckAw7EXY2/SyTStdEQCO4O
	 HEDOMdiOaTisSqYx1T2ZjQWBQIOik/LGF+0oQXykp3zmhG56k80glkGDrro/qxdd8LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vpUolmBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011036.outbound.protection.outlook.com [52.101.52.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E19A606A681;
	Fri, 11 Dec 2026 09:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E19A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vpUolmBn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dqEfaDTWG311DQqGfrbZE9mSTCh9iOhU6eHajnS6izFHEpsD8jHWd59ns0jmgJZXX0Tv5VBnRMWlX3ojZ08wskfBDySX/qhc2c0/OTO8P6urK6FlMKSKTYMlJY55wjMKLYjCYXZs8JugwM/hTKVHFZ5+otxYLvbc+3U6X7YwdFWRVicFQ2aDOBBusu7ErNxLDlYA4zmK/9D5CpqXvz75dveg3ZOpmRdWTk1Ret7bKdbMDcru/oqRMeKa165ydJwpl3dCAqEv/D1lb0t0suLytyJLYosK0yBd+89CP6Zl/RXyPePindtyI+FI5/mFEiv+5y7+5SJERXrll41RXQ34Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZoADAD364EyadSNrbqI9mrBKHnsKZUvjCEAE4YOO7mg=;
 b=o+ytBwtXsVwYNGpbi8b7gasDmdLUXFVES6eSaZUxMGT5h89ZbF6lL18EC1ykzPAFHAAAuFzmZU/u8/7yhCzfFjSEZv4h6eaFMqamCFYNaRipbIKwaH1XNhNNg8uambiP5OgMxpGXrE6wRDVscl2Ox7FAgTf3X8EL+dbgtjyVADUdaAAumXXbojhzZ2lI79PzF0yJc/Pru/0/v5IIbOs8kqpahWsXpUjSVYKUwMWFQIKE/pFc/V6EjBsHZWyOcHZq2U6rcAtvya7bUizfQ0JxMz6IolNC0ySvZ4e1ZcJ5UUArcJddIIF+aSoffvMmkXWDyoXXqMPKasJGH9tKOLfbvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZoADAD364EyadSNrbqI9mrBKHnsKZUvjCEAE4YOO7mg=;
 b=vpUolmBn++bAWfiX1T/QamAlc8e66RVNR8BXJAgLdhOHaYzu3+09UpUJ4ePWBBL+L0NJB0ODZPiKtNp4unC3Rx0RBzabrtJXKazK65kIwWPw3rB6dZkMOQ2eOdLbKu8SLT6GW4SrMKD1HEVKCMVEkf3t4qCzD+cturyruaJm+Ok=
Received: from MW4PR03CA0018.namprd03.prod.outlook.com (2603:10b6:303:8f::23)
 by MW6PR12MB8900.namprd12.prod.outlook.com (2603:10b6:303:244::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 09:56:06 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::7c) by MW4PR03CA0018.outlook.office365.com
 (2603:10b6:303:8f::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:56:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:56:06 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:56:00 -0600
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
Subject: [PATCH v4 1/3] cpufreq: amd-pstate: Finalize prefcore before registration
Date: Fri, 11 Dec 2026 15:25:28 +0530
Message-ID: <20261211095530.241962-2-Vishal.Badole@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|MW6PR12MB8900:EE_
X-MS-Office365-Filtering-Correlation-Id: 93dc2931-1a47-4106-31dd-08df576cf9a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261022105027099003|261026140227099003|921020|261102123227099003|261021121427099003|261022075727099003|261009221227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	kLP0oVPVT67UxwteSW8bDPH/l6CbfaC4y6+mhBRDvIR3xpcrQfM69IZzQKP8GIzxKm4P1u/8A0hBErj+c7J+oV4pPbuiYrpRlU0X8hD/DeKUAKAJ7mQTN6u7ko4aplCzptzKoYSggtGz07WiDPwNKU9tp73AJ56zeBtuhmm/f8z1a+XNAvTphDI/sO6OsOndmwJIaJX82IcrSqgBePXAqkpskoBrg6DfxWO8zPjq28gP0ohanuEs+i7Hhz5RHDV/zuWjWKSOc6InwPN2Wy+Ujn+km+Qmks9gwLe+t7MlMQ2Ze+C44pWzT+DQkqpDuRJwDoQgDSR1FYYvP5s8u/IY/9S+BWfikZclNAbdVoRMSYGZqn0r7rK7Cr8VUIV/VVx4uUP9s5mZS3Fw2L0igyE1Y1VSrY1ow+X7+4LmaKEjb1suAcPMOKDc1BL+DFsu0yPqE434Ys5szzQDHSHdr2BBV55IRmTPo+Q/bTv9fBGPN58qzRxYzl0xjVfp+2WPlCfnMOJJdsn4Z8/mYHgVabjxk2V/qfsokIt/4xxqX6ntWD8c3pxE18QqFp4gnSyA7XkPsSj0RuU6Ol62JZAhlkirC2G9tBoHkjv9MZfJvUFVyFVDXH+hKwQoBkzRIyLz2l05szG3BaGNFEt8uf57G8CRciFT7laRXZjMESmncZjb6PSjiKAhZBSWoI0rilcIqorZoiwbcK3hjrhBNNyQiGDpM2M5y3mZzdqICVv8p0GhWEh4RuE7NToNCSZb0GaUoTAj
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(921020)(261102123227099003)(261021121427099003)(261022075727099003)(261009221227099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NcE2jHQWSkasU5XXrFKUsulCeZuFvZGDWQUSHrq3zwuX7p2l/7VuY8+HJ2dyftq+8xLoiHy0pjqRFv25SvfYQGsnxEzJOkL9tPvnpBiBZAm1VyQrt66uj/JpUD3urVsjvsVn9c94vIm77ZD4Hg1Nbbp30qVQbeylrw4u1HlkSMRlxzCS8drdhMubM/zfRaBFr2iyLNGT1QuT2cuZ51kNdnJ+wjs+EsFmGz7fRrsPNQSg8bnREeBH7nfBL2A0YsK2tLJ3xSm9ArF+Qv+Y/Z3JENtZKFXosrglySSuo06H5H4uvBQPVp344nOTX9K++KaQ1ktRDdtAro8Mo6Tzu+Vu8XF1PU71gJnUovcNdNYf9gYbvtXYJkRGom908rMu3jGMGtJjjJtf816Z+8QsJEdXP2GPJahZGhLurhT2d3tN98QSMA+bb6N6rM5YeoWgsnWW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:56:06.5009
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93dc2931-1a47-4106-31dd-08df576cf9a0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8900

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

