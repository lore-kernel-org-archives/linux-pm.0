Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141827;
	b=pdSlLabCnAagJcwiII4apcmpXxB2gaTmXPSTAPlWYK6ypjLc2ZzhJIoEHG7wWlRY9cER
	 FojgDARreclfsWo5ooT7q7Cfe1RfsLN4odLLI6UcLYpEjL+KbRyMOqB96IvIWvIJEPg0U
	 pVebDwfE781ABW4xzWq5A2RtGHBmHpEncLxOPZM7cIOyTn758tIIR1/LNAL9knuhyaaKV
	 GnJDLKi+eAajER3ELuevjUNOWlv4ZffWay7NKS/xuUKgmBpsTW9APbtCkQ/Uv71k3oq7E
	 9niuQKbqtz5zQXn/ixjBG0b+WfqJgzydypCwFhobm3McRnwhdAxDfAUhUUNWyHed5KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141827;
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
	bh=b+j+ltl/pl29domAN5bsaqtTnQ9C1AnhQq+E+mEW4fA=;
	b=3lNbFb5ZODQjM901DAxWzotlekJ6e08Pr/vZypCGTdX8C2mKpQRbjAJALUEeAk9iwBlL
	 2ekrsDZb5PjEVrdaraNihjSyIw4Xy69LUmRFTYofoQ9w3IzmbpUZdVudO0xl4LQKGm2BB
	 6knvZdCWTTLpTSsbl0ujP24fQ7cOESKtjVa5vMSZRNqKggnTucPrCNuj0dyIWRQeNqXrG
	 wFlmNo0IlPResM3js5dxnf4kp5HkMXLB5+07slb5YVyDoy2p4RpRVBoCaiM7VKm0l9lUl
	 BJcTYyUttXLkvmdpv4TGKYF73dvVG8Vq2fqilJxkBQ5lt38mElyrNTIkCY5ltGjpUXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="UtpnrEC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010000.outbound.protection.outlook.com [52.101.69.0])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E6F606A321;
	Thu, 24 Dec 2026 19:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E6F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UtpnrEC/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vaz5XkYF8ghrUiGDb8Pd7zF1wf65mqw7t6bjgx0KcAQuh9kIsNcsbFf9iOvPjP3Ex9/z+J4j6Owtfs+Yh/lDue03hJwkETFI1Y06+vG6A1wQPw+jLA460Ps4rTlh0eBmwdO2xGPa2fakq/RoZ6qsb1PknYDMkfM/LJA1BLs318nxwbtVs/sjVVT5Jl/JpsXnjjpvgiqGz5o/PlMCQATFeCZCtnJ32R6+fnpjfBORnEVowwoDtrFBlDDe1WYrBMD3wosQrJx7ugkqm+NLc48JvreOFRfVhpYUxC++Zvixg2Ba2FYQc6hRZFAOoiV7Xr06zn8TvZbg3GV48uKJlgfHXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+j+ltl/pl29domAN5bsaqtTnQ9C1AnhQq+E+mEW4fA=;
 b=cNBBVUisuwsYUEWXxRm5c5hM1DCJ+0KSnKcfs05aQ7cCooALMRNDq9xzdR+dNPIqFFQUlOA013ZKPzVfjLmU+aqlCGGxPAHgCEA1dllVaZtazzcBzrx+pg4nCfmXelxPbrEsWpMPGJgJgSkPDbtJQ1abdHCg25EEVfMTCFT8h1FMF0L5ksgP/+raQKTJih0yJmegvL/t68/lw+RfoknsMX0fhlSu2gI0kTLT8C6LyYgZ//rbLkf2qvDq4sKyKrik2xmxClhNBXC5PD8oJCkdWKqGQkIGgzygVV96E9U74NNFuFop65yLfRxWWjtjjECfQoR2JIgdpIkvOpqSRruCTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b+j+ltl/pl29domAN5bsaqtTnQ9C1AnhQq+E+mEW4fA=;
 b=UtpnrEC/TTiG1bZib41ElqYhFhjIs2z/IIFLedvA4ausuJUkKWWEN3SR7oRUJff8wDQ+WE8bBCeEtL+126Dxir3mNU/WIq2QlI/qOlGnPo0/gOUrrce03NTIae75pv2B/Me/3m92tDBpfIZ8yYV6pkinR4flZwjAJ0i3YMTThFCc9l3RID4c2b8PhpwRYTdmSbhvZQ4X3hrpTvExqFs+ZJhgcXMLz7w4yvRxFW/KczImuWTE9G44lJ58UFpnvyMyNSp+ILnfl3aEOoeAhX5KjRz05mmmOgrklHsiGJkL0wKSLwu0S3TN9iTVL64gnu7Zz1XTD84Fy6zLgXUG7yJehQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AMDPR04MB200793.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 19:50:24 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:50:23 +0000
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
Subject: [PATCH v3 3/3] pmdomain: imx8mp-blk-ctrl: Don't read missing HDMI registers
Date: Thu, 24 Dec 2026 21:50:08 +0200
Message-ID: <20261224195008.2517673-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
References: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0117.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::7) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AMDPR04MB200793:EE_
X-MS-PublicTrafficType: Email
client-request-id: e0e9850b-daa3-4570-a10c-4583a1f9ae5b
request-id: f6c7ae8b-2e0e-41f9-2d2c-08df61f7264e
X-MS-Office365-Filtering-Correlation-Id: f6c7ae8b-2e0e-41f9-2d2c-08df61f7264e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|7416014|376014|1800799024|19092799006|56012099006|11063799006|6133799003|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cVgL6DCieGYUCAEFR5AgJLPB3Kksw/k0zPJo0o4GMvZsaazcyCbrfd9+1534gb9BVEJEs/zgwgh/3f8dn2Hg37JgKeB4gapGXv8XVcrQZxF3oW0v/jr3F1Js/6DpNh30Fnemjbqz5xfB0/7vgsKNLkZ6UCbftsIvG9vf2FFvwnd72xodLrompUYQb3xO+nQJdGXf3r1fk4gPgUa4zCsyb/WMsVc0GCfHpnnAIJufvJTKEywrpZwzPi0hA9Ynb5LuVRS4iJwCxaNSW2CFvX/Q9bWYEKhzWFEDC29+TQy3GiRBupHm6pDVys+MwPvB+c1OusJBRYAlykkcgFlejEg/veE4W9ETlWIBDYBX7hJgqsiZfKQK8USGyzSlYd8DBogEb24u9/0ccoWOgRdicC9E3iJcLxZk21/n1lxNOHc2LvhgRgUvq70vbiHc0VDmHnFjmaRYpnobMy2e4/ULnvYsn82EH2GMS35X1AWeTFY4J2RExxAxj6x7wMW+Q0DOyUeFXX5Uz6aWqewAniohyf94GNv5v8w1FqUCXwVow9bWtRVJrI4s5Gh1dnxYKQ3GTD6wGxBjoU58WBAvUPW3cwVEna0VmY7AO5JF66mDWHnRNFAodDpn9dA8XBQmrU1hzQyTGHJwioa51bf1WruEJkH/Q/FpXHqSoyXSNf+HqIN0XpQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(7416014)(376014)(1800799024)(19092799006)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HkafA06Ed0sISLg0bgARuK8vvnPqsSZrHpDBVvq1yhyTuDxta/8XypOuGTwe?=
 =?us-ascii?Q?rz3wgcdNflDDe1oylqwHjg9yBwj7vXaqdwVU4W66f47ud8nTEiOKZ9zW0kyg?=
 =?us-ascii?Q?QjKzX21A83u9gXwHZ1J33ogOKOydS+fC0G0o+oFGXtU7/ybwXifXI3M06FtY?=
 =?us-ascii?Q?o/ouy/vsBr7is/cTqpGGIqixl04HafD0VvRFEQev4c7GjBXdFmVQWjE663BZ?=
 =?us-ascii?Q?5OL2Jx4NzWZ+Re9V9XxBvDbjEbIYLDPYBE9y9U90bHyTl+dmQ/idcEXiG4tf?=
 =?us-ascii?Q?LlwvnX83kPgC5ICTTQUgncSoMBuS/SDcXh60ee6N1dLIL8RFqpJ9vZOLs99W?=
 =?us-ascii?Q?7daM+hTQX7kuRbkW7t1OFKts7rxPHpSjEU7++3UntNsYwP1SgpXkpCBDw4tg?=
 =?us-ascii?Q?5880sho6RtAlO2FZbMkW0dhhtwn+GaQl592q4DstOgmIrjjwW9NpeKgtK1sw?=
 =?us-ascii?Q?Si9mSS8q4o7DPIZZqBgar3+gGD0lC4/Jk55OHiSZCtQSvLFj4V+Z4xTj9fad?=
 =?us-ascii?Q?zpB2K0StY1cBoF/147JystBm3A4I5DU4C2WLa5Xka1HwJL5SBubuUUHV6plm?=
 =?us-ascii?Q?tJRaraskJRi5JFH0cQcASn1hV8MpRDxKR+ZmFTgYgqMZA9KM4JNrtxBQISnp?=
 =?us-ascii?Q?7/JofutDlHGQsRUNKye3OufZW+EovLmE+s2B7wD14sIO8bkfBG8CJWEYnKiv?=
 =?us-ascii?Q?1YLXyyIulrQgsIBbuQhT9KiSb0bbVk4oN3t6T8iKf9UDjbjobVLsddD0dDkW?=
 =?us-ascii?Q?zEfIWVTDDAyqosxSI4uRZAFbsvrWiJ7XtIgcjwIKhzFgXK6o1FcID3g42ssl?=
 =?us-ascii?Q?uOsAjpFvlas6MOor7Jgsp6csuPOY6Wl8BmCVlANEtJk5SiwQC3Y/ULi4XpqT?=
 =?us-ascii?Q?6w9qxFZAI+P1JDavPW1RTAQ0R3Vo4N+AEtXVnV9fjbvi0xm+iR9VBolc/rm4?=
 =?us-ascii?Q?8kJU7ZGt8Enz5W7bJEcqaWY6sQKm7Bq5vBCNtOOem8xgyp8PB4T50ufa9VCb?=
 =?us-ascii?Q?k18EvPyxOeGsgASPYbQnfTm5FSHmKdxR6rvj7cmXq3fXZTUTqYfff18jeZpx?=
 =?us-ascii?Q?dHjj46zz8uBYEcOzIqb+4q+txTgwSX+lTTJZvN1pJ0GtQYA+9FGuAe4eluA9?=
 =?us-ascii?Q?R48qEdBf8TkQFBT49Oh2vOIIOzC3QOBaQ/SItxI+vMh6TGWC2EPBilzp7gOO?=
 =?us-ascii?Q?BBq43lGBxZqf/YdS2O1THtqghffSu1xi+3GEdMJP+R5T9/IOCu0o8EmqhZ5g?=
 =?us-ascii?Q?qjqV7uKqtWBM1aVA0NqBZ4iq2SA/QjgSQ7ORuQTujXRujLmfiPUn9M9yPjhG?=
 =?us-ascii?Q?h6PmtBFCYWHSvSRFR5OHBj1hBGnXTAUAWcmB3kCywr7eybNZz3kJ76lwDnBx?=
 =?us-ascii?Q?MvUEshemUf5t7m29P2jLBabLxqte0jxwS9YIP8RsX5vgx11NFX1EtWK9b1kH?=
 =?us-ascii?Q?QsQSJ+dWnqESsb8+v7kbwpkSmyE/TxfBpP/FbH4ymRPT/1N3arpQ5hFg5YEY?=
 =?us-ascii?Q?sszt0JSCDmV90MPJya1df3QcYKjVtSCCT2nt/hOBcF+y2e+tzSg4Z3du99Ch?=
 =?us-ascii?Q?EoUgQY5RgXVAjYTVj0hO4u7eg3/WGjfA8KKqxnvZDGcHHjEiXjt8IfL8vQt2?=
 =?us-ascii?Q?MMbu94b3+l4Yc9H0kt2W5sE5FU/L27Ls5qv/ixq4JSV5bBBzd4n/aAWr9RZL?=
 =?us-ascii?Q?VqcmKN4lAYUCC2qjMYtSyFZXIJfQ2zwDJsIOt6++AuGAiB9u?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6c7ae8b-2e0e-41f9-2d2c-08df61f7264e
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:50:23.8713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ng68kNuMC75gDCWtHn/g+LAPJ6+LeUDwKU1CCHG+RlLNpL/1Knx23tJ8ImKvxaYVT3FIWwK9bGBrVLMKQNALyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB200793

The HDMI blk-ctrl registers are sparse, and reading an offset without a
register behind it aborts, even with the bus power domain on. Reading
the regmap debugfs registers file walks all offsets and triggers it:

  Internal error: synchronous external abort: 0000000096000210 [#1]  SMP
  pc : regmap_mmio_read32le+0x10/0x34
  Call trace:
   regmap_mmio_read32le+0x10/0x34 (P)
   _regmap_bus_reg_read+0x6c/0xb0
   _regmap_read+0x60/0x254
   regmap_read+0x4c/0x80
   regmap_read_debugfs+0x134/0x3a4

The reader dies with the regmap lock held, so the next access to the
HDMI blk-ctrl deadlocks.

Only allow reading the registers known to the driver.

Fixes: e3442022f543 ("soc: imx: add i.MX8MP HDMI blk-ctrl")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index a4b655364dfaa..4b9b1b96fbecf 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -76,6 +76,7 @@ struct imx8mp_blk_ctrl_domain {
 
 struct imx8mp_blk_ctrl_data {
 	int max_reg;
+	const struct regmap_access_table *rd_table;
 	int (*probe) (struct imx8mp_blk_ctrl *bc);
 	notifier_fn_t power_notifier_fn;
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
@@ -512,8 +513,25 @@ static const struct imx8mp_blk_ctrl_domain_data imx8mp_hdmi_domain_data[] = {
 	},
 };
 
+/* Reading an offset without a register behind it aborts */
+static const struct regmap_range imx8mp_hdmi_rd_ranges[] = {
+	regmap_reg_range(HDMI_RTX_RESET_CTL0, HDMI_RTX_RESET_CTL0),
+	regmap_reg_range(HDMI_RTX_CLK_CTL0, HDMI_RTX_CLK_CTL0),
+	regmap_reg_range(HDMI_RTX_CLK_CTL1, HDMI_RTX_CLK_CTL1),
+	regmap_reg_range(HDMI_RTX_CLK_CTL2, HDMI_RTX_CLK_CTL2),
+	regmap_reg_range(HDMI_RTX_CLK_CTL3, HDMI_RTX_CLK_CTL3),
+	regmap_reg_range(HDMI_RTX_CLK_CTL4, HDMI_RTX_CLK_CTL4),
+	regmap_reg_range(HDMI_TX_CONTROL0, HDMI_TX_CONTROL0),
+};
+
+static const struct regmap_access_table imx8mp_hdmi_rd_table = {
+	.yes_ranges = imx8mp_hdmi_rd_ranges,
+	.n_yes_ranges = ARRAY_SIZE(imx8mp_hdmi_rd_ranges),
+};
+
 static const struct imx8mp_blk_ctrl_data imx8mp_hdmi_blk_ctl_dev_data = {
 	.max_reg = 0x23c,
+	.rd_table = &imx8mp_hdmi_rd_table,
 	.power_on = imx8mp_hdmi_blk_ctrl_power_on,
 	.power_off = imx8mp_hdmi_blk_ctrl_power_off,
 	.power_notifier_fn = imx8mp_hdmi_power_notifier,
@@ -829,6 +847,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 
 	/* The debugfs registers file appears here, so the bus must be on */
 	regmap_config.max_register = bc_data->max_reg;
+	regmap_config.rd_table = bc_data->rd_table;
 	regmap = devm_regmap_init_mmio(dev, base, &regmap_config);
 	if (IS_ERR(regmap)) {
 		ret = dev_err_probe(dev, PTR_ERR(regmap),
-- 
2.53.0

