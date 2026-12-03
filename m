Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318260;
	b=iW11wTrCP7De89Kzp2d2fIuMShcyh4wiWl7Xr5gWDlWntKoej8LtgEup4Fogdy+daO28
	 1Qra/KQ6PUdDxzl9niSs/WVPMEHMt3Y/NxV4jK1Cyf5R1brjUJq+MpPKWjAjmOlAzZF/T
	 Fwwq8uCqbmMdNwUvuMC2az6+n9SzUdtQyVcU3/GiHEy44cebB8U9uApM70Ogu0+Wnk34U
	 KHAw8GVO7zYCslUZUv45FIVhPukn9IVJI4ZWac6242FSXY1c/Jf7jcWwD3nVtTn96iwez
	 NyKH8Ph5qOXIQSastXScw/UV1ghcwS+NcyLi97w+weEBCrW2z5YjupD2hLKXpNXEZMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318260;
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
	bh=I7JgoCRXDV/ZBH9AjSa7vkQyFoBaULG1qsvBrofBNFo=;
	b=JhCczCf64BY3b9zPrRB3K7GGvEOIwsnbRRwXWFBp9atD7RYfLwFdhKXVQu6hYmp3V1XD
	 Js6eg3fBx0WxIOaUwl+AaRqrkM7XwVvCYz7QQyJIpYha8tZsuqwhCjcqUEQen7LLkeKYE
	 B5yXDZW6UK/opmREKEc342DXIenvV9zRkkf902ya1eLmUD+vCt++ecmgTPcu+/1ywZzCw
	 x8Q5L7dAHFKvQqw1CE4hiaJ3XzxECNJZ0STLdn2xEDNVDiBacMxvXNzj55HN1oIAAO8T0
	 xpFO9oKbXryf1/T3oyopJjoG5O5LORYpSpyFvkTpchWJFt/2ahFqhf9wErzfIVo4xmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eCJiTWZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.40
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011040.outbound.protection.outlook.com [40.107.130.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D15606A69F;
	Thu,  3 Dec 2026 17:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D15606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eCJiTWZT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UmMw9s7hnaU5bTMV4rQd19Y2rwjXlrEw4oQ3EwEG18k9qcnWBHVE6aJsHytcVhM3qj+nHETcwjyeyRyl31Bew46DTZPkpgjN4fCwxLTUdbwcnuFV3RfIRmBcGpyi+zZ/gAwV4aBWklsa687kwzpeBGUwHigWidATFBkfE0adEHlOgltruypGxfNGCqZ6Qm9ytUWRMzeWetYHlT4ad/1ffIIm70mO8QW8JEukrxHGqza6Cxd7R/PeRjVeyVe1wS+l2TwnzBC7MPPrwOTemctJOhsKVRGvw4XmgHO921aKoL/yNA+blS4SN1NoLLTgl9Y4muY6R4GHUmqL2GgbfWcyPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I7JgoCRXDV/ZBH9AjSa7vkQyFoBaULG1qsvBrofBNFo=;
 b=HFZSIPU+FZG6LmfT4S481P0/nAR0/Itwyc1Vz7aFfUUe2s8EGmPkdQebpUhLR1SgNuADYeSKJStJqxWlRNJe9Ze35oNsRmxwhewFWnGps1PL2rM6Qt415ddFYeQesPVnzcPcQKaBoG6Nd+CoQWKpT8fzRXlN+dbEzZGuYcySVwK+svkt33XqqwbCcn2y9/8SM9OrCvNUQw1mbh9AU1zudq8ytzzTNMcRWmfzw2gbMxTVyEqjG5vXUHmUpJW2Y/e1QaA1+RPatAG/VvUc0dSJo2iK6qcLFsosDLyAjAWkEhGClDmCPl/Q5qTzpyVxS8RUhoPYu65N3KbphcfG+RSXtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I7JgoCRXDV/ZBH9AjSa7vkQyFoBaULG1qsvBrofBNFo=;
 b=eCJiTWZTRRCyWrbavf/OI7gxZnYGaCyESBQN4yvgABKhkrXiD5B25LMcCBAV3OLilgMF8T55+0CrOCjRnu3nEeWlGlcBbwbLZFBajoe0ZZx3IWI2F6Zs7zMO+GeuOnJsFyoECsNo0Ug0KSQxL5zrURDffTxPxZ/aCM7VBjFADaSpRDni2V0A2SMSxDgOaqOkF4GmUodi9HShNTEPyObK19N3HTh3IZmGDLC5k9i+ijz9FeN7VyVA1VPq5xoLyK2HeS1kipTGUXTX4MRWlhIOi84Fri18p1cYvgZ2TnjnE2HWnkVUo4fHippurpjsQUZ1+4mTxkRYXVuOZRt7ePcWow==
Received: from AM6P192CA0045.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:8d::36)
 by VI1PR10MB3133.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:134::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 17:17:36 +0000
Received: from DB1PEPF000509F5.eurprd02.prod.outlook.com
 (2603:10a6:209:8d:cafe::9d) by AM6P192CA0045.outlook.office365.com
 (2603:10a6:209:8d::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:17:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F5.mail.protection.outlook.com (10.167.242.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:55 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:35 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, Patrick Delaunay <patrick.delaunay@foss.st.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 3/7] MAINTAINERS: add entry for ST STM32 power domain driver
Date: Thu, 3 Dec 2026 18:16:01 +0100
Message-ID: <20261203181556.v3.3.I878d261f7f2cd680f9b13e783acbf07b9c0c1425@changeid>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F5:EE_|VI1PR10MB3133:EE_
X-MS-Office365-Filtering-Correlation-Id: bc777444-f585-44a5-3757-08df51615345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006|44046007;
X-Microsoft-Antispam-Message-Info:
	rfQAN7MqEuAnW2tJeoYXJsQ2E8PCFzZ93mRv9w90eZHB9Livn5IwiUUVqG9hwljblwglLO74UxIVI0rPsVc3cG81z9Utm4sikH7gLN7l6Kr8BkLSyP4g1l9uzvthHuapZzZp7U9XQfT/9VAHhnTczpZUG3t3JI7eA0rkbxgniqHMZCpjEmWEi04eTOnX9AEfhXwaeWCo8JidHT+LWBbfcMZedaL5O6K8KOcUOLFVh4pYofIR43KHYGywPY5tfH+WgtxgycoA7ocf2NGVB+wpxQw2XGzcfTNdm2J5dAN4eu4iy7KOIpqL77GsqHxPYBwGMSED3YVZwdd48tueHq8QkpaNI6+UkHMf/ZvnMJirs7ohSCHVhu2k0GYAFVv7rzadhmW5FNJOsPjUP1u32WvSYihxYoYv4vfYJdwD+My6UAlmwTEhv6L0r/vbfMIsK2wEY4dYhqvOCog1zlJVqStPSv3WeDMXFNXe8yAFnTIfZS9f/JhorfUdHdFn2oKrnC4wf/PW7G3iLJU5+34QyKHL7Uxpr9Tu30dQC/3iG3U9iChoZlmIKYKaVx0gDYKaB6OaODLQ5pmYRnZGOqjTvftPb9snbQuMiZQzX10G6Je4se7NL+0rWkzEfRslLfOxpSkOZtU+/cuv2QsBbWmvFuPhWP+alr+9KVkJ+thpQ4/GGJNwNnxFPw85A/UH15LwRJY+Fnf5uBLF0zRn0GTXALj4Nwe0n0XKW1ObAB6reDXL3pRMfuvFiW50O70QkNdTKurG
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(44046007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UuHPFFQ16TkRycEhhhA7ADvJashCDV2C2Q0EGzaMXdy+muqhz5bBtMDnpC79pohoEjH0HCT5MGzGHhdusqF4qQAQ5A6SSsACtxjHwkWBBjPZjXZXiVsSfkzzpVVTwPPzeA5A1iyaQ9x6+5B5+l8YTREknW9kL7onEwnMqOk2IYmXSeWmI1Xd9QsCHMDAoE8ejtkT2YOCFuvJ40KFvkm1HNBXzzAhl7Fv3ofR0BgGKF41dnqXr0LfQ98ej0J+tlKOZGhUJRQ2wy0+BuWP+kXMc3x/fGb4PBUzZJZJJXgzWM+mirpPmqc+MGpg9GSTCCstPTVxFtoK+T46EuNvE1O9nO/FSkf+Y4XybVoPkL+Vq6Inl/TTgiGuj8RFS4s5DuddfyTcKIZtA0eyQ5tIevY/qtAEptqjRjcq3R/+cAvQBBc/nMxDUL4xvCT92LYX31Xt
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:35.9464
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc777444-f585-44a5-3757-08df51615345
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3133

Add a MAINTAINERS entry for the STM32MP power domain driver.

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---

(no changes since v1)

 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a8167..5a47f33e5267 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26609,6 +26609,13 @@ F:	drivers/pinctrl/stm32/
 F:	include/dt-bindings/pinctrl/stm32-pinfunc.h
 X:	drivers/pinctrl/stm32/pinctrl-stm32-hdp.c
 
+ST STM32 POWER DOMAIN DRIVER
+M:	Patrick Delaunay <patrick.delaunay@foss.st.com>
+L:	linux-stm32@st-md-mailman.stormreply.com (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
+F:	drivers/pmdomain/st/stm32mp-pm-domain.c
+
 ST STM32 SPI DRIVER
 M:	Alain Volmat <alain.volmat@foss.st.com>
 L:	linux-spi@vger.kernel.org
-- 
2.43.0

