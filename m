Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991835;
	b=0rnWOREAsH5zh0QQbmXzdMM6az49eD/qLfZWx9SkOgQdt4clr7uuPq6E8gLa9xQtqzQh
	 GdjaRIKgx/ztXJVEx8xA2U6LcBPX/tESLZQh9sWLh854v4E+DsLojjq3AU1y0x7UfN1O1
	 mD6G4HgDvypMWxq4+xZLsCEAgS8+od/scgOnCWMH/8NXJ3jf+LBteBZiDXoUx57HEWz7n
	 laBLtneOCU89nd3Aqq6/v96LfF5MpwVPS0hodqQkxvRlQ5wPq2Dbd1WUPqPMWH70Ze/zU
	 +TbMbaE2iKlHWkXu6KsUpv4xFaOFaknRxE6V3tOhrysVvUC4YL45vMbp95r6Sqa/jTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991835;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-EOPAttributedMessage:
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
	bh=vefT4pybyPUsr3S2qGNeisIzrsb4Zq3XWDSSxCxoD88=;
	b=x8Fd/9UPJC+GeBNkZMo7VfuyhjDZ2zJ/wlu3zE4w7+SEhM+vpwQ46tqtmaGED+pq3aIV
	 a4NO1er+e/QAQDzZA1s3y43CmDAd8ZVG556anRNsywqYxoSmZ8VGRvQZryagP2KctSblW
	 NWZ4xrOMHivT6bC1gpvErSpBEsnTeLBK9Td1zfBUP5kIwtmBx60IcxQKuR1tLaXYciDpm
	 HiZ/s06n9ZG70wKgalklFfod1KxL1ELAcCXW+WJFZJJvrz7WPnivDwGLpa2610Pc54f54
	 gY77EkzYy2fAbpTSR6is4EXCk0yqo7Zv/AM5uyCk6qG9dpHKvlWiyTuP0yWUapiB6EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=hr2gpQ5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013030.outbound.protection.outlook.com [40.107.159.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC4D606A325;
	Fri, 11 Dec 2026 12:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=hr2gpQ5S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ABB61HFwlhuWOPurh+9a4FIsZbv+ePCHZgyRddEO5mnldsiJx1PyuEhC4FnXoQc2YnCpvud0wqAAkz8UJA7ePm0blAImHvG58oRYC+Z7glBhQwx3Xzn7GHJcPbFPmQVNFZXlYo8Vuon1vFWxQinLUUy+n06I1wwQ0nj6PI7h3U1L7cnsB0JMElvJzOkv0AfrdeXPfley32Ar4XOFE74lxzFtTVP5V8yZDY1i8GENmVHY26Tpd1XTwPn0SfRtqUrADm/mdefwwU//NlIQyON+lVCfJRVyn2dfl9rWiGBj0OxIcbxYfuwYdaen0J3Mbv3GUm6yKNNfGHczVrMUdwvzvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vefT4pybyPUsr3S2qGNeisIzrsb4Zq3XWDSSxCxoD88=;
 b=IApZKNLXOzOKkhuvmT87+wMHstTw/nhB+wvzKppNbpiu773Td4GcAji8LPAQdF1upExMTLGSpdc1mnPwJD9bSZFxQXNJLs9DO3mLPOM5o5uDnv9uRJqls6XwRzzCngeZgtLDelkMShTqi9NbR6GzQVy/EgStHVdhZtc00rnac00THqdE50G7/rWEJq7oiJQcbR4bRp2uTfK046zaJHYjd8JL69zi8e7cizOmHoZ7ZKTlSuS9u8gHGt62jd3LJD59zJ3nYqvgROW0cr9UgCMoWVb9ypwyMcsiFytcRlqSdo0EzM0pCOC5st3s9iE92YRoXxPmylA646CghcI1+JuFVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vefT4pybyPUsr3S2qGNeisIzrsb4Zq3XWDSSxCxoD88=;
 b=hr2gpQ5S2lbmGHjeqOF3AVPfLDvzB08U20BcQXefSKoewYO4mTmtFWUD5j7SYbXn95TGhqXmmEYIiyKGq4nnR7I6uGcxNP9NRm+rLw/x0UPFPdzqrGHLnZQtt0+h6lYwkno5wV2sgVJyvwfwf3lRO0VxjuI0ZCxQxlPW6XlrUUc=
Received: from PR1P264CA0113.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2cd::14)
 by AS8PR02MB8638.eurprd02.prod.outlook.com (2603:10a6:20b:54f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 12:23:43 +0000
Received: from MAD0EPF000008BB.eurprd04.prod.outlook.com
 (2603:10a6:102:2cd:cafe::97) by PR1P264CA0113.outlook.office365.com
 (2603:10a6:102:2cd::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 12:23:43 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MAD0EPF000008BB.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:23:41 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Fri, 11 Dec
 2026 13:23:37 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Fri, 11 Dec
 2026 13:23:37 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 13:23:37 +0100
Received: from pc68747-2624.se.axis.com (pc68747-2624.se.axis.com [10.92.98.10])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 20DC11E31;
	Fri, 11 Dec 2026 13:23:37 +0100 (CET)
Received: by pc68747-2624.se.axis.com (Postfix, from userid 22400)
	id 1DD14F6A4; Fri, 11 Dec 2026 13:23:37 +0100 (CET)
From: =?utf-8?q?Matev=C5=BE_Stopar?= <matevz.stopar@axis.com>
Date: Fri, 11 Dec 2026 13:23:19 +0100
Subject: [PATCH] power: supply: bq27xxx: add state-of-health property
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261211-bq27z561-soh-review-v2-v1-1-66a552527ebb@axis.com>
X-B4-Tracking: v=1; b=H4sIADbrG2sC/yXMQQ6CQAxA0auQrm1CCwyJVzEuhBaoC9CpIpFwd
 wdZvsX/K7hGU4dztkLU2dymMYFOGbTDbewVTZKBcw5EHLB5cv2tAqFPA+6FfnBmLKWgWkQ05CW
 k+BG1s+U/vlwP+7u5a/vab7BtPwhrUvx6AAAA
X-Change-ID: 20261126-bq27z561-soh-review-v2-4d317ddde604
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Sebastian Reichel
	<sre@kernel.org>
CC: <linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<kernel@axis.com>, =?utf-8?q?Matev=C5=BE_Stopar?= <matevz.stopar@axis.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BB:EE_|AS8PR02MB8638:EE_
X-MS-Office365-Filtering-Correlation-Id: 82075815-8303-4a47-a9ab-08df57819755
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|18002099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	u1RcfXSR/3SefD4ke0oDsVeeBKmYre8CXHGe1T0OTOVvNB9+Cqwcfv42JGECJg+24Cj1RBFGZun1DFZ4261SuRE1IJGSwnH+dv4F4U5bBtNphxrRiACFP1hRx0dv4M2Z6GzM9wwWIowi1SqJ3mmY1yidY4sRpfCAbx0g1BKobyY7v9K8e11X8ziUdZvZV429Vpcgvz7kQaoEVXgg6xWLy19c2KsaXQhEoKSVMH3sauVCWXZIDtQNetWdkSqvJ6Y5RElDPdFBbrY2Prl2fcQ536SONJd+Wo0wBj+SIlH4cqd9iwOfEkHJYK7OeyGg+EdH0pmKwVc/ogs2Y+y+pMRd+E0L4opM3Tx4PO9hqJsu2IQhtc07U6WCnGFFkbW3RddHpYoIepU5tnB9lZMHlXdsUCQB08GwnWGscMFeoxwFQG8Va59qh0rfwv62nXdnRF5Y3ZLTLH4PCvSvp9aBia0z3jqNom4EqEaTq0zAqzwigzOfPU8thFrg64QgzZYm2G1EWmZZImW3YNhsbC5YMbcZOxPc7F3vcoY26vppg7oEOTyBAfNXz5cSehimFw8UCR6fCxOLmCr/CYA05XCG73fomCrexqs+sUSSw5ypjlo10hvmeqWCNSWtyESs4OkOEwIbXqjb5Z6NaFOMm14LrqzaCIgmr0F6WcBrBYe30kgx/Vgxl6z2g1MaHP6wctluPWsZLi23gD5tR2vnVEhqH+ecOA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(18002099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b7KDxj4giLMQn+YQp02mn9+dZWP8nmIS6s+xbUBeooVsmDCwsrKMbzL7jf6WreJ8oFCTFBc5WceE9eCsP+Hzyvvs2fomzTZeswAWd9+VDDOw8+oFMnBEv3SJFYdw7o71REHFBeUEUbekNkAgCmssvyZcY3uw5SdIcgEJVf7ibyrqMFMHEwacmhQXGFSRaY74Ve0iOhXAPD/O2qEOjWuG2Klfu7ajBPk8ZJZd54CalZe8QBpcmgfkgJvuhGRbJqzfnz7tgW9IKgpfITrNiwar9x8rMVQOkbtdBqxlv1MlIhLN7wCVzhg2oFV3gZ8hkH9cR1Md9YeRk/T9ENwWUlc72WeDKaq6dRrJy8X946n6Mxc9zJk4NPgOSkzLVBwt1A5XmAq99a+pEMZhSiAmcY6KjHq4NEB5zho/R19mMd2833pkWBzy+K2jXz9Hzr0WaNl1
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:23:41.0416
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82075815-8303-4a47-a9ab-08df57819755
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB8638

The BQ27Z561 reports StateOfHealth() as a percentage through the
0x2e/0x2f register. Expose this value through the power supply
STATE_OF_HEALTH property and its state_of_health sysfs attribute.

Signed-off-by: Matevž Stopar <matevz.stopar@axis.com>
---
The generic SOH property and state_of_health sysfs attribute are already
present, so this patch only adds support of the bq27xxx driver.
---
 drivers/power/supply/bq27xxx_battery.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 747a38d3390d..cfd199442678 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -123,6 +123,7 @@ enum bq27xxx_reg_index {
 	BQ27XXX_REG_CYCT,	/* Cycle Count */
 	BQ27XXX_REG_AE,		/* Available Energy */
 	BQ27XXX_REG_SOC,	/* State-of-Charge */
+	BQ27XXX_REG_SOH,	/* State-of-Health */
 	BQ27XXX_REG_DCAP,	/* Design Capacity */
 	BQ27XXX_REG_AP,		/* Average Power */
 	BQ27XXX_DM_CTRL,	/* Block Data Control */
@@ -504,6 +505,7 @@ static u8
 		[BQ27XXX_REG_CYCT] = 0x2a,
 		[BQ27XXX_REG_AE] = INVALID_REG_ADDR,
 		[BQ27XXX_REG_SOC] = 0x2c,
+		[BQ27XXX_REG_SOH] = 0x2e,
 		[BQ27XXX_REG_DCAP] = 0x3c,
 		[BQ27XXX_REG_AP] = 0x22,
 		BQ27XXX_DM_REG_ROWS,
@@ -842,6 +844,7 @@ static enum power_supply_property bq27z561_props[] = {
 	POWER_SUPPLY_PROP_CYCLE_COUNT,
 	POWER_SUPPLY_PROP_POWER_AVG,
 	POWER_SUPPLY_PROP_HEALTH,
+	POWER_SUPPLY_PROP_STATE_OF_HEALTH,
 	POWER_SUPPLY_PROP_MANUFACTURER,
 };
 
@@ -2243,6 +2246,10 @@ static int bq27xxx_battery_get_property(struct power_supply *psy,
 	case POWER_SUPPLY_PROP_HEALTH:
 		ret = bq27xxx_battery_read_health(di, val);
 		break;
+	case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
+		ret = bq27xxx_simple_value(
+			bq27xxx_read(di, BQ27XXX_REG_SOH, false), val);
+		break;
 	case POWER_SUPPLY_PROP_MANUFACTURER:
 		val->strval = BQ27XXX_MANUFACTURER;
 		break;

---
base-commit: abbe0a96bdbadae9e29489a1528fa436c55aca25
change-id: 20261126-bq27z561-soh-review-v2-4d317ddde604

Best regards,
--  
Matevž Stopar <matevz.stopar@axis.com>

