Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318264;
	b=41WJFoKYUMm5XVwnThePsfLLHDtnHwRl2N3bpozlIwV8+rZdVqP9r9cXZhJlxUcro8GE
	 Q/QVeMuqz6P+IDCEOPjJquJ6WvSYHeOefypH4FFpKyGCrZ5wakR9OG3IWP4QwSTJEukTS
	 uPx44M6xXjogxVxrLj+mnACBfINR9VsPkhb1e/YhdgvvbP71BxgFBOpX2lQWrxI7ltW5X
	 C+mhpFHxKnSV5xfCBNmE1G6mplKyufGEQCiWi+Lhw2tkiIfuW+I28Zl8EOCJR9af9qAPL
	 akf17mbOdUphCUAiYgfDK3WFdn5vizjETvMYLDZv3cR2/32QxYP1DJ6X2vlB/cO/9XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318264;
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
	bh=TJ8IHwncpD3NzJasE+URR793RNUGLCXM7olPq8fhfX4=;
	b=rdn3AcISSAWkCMFm1hK90ivEAYaBBpDgERN00l8urYpgDl8Rl9X0Tq3OCv7Fdr3hCk9i
	 upZxamdiUuiPxDGiuzvwfTtdoenqbjoj6EkurpwEKBPsKGnfD4nJ2Fula8HPnKgPK1nBj
	 PLxhtpbOTEtRXkiZqHs99fpbjfHKZRE+2rXh3ymtnLujmwd/ui7RLaPfnIoHUvTAUyPUE
	 cuY7QoV1CCc3SJydQIPaWmf475mkMvUavMStFDOH+TVsnGAublAccwEpUluS5We0o4cgC
	 OCQIUKVDmsCHmYLtGpMkNXwoRl8g8pr4ky6+T4MMH77m/vTLoBmxCjvehAlNXOXWvvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="E/VjODm3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013050.outbound.protection.outlook.com [52.101.72.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE89606A33B;
	Thu,  3 Dec 2026 17:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE89606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=E/VjODm3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tPlhxhh1rJZpbRqAdqPq5fNZnAs5aOc/DTY8WE8UC5mMdV/1uqROwFPT3hiqMIb/bnxXoE/pWA/dtw4/75oDEtYtKUFPWn8hpCLyj052Nb3oAc/Bf/6mGWfc9X/8S+S+FVm1cFEj25eIzX2LBLDm6ltsjT98ZEV0fvDC5bdCjnvNBhSc6aXB+5ub5aH7lsDjVLiahazwchjKbYmsfZXuW240OpBMNtqrjdYKgmNHBmrKTbwjMAC262qWF0/1kJn6a4QdKr2jO4z1RLMasiuGoOoQyMkj5sjGoR2eF/sBxwUhNSL/Eg2wf/RZLEjT9n02n59sqpCliH06qkK/o9U6cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TJ8IHwncpD3NzJasE+URR793RNUGLCXM7olPq8fhfX4=;
 b=WQevSZZ4wubY/IU2d6SyOI1BnV0TvoO4lEf8oPGmJYZXjDBR1U+vDK3AzGICaRwFzRk+I9bPqDMGTSQDVtITFUkFNIX6TzHcmIOqKJQ+hd8AuR4iBeJeS0t03KuzvGRvBY8Wc2NXPT8nydbBg6bjF/8SLXXjPBrjhzlztVYorSyeybkF7dyG3MIdGr8SRD02yaGz6spfwDXtlZUVzTMRb81f/2r4goST+R2wSo/ni9x5hBl326Gl44JowA+WaV2abm98WuvUvE96eLDJWapZ/Q0lmjiL4b71j6daDz9k6X5+PMWvD3O0Xly9/7UDlIkyCVMQa7pedXea9Ejd83GiSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TJ8IHwncpD3NzJasE+URR793RNUGLCXM7olPq8fhfX4=;
 b=E/VjODm3Q6+8SffGO8WQaaRLS0xMC5Z/z9VyWQ8q4TBnQCH3BAXymf/BpZzlqGCbWJYLus/4YWaBHFDZykK74jze08MqdLMYAmj8eDQw5DLlUhHqkSZ8K3jkf0BQMkWSpX1fz19YhGwImJyNRulLGUhlmBUiOH44dJtDy4tV6WKOLYWq6moCsY7I0EZ8NxFEezjbJwzcRC8J/LhCgCUlAFyhHvgTCBZYlrA0LKtiwb+jMhwNA0Y1SWaLQkBZnd+dsea8b2CQSi3BDRD9zewLMBIJfe/GXWMbsgWDZk4DM1ROvJZZH5WFyJOTU2dqFUz9MbvLHDIUeZx4z/uWnJc+kg==
Received: from AM9P193CA0029.EURP193.PROD.OUTLOOK.COM (2603:10a6:20b:21e::34)
 by FRWPR10MB9209.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:19c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 17:17:39 +0000
Received: from DB1PEPF000509F4.eurprd02.prod.outlook.com
 (2603:10a6:20b:21e:cafe::e) by AM9P193CA0029.outlook.office365.com
 (2603:10a6:20b:21e::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 17:17:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F4.mail.protection.outlook.com (10.167.242.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:39 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:58 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:38 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, Patrick Delaunay <patrick.delaunay@foss.st.com>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v3 5/7] arm64: dts: st: fix power-domain labels DT coding style in STM32MP25
Date: Thu, 3 Dec 2026 18:16:03 +0100
Message-ID: <20261203181556.v3.5.I7e77e53b955d7d0f13e898bca1d395584cb6e2d6@changeid>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F4:EE_|FRWPR10MB9209:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e1059d8-0a4d-481f-6225-08df51615530
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|44046007;
X-Microsoft-Antispam-Message-Info:
	3xZPoolfW2iI+ZXYO70pFaZnQAE9vzvgQChBgVDRxDrGr9+sPTRejAE3CkbFWYkftOltmkZn8AL9nnyJ9yWTG4k52fWOXYp8rXWzlQBRtIDXH0oksNYoCk6XfMtrgwwVxw3mIKZOAyDqq2ZFwy2wExhDDBFS8ZCGWYs2CD2v6pxAGvboBAJ5H9IwO2PG99AG0B73ZQ236YkuhVVpSfWdGO+JyUY/58avZwRh91uYFOQrFA5Dd18A9mpNhlSFnPJFDjKTapMwTxFg1dqfSw9H8oA1699W0OE673HHI/995/xr7dabRYNCSQ7/p8JFmkSe8F8405D5QN5atIS5ibQRaXsimfILQPpov8xj8nWg62r7Fc6rehV0JvwW7+zIhDsrp2ZyS336oEDyFdShWwSCxxWS2OHt911m6HVAK78w6Rwqx+TfSeTUZuMSGlxvw0dTvHDgcHTvjn2qm3naJIdNJIRsLtoPBL0XRAMwje0YiomLA2lpGye5PbaoZWve6rgBp2vFlwvifI+NtGT8XCb4xgC0IshZt4WyHkP6MJwmmknsPKzyKK6MCtkUXYwNxWu96hPZ/aTJa1D6P2fwOzYoCQCmTCeUD0xwfOzNH1xk5IiN64Bt73Haa1s569YQOB207Ea7qQj8yl4m+IX20Txzkw/Ra/LguJYp/2HO//2fpN7hioRl+6MaYoYh2gftyyuhFBL80S0dmzjSCx5D9wrgUmR593NoZ40G+DvuR2hLObBb00qt0C5xHN8pPdDpH3GR
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(44046007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xtPeBSarM7VfXV+Ek9JMypReihybw/XWVep1g/Mp4ZlUhdOwoP4hxpI3hulHuEUPX9S0YCusysXMRkbju60I4mZeK93DAvpik4MhOL7OmJ8IQq69lxAsc7FWcsmwqwEuxE/jpwR25BPnIyDgfLZQTNtw0CxxAahU/i+/aOi4kVtCWFIbL2gUtsGdiclcr+A0PRRI+kFhdxFQ06CT/jY5WW7I3Y6v0VjyG991HZGVtqwxZQpV/ZCiHquTsJGi304w0YCDAIYUPk1sm+jOTqGe/05QgRSRyHw1zL42Hcf7V+Zl8wUPZ51yN0BI0HxpPWHHMiwPAQNJYt7LtlGxnhskgVRSL0m97clHOhTfivIGCofrUYH2rGDnu03weNOxCfumWT7UTtTuMPpBo2jwaULhT6qcOq3x9znxxBPE9Gp+O9zJEy0JfQZNPlIh6HLgEv/8
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:39.1644
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e1059d8-0a4d-481f-6225-08df51615530
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9209

Update STM32MP25 power domain labels to comply with the Device Tree
coding style requirement that labels use only lowercase letters,
digits and underscore.

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---

(no changes since v1)

 arch/arm64/boot/dts/st/stm32mp251.dtsi | 24 ++++++++++++------------
 arch/arm64/boot/dts/st/stm32mp253.dtsi |  6 +++---
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
index 49bc5ca9cf71..b5869313f2cd 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -22,7 +22,7 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			enable-method = "psci";
-			power-domains = <&CPU_PD0>;
+			power-domains = <&cpu0_pd>;
 			power-domain-names = "psci";
 		};
 
@@ -155,25 +155,25 @@ v2m0: v2m@48090000 {
 	d1_pd: power-controller {
 		compatible = "st,stm32mp-pm-domain";
 		#power-domain-cells = <0>;
-		power-domains = <&CLUSTER_PD>;
+		power-domains = <&cluster_pd>;
 	};
 
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
 
-		CPU_PD0: power-domain-cpu0 {
+		cpu0_pd: power-domain-cpu0 {
 			#power-domain-cells = <0>;
 			domain-idle-states = <&cpu_sleep>;
-			power-domains = <&CLUSTER_PD>;
+			power-domains = <&cluster_pd>;
 		};
 
-		CLUSTER_PD: power-domain-cluster {
+		cluster_pd: power-domain-cluster {
 			#power-domain-cells = <0>;
-			power-domains = <&RET_PD>;
+			power-domains = <&ret_pd>;
 		};
 
-		RET_PD: power-domain-retention {
+		ret_pd: power-domain-retention {
 			#power-domain-cells = <0>;
 		};
 	};
@@ -215,7 +215,7 @@ hpdma: dma-controller@40400000 {
 				     <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 48 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&scmi_clk CK_SCMI_HPDMA1>;
-			power-domains = <&RET_PD>;
+			power-domains = <&ret_pd>;
 			#dma-cells = <3>;
 		};
 
@@ -239,7 +239,7 @@ hpdma2: dma-controller@40410000 {
 				     <GIC_SPI 63 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&scmi_clk CK_SCMI_HPDMA2>;
-			power-domains = <&RET_PD>;
+			power-domains = <&ret_pd>;
 			#dma-cells = <3>;
 		};
 
@@ -263,7 +263,7 @@ hpdma3: dma-controller@40420000 {
 				     <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 80 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&scmi_clk CK_SCMI_HPDMA3>;
-			power-domains = <&RET_PD>;
+			power-domains = <&ret_pd>;
 			#dma-cells = <3>;
 		};
 
@@ -605,7 +605,7 @@ lptimer1: timer@40090000 {
 				#address-cells = <1>;
 				#size-cells = <0>;
 				access-controllers = <&rifsc 17>;
-				power-domains = <&RET_PD>;
+				power-domains = <&ret_pd>;
 				wakeup-source;
 				status = "disabled";
 
@@ -641,7 +641,7 @@ lptimer2: timer@400a0000 {
 				#address-cells = <1>;
 				#size-cells = <0>;
 				access-controllers = <&rifsc 18>;
-				power-domains = <&RET_PD>;
+				power-domains = <&ret_pd>;
 				wakeup-source;
 				status = "disabled";
 
diff --git a/arch/arm64/boot/dts/st/stm32mp253.dtsi b/arch/arm64/boot/dts/st/stm32mp253.dtsi
index 8562f13e5284..7df1031b7e91 100644
--- a/arch/arm64/boot/dts/st/stm32mp253.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp253.dtsi
@@ -12,7 +12,7 @@ cpu1: cpu@1 {
 			device_type = "cpu";
 			reg = <1>;
 			enable-method = "psci";
-			power-domains = <&CPU_PD1>;
+			power-domains = <&cpu1_pd>;
 			power-domain-names = "psci";
 		};
 	};
@@ -24,10 +24,10 @@ arm-pmu {
 	};
 
 	psci {
-		CPU_PD1: power-domain-cpu1 {
+		cpu1_pd: power-domain-cpu1 {
 			#power-domain-cells = <0>;
 			domain-idle-states = <&cpu_sleep>;
-			power-domains = <&CLUSTER_PD>;
+			power-domains = <&cluster_pd>;
 		};
 	};
 
-- 
2.43.0

