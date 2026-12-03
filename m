Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318259;
	b=2zfshLfjr9GKuHs/DGK2N5vZFtkYXxuupkV8sY8DfWFr1X7QGQyj9bSlJTPc04IQV8MN
	 NtrMkEeZt/u1wylTp02IrozH44NVMjnzRtHbB5rAY54RVoimG6IR6q7Jak5mTaB33N0V3
	 7YODU9rXVzbz7iscoGdMrNu73Rhcf8piT0EewZ8vkR8EIJapxe682Ul/MN2JzenE8TuP8
	 KPuiA/M3Th6ntOojIPpu8rwFGOxfujQPkaFog/luSim1LM/O1koWcCDRUA+kGHZZOLKQx
	 5/G8ISoeJVlPsc9rlSu3sXLHXIvhtDX6EcTG6J9r5uNYIptT4zbu4cb23Y8336MP4nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318259;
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
	bh=9YB4ndV1KUFUW2+dQafLEp2wfkWkqmms6IbTLoLCWlM=;
	b=2Ownf4j7mKUvNxuH7fSXSJ7EsTAhT1kPfw4U8tzKxPl7Rf6xOtQJHVITTbU3I4JYIQn2
	 Qr3OovXUVlV5v0tLggZ9MENkbvzJ8Ql+ZjKHkoyk6KaNR6wRFcBvniiLZOgIv+vNLHO/k
	 xNkennt9GYRTk42+tSK414m+bhazCbV/wNEYHp8L4POkKLkSdAw8GFQ0W67x93CU2jo53
	 NeGPSzxxmJFlrIPzIR8daRZsgJedWkzUBwPZsWwFitsLF2qIG5rpwuQ/l2qUPj305qFL2
	 M3vmuW/dyVh/qFNWNZ3wXgEnW2OhfOWoqsIlPG7ULVY6KjOkSy4MJDCnvvKeR8dZOcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=nSRRLRUR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011023.outbound.protection.outlook.com [40.107.130.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA43606A68E;
	Thu,  3 Dec 2026 17:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA43606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=nSRRLRUR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4ZqzdUkRNBxb+hhhsARHg7GaVzjrVdugblWiEu0XWC3LMOwNHpZsNgLMycI2cQCc0Ey0mPpyPUNSKfwQbazyD13QWdiJNfxjxtigFf247sv9PjYFRNqp4NrLpnOQkRbZYTSWv9+5fp/fX8G5fiVDJIegYA5dWxX2aA4WJyHjEw25VInHBAoaAHLwSxxPw0npkm2dmDl8iBlsshg/NBmfNtPWqGm9lwVIIO9Xyhb1l+ZN77iEaZcPE4Qtoi1HECtM6UE3z6OoKGdIjJ24kXeXsozKi+0151T5/YVF2d+0WHbOfp5QbyrExujALEagzFmuOINT092aKAkRGhmBeg1XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9YB4ndV1KUFUW2+dQafLEp2wfkWkqmms6IbTLoLCWlM=;
 b=PQUQ522zowDb1iWKMpjas9j3Z0XLLrcJUrc0iTBASv5+Odd4klOcZd2vgDySqSUCg53/JVL+h531qPHnPFOEJlo+/5a1zaeJ2qaN3m/tU2yzmGE3c/tMeZeLVHy8+mMNvmweFLULqrOrcIWbyTfs6D29hdo+TNgPj1sZCQxxHlifWyrjLcOAS5/gcRyLwlpvyf3lPdE3fp8KcMe5QVVZEscSaM3NrxEjNGbHQ/ghPQ/Ku3dvXZ/yjlnw9GHTOLTVBCnbvtqqTG6wiYPFssPlHvRDn+K9rbgsNXNf6dqpXFIFsCRB5/0DNRRTwz59Q6cx1XofOluNtB315VV5Xo2QvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9YB4ndV1KUFUW2+dQafLEp2wfkWkqmms6IbTLoLCWlM=;
 b=nSRRLRURzsqjbieRNvzXrl7+L2xAdzI08/YP3hHzRoxiz1ZbGLI6xssJhbKldepCwj9t8KTfGfxAzxauxDCCBZQvKYoIHRe7GM1OKUdVAQ4fr7Eb+PlEQfn0IU1K2LHE+r3G+DIXCAx8i57fNfh5IjPd7Db/9x7bGqcPohpJ5rN5TAcYE+p+/V3NC8N+Cl1AZdH9ODVHoceaylz0URpgudWJrCclopntrt+r1SsBW6yrSwBGBf/pZJ3z1cbwwds1Q2Sf0qIZP9bSmcyz9DJ05sF5MPSjgl+1/TxMiO+XrQ4LPPqSUEllsmGh6jg3nt8o70TyGr1aMHTUtJYIiaL14g==
Received: from AS4P189CA0023.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::11)
 by PA2PR10MB8450.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:41b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 17:17:33 +0000
Received: from DB1PEPF000509F8.eurprd02.prod.outlook.com
 (2603:10a6:20b:5db:cafe::a5) by AS4P189CA0023.outlook.office365.com
 (2603:10a6:20b:5db::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:17:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F8.mail.protection.outlook.com (10.167.242.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:52 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:32 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Patrick Delaunay
	<patrick.delaunay@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
Date: Thu, 3 Dec 2026 18:15:59 +0100
Message-ID: <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F8:EE_|PA2PR10MB8450:EE_
X-MS-Office365-Filtering-Correlation-Id: bbebe2e3-d406-4a2e-df0b-08df5161518b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|7416014|376014|23010399003|22082099003|18002099003|18092099006|3023799007|13003099007|10067099003|5023799004|11063799006|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|44046007;
X-Microsoft-Antispam-Message-Info:
	c0Qk1+V+OcpiAd5JHwtUoy5VBsiT10u1/gxAi4DtZnzkWUb27ZBld5yavgxOYKh9/TH751kXkKxXKEywJqxDxtU12UOJqFXNFxcO1DjkARmyGcdaaxfpbR1bDdh2Xg2QVczzIL5TeyvVdhXLbgoj4hZBTLDjzs0cCF42SE02nUsPj0LgPQ6c8eaVghef+hCVt8QDTq5HDLvl10kReyb3Lnk5ZZJFA0abN7LGdSUVTIeIzP88X56mwoyUKddrir2/j/ALzH5VQsL50cPmwpVXMAKckDCg5ctHoBFtn9b3tYiICH/u/gIBClyvp5wD164X5wJDGc3QyQ1u4bRdHbzFAtWjKr3bIeg4G0NEnGVmEesVInqEK89cARkH5QH2OvdDmquSWhSeXVXsNcCR9PPvbIcnN0vmoI/ibgVU1Z1T/hW/yR4DCj98ekhWbDK45NfepTgJrw35qPDnxh3++Sp8sO2mt1VnQnLLjX9joBk7/VmEnxeC4k6RENQIGFU0Ff6mhG5TIfiENv/KtZNzi4KRH6oPtwv+CtA6ksKRdqPl+isMniu0BtqoZg3auLUA7eAKACBOWlPYcPbCCbAnnDcTPpqsDibOboSJ3wooHh7Nc68Ou/Jt/SaDHQDocOoylgshChUpGjnOoga4vBzgkyyLQBhiKP1o4OyabeWld80oGhCJV1RuOS8od0tepUEKYeyf4f5Lm+UFaO4LYdWu3e0XTg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(7416014)(376014)(23010399003)(22082099003)(18002099003)(18092099006)(3023799007)(13003099007)(10067099003)(5023799004)(11063799006)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(44046007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pCCITgQnYF5dR7iD8dWE8shTllQdu+Hf2q+3VHYJJAQ03uU9g/lW+lNKIQ2JzMhWcq9UqwdIFUuTHO4467midbdW3SzMXdKolV20Zxcj2R1oG1Wke3wRa12KhTjP8DXQCbUETiahBs4kHlCLM2b9UzhsWoJ7J4KExddarSq2jyDjkG9YfNgvnrq/UqvuxIRgAiNMP8Upj/tLpIUwVSVJt4JekjcSmanAHpMU0n6UT4BomNtd9Z1b9oFl95efO4dRseeoyDcKJYyeUpxhl7JOchlVPdMJu26Z7mXUEirGyK1ZF3Y9lSUnM9mJpB5js0+1QTz5d+R60xSyzrqVYpw5j+yFWDzGyfQnP2KhQ1m3Yktp/YUUW45OHwNbeTUZTSLDza6vDXRZII2Wy+/M7U1ki9k/iWEC5FIvwtglWMFBCE1MmUOwomQmBF5Erq/wJVQU
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:32.9653
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbebe2e3-d406-4a2e-df0b-08df5161518b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8450

Document the STM32MP D1 functional-dependency power domain.

Some peripherals assigned to CPU1 rely on RCC clocks that are available
only while the Cortex-A35 cluster is active. Model this dependency as
a child of the PSCI cluster domain, which represents the PWR CPU domain
powered from VDD_CPU.

The D1 domain does not control a separate power switch. Device wakeup
routing is handled separately through EXTI1 and the retention power
domain.

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---

(no changes since v2)

Changes in v2:
- update commit message
- update binding description
- move additionalProperties after required
- rename "power-domain-d1" to generic name "power-controller"
- remove "generic" in binding title

 .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml

diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
new file mode 100644
index 000000000000..b4118e1e5a38
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STM32MP power domain
+
+maintainers:
+  - Patrick Delaunay <patrick.delaunay@foss.st.com>
+
+allOf:
+  - $ref: /schemas/power/power-domain.yaml#
+
+description: |
+  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines the
+  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD_CPU.
+  the devices in this domain are functional and clocked by RCC only when the
+  cluster domain is active, not in Idle state. The devices in this domain are
+  not powered by VDD_CPU and are wake-up capable in Stop1 low power modes.
+
+  This power domain node represents this dependency (see PWR table
+  "Functionalities depending on system operating mode").
+
+properties:
+  compatible:
+    const: st,stm32mp-pm-domain
+
+  '#power-domain-cells':
+    const: 0
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - '#power-domain-cells'
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    power-controller {
+      compatible = "st,stm32mp-pm-domain";
+      #power-domain-cells = <0>;
+      power-domains = <&cluster_pd>;
+    };
-- 
2.43.0

