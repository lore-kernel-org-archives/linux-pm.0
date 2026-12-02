Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217514;
	b=OlVqkP+DbEgjT62kmSw7whAiqk0J9ktCo0/J496dtTnONqFHOYEVuNm1C2mqWFY+m7E7
	 HukVtPKMhLEJNNozCWdPyltDgJhdb1TvEMOQ/2CTOaWGxgqMJnELLCy3Qkvk8yd+SUmsM
	 Y+9SPuA6+0jGDSs6IHMz6WrJouZo4fuEeLU1esn+600eMH5OqYDtS9D8x0jc0Q39Qc0eD
	 Rtzvpvp3I9XvWqdVg9Ps5091Nh1VgKH4c9TVEZOjj4OWbB4jPPvZdMSnBwuVRwCkEnWP0
	 hQHxZ/FU2U5p5agH8KvQm0UhPqUBybY+PQ+Fa62w8ozIHMW8Hv2jrg0rX3Gb1ZCyCTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217514;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=IPMB1fgAleXiNie6qs+bjwWsZOtxlDtytiqmABfCIgQ=;
	b=wT8QqcW7e4SMMQLHx6IuGjYegfqJTlr+axEiratpt8guPpJg1L+kNVjB7LEfWsxTEgCM
	 5bbeo7dNse9KsX4mb5g1/7GK33cxdBboh04SKRoKA9IabtsRKNkhHniaQbq9x61y01B3F
	 M1T4Qf2ZE+KQX1/HQtvlu9F8vBmmQvnV5h7kSzRv/wGNw2WpQCVuLAVGLmQlar795tegI
	 2jhy6rrhTmpHg9k1J0k5kHZiEdQNKUGRTRKRQHOpzZrBg4g/595XR895Oam/dKWRl6Vh7
	 5FbYbYaoAZK12ewLRbyK/nS2RiPgISwDs3/vjf9394VlNgJ3ICaCw05+XcHlvG2mzFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="KbCQC/tN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011042.outbound.protection.outlook.com [40.107.130.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09313606A31A;
	Wed,  2 Dec 2026 13:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09313606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KbCQC/tN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W8QQF4Z8CP+/SeeNfvHOYUWxskroBWPN0rPquPNbed/yPc1JUSAanS5P9mDzPzfyyZjmACcvhPCfOCerncDmu/n7h76dIGVpdefFQovHfULCr7aELEO/9fyv4QWErZcQHooFYEeAcLtotD+nJRGhsfRvpqBbW7594JXuZxWhT9dlYziXzI4fx62SdorRt+CRGyKlFlBhmIfEJy3KnzFBB8KGXhnY4Cs2/Mte5x1epOneePJWi/9EzhrnFQInGSThyRDHWJeNIg6BmW6cxMyhGTkQJ6ehHHyjjy7KuOKuim84g44HSnzgF3AsHvDWF5i72xlZZOulWR7fkeA6NLW8JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IPMB1fgAleXiNie6qs+bjwWsZOtxlDtytiqmABfCIgQ=;
 b=qMBDxEVnAReNmxcpcwAxCAg72gLkoLGK3zm6Fx9eJcgVFPHpC562x7umO9FK60K+y9wcACZaIe1P0OC6cuWRyIL/DJ6Boit9IlkBt4/HaIXXA2/DC1Az/+iexVw+FsmwB/HoEChasLzTVxKJhGTcpckgn9dxkEBi+KOMqU8Abz3LGOy1xPjj26/KgBCg6NDipT2id3KMnuDfBHEcw3ZyiyGcDtV0NRWpGLIGcVuajFb0gCNXSVBCq1AqFngfnTaaMI2OsEPVjE9Lcbw1cdvI2ECJWjrrRWszjlqL7/Jbs2uLLROPrYuDcQ5ZAoJwXUvboRov4zXHrwf96QKn3fgrxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IPMB1fgAleXiNie6qs+bjwWsZOtxlDtytiqmABfCIgQ=;
 b=KbCQC/tNCDH7JSE52JdSzfoI9ENqjtIMvbCwav+90Fr1aC2JcDSty6yu2uEQWGyXWb1XlPNFb8ddHXuAi8g7XAml7UlDiUfGogCVNIG7V+Pu/KIkgi44u0YouWnWJakmWj92QArhXVvONViz7Wk3xuwtbxf0bgVMQpqDEZ3aXPy9Nr9Mj4hfhqhugYMon2Evs+ZOCt+3GJ5t5+k4uuzHuXiI8eUOWU+q3RG9yh6pNqKO3rwJ7sukSjQTrYWxRCqPdxVNZHrIpuDgUBHpvSq0PHyqLyCNQx6mtYJR5BbBWs+axCodXdV5G4AbQWHna9IEUx8/8fXsJhgSIdmgIXUCQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AM9PR04MB7491.eurprd04.prod.outlook.com (2603:10a6:20b:283::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:18:30 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 13:18:30 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
Date: Wed,  2 Dec 2026 15:18:26 +0200
Message-ID: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR0301CA0023.eurprd03.prod.outlook.com
 (2603:10a6:20b:468::28) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AM9PR04MB7491:EE_
X-MS-Office365-Filtering-Correlation-Id: aaed39c5-f6f2-42ef-945e-08df5076c24f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|19092799006|366016|56012099006|10067099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	hcG2bSCg4GpmnDzWOCIZQRuPcCI7Tc2sQh2voAH2A9Y0BUe6jDEQfEMjOZEfkvuabWT0SL6gRJC/zdsriUdTVwL9pXMIs3BFrA/2exHPfkjeFFRVhJK/QzuCehCt4ExSIK8UozvPXvVGyiaVuMGAPzbhSrxLhC0gkRuTI+tU+H9wvUweeBETDRMzxwsXG6KSTfcrfp/y7fauN3EhReNf29hVtBmXV92nesKprNSYDtFe10PJrjLg7rkRznnoEzb1dz0/yXweyOymkGJAmYPoXDvkTt8NZn5gcHSu8uqmQcSdVxrslwoSxqtuHxQp5Vb3yultv2LkGCKi1VlrHYiak3KM8KsKgWQljOab+unKeUpKUxBu2BE6p364in2yPIRfPdcRhaDHyOg/14MryFBhibSB7y9wRazIJjDfFgVZfOI89XLbRdLG32X2vcuM8fKAt9SQ3JbptIc5YWEiuOos3k9KaacBJgQVGr9rSPunuaNpjfVNrQIkeJE60I8vsvdTKvzAx2xUL68lnMXU/75i5RaZBzLcdLm/WUnxntexXLU8htntVCCLBdZlfpZ6guT0TG+LdFOJoJlOu3xundAAK9meJYXV+rbA9qFd9C/D2taRRbzE+OVWkUa0lJopDgKCwbRVk+tPyfF+ZkYGX8PFTP4aILFG7aQoV2nVBqIJ7Vg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(19092799006)(366016)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W3iZorP5rve+JgJCVs/EM4nivNzfwrQoGWIfHmvcsxK+5vixTA55x7xOkPtD?=
 =?us-ascii?Q?5Q6uMObyOp75VXWY0/TYAfD4btaEqPORvCZfmJ79FkTh8ia6jFsjLjkmjrA6?=
 =?us-ascii?Q?Zcz/JpPUdXtpadTDdi6cOm8RMCx0b7Wwhk4slmrpq7DUxLhhmzMPQsdDVS2/?=
 =?us-ascii?Q?m3auHEe7g7j3Nh2O7YBTmZ5DM4qTI+EqXIamruEVDfIsLDq1t8n1Na7OrJDW?=
 =?us-ascii?Q?BV4fO1KFR4v+NG07zu6nVZ3FeMw1OMBJ+7w2rTOF0zlzHxNxAIOSFRjOC0g6?=
 =?us-ascii?Q?ubEOTH/c/b/+Ikl65IBzsSY56CWkovf03ODhp3drxOKabRw4sS6cFEd8kgTj?=
 =?us-ascii?Q?zwgglbgirWpA/Tk2+zTdnDF71F9DMKZGeM9mb7M+TryERhzNpSu+lDhqhz5v?=
 =?us-ascii?Q?RZDpYrKKLyI0QbHrYAo/2QMEC7Qc7MQQ6jUgg9RYhpnc8RxijZgfmO1B9/zJ?=
 =?us-ascii?Q?I+g62DALgrYNgMn7+eJZC2zwyLijYTmSEpmL7CteVXuZAdZ0Go+HSxtf74vT?=
 =?us-ascii?Q?h1am+QMWXTt4nvAc2H+lORak/7w237RVCfyjlbFnvb28S0p3vW5OmwKGnT6W?=
 =?us-ascii?Q?PtAbVrq39QJ5hsk54/aVN+N5mOmJSsCMwtpE5yF86g43sEpabPxn4pWJOVp0?=
 =?us-ascii?Q?3hzyBATtrcin6b5T7OmdptW0xBv0AGqByFJM8Tk/mKRUVOEaBJTu/zVOqvP4?=
 =?us-ascii?Q?L17MQ8joBQ/Pc8Bp0ctDYdGiCGYAbgxyxKzwOluqFvre+eAwFnvCa/zKmlTt?=
 =?us-ascii?Q?FyTgIY2ZgS7+AW8X7wcuKAapb3GSJDy4gKsJpnVZHHKWc3gIs4UzQK0Cj+nI?=
 =?us-ascii?Q?boFEbXq3B/W2hhlS+UMQwyy+k3Ud0JWJefil9qXgy9FWGwNIxp9JLSfxJxuZ?=
 =?us-ascii?Q?3kYzOg+73NkbBBhp0pdWd0zYzQJe95aADi6W+axOVzgrsmJvrjDEyXwUnmzx?=
 =?us-ascii?Q?k6cYHV0GrvPLf7dpWSjrkRgEOui8TjuoVtDa4Ok7Zp5ZxKo4Asx7VRL9OjK+?=
 =?us-ascii?Q?O1OZzaa+7Crm2Wt0RcZ35Lp5FusBQl208N6WP7BU8b7Yv/BKT+hQVAZ1WUNa?=
 =?us-ascii?Q?hKwIOqjs8cIZb0vr87/GpH+65XEfvJptxSGMJ7bARQSXcVCyt9nCGzdA4bo9?=
 =?us-ascii?Q?mIW+e02hmulcQtFfmO6aW8VynbnfJHuby5jQsICyQ1m4JDcs4z8KKg5x7BoQ?=
 =?us-ascii?Q?SGm5/YlL3gnXgGB05R46ZxfqpN3+dHp6RsH7mKNGZTVKPa8OhA/4z2CVt1h1?=
 =?us-ascii?Q?jAAs4rRgDfqBdogvhckTiN12EHq9pHsKawy3kaJsuUvJpbu5fAzhY5nURUEw?=
 =?us-ascii?Q?Ti8BKZ9ar9i6qPpCh0KiRwCf4Vn/ytXf2PItBRROP5TjQMhZAWfS39wOvlyY?=
 =?us-ascii?Q?rcCJbwwxFNltFjKbTK3COWlicT5N2zDPYW+IYeVlrhuDG8k7DaRBil+6pry9?=
 =?us-ascii?Q?b2FFBCSXhjTpwkcGuzqM7lswmP2lZctudpJ6F9QYDcRWo72golO5u6BlLan6?=
 =?us-ascii?Q?+8C+hffAsYgk/XZIMbS82sY4DzoaE6BjIgXmZp0OoDmbRdxjIPvz65Ao+TC2?=
 =?us-ascii?Q?H94OR6wAwrYWNSCW9IX2k4hNwgVIkp7E9X2/Sh5JDxt7ylRFHpmgDl3a5O5G?=
 =?us-ascii?Q?zVqVd3LOaUf0kMrdtvuzDIicUDh1r2I8r6ahiFRlWEMxQEfrR7hcVof3MeqO?=
 =?us-ascii?Q?Yj/Sg3XXylv+xWaLLewum6CdO+oQybanD5F3V4ckindAyyiT?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aaed39c5-f6f2-42ef-945e-08df5076c24f
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:18:30.7626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mOtyGGgM7tEe2X69GQOuNJ+P5lSv/ZUDHHgaLAHMWuMvoszDOF+sPfMK+n//f7R2gG1OHZy2MiDzfZA3dfSaXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7491

From: Dong Aisheng <aisheng.dong@nxp.com>

The MLB (Media Local Bus) resource is no longer supported by the SCU
firmware, and no device tree references IMX_SC_R_MLB_0 as a power
domain.

Since imx_scu_add_pm_domain() skips resources that are not owned by
the current partition, this entry only results in an extra SCU RPC
call during probe. Drop it from the i.MX8QXP power domain table.

Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/pmdomain/imx/scu-pd.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pmdomain/imx/scu-pd.c b/drivers/pmdomain/imx/scu-pd.c
index 32864dd7d17de..d02941db1c181 100644
--- a/drivers/pmdomain/imx/scu-pd.c
+++ b/drivers/pmdomain/imx/scu-pd.c
@@ -139,7 +139,6 @@ static const struct imx_sc_pd_range imx8qxp_scu_pd_ranges[] = {
 	{ "sdhc", IMX_SC_R_SDHC_0, 3, true, 0 },
 	{ "enet", IMX_SC_R_ENET_0, 2, true, 0 },
 	{ "nand", IMX_SC_R_NAND, 1, false, 0 },
-	{ "mlb", IMX_SC_R_MLB_0, 1, true, 0 },
 
 	/* AUDIO SS */
 	{ "audio-pll0", IMX_SC_R_AUDIO_PLL_0, 1, false, 0 },

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.53.0

