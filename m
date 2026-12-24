Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141824;
	b=4BeC7MJXagjXBkqS9Mt13jeFdMre/idrDJLlY81T2mD24aLRaPNkOEzbdeWtxMmeRSVA
	 NfTx0Z7ZFhhsiyYAat7MVFuqG7TwjymAp4/PWAg5P2nu8R6ZXNXKeqF22tpL17QMT/jpE
	 e6Oe9iLGrDZaobf9pVTDctZDeqlT3k5kDVPNdoC990lbBI5K11lB90Zsypxk/FvYESofo
	 9M3dMdq6UFUbKTJDoBDYTNNNfmx7C/NYoEwg8FeWWM6o5+tCmEy0O82met2Nmh3m04Nd7
	 a3m+RNL48ecJ+L4of62QIMIy6Klu+VMPRlCi2mAQ36iiiXE+Fs5q5AdUbYLrRk3+jaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141824;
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
	bh=ZZak4H5HOh+X5q3H5CQl9HQUbFSx+SyulQw2/490FdU=;
	b=gG8dC5EpDSck8scXwfzzBurMLusXGzU+I4H3n+EX9Nq5h7OYTeuiBh3q6TmyUPbugC93
	 eJK6mSTuBxvmCAxTVYTSzgdEqBijwXi3PzRM44m54xoAJODYzayP2cI3/3BFalAjEQiBI
	 8Lv4PueeWG4cjPRS2X/kIpLkwYbQjspf+LBQFMGJ7gNMti+dDKRd9R39aYaa7gphxr+jq
	 paX96xl4O6ggyICIFW8Tgj/7fa5WdSmBp2s3LUU8Qmn/Cedmrnrl7rKnyI+ak3uEwu9kC
	 +Q++KXyI9jL1x/Mz6ocKqCmXpoz2h2OO15/B7xAquSjytl+Ybne5wPKKljWpmHv3DyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=B+1Sqc84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.5
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013005.outbound.protection.outlook.com [40.107.162.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD7D606A338;
	Thu, 24 Dec 2026 19:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD7D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=B+1Sqc84
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RoXQ6kP7M+IQdkbk51gi3RRZX7UfJnLJZSMA7Hajdy+S2vYKbAzl37UhwUoepe/MGWLeBbhQtcRtfoZnq/8eg/y4sqJgAqVFC0ULnF3j+/fObovCHhLlwCEI+/YChKvzYfZlAfQz5mDVK4R/wXEaGjp4hEO3hY5JC8lzDHX7SCXRGPfANnEJL5RA3iYSzyB10jsbPFYsNxSbdZkz/hyhBiO5mVWWT7FSzzge4fvS8vEQSJyPWMET2H5DceMxJBURU/zsrpDmLPvEIDgP0cYPBz6G5rB2djijwtHVjcrtDBJWK9E+tEppvhoJKgpnxGsZwII9NzEdXhLYs3yCeXs/1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZZak4H5HOh+X5q3H5CQl9HQUbFSx+SyulQw2/490FdU=;
 b=uxdnQb1wP+d9efep1M0XmY8Ka5FyaUkPTleSDKp39hJ/PdvfQibnHXv41D12tR7FK6X1feA3pF6rk5BqmPR4f+qJFrkudlO/EO2fpuh3rT60ff7aQKAQ+aG1fCyzcKEdSMgKUoXG8iMqp/YI1EnrtAwgpn28j6hea2Ih+bB5KeYHhg4127s+6pDbPVJNakVNtVC3pNPEHP96QZE4Qn9fNRnTBRxE7/9oXa5hLecMaX0IOoK2Ge9+KUK/uSvIvMCvF+S/7LMTMG89J/0QsYjGLj7MDhUmLZQLrXcJbpaiAQdhaAmYexsIME2p67ANKtb80kUwnw+D4USIzHRim7TUFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZZak4H5HOh+X5q3H5CQl9HQUbFSx+SyulQw2/490FdU=;
 b=B+1Sqc84cea5Xab26Oy+nnTGkvYWeoKb3NyaoG9F6Fhk8/IPCpeBFcR4vcdHlEf+JagAJSmwVC2mrWqtA34nL/rc9ZBntC5TRizoze1Wvb4BuzvkfqGvJNNcvOI+P2bwefGO/Z94lcQkcHflNYc+9ItdeaqAnK0rROytRcx/YLGqlsrigaRynuxwxLfO2Mz3S1etdvugdSry9uNRdhQxzs1oZkvHa4/KEwyi2A6n2OA4J2uk0+EmJST2mZXT41L41g4M/FsYMiGlg75+WvuJSbs4tmTyYxF2Cqrj5oNXZ24qGW6Yhnb3RAs7dyM5VrFsQOtbrBi+GbYbjVQjbyrAOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PAWPR04MB11708.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 19:50:20 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:50:20 +0000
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
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v3 1/3] pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off
Date: Thu, 24 Dec 2026 21:50:06 +0200
Message-ID: <20261224195008.2517673-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
References: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0055.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::14) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PAWPR04MB11708:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28edaf5a-d0be-4d5f-b837-6de0a908b9f3
request-id: feeb38ad-7bee-41be-50a1-08df61f7240b
X-MS-Office365-Filtering-Correlation-Id: feeb38ad-7bee-41be-50a1-08df61f7240b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|261223233116899003|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pow8fNTMSYCAiEExzfS1A6yTLcd0huKa9LVWtbUOJkTdBEYC6rdBFdjeHfriSyXQGNbGVTiznw29fqhcWcnIF8Gh/9KPYFhuFq8gFRRqBMLwuf3yUU8QKGmHLWJMtKnIx5ukS35XcXXEijCIcjDOkh+kmaylfRr3V7KMDlZmpek92YQXvpmre583jCirnRAYN7hZz+erVRO6IPrqgMon7z4IadRRqXHn5cZYvn0cNW4y4wkTGbUsVLLRJwT2p5dGlwEM367mMj/yF95fIZfR5Yr5joVnLh8/i/Ouf8eM146boigfntGeNIeenmdUzDoYwMm4Mb/6JRuLenlWPoSdbVpf/xB0BPVgRF9vuTclSkmmsO/0+ni25l4AzMaxssQ9R39LxIlq90R/V/qjTPbd14m9tI7dU0/CYGB5pjkKXGjNrTHWQ3wA++vLxez80+8Mi9AwEYdbJ+jG3Vs8eKBYJXhSfxIIo4F7zdOzCM0bQKF7HQhhntn9K4KrMSYHHfSlCnWOgOUKZKEBoIgid0ejf8/BSj2ux54ynPLJd0xMh7BbGG67dSyU6n5rYBuLPPXuCRkqvvFTkVWwnFVYG50W8g5hmaFR8TkmlbhG5+QKV16KWA32PwK5GYxRMkUuNb6x
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?423yxwWlL2qBTdedogWHx4zSdSBZXdRPJ+DkCKOFhzl7RuAOjMRw1xJNqFPC?=
 =?us-ascii?Q?Ax64Ni5Z0rFPm7aJxZR8f/3WK7Pjbi8TnVf9TBzRphh6IIBpA0OdErYr4XCJ?=
 =?us-ascii?Q?PtEsWFtln/I30N2L79RS7LqVP0ewjWdtafvK4B9VrSOKG8Lu5zl7ZCkW68D/?=
 =?us-ascii?Q?GKw9FITFzY2Q27hwq9XFqANL5W9XVHSfHw8MhzacowZZGKMSAHJloiPxxTFg?=
 =?us-ascii?Q?tHLIMmivUo3QTkJXPhYPanImqgbAXz8/PAL0gMWZwQkg6D0gsviw8+p5+gVX?=
 =?us-ascii?Q?rcjuwfQBrtPsp3vAmCLqhgkEBf1Da3rXKHK8AtwuC+KOhqQ5pTG5HGN+ufTo?=
 =?us-ascii?Q?0daob13fm9l5tQ6PO2VZFD2EkbPgQTs+WAwvQVfkkGbE32rCWfo0ukxdLZSw?=
 =?us-ascii?Q?xqq+nOLz1y5xFM6Jeb6pxxJ6kpG6En1nW5IRHZ00ThnaMSJjQ6Qw03fHwQEr?=
 =?us-ascii?Q?OhcbphoSMsTvkElMKlD6Uq6klvw+aqcLGM+xKXLekH9FreT1OgsAAm3hyb3X?=
 =?us-ascii?Q?M/GNrLaQQyR2bHCfMfCVEPsvlM931cNiC6N+luHCv7MPV90p98LZUuPNaxNk?=
 =?us-ascii?Q?adGFLzmvwod5t2iEYb7RJNO9GWdH86RHUdKWVR43m+qVLixLo5dKfR3VVWVM?=
 =?us-ascii?Q?Z0UAdPjpVVY7+hjsdFyOBsXJ3iaAEQX1/LWJRKTvbybkKo0AQYgCOSaXGC89?=
 =?us-ascii?Q?s8Hky8ET605m59nB+whAprKT+3vnSaLrczGVgBU0LtALUOxMuugLb6/AsKxj?=
 =?us-ascii?Q?2nWXH5+DcSb3FwTF1h32/4A35F11vXOmqv1ZhurB0ltA+nYCA4RQIX18AHwZ?=
 =?us-ascii?Q?2ObV78A8vjN2x03NpsSN9DfrIS5sQfP+TFWuK4rujsVzJP0LocMqPVEo1LNs?=
 =?us-ascii?Q?gLOuqlsQg9LRQiI+/sHnVXGEcEwxAL9/o+idx4ANvoP5zQDG4qV2QWCuV6Y4?=
 =?us-ascii?Q?/874vrMFfp9q2yj7Q19h6X6OuxYl7IV5C8vkbj/JH03DwKL+cmt0OMOCZ++J?=
 =?us-ascii?Q?2fRudXE03PmXO4WRtNEecDby9mWIGzz5PpjvTsG6vR8HiJb4GFtQogj5HkOz?=
 =?us-ascii?Q?ZERiwKu7TFQTIpDq9npUm91l1291W8gtqG5Vy+nzGKdRQ9eBkXbUjgLw9nlF?=
 =?us-ascii?Q?7Tg32ZWrNC2fFnE2zVsDdgBanlqvoPkZ8Bc4WbBuL39xSJnuvRAqfBgA64ao?=
 =?us-ascii?Q?Hucpz1EPg0RU3gjh/clFjZzMZ4h/8Gdcbqk6u4DW49xVxLn1qo2ibXIXY1df?=
 =?us-ascii?Q?jE5EhVbs12HIx6Ldarisn90NUj1C8RmSU+JvGD4Mk7qRKKW+UCA86ydesAjB?=
 =?us-ascii?Q?WKcUeu1bv5Xq/HDk7N0vBP794i6USsHh9lXv/Uaq+OlTo1rlP+Hvshu/zOHx?=
 =?us-ascii?Q?jKmGU2LLT8MNR0DD+pUtmj1A07BrCfD4Wzy6pLx/1Kr4ANGCgkGCCq9pT2Gv?=
 =?us-ascii?Q?b7C4wHjJfS2ucJ1Kj0i9qnH915FhXmI1Gd03p7Qhj3vST+SyBLiPrMDNb7v7?=
 =?us-ascii?Q?FUJcjSseLsscF+Sn9rLm3cQwzdeYXQiMuxS5j2gNKfoknrYxz5oiYGrE3f42?=
 =?us-ascii?Q?CdPpl4DIy5kZDKR1GMO6mZnUGK/RmIsIR5OzoP8eIYoDKOdlPXmOqSEYIFOk?=
 =?us-ascii?Q?O4TxPFjiqM3+awOlgGzJsrVMB7TagGfbhF7Z2clneYC+F/vA6R0pvY/8VxDj?=
 =?us-ascii?Q?aqttupezN/9IOzJTobgQqWIBhld1pWVxlpyBTr1gbRc08gCneyvgWn1rb82V?=
 =?us-ascii?Q?wIxwtYPs8Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: feeb38ad-7bee-41be-50a1-08df61f7240b
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:50:20.0875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EUoQ43DDYKM+gv5nYg1mFO/NLplSVCEFzyj28vOfm+nH4ErnrKKQ6PL8swBZSrCYgOif5kL+3mfHhw88agc2jQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB11708

From: Daniel Baluta <daniel.baluta@nxp.com>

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

The notifier is registered before the power domain provider is added, so
a consumer never powers on a domain while the notifier is missing.

On remove, suspend the bus domain while its notifier is still
registered. A pending asynchronous put would otherwise be cancelled when
the domain is detached, and the bus powered off without the ADB400
handshake. Then put the regmap in cache-only mode for good, even if
another consumer powers on the bus domain at the same time. Do the same
on a probe failure.

Fixes: 556f5cf9568a ("soc: imx: add i.MX8MP HSIO blk-ctrl")
Cc: stable@vger.kernel.org
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
Signed-off-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 100 +++++++++++++++++++++----
 1 file changed, 87 insertions(+), 13 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index e967ae7eda309..a4b655364dfaa 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -42,6 +42,9 @@ struct imx8mp_blk_ctrl {
 	struct regmap *regmap;
 	struct imx8mp_blk_ctrl_domain *domains;
 	struct genpd_onecell_data onecell_data;
+	notifier_fn_t power_notifier_fn;
+	bool missed_on;	/* bus powered on before the regmap existed */
+	bool removing;	/* the bus notifier is going away */
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 };
@@ -608,11 +611,53 @@ static int imx8mp_blk_ctrl_gpc_notifier(struct notifier_block *nb,
 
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
+static void imx8mp_blk_ctrl_remove_bus_notifier(struct imx8mp_blk_ctrl *bc)
+{
+	/* A concurrent GENPD_NOTIFY_ON must not leave cache-only mode for good */
+	WRITE_ONCE(bc->removing, true);
+	if (bc->regmap)
+		regcache_cache_only(bc->regmap, true);
+
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+}
+
 static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 {
 	const struct imx8mp_blk_ctrl_data *bc_data;
 	struct device *dev = &pdev->dev;
 	struct imx8mp_blk_ctrl *bc;
+	struct regmap *regmap;
 	void __iomem *base;
 	int num_domains, i, ret;
 
@@ -635,12 +680,6 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	regmap_config.max_register = bc_data->max_reg;
-	bc->regmap = devm_regmap_init_mmio(dev, base, &regmap_config);
-	if (IS_ERR(bc->regmap))
-		return dev_err_probe(dev, PTR_ERR(bc->regmap),
-				     "failed to init regmap\n");
-
 	bc->domains = devm_kzalloc_objs(dev, struct imx8mp_blk_ctrl_domain,
 					num_domains);
 	if (!bc->domains)
@@ -670,6 +709,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 	bc->power_off = bc_data->power_off;
 	bc->power_on = bc_data->power_on;
+	bc->power_notifier_fn = bc_data->power_notifier_fn;
 
 	for (i = 0; i < num_domains; i++) {
 		const struct imx8mp_blk_ctrl_domain_data *data = &bc_data->domains[i];
@@ -768,17 +808,42 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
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
+	/* Keep the bus domain on for the rest of the probe */
+	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to power up bus domain\n");
+		goto cleanup_bus_notifier;
+	}
+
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
+	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
-		dev_err_probe(dev, ret, "failed to add power notifier\n");
-		goto cleanup_provider;
+		dev_err_probe(dev, ret, "failed to add power domain provider\n");
+		goto cleanup_bus_pm;
 	}
 
 	if (bc_data->probe) {
@@ -789,10 +854,17 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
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
+	imx8mp_blk_ctrl_remove_bus_notifier(bc);
 cleanup_pds:
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
@@ -823,7 +895,9 @@ static void imx8mp_blk_ctrl_remove(struct platform_device *pdev)
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
-	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	/* Power down with the notifier in place, a put may still be pending */
+	pm_runtime_suspend(bc->bus_power_dev);
+	imx8mp_blk_ctrl_remove_bus_notifier(bc);
 
 	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
-- 
2.53.0

