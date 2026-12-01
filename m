Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142366;
	b=jUaNvY26rrgOVcNUTpWvtZ/DJca/0DYDeJ7XOoqkxUUxfK9yZ31YDj3XB78F3/5EUJqN
	 uhYZ3lF7cG9YVQXkDjA0zzezG0/LLcg9iyDlmZO4qa67XfxH/OlT07oq4DGwYR9AqsfbD
	 QPGBcWWur6VuKXKckJrQwE0s1SwwmVdJi9Nb80oy/0Zm/iHcSLon9kNYhhY9FiOpU+s9S
	 7ltdX0aH2p2HFpK92dZI3w04TwnvmhVRhzjm6S7dgroVidxPV+ekYEJvyh0kaPJbEAXUe
	 2+uAHFzYEXBQBMHJlh4ya+DRJw6r964tBNXnBcA0Vo6O+ZXiuLs7M6dFd1VR+FSJXlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142366;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=pe5yQ4+VF4Dh7ok9uIFzUZUPPcR7FdUnSeuTdCr9xQk=;
	b=NxSFqm1FfjUnbPvCiJr/zkcWXABjr6dMnj8m4mDpGK/aWmYVjJTuZg+vjuQYP/N2eZGg
	 o6A7hD26+M0lZVl/LO4nm06bK2tj2iXcDU7eb5L/tTkwogpH9wexOIa/ldTDyJInb0nrd
	 j9dYC+/V5aAMim5BbodIjRlpwGL+IvOMk6vEvjTqopPMKHkBEjIxKsAmO22UGVFlcOe83
	 OQ3Wbvcyvjf0KMxMrPVRwUuLLkULo+IWlRr7hnJIyrS9xg/Dvl5KDr0N+hLLydpemIx9h
	 EHDd+9/8AY3sbf5AS2IOmcBRURvo5/R5kJkBNHEYmfYAedXiaZ4ZzXq2tTiIRYKTf5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="PiU1fy/8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011027.outbound.protection.outlook.com [40.107.130.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BC0606A33B;
	Tue,  1 Dec 2026 16:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BC0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PiU1fy/8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OGGkagLrJM57QcwsLyVBV8Am2P4jAD0tElr9eoAY+OnWZsrfkpKCVIDGBzlT/in9hliTHBJ8PFYzoPO/NjOtXyoMd80KqUcs75/PVYVGxAO3/VdOZWStku014u4UFHLI6CwTLdIIr5CBpprZTp2x3Iee/g4Tjx5GpCROngdkYFuthhmKXIqI/MzcYHFDuMowa3vJAg2uPovKGiTM3+4WL8GGYeQGYCSQGhP2fyMaXwTU7SLSikgpjyAyA7HysHKoJF8zL19wwR8PrLMb15kTFL/tmmx0InNZCDdZv7BjtRnEuw62jJTJcvxhnz3+ogfUsHhlKVWbwsHtJag7R/hcBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pe5yQ4+VF4Dh7ok9uIFzUZUPPcR7FdUnSeuTdCr9xQk=;
 b=jKo9jiCWEUAWarTRhfKXFFTzMWIFPQyaQigzkFkIe17jqpcOGSNOPMp5RavUBGeC/TmOiuxfOCr55NULnTIHXSK+QlzfCcbkHtKJ7VkDELrn2OmPyQWyZB7+HlT/+ndvGuNpgSOM5N6rdJeD+DCHCQR19jjrizYakHIBwe90uWoYWAXWeOd2iMgUeddpE7Uug1DXLNh/mgdeWjsOyx1ZWWjhZFFd8OSvoXC5Pe15MGdnLfru2YJCJ/UFNIlQ9Np3QyxVaR1keFe2pZh7UCwkykoYz56A/giMW2liuJbHe0BihsiM/Ftp0DNpmqXOzM1S5vpq1/4y4ne4PNwxq5juDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pe5yQ4+VF4Dh7ok9uIFzUZUPPcR7FdUnSeuTdCr9xQk=;
 b=PiU1fy/8W/yB8+1CstzYmXqAZbc4xkJrWf+kW60M7pEOSOaB8OtXyrVWfZllwQxgqYaGiEUzOOoAmB3HxLOl905GSx8kV3zHpZd9gjRz4TDav3OM4n8Rfb5D3m1GS8ak08K9zq3+WNE4miUwGeNVT/6JEGqFTAuWde3VyrkrtKyUs9KS/WLscOjSmxSmOWufcosJS/cJdA7a/RfsTIAHhuzW3nrAzEFW2G6d6BU4y8z8bPBVmAb18sLU1jDjvxF8STVQf6EqZ6FTN+e2SMtM/9X3FIaY98fb6FfDfLb4ygjP1JDB6V2cT1vooJFUtXygh7PyRBKVXvfkcKud80+vZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7505.eurprd04.prod.outlook.com (2603:10a6:20b:285::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:26:03 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:26:02 +0000
Date: Tue, 1 Dec 2026 10:25:56 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Georgi Djakov <djakov@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
Message-ID: <aw71FFXhTWEVqUm0@SMW015318>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7505:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b00eafe-d82d-4d4f-290b-08df4fc7caa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	TGFlDh9I/w0y3lxasEYUUOOlV/cIJ0AORMysWv4xVJGZ3+BBiDmJfUqzOjs2zqSUR0k9AsENUEyKI1foVNAle+81kY2nmRk5homLAuycqyL2wTDOu935CQf2nJlgLsuGlyHmH/muPJId2Z/HoVuo4qtxud09MSQpx0iZGiq3xSId4egCXPpTeHElDkw4X7ubacJf2/v6bOzUbcvc3TQXZErSAgUNRtz6bZHn0fFqexH4LGYg+wQEsRVuPN9cxU1L59p2OZR6qrLAkr019De+aRyDgyi/nJKKDpiOTUNJi79itW2e9GTNk5vkAq8X03rUkKvAKn8SPSIB6mf3CWpom7MOZt++1zULhWQBm2zmPoXsYVlmIBCJrpRQs896/f3SVribuovwxzuAOV9zpj+3mxTVKRzJH5s8aw37JmwqevVnFAvlKe3ltmm1iZfrTUkXblItkJljKc5kxy/F4kleZo8mi2Lxyx7LubYMkwa5WHgD8CdpS/6RKai3XaSR0IadDX5T4v5AXgNy9GmV1ZHKFViGUMGnv8yybCYI9jH8HL/8QalUjwYaFjfTXUdw2BGwn7i/vbNyEMfHaX3KX30s9ujzq9hbXO5wjQno55b2DsBrBNnVY4kkB2Zk5q7bIUYPXPqmUbjL0YJh+s/RtiT/OogFYJBjxCd25sHM7zuwT04=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Eh0UyIr7f1dXxAeMG9MaLDtaByv2+9nhTDANvIyRJNk/fSGjCPOsajPaH6bc?=
 =?us-ascii?Q?083oqfquMJIGQEb2/A5vJ398iU4y57XblNTtDP2ore2OKMNb0s1j5PvYGepr?=
 =?us-ascii?Q?ZVaxrWt9Rk6v1/0YuERtHAxlYAwKqLaBfF0GUcpwN3xpv6Rz0hys4qeBdGWW?=
 =?us-ascii?Q?hXPFuPGBWVZ6KhlnDFtYI1If4rS8G5DVhZjAic6+OaHguT9l6KzNb2MItlm7?=
 =?us-ascii?Q?7pdvSHTRClr6u8HTZAerfsva7Q/y50faOvaboP/49oNZJtSi6V5zL9fP0/4T?=
 =?us-ascii?Q?GFq/MYZZ9P1GvicNC6nxZ9Gj1tNsR6gxY7t9zZVIbmSeWnVTIbLJ/7UZHUjB?=
 =?us-ascii?Q?QJ06VHz2V5FAFTNgAn9MXPC4ukMKIQzr6iXy/i9Fcay5t6Hcy1ricmzYVPhJ?=
 =?us-ascii?Q?AngaaSMkVthWhB84jjnWndwsdHjEs5sLOY3sI/wbX/6Ij97qiQYUBpwFIcsG?=
 =?us-ascii?Q?NycorgwzDoVgTB1MYPAU3dh5fcy8e24nZntotr+ga1XEVS1AiFZ1Fgt19E5a?=
 =?us-ascii?Q?nGfm6Mv3a4ZHjaDCEkf/gzNeKhSvdyXey9U8IvG3g4tfpFrFPzG8g/jhx9h7?=
 =?us-ascii?Q?zGxCTeaPQXokpzBPD2Rp1iovODGSMaohoArI2JiJ0nABy5dg+VePbLZ00VWV?=
 =?us-ascii?Q?LizgmUU+6inJRf7QI1ODKUbuV4QVow4catXMbFDyb9k963AMTEzTzfCB3f+r?=
 =?us-ascii?Q?lPUC/SkSeTxvbv6j2ovlAakaHQOH0PjDN+HHXkib1s8L271TT2aV5HfY/u1y?=
 =?us-ascii?Q?qL6D7il6AjB8L85ysXbyYJ2e34Xs9jXkqmJ31rmHWBrIb/JXZ42DwmMK962o?=
 =?us-ascii?Q?BP+wO7PWKhQTwJn3pPXf+mNGV3CLIRXf2u5GRzLYQlhR2oAE91b7fJwxc3SI?=
 =?us-ascii?Q?QLZn+d6AkpmaXpz29Zs+GP0h8ZXbI3RZG129teiHbShzvnUjSiSR7t82MXXn?=
 =?us-ascii?Q?u0FHtE3PI4JPDrN2LhKPdQ302t9QRlrqqfGoDPUX29wp+YpWW9xdszw2HWe1?=
 =?us-ascii?Q?OmtCJGYLsf9mr3x8E7QHI4WoxUhiWYJw+Xtcj7htEs1jnBO4g4LM8RUAVTsf?=
 =?us-ascii?Q?3NPuVCJQupHe6BdVZRxuM14n5ofKq29105keEX0jwmy0d+w+dGm5JikC9ldK?=
 =?us-ascii?Q?ud4zaGPxUTkaEY5KP5X+IC/jMYaDHtsMKagss6eeaYtMFIqadaN02aBb2ds7?=
 =?us-ascii?Q?ptgVjWvLDqtFEsgd9F6Z/R1ilPjerN8o7pyyO3eHezt842LmIbSMffCIvi/K?=
 =?us-ascii?Q?wb0BC2HyAXQ44L5ImbpRMnGB+n6lWOlxV+NnVR1IZPveGqUZwCHuUm2nZW0T?=
 =?us-ascii?Q?FgzH50ZAmwWTuTKHEDFtmKIACvCI7Sba95NxjVH3o7JiZZ1wcaycO97yciWV?=
 =?us-ascii?Q?23vUzzm0fBe1qCzBhCxIjGXZrNVEyBVdfm3AwhuQhsqE/PSDI7/tYr9L4nUm?=
 =?us-ascii?Q?xVYXSzBgxWsowaLWJlCk14vga5LZWMFEeXuiYiAqtMpslkk60MXQHpDVzVje?=
 =?us-ascii?Q?Jb0H97XdACeMEKoEL47XRP9kQpU/4wXv4zd8bX91E56yw/Vrt396TdV0OhaB?=
 =?us-ascii?Q?92VIixs2zMyN/FXCABOyeIkaf9URD9eV6h6sbNj1E/7M0mcYZp5nFWihX3Cf?=
 =?us-ascii?Q?/ipeMfWDEgkkAS/8XTO4AKwr0NbMdLCkm1o2dot9fZw81394mlO4H0Pj8E+m?=
 =?us-ascii?Q?6qGt5R780JAlW4X+l5taZme9zKhJ9oUzsAemqdgEklVyuRe7gexTTgl26I8M?=
 =?us-ascii?Q?KpR0L15kyRMPB4HNWwKlfuqK3VZgNjLhdoiUvD/BMecq+KaKQGn0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b00eafe-d82d-4d4f-290b-08df4fc7caa5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:26:02.8958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VNSAFnVMoxfFhSQcSus0y55aBK3KFj4elEeDoi6AmeEg/LF3MMKicIEdeyoCikc7fBD4BQg4RUE/Q1/RZaYYO11dQgMYq8FmG3drDn1WqSGICTZ81Owile+wMwYMfzSV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7505

On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
> [You don't often get email from yigejiang86@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> imx_icc_node_destroy() drops the device reference held in qos_dev. For
> nodes found by of_find_device_by_node(), the lookup supplies that
> reference. For the main NoC node, imx_icc_node_init_qos() stores the
> provider device without taking a reference. Removing the provider then
> drops a reference belonging to another owner.
>
> Take a reference to the provider device when assigning it to qos_dev so
> that both paths own the reference released at teardown.

Move this after ---, needn't log into commit message.

Frank

>
> Tool use: Codex helped prepare the commit message and check the diff
> against the interconnect tree.
>
> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
>  drivers/interconnect/imx/imx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
> index 9511f80cf041..f930a947a622 100644
> --- a/drivers/interconnect/imx/imx.c
> +++ b/drivers/interconnect/imx/imx.c
> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
>         struct platform_device *pdev;
>
>         if (adj->main_noc) {
> -               node_data->qos_dev = dev;
> +               node_data->qos_dev = get_device(dev);
>                 dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>                         node->name, node->id);
>         } else {
>
