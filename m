Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796544699;
	b=lUREtveVYzXLdZf7KSv6APCsVXOwLoXG0EXVWrqN4xHfREPE44J8pDgGUN0H2cfr3niC
	 Ayfv6cxdo0fUMrA05kBbTdlOBoROU2xFHx4pfuj+zMdeGl+NtSxvIh3XCL/fP5dGdvKWe
	 5rEXmRJADqvHGrKF2Gh4//K3ndLSvMcq+I0tuCP7uvp452iYyaoaIfZ8081LN4eGnWnoU
	 Unf8jZVRKsc3gm+d/Hb1WYaeTKikRa++u0zme2pRmVZy8CU+J91OVLgFyrE1IaLsPIs5R
	 dY8mzj9bO0RtxC2hRMasJg3u0Eo4AjRQRhnSij+IQH2tOmMD3SLHDgm7fBbeaTCuADg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544699;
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
	bh=NPDes8lnN1D7I71c39UycmO4dPHKRvnCDa751Ex1ik4=;
	b=KK7aaFOo1uNKem4GtLOr9Xx/6ourAfZOzN0t/QZeS2p1kORNEup7gzfmfSHOJ5tXTu00
	 yw7co4I72BxE5Od6EUaCq2PDkPBPAjJYcaamwkyIvwfp85KXBpPTGhn1rwD0fhwtF3P7R
	 XDnbERB+pDcymjYKxIfmeUeA4zngFpGRTZlghpWTCGO1HH/fC5Klt+7iDttko1TMoeZYe
	 qQpdhqY+xWslUE3Tstaprhis+2+K8hMMjHhSkFERW4fBVhP6ABMvAmMrgBdygsDrau4Z0
	 GHgvj8RmXrFwEnVYucLcFgQmq6zGNHDytiw/fBo6I1HyQb7eQwJUEQQ2lXq+L+Fg9GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w+mgGIhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013020.outbound.protection.outlook.com [40.93.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64857606A31F;
	Sun,  6 Dec 2026 08:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64857606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w+mgGIhT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vetP1f7s1nPK44x0Wqd2EFAplPiB+qaMJmteY9Hrvd1X2tIS6ogrXILXQPqFcbjL8SDV2PUo/iAtryP0Mhzu8jL6UynidIYvPLP5f/556S6OmbLvlw1B7Fbplr+aSH4eP7HLAMywV8+SDAMO8pOZ4PDiC41VdaIFYyzYcS53sZL0HDHQ2yUP9d8fUPrfsut/Manf4N6aOsylBBgnheGRpIu9F0VK9EFgAVv5KS1SvAmHrOegSZ+BTIDSYygY75RvF98B13xakvkEX/Iw1o+k2fs3Be4EnyQV2zXe6DZMvDtvyO9c/Qhf29Iu6LgFDd5cB6t5UX7pR8lCbgf1hq3HXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NPDes8lnN1D7I71c39UycmO4dPHKRvnCDa751Ex1ik4=;
 b=MZXbHJrwMazY2dniYiY5Yz04SOmUeBJ5wM6gS8HG1Xc4r/2RvAnCYsG+ucz+ORwVnBgKUwWvsVY4v/0NSDTHH/RcsH6Hp+tngviuiWjjMbVea/Blw9HbTkAxNjOL5s9HYcZ3aVS47RE0OIQgAzLmSi4eyLPavg/d5TQXh9Oj1dPSVHvDfoilcQsL7DQzAURTjgynB7a2N68cpdIMGpgllpp59fK6dc/eTDl5MNLpT6n8Vb395kp+jJyBzWNTP4wpua2FhaLEHtjbFg/lXs0c+cUc8IhutUEanOKztv88OkwbEOalqygVYUDgZZkbbAQ3gR5IpT97br6eKmEkXSavMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NPDes8lnN1D7I71c39UycmO4dPHKRvnCDa751Ex1ik4=;
 b=w+mgGIhTT9Qfes0tWFvoPI/2LII1V/8uNTG3d5KxIajnXLnEI/Ov93BUvaW3m5GPqrf2Z6MFABGaGxQ5FluvThihMXrPmPtaqZ2kpr4DLnQ9JZfDLnnLPei6V6TXCK4lojzBuBk8FrcWPCN5MCbn/1uNE/TpDETk3n3YwdQ1nkM=
Received: from BL1PR13CA0085.namprd13.prod.outlook.com (2603:10b6:208:2b8::30)
 by DM4PR12MB5746.namprd12.prod.outlook.com (2603:10b6:8:5d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:11:33 +0000
Received: from MN7PEPF0000014A.namprd04.prod.outlook.com
 (2603:10b6:208:2b8:cafe::91) by BL1PR13CA0085.outlook.office365.com
 (2603:10b6:208:2b8::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 6
 Dec 2026 08:11:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN7PEPF0000014A.mail.protection.outlook.com (10.167.254.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 08:11:32 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 02:11:30 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <ray.huang@amd.com>, <mario.limonciello@amd.com>, <rafael@kernel.org>,
	<viresh.kumar@linaro.org>, <perry.yuan@amd.com>, <kprateek.nayak@amd.com>,
	<linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Vishal Badole <Vishal.Badole@amd.com>
Subject: [PATCH] cpufreq: amd-pstate: Refine EPP tuning for Zen 6 platforms
Date: Sun, 6 Dec 2026 13:41:11 +0530
Message-ID: <20261206081111.552257-1-Vishal.Badole@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014A:EE_|DM4PR12MB5746:EE_
X-MS-Office365-Filtering-Correlation-Id: af8daea9-9678-40a0-062b-08df53708a33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261009221227099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	HjLJnehuwgAEylgX5IJyRSdpK/MUI9+acTM8RBdEUyutVnB58a3ad+TmjKviu2w0Ji3hkhbLt+yDT9oGbkm5hRBK4GPftqlJDSSbv2YtlWWSqfGFQR1TGFeemyLUbIsWHJmzhNAgt4SdF7e9zFhc9ZlrCDm6InJntVX5HysVXpbm+9ktrVgOEdTi7txeSQBkxVzC+qsal9Nczxipb5+qFpnj7uqC9trQIjOyITOLSTW2q4P76MCBUxI2ggoVk+UrUKsqtuO/iUG0w/t4BdpTLxzEvWyp9SA+AjSiw7XSjQVn7cZquz9RaruizieEXzATtogyJMZW1Ol9WDFbPFofMqltsrnlR+I85xpUIRI7rwJD2Tv5rdn/9aM3/m96DxUx7Ngzhuk9miDU1B3PwwZXZiM1pjPftJDiOHRa3ud4+JayPKqBkLvKT6YtlRITppZjTGfTVyyk59E2IGFOY+DPrnVk96k0t1iuiWoxkSCt8jPrxFWq4LFvc7MLGK/vXDy8Kd0R/UfEq1DBjfCXTXGBCEcYZal2ms9UVUqfj1+/E6hYhHDxPxwUcXFf9tnOs6SM5NQjHkSryo3dXv3pyascghBnxUR/5cENEu902BpeXpNZuoIfAxk2Df+jUU+mnLSKBihf5ihFRddepKs/PtABP9U5qrt0JAdsgDFDcc9t0XfPa5iNvZ00LSnTTtgIts0USLe3xVfGJPTvYdKDpO6hvw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3lndWCMEmX4RsgyadRbpD+fxcGau8AHk0lp9Zwg4k832g/xHr8SWJaIrvqoRJrMDX1iNZLlIvm8Jd2KM2B0Ica/WlK0Y3hO9ubHILidQVfKpeMJR5ep5N2TGS/PM+aj2VPr9x9axh/2T8hSETgFTCTAy383NZS6lwTPAQHmhy+jGKf0uJ4dS15HA+Cia3W3G8LqW0i+ug7xm7OW34DI5tfvEUlxS3N+G7YWHYqKzC0LifWCU/AHeJhlYixF54pKVth4X+kDAmWgL8RZsRKiaefe0Rcrg79KTsc8LDaGVj3Mi//S1AOn9ZuqSOHaL8hztHeaxb9ftXbUpdz3ykra6QDbv+z0Q2BKJmgiyexYiVdKeS5uSzl1Jv6MuSFVflFTV6qjvL7s9FMghlv8LLoc0lunRdaW7cmfbeU74tKT9eY6ePMtIA9W7wQA/ho6tSBDA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:11:32.9498
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af8daea9-9678-40a0-062b-08df53708a33
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5746

Further tune the per-CPU-type EPP values for the Zen 6 client platform
based on platform characterization, aligning each core type with its
intended EPP settings.

Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 drivers/cpufreq/amd-pstate.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 4bedfbfc18b6..5d98f9c097e7 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -168,22 +168,22 @@ struct amd_pstate_epp_soc {
  */
 static const struct amd_pstate_epp_soc epp_soc_zen6_client __initconst = {
 	.performance_core = {
-		.performance		= 25,
-		.balance_performance	= 51,
-		.balance_power		= 64,
-		.power			= 115,
+		.performance		= 0,
+		.balance_performance	= 25,
+		.balance_power		= 115,
+		.power			= 191,
 	},
 	.efficiency_core = {
-		.performance		= 25,
-		.balance_performance	= 51,
-		.balance_power		= 64,
-		.power			= 115,
+		.performance		= 0,
+		.balance_performance	= 25,
+		.balance_power		= 115,
+		.power			= 191,
 	},
 	.low_power_core = {
-		.performance		= 25,
-		.balance_performance	= 64,
-		.balance_power		= 64,
-		.power			= 64,
+		.performance		= 51,
+		.balance_performance	= 51,
+		.balance_power		= 115,
+		.power			= 191,
 	},
 };
 
-- 
2.34.1

