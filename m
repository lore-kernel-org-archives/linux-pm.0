Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018863;
	b=whlgkm0QB9YvIJd0UdPPcNDcnqL98OWan0lmFoM6ugN6AwX/PBMdb0SGRTSvZ2+yJVR4
	 RJ/e3loy7RpTEGvUL/sxoIH+xC7LTQtTZhwp3qzalu+gY0+qd+VvyGEf5V2ISQ8k6tF9c
	 vB+YwFuq2qtKvxhK/haIIOc/5wfRJ3VnIv8d/0gkKpLjZBWDdPVnlXUE9Aat3F1xVzei9
	 JB6y3NU+3XYwMwTfcwPRJXar/SZBsh/F0pRsAkr48AXmmhgBwElZdkboE6TKnQMHOnKOG
	 8tHuBHtFzTAUBXeHNSdoqRjD7NON3MAWhJHQfov62cvthn9UEWc+SNhQPmhDFKT156w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018863;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=ia6KJK5N4nFxb9n1Z7qL5Xn986Atrl354JxLZn3fc1M=;
	b=xLlg8K7tWkFFG60uFB70UIuQtSPCPqtI7GloQVlvSmfxGRkQHRBA23t+gCGuNe4jibJ1
	 7LEhAIQtWt1IkyOfGT0hHOPzby+Pt6WsCm4TgHcVdWF+JNT2Qime1HkV33psg5+GokemE
	 753OJtfz+3HozMrA89YwERoSpZGRwJ8Tgc72Ho7WEUnuHrxnSWFaCjPqivcwT3KXH5U08
	 ES4klEdfJF5k6iiTDkfGOrK8nB7vgH6L0PDPLQGlUKY69yW4vxtryarFBjOxeQyuJIRU2
	 lrKUPBnzdMYBlRY9ZXRmyDtgznHjOy716Wk98dr3OzghgForGQ0J/EV/YET/defa6tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AF9mnc6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010051.outbound.protection.outlook.com [52.101.69.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F10E606A31C;
	Mon, 30 Nov 2026 06:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F10E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AF9mnc6j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SashxusLriQbUDawu3h1eA7569r0fFTAysc7sj5AnQqhsu/sjk9WbX5rs2/kbKVbM7bWIg23IpP+GKYoszWoEVo66NWG0GjWWiOWFgsJCt+Bj62quZdvm5lU4P+CqqFVSAv9CUP9lJ8qjq89NXUf1FwoJB9ROp8BFT171Zhggjw8eGIT3XhcI9j4FOUEu047+bgCnXh38dExIzM/54Cqlrboyhd6DU4C0G4yPZima9b+dGwzOKoqDkdwWV7tTHcQ4mvYQ9resbt5JkFexRvY1ArnKyoWDKHD0vSW+sDVigZbhW1ebhcvhqNdgDRzg6ekjAIfThZt6epMhoDv15O+VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ia6KJK5N4nFxb9n1Z7qL5Xn986Atrl354JxLZn3fc1M=;
 b=wpmuPZQGSX0Z+x+dU8y8iZ+5ND+jQY7IRKC7f9ZP2/2hjkGyonSi7XsxyrKo/uxvmv9wThiYkvBTgHRsWkI405O2CFzYX8jPRQYcHtr/flIE2HLMdFIBWj7Xj7oCt88fTJNwAXkrqzbco6OIea2XP69ph+7wi5SDs3SXLL1cepbA/uILaXwx8RuOLV/UWbW56fr9NM3yhhJYKcvqRsNgWTtiCRBo1JO3muFkxXvPeNzJ87U9MdSPmxussRsuzlKIMxmS0ke9UbqIIwlUnjWrPw/temPpJbZbcxDfz7OwNl9cjm0ONMTUgjo9NrPf0BvKJc/7mbTlsq1iqNv5abaFpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ia6KJK5N4nFxb9n1Z7qL5Xn986Atrl354JxLZn3fc1M=;
 b=AF9mnc6jjBBgyMRl/2LfPd+cMGzhm8f41nEBueguoo1KelUHdZl2dYl+JysE3NSQr76Tx8Q3UL88EyZGt94Mm1MKE7LcTAVz/XNmzSisOuGtQ/dfNSNt2AoikQ+AQgL9gb00j7OIe4RS4tvC4f+DQZKAl1SQOxh1C+H+XDcPdP+OVsQ0pZEIosN/v2h8sd6g8Ep5mDttQFs63eUrQeZh5RJMxS1HET0aIXJOTU3utzvuAXRE9iRRiBA2Ru+LRXGTpY71ODXcodst0R9TAknS8eNxu7UG3SeqHnVzyMvxKPxU3gqpX3RyGTH/kPnWNEdHs1Q8xkausYlD/fGLjmaF5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VE1PR04MB7247.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 06:07:39 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:07:39 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Vitor Soares <ivitro@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lucas Stach <l.stach@pengutronix.de>,
	Advait Dhamorikar <advaitd@mechasystems.com>,
	Marek Vasut <marex@nabladev.com>,
	Peng Fan <peng.fan@nxp.com>,
	Adam Ford <aford173@gmail.com>,
	stable@vger.kernel.org,
	Francesco Dolcini <francesco.dolcini@toradex.com>
Subject: Re: [PATCH v2 2/2] pmdomain: imx8mp-blk-ctrl: fix suspend/resume order
Date: Mon, 30 Nov 2026 14:04:28 +0800
Message-ID: <20261130060429.109716-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261126164058.2373605-6-ivitro@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0001.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::7)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VE1PR04MB7247:EE_
X-MS-PublicTrafficType: Email
client-request-id: 318737a9-9518-4216-8625-b5f891362529
request-id: 01b6d796-d8b8-4cd4-bb5f-08df4ea83cc0
X-MS-Office365-Filtering-Correlation-Id: 01b6d796-d8b8-4cd4-bb5f-08df4ea83cc0
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	2E3iu6FnnaPtqJeGIviUqDyceVzCCfEF36LRHWkxWgW05z52KUX3ZrqCr4Ytq3w5+ODGbS5PArlQQWorhObHxJdv+9CXQGa1ePhMAPR1feB8SvAMrZ68gABle9Muvx+ZHpdKyOxINYqQI95g+ichN7imIHXQZxFP/gbxi0EYlBu/ZvBQjSx3r5+LqahLeRohm7nvwTlvyi+LufUrA8sm8wovFj6sc/tA0jsZgj76C2uLUSfHgiDA55pt3y3eGjJfyzrBdwD1FHvqEOR6gGV40JT61EEVHUzyDt5L/QdeOyr1OricLtG529GKpKMC70ISaV79GLFab68YLX+Mx9L88UYu8tUhZphJptsh/UHjYXeXF4wqS4nvi4cT+tVpfVxx+e5RiWdjAaQo4wnkVklIjkxtgTj37PkT38bXeWlLTTNs/RFpBzUKcszPdCxVBlwEYYtfRFyB161BSZLJAQVNm3YYMphPZ9kHOFFkxMq21kQYysWUJLxxug19N0ua+BhitIuSqq85D2t8hal9Opgbfyl8u3/QX8uQBpb0LQeKYH8PCerghdkqN/XgnNoQrQzxLiWCVr7UEkuh5x0Ewl6C2gYqi//BPTLmO6xoUyw79OkOv0KKPancFg8qZDd3XgXltlaR5J2IeS4Av38YiO++JxKbULpDeReTSXSa8rPGoGQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F1PYrsVyQ0h9SyOXoxVu0X022KrpNFkPD+kLcKZVbowPYhTtA/KrIjRamAzm?=
 =?us-ascii?Q?a3lTELrsutWxUk452N1XobXWfZMCrM4dHGQ9HYXUv322c3tjaoi1QFmIwMfa?=
 =?us-ascii?Q?S4cO8Gu8C383G43Nm9ni/rqNgR/gnIE/AsWwf32dqX7Z7O9p08a1gz7LQFxo?=
 =?us-ascii?Q?pBtyexxXROajr+mxnKWKUJhMtFrafZfWNh2m8ViHSpgDYx85fCUjTQ7Xlw+l?=
 =?us-ascii?Q?HBt1aVxR8HLHF5OOR071dL1BmGGP6hrN7BI0nuhI6IZXruGxEJa0Y5vw/AIB?=
 =?us-ascii?Q?+LQcu6qtgmzQH5Voi9qhb5vLPDlFpcvdt1EAfG+nav2h/ntJfPbk6aqhS1/A?=
 =?us-ascii?Q?zqWcyIR2S5VHYtP7q6DxAOgUzc7Z+33bkhBQgHu0/kwLDsoxhvfVeWsPIyq2?=
 =?us-ascii?Q?lMPj8uQKdApDDnx3wqumFkanw6+ytqci3Y3w9MpUn+r1mLHkrY1neB1SupWA?=
 =?us-ascii?Q?kt3A9nzGLBNzH8MT49p9Snalzmd9xI63/kdmkK8mh13abP+GBMl8km21n1kD?=
 =?us-ascii?Q?xf17TpGpWtcYCc0YoJ9vMFJCEAHuoPaNPSrAqkoBsPW6dAcZLNoNNiV4asBI?=
 =?us-ascii?Q?1hCAOoP5Zyy+e8w4vWrLdV47IocfOqq+NuTInLZhuJB86Tjkw5H5Qj/VJ6d5?=
 =?us-ascii?Q?gptnZgYKXGt6DybKlHesCy1XVdCgY4Y3fH8Rr/6Wng5IrmdjmP+KEaNTD6+x?=
 =?us-ascii?Q?A/WLzCgNkm6OTV3p+xUmSajAR5qXcetx0QC+IFu7Dx9pTRvx+YSxqA3ODMFF?=
 =?us-ascii?Q?OxI7MkGPb/6j4r1JV8uHPpGOenWH0DOrtYM414ucBkMFfbD1gV6mie3A76Vd?=
 =?us-ascii?Q?V728jnvU3OlrBVDKWfBFtLL5LEcErfHYUBgVajGfbjBWoxTNlTBdgNbCRlOT?=
 =?us-ascii?Q?VXYDvhoiPGJXOb7ecT2oeMIYudfozHe9aCIwui9zab3JBALFUvrVul9tFJud?=
 =?us-ascii?Q?9OgNicYFBRDlyCgn3zPB+jHRDFsZ+Ww7TzgWhXPBGXlM4xQess8AqJiQ227b?=
 =?us-ascii?Q?ZSaZxAPC1DkCuV4R+6Ta0+ycSyii2qkBD0ZdKsoA2Eblae9iEbFoV3avlsJw?=
 =?us-ascii?Q?o8yhs2xfWGOnG3syt5fo0g/a4lb6TiQdbKq5biYGIBKpqAWNYtJKXwJrJLyZ?=
 =?us-ascii?Q?gCGth/IhCvngDKJbJEvUyVHB71xWgjEcoFwswHV6bDSP32wZAZjk2dOhuuc4?=
 =?us-ascii?Q?UbCgF77HCHGapSD+2WXewQwY6ZYNc70UjSuGFxIuiJ3aaWBqwFnh/0VwBEKQ?=
 =?us-ascii?Q?CNpyx/nIOuRJ//MOX2zR4nwRVBLRaWKWspb4wR4sl4FjJWvAIS4Jyskbr2N+?=
 =?us-ascii?Q?XYL2y6Epp+YL1L5TuYI1J5LxhS7gP3qaBcF+aZ9ZJuGngSBE9WAKaiHP5+xQ?=
 =?us-ascii?Q?q5co5uvxxgpFNFHj0t8IgnQG+rvJcFZiAp0oIXnoQQO6Wz05ldLzf5rd3Euc?=
 =?us-ascii?Q?gVNjDUAxc8ATcIWMgvsxp/9oHIRB6CxKXH/xPLYaWANWMj4dFuesSoSvU/oA?=
 =?us-ascii?Q?R+3RsS/0K7jihMsK0vNx++dx/w3BefDQhsMiwDMyMvUZjku2Z+UWc/ScdoFH?=
 =?us-ascii?Q?tI0LnaZs51HMIZFm4O0gX7LgG/Q8V2blpmTaNfeGP8ZWL4doN5EIPB5hqOP/?=
 =?us-ascii?Q?ud+Anai/YJ+vuVaehL2Uxz+YWUrHDnY5PqFVlGqy7Wr9IELc+/wODCEoJ+sR?=
 =?us-ascii?Q?fxqaZ7fvue+2YYWJgLZHbkWVCxqQjkoglTyQXp55j1uPVOpkMNEYQgGWZLaD?=
 =?us-ascii?Q?PJiaH3tDwJnawl55in6ztoBucnDjcgOfO0RehJ841MfBLma2ggMb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01b6d796-d8b8-4cd4-bb5f-08df4ea83cc0
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:07:39.2006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5khfg3h/zFew/B6S3+vrGITyIIsx0kP9vg20EnrDJyn0dQQNz7NzqAMJDZXfr9/HRW8h+b3cUWtF2xkSdczF5DY4j/zsFKu3NhQp4Y2UBhfk6VA0oy5/D3Bn5bSv9/aK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7247

On Thu, 26 Nov 2026 16:40:59 +0000 Vitor Soares <ivitro@gmail.com> wrote:

> From: Vitor Soares <vitor.soares@toradex.com>
> 
> As in imx8m-blk-ctrl, the GPC domains behind the HSIO and HDMI blk-ctrl
> are driven through the virtual devices from
> dev_pm_domain_attach_by_name(), which have no parent and no device link
> to the blk-ctrl or its consumers, so nothing orders them in dpm_list.
> 
> On Verdin iMX8MP, with the phy-fsl-imx8m-pcie module loaded after the
> HSIO blk-ctrl has probed, the virtual devices are suspended before the
> PCIe PHY, and the CPU hangs in genpd_suspend_noirq() of
> 32f00000.pcie-phy with the HSIO bus domain already off. The system
> never completes suspend to mem.
> 
> Add a stateless device link from the blk-ctrl to each virtual device,
> bus domain included, so they are suspended after and resumed before the
> blk-ctrl and its consumers.
> 
> Fixes: 556f5cf9568a ("soc: imx: add i.MX8MP HSIO blk-ctrl")
> Cc: stable@vger.kernel.org
> Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
