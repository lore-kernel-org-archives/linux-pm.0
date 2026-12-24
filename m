Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141826;
	b=HQULVfsOqi9LcN2xngknsfVBGEcqAOGMh2K100jeqEK++lpu45Wnvqi5rx9WQcyzppEw
	 wUb5YcaGfkElGSABQxLo+QI2NT54N4Th19MGBVzkBtos/Jjp0cFaf44BTT+tNJVCEGv42
	 /VCYxNqIL1K8MoX1xALbRi5B+aKz4lx11GxzxnBrZN8q30AlopkgjIeuZ1PDS5ptLokZc
	 voOO9W2QFBDbvEh3PfWbvi4T4QpJNnLuiZLJctEq4DwHcSyx+HWbgsqwdCiCpFtfwuP0m
	 YgVpiumm1a21RanykGy7TLK29LXhHXZoJ5zeNF2AQD+H/CwSj2QWa3NIuRdzcsRkPMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jaAqtflUSrZsTgu8CquKPO4gplAswWHGozLYDScLhnU=;
	b=txlys97mnjY0e9vVa7ECO/rWoiVskQdjwn2q7wiWNEMMMzAZ08Fgb6BIj9Nb3KL0+S+R
	 6f02I6kUMyryUKYl83JuyB++W2y+6gurBgEhldTq0JHx4HgP/Ce/9lEFyA+VbJB9carXc
	 blJLjl8znnFtkDHAknnCwUHujh1AzdR3C94zwElXx8UPDsalvO09IO3BUGRtVCYm5oeJI
	 B6JKKVnW1atLi2JLgeGhhYoac0YVjGKr8YUEjrO+8tq9jOuxADBC6CTwW+dtJmnxYkck/
	 g2HrFSacbRkN3DZvpvclg3jxjxrAOpZYDtoN7Ha73P0apBMt+oVFDF35aOCPO6F3vxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Yel9NCOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.14
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011014.outbound.protection.outlook.com [52.101.65.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890DD606A68D;
	Thu, 24 Dec 2026 19:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890DD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Yel9NCOB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sbfHwC4LH4p1nJs2FcI1Gz1SSVZYLgQhz/UTtPR6FkN4j8TbeC+pc56X7O3PtN3vAz9vZitR5pbF8MkwXMWM7LxXgIkUGjDAYkn4lUPDNGmVAf8T+altcg/wVWBRfYzi5tm/GCZYT/KEA/oeqWotAv2T41HPr8rp6m+ATE8MHsZ03x0wJtCYSin91RhEX2LS7RRqCFBUyM0wtfLq0hNALjIqQ2LmPbnT+J5mDFtqGvYJlbF3XAoVXhtalLZydyZaCMJ1l75a3UpX4TxOp46kzYoxgpSTR3s7JUOzly0lQFsyUrRQl3zUVyq0K4oGXYxKGz4MRmJdQ9Xz9dDgerEbag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jaAqtflUSrZsTgu8CquKPO4gplAswWHGozLYDScLhnU=;
 b=RCEd2b6iM8mmWZi9KLu7hs9b7lfvLz92QOj936tZY0fbEbmZy7I/0P8d9i6mO8P9dgZUXa1sCTPPV5ttyiMXbRp+uVZOMcryXlUnMR/GB8B1Ro3FRS7rL/ZIRsD2mydhe4uSvUXxcczqv90/rVATrGOVV6E54b4WaqIQ165ZZBlOq3DDtB+NLLAzfY0zJd1GqM7ZVdWHgbVBvubCeRPt0z08usbSMtSB+qWF7XmoNd7vuTRpIZO1nhHcqBKDUrIlCAIGHKF+F3OWIakP4kbBmGKMVSm25XrocpIvGjHZ6Kjf1xgUTwWckFlZkwta+996td0KhPDDUXSQY/5CVi/jkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jaAqtflUSrZsTgu8CquKPO4gplAswWHGozLYDScLhnU=;
 b=Yel9NCOBfhOuWB7a8O29gYFuLLL8MStGQoYg/UQGwOCxTDYWPgtEwKqyHR90IPn7+zu96GJPIfncwEAlNvveWNHgNhPzMsTS46LWKjDC52SpYbqx1yfwlSBXW/AiO3VuRojdHL7aVc8UFcO9MUeQp5Yhqb2mC8oflG9wC1jkNHefFAZuo9UQicUQwMIywJu8ycaqrsP11lvkDH1+Otaj3jb65/PYAr6ntP0yCYEgviQq/f7iYInfXoBlioh4JECxpuY4w4gABQ7kj7cslHmAFHEE1TFZMB6UX6DHuPzo9NCHycxjSeRqRfi1QT0KgRpvEsIneFU5NvtWTHEiWaa0Aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DB9PR04MB11598.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 19:50:22 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:50:22 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered off
Date: Thu, 24 Dec 2026 21:50:07 +0200
Message-ID: <20261224195008.2517673-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
References: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0255.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::18) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DB9PR04MB11598:EE_
X-MS-PublicTrafficType: Email
client-request-id: dcc06912-7047-425f-97ab-5101cb16a07f
request-id: d3440ec8-db46-4294-d34b-08df61f7251d
X-MS-Office365-Filtering-Correlation-Id: d3440ec8-db46-4294-d34b-08df61f7251d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|376014|23010399003|261223233116899003|1800799024|7416014|18002099003|22082099003|261026121527099003|10067099003|261026140227099003|261021123027099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	sQER+viwJ0Njv3NfJnk1Gty/ftxV1mfiDfjwemDhvvNszk4N0pV/s0Ja2SpJHj90El1o4tjcNlBLCrHQSVJdDB6R0QoUgt9wXoYbt0LhKtmmyw2PjKjBEVkVNcFzISsj3buDzHk9AFdl3ihPe7uo85dncKTY+huabh8hABSLmNZvPjXzjRUoNKt/Emto+ZbKFZGrNXXCACoKyWjUOvDB9t1RiS5e6R7RKJOjqVga7mC6HP7th/CGUX1acs2to3eOXkvN+alwTfPlu0117v3Ca9+in4KUSekUaSN2d9hcA/6z0mDjQneuLzQhd8wb5ts+gL3TgLoEZG0IVyAHSnCJ1E6ynd26jDPq+qn02NxJHNtL/SPZofBz+EIdDczGnulZvyznvSgqdW4b1Q8d1B6aF1Ow5+oI8iZDnxqqaMgIgfeJkhkoqdyLmLdUsIhYPwb9wrQN8S4FAYzKTFGo0TxFMjQZe3qx4CSN7kzM3UPtkSTdpXhtwsGWkWj8+7syJPV/8tcgm1IJJLxRqT3U33w9vQOq+0cSlGW8JMFB1KXn+o4BTeJCtdwnvLy0THTbu35atRuIS46Fde5+Mxw2/9q07j3CXOClC3mpEEmFnd7J38E+UTFMhQj/nrbOyDnc/ka5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(23010399003)(261223233116899003)(1800799024)(7416014)(18002099003)(22082099003)(261026121527099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jIBYx0EPm9tqOoO3X8e4wSrHYa1kg7X/a8A5d+LJiztbUQcb28tvHhtn3J0w?=
 =?us-ascii?Q?m9mEkBV6nOtQtMSCmewDsAVNMLSLGiFO+kJB8gAxTjst6aSpWRQG9MrR3X9V?=
 =?us-ascii?Q?ur4QQl9RhWcw0pH4iU4BHYOd4hCKzdolGr3Vxvy7+S7ACTKg9Bms58cP3qEq?=
 =?us-ascii?Q?jqaF2GTqU6VgveEN3Nca8Vh1xQNXfWSpLE6BvWlwDNziH8CBGLiDqrAkTV3O?=
 =?us-ascii?Q?dBA1Sbl1WoC5/NxPhrH/VMIzJA6q0JuL3YNM99tSU+H0sz63tiy6quGwElcl?=
 =?us-ascii?Q?dVqbnGYJ3xixpYOBTe01UH4TwyozCeenklgW+/LGii8azCpv/Pc9jzgxuSAi?=
 =?us-ascii?Q?zYG2H4RKY5a9qkll7vF67pqrbDLOm6l1EwymvzEFWDhtoxJW+D6xWnTKhNoP?=
 =?us-ascii?Q?VOa1wmSXJhB3wlrxvvGf1e8TEcOuOSqSAGyvLXV2Ma7/LD2hWfD0RB18q76T?=
 =?us-ascii?Q?7HzCjMMILUkhZV/Tm17oWm0/eNuHzGbDKGTGY9Irv+g2QS2tGvmAQ+LAvJQ7?=
 =?us-ascii?Q?BIPQR8Sj+DylfN0t0QQq5RMWzcjkjE4bKLV+g5qCn3xq6O39AM0s4V5nxda4?=
 =?us-ascii?Q?+UtbP9e50zVGldOrVBEU6jRAfYPdMl1sG3uOkhUS17y3Ss5k5ONFhw2z9dzb?=
 =?us-ascii?Q?rHBjWuR6fvVvNA0QWbTHp+U3CE/3j/aO9f2OUThJoVwxhIlLDpM97JGMyaWD?=
 =?us-ascii?Q?BIyxgfWOcTjyvnMYmIyQhlzRyz9+a+0eHeAOvaW0lISeA6i90PgPvLt0CGfm?=
 =?us-ascii?Q?uRShxG5r9RxEEf6e5wI3P99/Hdh7uA3tyUI7ORBWzotVPLpCU0dvUZCkd1qd?=
 =?us-ascii?Q?DQt4GsiGwByUWA0D3x3hJ8Bhx6DoZ9bf7wRtuRBbuEvkFI07e/ZUHgcRB625?=
 =?us-ascii?Q?2jiMOJE/tajuz0KV03CkJabjGY5yMKBahkFY7FwSsV1l9Bm+CoTVEzpYiNXF?=
 =?us-ascii?Q?VDNqqLIxJGTwODTEfN1Mdgyc9ZfsfC273F1riTBoI82GmEHEA+lJGmTnbr7A?=
 =?us-ascii?Q?o6sldjOy43DHB9wnIX7eJ4XSK8Q/C/HuMA2brz//pF6MzNw8olp4bc8cY0eH?=
 =?us-ascii?Q?+i1jTxpf69gYTV/n2l7IF1CjoebDZH9bNBGoecBuYOuw48kte2YUsY0mo5Ze?=
 =?us-ascii?Q?JzOB6REgFy0qoozfikwYuKEBXJBoD3P565EZ8ZhFbyDA9xJrTe5HWEMo0iNe?=
 =?us-ascii?Q?etsgLVb1va97fHUR25iVXR7fMtnIxIK/r3IPxk0yGgvEviBNGpKCLoaTi3It?=
 =?us-ascii?Q?fE/0oBoCBpvnbdswmSdMNNO9fwr0fpJXMdrSbrXiL4zrxFAKYvHHGivO5sih?=
 =?us-ascii?Q?E/y3qeBOvvAT0T8CnqpLLncOoq/IRzaercKj7pV9g/rPdMLrqQsya4GDbA4S?=
 =?us-ascii?Q?6bxwqQSdr2ZG9Eko4C+Bi/1w259mOlE8ykVCu+VyDFbo4MJHNyW5kP26jxrz?=
 =?us-ascii?Q?Fld5XLmZGstWcas5iNFyxxnke9elnlyL+hMxt+zvSnM1yXTFUEB2PgSNva/i?=
 =?us-ascii?Q?WCxstHb2HPbD9qk806Ukx6ElrP6YVuU5XAZucfNUjlLyifwd8IQCuaaZLA6j?=
 =?us-ascii?Q?nqbqRN/IePIoyaeKwqX+B3oDAbGw1c48OxX1JaBvILAM8DEbjE6kLUZZqNca?=
 =?us-ascii?Q?UpM56/Z1uOdnW1uuNQy2jJBT+3BrLAqXUQUh6XRpegKqGjW+fvQ0wrBcW8Q8?=
 =?us-ascii?Q?NkBZpcNIBWO+18+bK0UB6h8o9nV5XvKk7PUxb5QK5VXdxt7A?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3440ec8-db46-4294-d34b-08df61f7251d
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:50:21.9492
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ODCXtw6fVQ2SaQCyDW+bE6x9jemqV0GpesBhNMfYuh/CPjiTa4lVofD86sJC4cZ7b6H1xdmBwW6x2oWGo3SGHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11598

The blk-ctrl registers are only accessible while the bus power domain is
on. Accessing them while the domain is off, e.g. through regmap debugfs,
can hang the SoC.

Put the regmap in cache-only mode while the bus domain is off, so that
stray reads fail with -EBUSY instead. Leave cache-only mode on
GENPD_NOTIFY_ON and GENPD_NOTIFY_PRE_OFF before the per-SoC notifier
runs, as the bus domain is on at both points, and enter it again once
the GENPD_NOTIFY_PRE_OFF handling is done.

The registers can be read through debugfs as soon as the regmap exists,
so create it only after the bus domain was resumed, and keep the domain
on until the probe is done. The per-SoC notifier needs the regmap: if
the bus domain was powered on before the regmap was created, run the
GENPD_NOTIFY_ON handling right after creating it.

This replaces the bus domain resume that was done only for the SoCs whose
boot state is read.

On remove, suspend the bus domain while its notifier is still
registered. A pending asynchronous put would otherwise be cancelled when
the domain is detached, and the bus powered off without the ADB400
handshake. Then put the regmap in cache-only mode for good, even if
another consumer powers on the bus domain at the same time. Do the same
on a probe failure.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 97 +++++++++++++++++++++------
 1 file changed, 76 insertions(+), 21 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09b..5eaebed2b0340 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -41,6 +41,9 @@ struct imx8m_blk_ctrl {
 	 * VPU_NOC and the not-ack-verified ADB400 handshake (ERR050531).
 	 */
 	struct mutex power_lock;
+	notifier_fn_t power_notifier_fn;
+	bool missed_on;	/* bus powered on before the regmap existed */
+	bool removing;	/* the bus notifier is going away */
 };
 
 struct imx8m_blk_ctrl_domain_data {
@@ -198,6 +201,47 @@ static int imx8m_blk_ctrl_power_off(struct generic_pm_domain *genpd)
 
 static struct lock_class_key blk_ctrl_genpd_lock_class;
 
+/*
+ * The blk-ctrl registers are only accessible while the bus power domain is
+ * on. Keep the regmap in cache-only mode while the bus domain is off, so
+ * that stray accesses fail with -EBUSY instead of hanging the SoC.
+ */
+static int imx8m_blk_ctrl_bus_notifier(struct notifier_block *nb,
+				       unsigned long action, void *data)
+{
+	struct imx8m_blk_ctrl *bc = container_of(nb, struct imx8m_blk_ctrl,
+						 power_nb);
+	int ret;
+
+	/* The regmap is created with the bus on, probe() catches up then */
+	if (!bc->regmap) {
+		if (action == GENPD_NOTIFY_ON)
+			bc->missed_on = true;
+		return NOTIFY_OK;
+	}
+
+	if (action == GENPD_NOTIFY_ON || action == GENPD_NOTIFY_PRE_OFF)
+		regcache_cache_only(bc->regmap, false);
+
+	ret = bc->power_notifier_fn(nb, action, data);
+
+	if ((action == GENPD_NOTIFY_PRE_OFF && ret != NOTIFY_BAD) ||
+	    READ_ONCE(bc->removing))
+		regcache_cache_only(bc->regmap, true);
+
+	return ret;
+}
+
+static void imx8m_blk_ctrl_remove_bus_notifier(struct imx8m_blk_ctrl *bc)
+{
+	/* A concurrent GENPD_NOTIFY_ON must not leave cache-only mode for good */
+	WRITE_ONCE(bc->removing, true);
+	if (bc->regmap)
+		regcache_cache_only(bc->regmap, true);
+
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+}
+
 /*
  * A domain left on by the bootloader has its resets deasserted and its
  * clocks enabled. The registers can only be read if the bus domain is
@@ -286,6 +330,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	const struct imx8m_blk_ctrl_data *bc_data;
 	struct device *dev = &pdev->dev;
 	struct imx8m_blk_ctrl *bc;
+	struct regmap *regmap;
 	void __iomem *base;
 	unsigned long boot_on = 0, bit;
 	int i, ret;
@@ -313,12 +358,6 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	regmap_config.max_register = bc_data->max_reg;
-	bc->regmap = devm_regmap_init_mmio(dev, base, &regmap_config);
-	if (IS_ERR(bc->regmap))
-		return dev_err_probe(dev, PTR_ERR(bc->regmap),
-				     "failed to init regmap\n");
-
 	bc->domains = devm_kzalloc_objs(dev, struct imx8m_blk_ctrl_domain,
 					bc_data->num_domains);
 	if (!bc->domains)
@@ -351,23 +390,37 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 		goto cleanup_bus;
 	}
 
-	bc->power_nb.notifier_call = bc_data->power_notifier_fn;
+	bc->power_notifier_fn = bc_data->power_notifier_fn;
+	bc->power_nb.notifier_call = imx8m_blk_ctrl_bus_notifier;
 	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power notifier\n");
 		goto cleanup_bus_link;
 	}
 
-	if (bc_data->boot_state_readable) {
-		/* Keep the bus domain on while the state is read */
-		ret = pm_runtime_resume_and_get(bc->bus_power_dev);
-		if (ret < 0) {
-			dev_err_probe(dev, ret,
-				      "failed to power up bus domain\n");
-			goto cleanup_notifier;
-		}
+	/*
+	 * Keep the bus domain on for the rest of the probe, which also allows
+	 * the boot state to be read.
+	 */
+	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to power up bus domain\n");
+		goto cleanup_notifier;
 	}
 
+	/* The debugfs registers file appears here, so the bus must be on */
+	regmap_config.max_register = bc_data->max_reg;
+	regmap = devm_regmap_init_mmio(dev, base, &regmap_config);
+	if (IS_ERR(regmap)) {
+		ret = dev_err_probe(dev, PTR_ERR(regmap),
+				    "failed to init regmap\n");
+		goto cleanup_bus_pm;
+	}
+	bc->regmap = regmap;
+
+	if (bc->missed_on)
+		bc->power_notifier_fn(&bc->power_nb, GENPD_NOTIFY_ON, NULL);
+
 	for (i = 0; i < bc_data->num_domains; i++) {
 		const struct imx8m_blk_ctrl_domain_data *data = &bc_data->domains[i];
 		struct imx8m_blk_ctrl_domain *domain = &bc->domains[i];
@@ -482,8 +535,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup_provider;
 
-	if (bc_data->boot_state_readable)
-		pm_runtime_put(bc->bus_power_dev);
+	pm_runtime_put(bc->bus_power_dev);
 
 	return 0;
 
@@ -497,11 +549,12 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
-	if (bc_data->boot_state_readable)
-		pm_runtime_put_sync(bc->bus_power_dev);
+cleanup_bus_pm:
+	/* Sync, to power down the bus domain before its notifier is removed */
+	pm_runtime_put_sync(bc->bus_power_dev);
 
 cleanup_notifier:
-	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	imx8m_blk_ctrl_remove_bus_notifier(bc);
 cleanup_bus_link:
 	device_link_remove(dev, bc->bus_power_dev);
 cleanup_bus:
@@ -526,7 +579,9 @@ static void imx8m_blk_ctrl_remove(struct platform_device *pdev)
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
-	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	/* Power down with the notifier in place, a put may still be pending */
+	pm_runtime_suspend(bc->bus_power_dev);
+	imx8m_blk_ctrl_remove_bus_notifier(bc);
 
 	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
-- 
2.53.0

