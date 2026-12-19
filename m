Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797651363;
	b=YmNy/3VEsF2x/EaK4WSvBan/Tbg6rwgYlzdvltVDlIcchU0UBqS8dWI44y9vpyHIKD28
	 Vghjz18D7d3KBbKtkkkudvTaQoQ4cJMHgdDe9glhJgJZ48RsUY0GBqekPymc7RtyvqRLf
	 ERbMv6rR8PvbRyPwkPusj0jU95L8m/ZHTYqz6savhltu+KHv96al8SVTJpgHroZZEW23y
	 bqekPe4s3qVDvHRHu2Dsn/WP/c+h4/jwjh6xVONooRrZW/FJyrHjUt1qxW+yWC3j/qttH
	 F/CYmR41bWb2QxIrgrSDlBcF8Wlsh2iZIvMUjWoB3Zj+vj0tM1oeTbxrWiCCaEyb9Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651363;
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
	bh=/VVEmQLT+Tr1CbCKEXw6iWY8gwxx5gAOT2zAVhLzVj4=;
	b=vNk1smi1vXIJllTqVluxEE2JHKngVj9QtBOOCoq12SmWN/uugocY/UFU0fcFnUUutwnY
	 I4Eh7fKWqgWW3bLn+nH6nAtMjRlhj1pbBA2YkvOCG/4XVUW4XbERFEW54xPZQzywS+Sjm
	 VB3gGWv6rg+iU6mBMZjA0RbS0NQuB5NFgmwTIyk3asT/ABEDmUNZZXoEb04sqKmNuaZ4P
	 Hm1MfqXxPE1pzAp6kujiOM6Rp/V9skWonDS0p4vKDNICVrCvxT3w6sgYSWUBfUImn71QO
	 Oag5EUpxuikRnwj3DDvLfzfbAxFumsnSe+jnsnc8uJWU0AjA5pDwRQL8Brkmogpb89w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Cofn9VMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011017.outbound.protection.outlook.com [52.101.62.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E6606A32D;
	Sat, 19 Dec 2026 03:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Cofn9VMG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OUP0FcsAlYP/zqvp7bHkw9hDBreiRpMqAhrgBcIQCNnULEQr7Bpzo2KEd754egRwg7gCKeSlijuTnVsqmmJQ0y9JIXNuY6jvrzhYv+C1lID6UBBv5g5uBYfEFyRS1YdSY8/gc4FWF0IXZsGN/KbV/Ff7Z2F22e6n1hkhxnDKYyomPJuSLjDIVzuKht6xsNXI/NlfRHavt2/dCmNTax58Ym7R+fYWGpJLYmC0G7KL/Sd1dI8VWxxAOXn8QXDg69L0GsMYXZ89O/ic20nWV3c95317acLgE+4uC48gZaBp5RioYcf6eG3PsE5mU3UxpWOLT1w/vYXREbUlgiOpubwHIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/VVEmQLT+Tr1CbCKEXw6iWY8gwxx5gAOT2zAVhLzVj4=;
 b=xy8wFOSj24QaJO7XT5OMc63p4wPKK8Yfd1wpsAIriuPLCRuqf2+V5WfvTsVT4odKxrW39IoZ+QMyqaXCUnv7UaSoO/uDomayrRbn4eVswY1KV9XqYUNpOyX+/4LTiPvqzGztaKyokz2A6TzoDj24zop8G2LLgIpsJQXJUjzwsua3SYipN4WHWAczVmRp89T7ljDWU8vFqs1fWVJMc0BwMX9Ta+IJOpuze/uhjTPjMWWv0z2nNPm/rZsJdsyU0Ks3WyU685FB00d4Bgg9xdFn7T22WIXTmuwG3LZe96CsyeODHnQDYO5nDKdaQgH8phultA/zLEO86qara76NNu+GoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/VVEmQLT+Tr1CbCKEXw6iWY8gwxx5gAOT2zAVhLzVj4=;
 b=Cofn9VMGETKnZqd9qwgaJwGVpno0+sJMGP2te6BRA9/Sk9CZq8kBmmrpgLCE3JHmbbd62eGuzB1ueJIncEACx8XOaULQxnsYRtF4flMLW7PVVrCpgVm01QMtSqm05ZX98XLfad6bU6DM74o4LK9V5yvAL1hobJcajVcRS1vT0oQ=
Received: from CH3P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::34)
 by MW6PR12MB9017.namprd12.prod.outlook.com (2603:10b6:303:23b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 03:35:58 +0000
Received: from CH2PEPF000166C3.namprd04.prod.outlook.com
 (2603:10b6:610:1e8:cafe::51) by CH3P220CA0006.outlook.office365.com
 (2603:10b6:610:1e8::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 03:35:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166C3.mail.protection.outlook.com (10.167.244.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 19 Dec 2026 03:35:57 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 21:35:53 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <ray.huang@amd.com>, <mario.limonciello@amd.com>, <rafael@kernel.org>,
	<viresh.kumar@linaro.org>, <perry.yuan@amd.com>, <kprateek.nayak@amd.com>,
	<linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <Jagadish.Hadimani@amd.com>, <Rajesh1.Kumar@amd.com>, Vishal Badole
	<Vishal.Badole@amd.com>
Subject: [PATCH] cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc
Date: Sat, 19 Dec 2026 09:05:37 +0530
Message-ID: <20261219033537.2821602-1-Vishal.Badole@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C3:EE_|MW6PR12MB9017:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a3834c5-611f-4865-58b2-08df5d8131b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|11063799006|56012099006|261009221227099003|261009223027099003|18002099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0z6soAN424hpvE3eBJVuTxRonUZc/H1uID1oqIXJkzbbOYcG5uuMsqKHqpGnJq/G5zzfR76ANZlu4fuDflPS1TaGgpwb0tJC0DngkxI3p4kX0DYaXtFHdwI02yXqEyBRqR6Lpiyq54WSKWnW96gqGvHoJsO9noTT51QC7Ch01Whp290XEVXtn3wzDHZ6VJ27ih/+eSi3RFG3d3fSSHwcidOIqXuE8FonsKN1CG1+hvWaviZfn3RqAiNixw6s3XKNcT8m8mMWO5jXHIWVDbGulezCuR6Upam2TBL4rngY3YeyjRWxWDIyljuuLqvv77Yi+CkrlJWAVGY6EDfUweRW0vgTN6KoMHiuWle67RCl5YGbHthYvnATWp09wAjjE4dZ+oEDD/vELVB85XoG5eDlg0wkv4L6lAqEypgiIPEGGVktHcd+A9Ut6659Yucb1XYLaLqjC1p8pouBaLHcYfuujHUZVCR3TfHhUdGv8GAcGHOzks4DcT8awz46V0HJmW0sn4SbAAH+oYWqyiSEr9lSLd+mpvu8kyPICQnsaRB9NX5K42AlqigxHrMrgChE1/xVYorD2qBmP0t/BmWCCW15V7TIg7IODqGA++eymC6vrEvSLoXSuF5oZ0K3xZfE+Fr95sW7Dc9R7GykOzLyYdyDP1AbdJHCAHS0685DbbhSd3u7qqhttxMgTEYpWiVqn0Prbjw8TR83xcjCo0s7j6PUUw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x/lP+G/9blCWss7WmSmEYlnMPqBc2ilMFXRqiY0iOR16O5fnx+iwzjbJvsRGGXmpBxBEtTBR+bEHb8TM+50Br6v5OCECog1Pv1X40ri9T/CUWbdFi7jIObB617PwfwtZvHHTuIMiGUJHsuFl9Iljx5SHqzqndKMrvfPAcJS1G3M+7ZwNo4M16bYm+WbRug8CU7iqc207FCwX8RiMdfwK83FKkXl5pudalcSDMMfJrqBDAp4HRmrh9hnIXYTpyqvma54uuV6GT+5tHrnSx1TMVi9mAPymJl13Agp1hfII8KuhKffk3Q8oDIWXGvEHYvm0oD1gw3sVpZdsxU+DFhqmS6SW+pnbZlv9/HjUyDPNpYnWUGIBKFVkc4MuBfeDyFGk177eo7hYb6BQUoWVJY6mt41r2MQW8X2O4eLWhFlAA9ecLJWoEWQDPmXbMNV7ibfc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:35:57.5347
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a3834c5-611f-4865-58b2-08df5d8131b3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB9017

SoC 0x1A/0xDC needs different tuning values than other Zen 6 SoC.

Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 drivers/cpufreq/amd-pstate.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 230eeb44958c..acc8419c641c 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -227,11 +227,27 @@ static const struct amd_pstate_epp_soc epp_soc_zen6_client __initconst = {
 	},
 };
 
+static const struct amd_pstate_epp_soc epp_soc_zen6_dc __initconst = {
+	.efficiency_core  = {
+				.performance = 64,
+				.balance_performance = 64,
+				.balance_power = 64,
+				.power = 115
+	},
+	.low_power_core  = {
+				.performance = 64,
+				.balance_performance = 64,
+				.balance_power = 115,
+				.power = 115,
+	},
+};
+
 static const struct x86_cpu_id amd_pstate_epp_soc_ids[] __initconst = {
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x80, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x81, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x84, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x85, &epp_soc_zen6_client),
+	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xdc, &epp_soc_zen6_dc),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xe0, &epp_soc_zen6_client),
 	{}
 };
-- 
2.34.1

