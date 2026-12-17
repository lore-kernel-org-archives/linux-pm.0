Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517736;
	b=X2XoMyLHL2bEAJgWDIEmLP1Vyo8CnhfhdMwRenHkGkjv8kfJJKguiiyJYNEQuSJftAWi
	 vmZbsBIE9r/5gDP2TdcpC8+0T0NZbq2MleqK8LbjamPjXL+sbKyMRODn5gAgqR2FUuETv
	 0KDgV6L2J/rKJgSnMTasX+Br0yqNyNbsJFiX0RB51LoKb0ofNVyxECYEU7kZfo7hOEybc
	 tfucafTS+LBk2Po5lxYJfiJ+jmTSUpptBOAAKPXmWlfTgJXvEWScLvjGyZHvnXe4KfMnq
	 r4D5kodbqHxlUItyu9knZuF9y2nBQUAV1XE1ZFR6DZhHJlgnRxYn6XI0KxxJP97+4iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517736;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=O3hru8rS+7v6doKauj6DQk7QnpDF33YnFuvUIlUZ8IY=;
	b=VeY52xKLeTKL3ZSneiaowlsU4yODGzBYcJvJy+dYAcSnPyivljSTvYMLykhXQTF5MROO
	 WwuGDyPNj4dM96nok1kOrZL0CMN+zX9vGK/Nsd1tVvIdkbXqTagmgRPHrVKgxZRzgiiky
	 KaeoIDIvjqAqjieV/5Efo33kLDXvjY9qcwwmC9znVdNoFP86NNOACOLSAS5SB5qbvHBKV
	 ZAScGhyCQhD3UFBgMWgjx75cJm4I9QUQuW2NjcrbcDUSnRIT13Fx5yQMNcA99Do2J+yXN
	 G5q3iWBJlgeui/JfTa0z4Hh3c52AuevdE2pYsWT1Z/HyU8RzsxrybhO/+rRayvFlL1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JJSlrYsY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013026.outbound.protection.outlook.com [52.101.83.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A5F606A323;
	Thu, 17 Dec 2026 14:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A5F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JJSlrYsY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBcXDT8cw+JXTBRNpbcFNemjAt6h2Vw2ycNOFlKl+gomeBIyXSYWJRh7KqkRMLgP2iyxIrLMZibhfvIqHGhNgA7HKQ0eRNDwFJjDDT9wmBXVMySOI8PQDxPpiEG78luUcUzIPdzsL5KFgWpYfkkom/HTsLayzaJSO76tEcJpEe4KKrwCIN3CaKa/C+QcdZF9QDz1x01A3uFgF+UwqbBj7ZHc8BYYCKSEgM3ooeDOiqYqX06cuGgAD5aFdrVl6RC2bFUq2XdNK+2zkMFIEOxceDqtsx6GpnzTloWFMtTgpD4c7gtBHbuoMeQ2ScuFrxNISgRv6a/e4SAWSjTP7jxHAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3hru8rS+7v6doKauj6DQk7QnpDF33YnFuvUIlUZ8IY=;
 b=niDOllpaqXtt/QkPDYX009PdUMV2bTKhjGZs4U9fgCR2eSo3RorjSt/dA8EITMwyQkgBZ2iaAltr8uBQzB8VG8IHfYL8AvIDjm75Jh56z3u1N864RKVDzGFDmngA/ikYFjJ0KcmZxHsynzVtP2eGe6I5le/GbaBbUfUGzrmUMq0qmwwClzTExWIimXnyFCB4Wy5I5uy9gAiQJ6z4DLhF06+EsABLkjjjqg3KqLsppdDDImkgEoNpbM2dgYhKKWzmS/ZtIKaRlBNeFcP3HazPTTGAlEoSwHFV+ZHXjMWRaC7wy93mO6hqrAFROyAc7u1H7UeBQNOS8oKJLTE9d0C+wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3hru8rS+7v6doKauj6DQk7QnpDF33YnFuvUIlUZ8IY=;
 b=JJSlrYsYth7jryLTMez3Fm4DDuePSA7euK1KbTPvmyR0upLj1DNCF23bW28HxC5FaraE20FkWMFFlzAdlhV7BxmUiyJdFh/TDZ+5pnVUAyT/O9pKymivlpaA5p1JjPbla8Rly4ePyLR8JKV2S0xXRwZ5APb0aQiws0WiIPnxA4TzPeC613mraCDpzvubByfxPxVq+EHYNDnVMywcWpfbm4dgd3q8Sy7EAgZ0YXdwK4LZD/2ENNLkKhmvCpREG254h09gPB/xzHD5Qdu9zNGsno/eW+F/bnli8Ax7cXqyq6H1+2RYeaJnHKyYgylRxUggPRmiR8vQ5NlOST+LFj1kAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB7640.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 14:28:51 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:28:50 +0000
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
	LnxRevLi@nxp.com,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off
Date: Thu, 17 Dec 2026 16:28:39 +0200
Message-ID: <20261217142839.2591554-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM5PR03CA0002.eurprd03.prod.outlook.com
 (2603:10a6:206:15::38) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB7640:EE_
X-MS-PublicTrafficType: Email
client-request-id: 48d0d549-1ad6-4f11-ad21-8705b56d76e4
request-id: eebad43f-86d7-490c-2c46-08df5c4a117c
X-MS-Office365-Filtering-Correlation-Id: eebad43f-86d7-490c-2c46-08df5c4a117c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|5023799004|56012099006|11063799006|261009223027099003|3023799007|18002099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	i/vK2LKMRpyDDdzozl0xpaNtxbBKbvX2W+94w6MotQqywI4Zk1HF38c2emL5sKvBgf8HeJocVVh3VkMy5UXtUR9y1PBBMvVUVBUtpSbRYE3eCB1BePYrTvZnCOaFSrh5GKL0l2TYPPYCQwOFylR0pWobYk6ZIziUskWgSLh71IxYEL1tIF9sI6au7ap6Ydxmh3uvgXYDyuKlFV8eCJyAUMQSjUOqr0Vyd2grKaqon1qZTW6Z+YtNu/w8Qsmb+uEQyds6qMKUdUI/bZcNghLuC5w1ESUQgoCdqpW9XzY7tUTbRWRxq1IDFHAnp9vIqlOAzPKu6uPkGFfIlYk8VhLa+xGxxMARbLDYfC/QIciSjdMsjP079Gqec/x3UQ4fjCmUlKb1Rx493aCig+QZUiePl+/5Xct9vSWIVD9ystWYg5VvH4CmJ30WzWQ9HmaKNxaCZmpNPRLCXqPaRPrGRsSrV9kYzqaWhOmSc7sgooB/M8XmDVxE7vOCvMEbnewJ9Hn7kGhe45tfyVC1fJPCZmUO6M3gaY/CGZybzFKf1wav0G36nlZRYJmH4vYozOd0BFt38KGMvz74pfzvD7OfZQYZvblShimBgKM8TiX9/upep9DV8IY30y8qwDDebjRYb8jW
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(5023799004)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3v+O1YCmdlT0st2B0FU59jTqmk89es9cD28tfeLyhzeUEOzASP8E2+Z7IbFK?=
 =?us-ascii?Q?mOpifdJLDRIQnBUVlqJ1uZhEOOh8YLQNQ+Vx6laSUXpeTyY/59leuP0qtsE8?=
 =?us-ascii?Q?GFvx5NB9n2hdNxyUwM1Q9FOI8Th9CDDgPEfmRNh/4FMzHHO11TImEHFwC+9I?=
 =?us-ascii?Q?jNC3r0OTs2+C2B/MYODh8vOousLPX0C8EN3PF3HI9wliQ0b0M0gfCzedBkYm?=
 =?us-ascii?Q?ETfoTNdXhndGL6Uve50q2gok0PWuERAiBKkqLVyPeplBAJT8fYo7YRsrKnz5?=
 =?us-ascii?Q?kc1DteaxbecuAHyZqyOobXddkkkZ72atIq3kxR1IIW4L+T+CWlHdb/22UQwR?=
 =?us-ascii?Q?uGxTdbuDl0Nd1b7iuLMbMDXpwA0IRS9t5pl+hLBvfzIfNgSPc3Tk4zWvHhfE?=
 =?us-ascii?Q?6yr7HTlYv4VbNck6pt9OtOWDBogFieNe/qhZQY7XU9zS6w04r75n0MN3zp7p?=
 =?us-ascii?Q?hIF2/WMTUB5TH+yCCqXOW2mW6ng6vkI8TqkYi2O1WapSTCj9e82wKVe6Feck?=
 =?us-ascii?Q?qy5ge4iBg7gOXtl831iI+s/CEVkBgKI6Y82pHzk5qJIcvQ7vEVNUBPlzla6U?=
 =?us-ascii?Q?NC4CgGTrmS8YH5qQSVYwA50nm0oMQlwWagJg1I+wIPnQ4UHHRk53VlTrUpO3?=
 =?us-ascii?Q?ieO/17+rtw2xQPXSuKXIsRJocEZLCJRGkJW1jtJDAhusYWTXkrYM20vGSJ55?=
 =?us-ascii?Q?XmKe9ALLaGzWa+HauMox5oYkYIYOdjSInhcYoZBN1XU0zR64LfOju2OU+7Qc?=
 =?us-ascii?Q?e2b5HDDOV4SLxasttI+2vK5uODcUF9kd7ILc9jDH41UIbNzne9St8XBlFpMc?=
 =?us-ascii?Q?SuObod9PJDh+pmrFgimxvJeuz1AxJESuyyNPLD4KKmwjEIVCV4B25KCVOFUv?=
 =?us-ascii?Q?uIs/OW0aeyX8PSFAS1I86ISalzfhU5U22gWnbgvW0hPfuqa+raVnV403WEsf?=
 =?us-ascii?Q?SNYe86PQCEdyZ2ZWzWMQj4AmQ2r1mMeKjdYC2kYgDGiTqjgroRg9qsXgORj5?=
 =?us-ascii?Q?HZUVNO8EVQcx7v+e0lJvU8LMJTn9m4Y62oofjOYnsTtrtb0E/TrAA2YuhCD6?=
 =?us-ascii?Q?ZJakknkSM3k7MRyMgwhgDvNDRQ5Nl39zkfMCNChTgoVpJdfryU+IcfU9F6zx?=
 =?us-ascii?Q?LbRiR2I/hcAjy0rvyScxxWEhbD1GLt+YOxSSmizov3Su9gwhT+UQ7YK5eM6F?=
 =?us-ascii?Q?o/H9HwTmrYPmSOOFkbKsRTp2N6JjWMMQHsbIAqV2TO3TRSuUbZxVkc3OSrBF?=
 =?us-ascii?Q?JvIV/JksAy7Lan/ley36o1ScwzWjRNapgM9r2ntjlGM+T4O96mZ3OBaQiDUt?=
 =?us-ascii?Q?shqn/EvylfpgeWgrqlfBVUfoZjuR7SKoYxqiZ0ngxiCAvBdAahHSwnKVA6I7?=
 =?us-ascii?Q?nokLxIdnfcpvukHGn8qu+bOVE09duhQPxgZGeIHG+7EtXNPc6/3nEK6V4IIH?=
 =?us-ascii?Q?RLSj+7f2kLKiKTFwQK2ZVH3Kqp/uuZPRQ+ASMXKFc+CjZPKmI4ETt/7qig5S?=
 =?us-ascii?Q?PjG5357RjyA6KfF3GrE/JPftOinArUyWiwpwmy25G0f8uZ1gqNmsNtjRRq5c?=
 =?us-ascii?Q?VwRwA8GLfzu8oIdSUGZvzQ+gTo7CVTilN6UUuIgI5pLuatRbWY3SjVzYcJ+r?=
 =?us-ascii?Q?XlkLulqyaMOneexpKTADnbGfpoh6mdutwZCpIOp34kCBv1blBIYEGIOLB+zs?=
 =?us-ascii?Q?FfgwXVd+4Vb29h7O+YgvQQctHAkrv/IEXzjY1QT9pga2ws82eUjXCemd24nA?=
 =?us-ascii?Q?PhI0HcesRA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eebad43f-86d7-490c-2c46-08df5c4a117c
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:28:50.2140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QWyYtW4VeN21N1h1+KX5lfd+vHrggZ+HaMlM3SHDygKr2XTwQhVEDllEVqnjaplsoZ4TNXCF0Usbe21T+Z6t/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7640

From: Daniel Baluta <daniel.baluta@nxp.com>

The blk-ctrl registers are only accessible while the bus power domain is
on. Accessing them while the domain is off can hang the SoC.

Put the regmap in cache-only mode while the bus domain is off, so that
stray accesses fail with -EBUSY instead. Leave cache-only mode on
GENPD_NOTIFY_ON before the per-SoC notifier runs, and enter it again on
GENPD_NOTIFY_PRE_OFF once the notifier is done with the registers.

Register the bus notifier and sync the initial cache-only state before
the power domain provider is added. Otherwise a consumer could power
on a blk-ctrl domain before the regmap leaves cache-only mode, and the
read-modify-write accesses in the power_on callbacks would be dropped
without any error.

Fixes: 556f5cf9568a ("soc: imx: add i.MX8MP HSIO blk-ctrl")
Cc: stable@vger.kernel.org
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
Signed-off-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 60 +++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index 212d491c75e4f..331406c7b41d1 100644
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
@@ -608,6 +609,29 @@ static int imx8mp_blk_ctrl_gpc_notifier(struct notifier_block *nb,
 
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
+	if (action == GENPD_NOTIFY_ON)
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
@@ -641,6 +665,9 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(bc->regmap),
 				     "failed to init regmap\n");
 
+	/* The bus domain state is unknown here, assume it is off */
+	regcache_cache_only(bc->regmap, true);
+
 	bc->domains = devm_kzalloc_objs(dev, struct imx8mp_blk_ctrl_domain,
 					num_domains);
 	if (!bc->domains)
@@ -659,6 +686,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 	bc->power_off = bc_data->power_off;
 	bc->power_on = bc_data->power_on;
+	bc->power_notifier_fn = bc_data->power_notifier_fn;
 
 	for (i = 0; i < num_domains; i++) {
 		const struct imx8mp_blk_ctrl_domain_data *data = &bc_data->domains[i];
@@ -747,17 +775,35 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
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
+	 * is delivered. Resume it once to bring the regmap out of cache-only
+	 * mode in that case.
+	 */
+	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to power up bus domain\n");
+		goto cleanup_bus_notifier;
+	}
+	regcache_cache_only(bc->regmap, false);
+	pm_runtime_put(bc->bus_power_dev);
+
+	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
-		dev_err_probe(dev, ret, "failed to add power notifier\n");
-		goto cleanup_provider;
+		dev_err_probe(dev, ret, "failed to add power domain provider\n");
+		goto cleanup_bus_notifier;
 	}
 
 	if (bc_data->probe) {
@@ -772,6 +818,8 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 cleanup_provider:
 	of_genpd_del_provider(dev->of_node);
+cleanup_bus_notifier:
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 cleanup_pds:
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
-- 
2.53.0

