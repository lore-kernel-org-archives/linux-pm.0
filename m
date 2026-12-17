Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519494;
	b=MpDLFvhT0j6dDKHZcrIfWRw/EEI7T7tr6uhhmJ9LQc82PW/C7sPDPHbYU8gqJ7hVIM6p
	 DBiGF7HqrQ+VvEpzcfJwGRgnqftoy2UVPUMrynjNrHco/aBv/0r4bGStLdH3OI+j1Yl6V
	 tllC13wia9VTJg50E219XvKpYejO+YsDyS0s037n+fQUHLxpuruhRp6uTBDu8n8pG/yiR
	 c2FaAwSnJPcjPQDVH0/GvuRL227CTnO/cn3hK4O5CWGB9scriYwVdWMxBIo4Uq30ymMhL
	 xNUplZpXI38xk7IRuWlkpqq1jdOW/xMHV0Qawoucc3wCiqRD39UTXCTyYseKa2ffMAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519494;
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
	bh=3jBtA1INmtJyZVCOWh+oWseN98wyufWcGnGNJerQcFE=;
	b=1yRkcsVNTi12Hrstj/OahCItDKjEew/lDdShBEXf9MVOS0qo5vC1fYFxvSQKOTOr97XB
	 cw+VE+MuE+pwZ3ynHmvmP9LIwvzyI5WfuZ3fwCy3SxzGUWsASO2b3avuIAFNXsXNg9LX3
	 IoSDWOGmnjEKolgDLugngyB3uPet6s3E7UE8gQsFUw5+hlRgqtPJcGbco4mwMtOTlBRYM
	 7H3sP+euS9O6Q+Q458pWWTQnZqiJkyTuxV70ER7MMWQEfnXy7LNiDqok7cHrLLq7A7UuZ
	 ceOf6aevH6DW4unPOB01e+qrmo4lJXIgm0cBP1/yGci65mbafDQvY32aNFk0FDdSApg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=enlenjRR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.57
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011057.outbound.protection.outlook.com [52.101.70.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F1F606A329;
	Thu, 17 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=enlenjRR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I/MTJ47+CXsbbAlyLwdfOB2B2SVZKJN9RZHpEraHMvn/ER1Q0vzTFv3mmM2X7pbKkycoD2erQ3DrdTm1wlvkoTQElquwLmWS2shCVECiF/WBCe8I+Ckif0+N5ayH8ZCaxjDg0F4KQNBp66naFj7dvxFQYvJtpJnd78TIP58ang1bEIz6yVr5mGG9TMywz9Zu6HvIRRQDpFWSSyM+3ux2lWpHT7u+j8iA7dxBTIf6phoEr9wGxhQ22LiQ8OUo/kD+o2xHLstKHYF1agXXRiLLSxa58KrJ29FEbf8ve9CTmKlVugdErouuG2E74236aBKzYEY+9wYe7PCbvtVs0caFVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jBtA1INmtJyZVCOWh+oWseN98wyufWcGnGNJerQcFE=;
 b=GrMTRKK4x+YWlR7yX5KUi14SU33MXaR1oJGDyPnYqR+xGy0g0zrnL2uSGPvEZDlxlT6ABJk6l/jCab8V+b6s7PshhaYwzrYa/R/7ghnrIA436+3TF43V+7NHPoF9BHEtyQlbr6ooHiMWOQ9bUOpf8wQ+Jm630TRV3dpWT9vnKj14FEdfkXd9teFjh85sFirln+yNc458DRBvY4VsTkqlWtAKlSRTd3Owdc6N3GfyXohDi4rKMLs5kD9Rmkwwn2ilMlvXmvtMx3QEvG9h+k0fuvRR92XtvPLLv8g1S+Z9z+EruDAErPeTrnwb2sp0T7D+xL9rFwNvh8vt8MjBjrChCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jBtA1INmtJyZVCOWh+oWseN98wyufWcGnGNJerQcFE=;
 b=enlenjRRq2riC8/rCWuYKxRvbo6W69HIb2xIf2wMbHghucHjbNaX2Tcd6Kmdd56r613x6/c2vnrAkx5tb7pMBDfXAl37SB+HvQYcsuYMCUTICiTBjOKTwlbvABD6mkHG3+59hTp02mbOMD51CSPcw0v5r6SqDs8aVejxhWMAktHWHgBKdx6SQa1qVkXvhqnMHomixRGWLBxdM7FYpNT19aHGuthHOqzBZ0ymUUmiSoToNdBi1nxav1eSqhZ8SRT9t9xrTZ9ErznfdluwTKwrsWvNyWxRxmiqVpkBrH+zv12JjQFc9QvLzkS4gSyC0N8stnnVGX++/lZQ0odriOX3tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PA2PR04MB10422.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 14:58:07 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:58:07 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Michael Trimarchi <michael@amarulasolutions.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	LnxRevLi@nxp.com,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 1/2] pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off
Date: Thu, 17 Dec 2026 16:57:53 +0200
Message-ID: <20261217145754.2601603-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
References: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P191CA0007.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d5::7) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PA2PR04MB10422:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f86b7cc-fbbf-4a5c-9bbd-af3968c0317b
request-id: 6e89d847-09e3-46f2-9f29-08df5c4e28f5
X-MS-Office365-Filtering-Correlation-Id: 6e89d847-09e3-46f2-9f29-08df5c4e28f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QRUNbQQEiEqora6pSqr3XcFaAfB01KH5Sbl4zh0W3wqwEtaeMYnm3eR15vt+0Dy0hsAJMmC+QPvSirZK6Sxau7h/wLVjnXzMLVx2owKND9891H3OuaApFmzI9/KYrup1fnaWXU9/yUCJfgCkyQoiCIefuXEG5gujS3tIRD/1vsyVU6kCzeG0FsLTgDSxBgu4iEF95iwHZnvSWHHQ9HSyjLfq5UpacqghEPZl0/wYedUXBVHA4wNWu0ArJjARxzbfNLT1xcQoCQA5FG/f764aeAsSWIxb4G0AbAaXMKWbdwQ0IsHisMT4p9bmLNLAtbD/b5zQ8tPysC6L7ERq5c9bV/1Vj1fkoiALoNcc45DY/zBnfDZcEYSBhzZAf5aUdvhCxK+p/cd6P84n216jb1K7ZelIG3sWmPezeRFspwpEiXOZTna0wc87RYuN2Z1jC+HwoSeyXS3bZVb6yxmC9n2OsJ4jd/rRMyEgvdNMpA5A9iXyPSwSY7W8KI7HhlwlUSBztHMKtP0FHSZsRaS/kmV53W1fgTbURrrpvTDHsWbzo2M+t5JuVQnVLlWjh74LpXt/3q9qzpOC0uvivMbqCdhEsYiRlm1guGoK6w4YjGMVXzeRCFjx5YJ0j5hqqUHX4prg
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LkDoPojo2eAmL5wU7gnpX3Hrh2GnejyKkTkmZimQMR6BKyO0QQ+Dq2IP1xI1?=
 =?us-ascii?Q?ZENEwEjVUKojdRhwY9loWeKP44R8A3sOj0EkYqg2iexGg64AGDNbSE9vwMnR?=
 =?us-ascii?Q?nErvK8atJaz7xAFTrNMszj3hk8TUtxwPHQNBF+7k3iMGuk54UI5Olu5nodx5?=
 =?us-ascii?Q?yQlR9hqfY9EmtRFF/4VtP1tYYQziog0jvB9qg93C1PCfRC/F4dZtIH7ieNQr?=
 =?us-ascii?Q?5NVu54xeUmnMkVzZYOaPdxCjd4ifdAmcUhIS00PuLTfHKLugSNAN3nXNQR+V?=
 =?us-ascii?Q?rKNd1nyKaKvh7N/HXrST1tI32CWZftEiLcweos9WgOeMOFI2SYn/SEOUZQyW?=
 =?us-ascii?Q?S6XB89hFcuu3eAEmIphaqJS3NEmMxvGZMsIf9kPGHwD5iPXRoo5LzZglhBlA?=
 =?us-ascii?Q?G9iSpcTNhH82Hu/BsrDkWTZWQ4LVKPQn7ONpKjYjR9g8s5nTMzajIjCv1IRU?=
 =?us-ascii?Q?zk9K2ZNJxtH4Gnjifb79ZLyLOQAsSQAJCIw18MneuDjMvgl3PXywzcaRl4bK?=
 =?us-ascii?Q?/GEG4Fu4XymYj7xETSjQ3M8rfrB54waLc0UgoJBkgDdDJW9fI+SM1n/9IDB/?=
 =?us-ascii?Q?8rH80ArbIkb0lxwlWkZi7937X/X7ajVRPojHd0BpIfiememDKvKR+hANQd0x?=
 =?us-ascii?Q?HtC/PGM6s2AFPzUj48YVX/6V5CoHO9v0jRHhMuNnndq9DcQW7jLYiD0fXoyd?=
 =?us-ascii?Q?kG+v1C5Dsd9WtFD6JUlXApVfz+/gW0jP+rxBDZji//GUZ1izopRDQnzoT0BU?=
 =?us-ascii?Q?v2ehuLy7AeVlCCJtfjoBDhtMjFShgVxRzNd1xKqo0XiGLt1XbwhC0rnAtwf7?=
 =?us-ascii?Q?aaj6vSS43h9L3AY1AZjjc+af+AZOWhrML3LZqKVfMGpgyItJZmOxWieNhSH6?=
 =?us-ascii?Q?y5k1MwV0cfUI/TOh0NkXJJFR+yt+X3tbmyjjNPlWBhS2qZ2PYszCv+d73M71?=
 =?us-ascii?Q?xoCvonSS7pBbEkU69S4ymbpVqvkl4GOIZvOfatAWl2yVJoI4riwCfhkDy8i/?=
 =?us-ascii?Q?xybyWoZEGKY6JGhWiByDDsU5aAEAoI6NMIkKXfVw2dL3+sB0MQS0ww02joSH?=
 =?us-ascii?Q?iud8FgzwNvOfgjAdbukUwvWwMv/PEjZNAfDrrBvuSL5sEslBGuJE8gE9U66P?=
 =?us-ascii?Q?mbrVhRtSefZkiRDerVF0/hsORqQWmEvexhCtjcwTjgozDeI8U1obylWvNKt1?=
 =?us-ascii?Q?z1uI8CeuypO7dnsW2sB1MH/VJxj3H0XaNpaWwZmvQkx5luKw8CFuXfAHz0R8?=
 =?us-ascii?Q?PO16s8N6duB/qHuyYMXBxRq/e88ZQyKcnzM2EzlGAIjKvLdz0GViUmWVZJcj?=
 =?us-ascii?Q?rV7tyybpH9jYKXZCcjJC6F5gGhskUKpv3Fdbk5W1eMT3z5euejLG224JjYeJ?=
 =?us-ascii?Q?Y0wWy79fUbXe4QcaAplXS5gZXLzIWIPv1wHfoaoeaBRRfjViccKPR4YVKL84?=
 =?us-ascii?Q?b871i1pd37Xc34mwY/RkVAxYwjkyqqEJUdFPTIdrhk3F4+J0R3hRjqnhkfaq?=
 =?us-ascii?Q?G4GCIQXgupoLJ/mx+YKCyHkOP38xnu12dV//sNIEDVwNQ7taVY8C03ThB+8F?=
 =?us-ascii?Q?wFwWp3lc9Yz+Sx5jWylFDXFtxrRJiZByMO/6uPg+/0C2qScYKs/Xh6uKGwIr?=
 =?us-ascii?Q?MNd9X4X/DbNQSa+ottPjtMIgqCjBvpmNHlmRDeOP+peU4+4m9BWgd4Fna+vT?=
 =?us-ascii?Q?Utakq9+jO+LU4pqE68wl7X8wDJ8Y46AtXGM9yzrDyTycYD6N?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e89d847-09e3-46f2-9f29-08df5c4e28f5
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:58:07.5845
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UxBxH8vBryU1M+FQMqrZe48Oy9QHFhPt0rbkkVZ5bIb5G2Q1wNZiiW/3Y08JnvFT/NK+qWG2HlZgBLr4vWa2Sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10422

From: Daniel Baluta <daniel.baluta@nxp.com>

The blk-ctrl registers are only accessible while the bus power domain is
on. Accessing them while the domain is off, e.g. through regmap debugfs,
can hang the SoC.

Put the regmap in cache-only mode while the bus domain is off, so that
stray reads fail with -EBUSY instead. Leave cache-only mode on
GENPD_NOTIFY_ON and GENPD_NOTIFY_PRE_OFF before the per-SoC notifier
runs, as the bus domain is on at both points, and enter it again once
the GENPD_NOTIFY_PRE_OFF handling is done.

The regmap starts out in cache-only mode at probe. The bus domain may
already be on at that point, in which case no GENPD_NOTIFY_ON is
delivered, so resume it right after registering the notifier and keep
it on until the probe is done. This happens before the power domain
provider is added, so a consumer never powers on a domain while the
regmap is still in cache-only mode. On a probe failure, power down the
bus domain synchronously while its notifier is still registered.

Put the regmap back in cache-only mode when the notifier is removed, on
probe failure and on remove, as its state is no longer tracked then.

Fixes: 556f5cf9568a ("soc: imx: add i.MX8MP HSIO blk-ctrl")
Cc: stable@vger.kernel.org
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
Signed-off-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- Also leave cache-only mode on GENPD_NOTIFY_PRE_OFF, so a power-off
  racing with the probe does not drop the HSIO handshake writes
- Keep the bus domain on until the end of the probe, and power it down
  with pm_runtime_put_sync() on failure, while the notifier is still
  registered
- Put the regmap back in cache-only mode on probe failure and on remove

 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 67 +++++++++++++++++++++++---
 1 file changed, 61 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index e967ae7eda309..15bb3737865fa 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -42,6 +42,7 @@ struct imx8mp_blk_ctrl {
 	struct regmap *regmap;
 	struct imx8mp_blk_ctrl_domain *domains;
 	struct genpd_onecell_data onecell_data;
+	notifier_fn_t power_notifier_fn;
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 };
@@ -608,6 +609,30 @@ static int imx8mp_blk_ctrl_gpc_notifier(struct notifier_block *nb,
 
 static struct lock_class_key blk_ctrl_genpd_lock_class;
 
+/*
+ * The blk-ctrl registers are only accessible while the bus power domain is
+ * on. Keep the regmap in cache-only mode while the bus domain is off, so
+ * that stray accesses fail with -EBUSY instead of hanging the SoC.
+ */
+static int imx8mp_blk_ctrl_bus_notifier(struct notifier_block *nb,
+					unsigned long action, void *data)
+{
+	struct imx8mp_blk_ctrl *bc = container_of(nb, struct imx8mp_blk_ctrl,
+						 power_nb);
+	int ret;
+
+	/* The bus is on for both, even if GENPD_NOTIFY_ON was missed */
+	if (action == GENPD_NOTIFY_ON || action == GENPD_NOTIFY_PRE_OFF)
+		regcache_cache_only(bc->regmap, false);
+
+	ret = bc->power_notifier_fn(nb, action, data);
+
+	if (action == GENPD_NOTIFY_PRE_OFF && ret != NOTIFY_BAD)
+		regcache_cache_only(bc->regmap, true);
+
+	return ret;
+}
+
 static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 {
 	const struct imx8mp_blk_ctrl_data *bc_data;
@@ -641,6 +666,9 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(bc->regmap),
 				     "failed to init regmap\n");
 
+	/* The bus domain state is unknown here, assume it is off */
+	regcache_cache_only(bc->regmap, true);
+
 	bc->domains = devm_kzalloc_objs(dev, struct imx8mp_blk_ctrl_domain,
 					num_domains);
 	if (!bc->domains)
@@ -670,6 +698,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 	bc->power_off = bc_data->power_off;
 	bc->power_on = bc_data->power_on;
+	bc->power_notifier_fn = bc_data->power_notifier_fn;
 
 	for (i = 0; i < num_domains; i++) {
 		const struct imx8mp_blk_ctrl_domain_data *data = &bc_data->domains[i];
@@ -768,17 +797,34 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		bc->onecell_data.domains[i] = &domain->genpd;
 	}
 
-	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
+	/*
+	 * Register the bus notifier before the domains become reachable by
+	 * consumers, so that the regmap cache-only state always tracks the
+	 * bus domain state when a blk-ctrl domain is powered on.
+	 */
+	bc->power_nb.notifier_call = imx8mp_blk_ctrl_bus_notifier;
+	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
 	if (ret) {
-		dev_err_probe(dev, ret, "failed to add power domain provider\n");
+		dev_err_probe(dev, ret, "failed to add power notifier\n");
 		goto cleanup_pds;
 	}
 
-	bc->power_nb.notifier_call = bc_data->power_notifier_fn;
-	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
+	/*
+	 * The bus domain may already be on, in which case no GENPD_NOTIFY_ON
+	 * is delivered. Keep it on for the rest of the probe and bring the
+	 * regmap out of cache-only mode in that case.
+	 */
+	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to power up bus domain\n");
+		goto cleanup_bus_notifier;
+	}
+	regcache_cache_only(bc->regmap, false);
+
+	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
-		dev_err_probe(dev, ret, "failed to add power notifier\n");
-		goto cleanup_provider;
+		dev_err_probe(dev, ret, "failed to add power domain provider\n");
+		goto cleanup_bus_pm;
 	}
 
 	if (bc_data->probe) {
@@ -789,10 +835,18 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, bc);
 
+	pm_runtime_put(bc->bus_power_dev);
+
 	return 0;
 
 cleanup_provider:
 	of_genpd_del_provider(dev->of_node);
+cleanup_bus_pm:
+	/* Sync, to power down the bus domain before its notifier is removed */
+	pm_runtime_put_sync(bc->bus_power_dev);
+cleanup_bus_notifier:
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	regcache_cache_only(bc->regmap, true);
 cleanup_pds:
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
@@ -824,6 +878,7 @@ static void imx8mp_blk_ctrl_remove(struct platform_device *pdev)
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	regcache_cache_only(bc->regmap, true);
 
 	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
-- 
2.53.0

