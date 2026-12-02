Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243044;
	b=XUQgqoKWQz6xwdB+t+NJoq1GD0U5cBTPkJDZkRjc2KguqedIoDWhGFOXazC9SQeFpXXW
	 p/RNp/SV9ZwYL2ipYvyvt+/JSfJ0dFBrO1+qJvEZggSdp/hcF4fbEIoa5NbwOPa1S15iM
	 F15a3ABJ1UtZvCqQ5f1HQQ2TSSPLidBm1wwInSH0v59WP/ap+vZQQtfnPEd1r8KktTbAJ
	 tHFkoiBKtTsjFHfyQIh/lVxiDX7kfoOfM65zjhxS7KabHB1rwJHMku2bl2slIZjK161N5
	 ysb9qYc97CWKWZSlhWw90LOO7uhyw5geRwloqVPFmtaQSBpqMM4FG0hPJGhkJvuSFpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243044;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=2U8SEvKvkb8BkmGR/G14boGx3Nw9GIREgyfevR3NBuU=;
	b=2YhiwM+UdQ866c3PMqfvVb06etueCBQjJUWMZslIbsAob7ZX1+sPhSOGV0v7M38KcLUN
	 wJNPBykQgWn7B+qLeKk6BXHgLHccgWFbbk0pTrkVr9b42daikCJRErn21MkCAk3A5RrD5
	 MT30YvZZfCx4X+OIvpuvxA2tiitIT7UySvZY1/KvrsBio6Az1+cM5Gob6B/Uzh+2H1YlI
	 9w1zxm9vzviMmYPB8NB4z0EUp6qDHxZPwhGZA9SqSuA774RrDEIjt/TVL44YFWLNd2ONe
	 OZAnQfiNHVUyueGHe5y5rCzFTUDFRquP0O/JxHdj1/B8ARZ0yerMR831eBXbwIMpvhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oKwSQrIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013009.outbound.protection.outlook.com [52.101.72.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAD3606A322;
	Wed,  2 Dec 2026 20:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oKwSQrIN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d9j2yM6Spt9U6jGb/V1yXGfUGu7MCn6UtzBlxRH376+WfiW3ASQVG3W3NQRGRe4GuPIcJ9FQlA2WlUv6Lpq+RN0c8CuOA/CXnQN3Nf/s3vSl1Aw8gfxrWCP6MgdVR0PJZowLzbY98nNA+suPqTUEDqJ19/0vKgy5Yez44otVbkSjeJXFMx3//Vl+nvLxmJCEKnvNodJfuJX2nkEeSvM1aroG2zkL3aMwLhrtdTeVdTZ+8q9xru/MZ6HWWms/GsmWqNmuN7eUGAuU143HA/4ldgsKzZulOFIO2x5xS/OI0NIoJ620q7SO3D6eLiahI5fBEgLN/aY5nYBqfK30wYhZJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2U8SEvKvkb8BkmGR/G14boGx3Nw9GIREgyfevR3NBuU=;
 b=PAig5e4Xa+BWMmhq3qiZEyvrPr05qZZxBlcSB6q5Q5Vn0gip3SYnMR/YS71rVuJVqhd47aZtbMPc1B4x30luzyZPFqvgwFGubha/OSaOtQ1Zjcg5gl+F7r2dhQb3hiyB4LvVxkdj9KuKJE/Z/DS7OAFl+RyyYEBFOyRZJzEUB+7RybVttt7jX4hHLQvMmcUbmIpj8l3JPP7x08BJ+pTaIXTfzO9Vt2vAfe85pwmkmQvMudjjE8S/0xYAQb02y/nirYeRdVnpmGoiLZpY6a649YSAcNmO2tL6WQ4WaG1677zejZAzrZ13un+cFIhJUl3GI/pvaNmn1B7C8zx91Dtbrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2U8SEvKvkb8BkmGR/G14boGx3Nw9GIREgyfevR3NBuU=;
 b=oKwSQrIN4jXqKS8pFZqw3ZRvO1dWIzmONpvMq/SCsZU/7LUJ72Ej4Bz6zUkhXnoqN0az8y8yAkAMpzBnZcfuyOTmDoNHzeCettoauBZibuhMeASG8JKSYxd3fSF3VSUs0/G1tn2bi3bgDZvsx5q7jt2C76vaf0L+d0kleVybA4UfZqVmGPVj9XDZntpVKNsEq+y3AvVESCWaHGN1HkOrS/rWmw0AA6ZNa7Ein1/I7GJttIUpC3/PKa2uoKt2NwlxJFAKTIe+X0xyLRosfjA9rl+aJgTLm+GFyTDcqAxzesalcuO6NzONIx2M2fx2YCTqZfoCziGJBJ1IgDRVMWgvaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS5PR04MB11468.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:24:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:24:00 +0000
Date: Wed, 2 Dec 2026 14:23:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Georgi Djakov <djakov@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] interconnect: imx: Hold a device reference for main
 NoC QoS
Message-ID: <axB-VsIzdHW4FnrM@SMW015318>
References: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-ClientProxiedBy: PH7P221CA0003.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS5PR04MB11468:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6fe165c-f52f-4944-9076-c417aca0af8d
request-id: 34bfe0eb-b318-4fab-ebe4-08df50b23357
X-MS-Office365-Filtering-Correlation-Id: 34bfe0eb-b318-4fab-ebe4-08df50b23357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	VzQ5lleeuiII6HYr32rx4PqClxsqjRGXwx9ZtBydjD6H5nVQ8Lm3XPZZX4qZ2fPI9l0AuXOU/K21/y9ZAhR4kwKyAT/SbXpj0KaIEERv70EPhkdVY2uJk3nN3NpLA4+vuKCw2pe2fwvcZRt2N9m5o8w+hcmofzHmXws9Zmq+SVvl5xsSvgVHkS+ji9EL9kzSvmoimDE5pjoTNAjs05Ml8aOxd/AAqXDalKXTdEeayymiJqRRw1/BoHOHMQw2biPIQT93yxtvHbsUfLhdVCGucQeTwb+DVcpX9id9FUxjbE16T70Ix1zHW8kBA6AtfkaL3jPihqMc+bUKHUBc4xqa6oomXzv8BM/FlYNvpBaRGlpGGIpxKYl5o8+HHPgCmZXuL3fDAs9ue2Ot1JncbvGgFtGDp4wSpCremnJ35XzIJqMT3sloDaLE9+Uldd73o40X7q+zhriPA9MhMiJvj9+0QVkUDHYsK1cHRpDBl0coWq3JG61EQcf4WeCGGE25TGPZzkQgBWOgN4QYl3JwKjEaC9TBdl7YKFWp1zqhRWeF+JEQAaVSmTHIsdJl4aVlm2due2npk5h3NrPwt2XB5BOg56WfdaXJavNNn7K+p82j5oENm4ENU56r0wZHMuvsQam/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/LSXJf0pqPFQGqSII8l6tUX1+mSTtnqQhdp7D/ss2tZ+0wyO+WdzTabvEQv5?=
 =?us-ascii?Q?kkIJtWmbtIgWvmiLc8a1g3NRcXjZNzpJJOwvo1c0jdatFfPqwdJ2AC32X0Le?=
 =?us-ascii?Q?W0UJWS2qwL+/E68bdyJESWD2moSxYonGX2JeGIqkhhVRfxpIP8xJ0iQwK1lB?=
 =?us-ascii?Q?H2dBGcOM1K4Cw317ln3cplHNrrv+mXJUAJyL3CdtxoE1yoQ0Q0yId4YzMJ5f?=
 =?us-ascii?Q?BsNWRV1X6izgsWEyyTbS9K+9a6D+nF+gSu1/oSiZMl5ftLcAq/3yPSH6Nqp4?=
 =?us-ascii?Q?1Jh6MiElwtTkQvHoawoE4irCK9hTOMbT+p7Bs9V/XYwinRZZsTjjrcVQylWh?=
 =?us-ascii?Q?enNVt2d+eTm/zkkHxuR2Yf0xPd8OJ0UF7XhdGBbUAhUWZrC7WgnjAgB4BIjM?=
 =?us-ascii?Q?8d+jk8Y5WFH4ErbjvShlraPe2YX1WSSU0YgF6KHIRSAPtslaf+Y+Q6kLSbmw?=
 =?us-ascii?Q?khs4nVV7EnN3igF9MdAjYAWXWawfqEXgOvBzruVWz+YL6z4kxxQftdY0YjvF?=
 =?us-ascii?Q?k0YckCX4V3en564REIvooaQfhx1BM9ufzgI6HZCprYNAbSjRsJpJYcwdHPNG?=
 =?us-ascii?Q?aeGnBJVVWIzgniwdniAlQHJ/guhwF4F+EFKdgGX5LFp3RnI7cUOKpQPDhIh3?=
 =?us-ascii?Q?PDU9YqVZlaeTEkreNh6cbj27jkfGjo7qV4RxwPUWf5VEuvCO1uhRCjC6Z7Iz?=
 =?us-ascii?Q?/yjFuhBQyEgQ+eDebAcbNclLu1g/eZgEaWI42egJzMIwfYpg4b7JFim+gJWI?=
 =?us-ascii?Q?XuqsnY4RxWcXGCruX9/Uzuel1klG+en8Mnv17n65Nj5za371952k0cniDpQD?=
 =?us-ascii?Q?M0lLpvpUnDXXhNWVQXVNEN7y7Zac7cYmchooyNN1SDrE7Dx/xosuSLs0yL3I?=
 =?us-ascii?Q?I96CTKQt67RVPwRuViN7viKHwObTlWkXVdwX60rIPKtcHwyjk5i/7porv4ZQ?=
 =?us-ascii?Q?OB5EFqUNFClzgIqIVcgtrMKPfRf2lsMMBMQvvn7VgwKnNsTnmHNyfd8Fqm9X?=
 =?us-ascii?Q?nr4X7C5gM5Stn3DVuChDvDj3Ji9anKQ0WY1RPr1tljLaYVZxMVHf3v+6VZdD?=
 =?us-ascii?Q?EeuPxN8WRNhxIhsimKyPoQwLAmeXfstXxD/FNySJY/RGd7m49ix45Z3t7CmB?=
 =?us-ascii?Q?Wt8Ym2Jo9WJOWMHTTYmc7c17KCrUHijzNJq/I4maAyQTWHHl0gKjN5R2lAHf?=
 =?us-ascii?Q?Xkfd5HtIFTRMMsO2FLNuW60dCuPdVm2kAT0Ka2CQ5yg356I/Xt6sdlPrOXtt?=
 =?us-ascii?Q?vFSR0AWfO2XXgI4TR4DJS9qRC/W9W6xjjvcjAZxjAjN1NaNcc+T5kM4+SKom?=
 =?us-ascii?Q?LRPrCj2Xq3EzSaLMUT8heVWoSs5bHbmqPkCScNU63rZXucpnhRsuNIT4gGD3?=
 =?us-ascii?Q?QFp4n/qAFbYq+SJQiflQKCmjRSl4QfWiBiT1+LGNWNtbCSZPp9TdDcCYL48X?=
 =?us-ascii?Q?J1zu1/GhCTJr+5EQin2+IH2jwtaOqs8bRTQl8eIlh3J0McPbHH1NacJMr9y5?=
 =?us-ascii?Q?R+58FshRL/lLiOOccM3GfF4K6BMoOVjY+zMsalP5UUw/UPvbViG+FZWBaQNU?=
 =?us-ascii?Q?2FwOJ7Duk1LuSCpTZzXRtz3ZC9TKv8v/KAN1hNZNJ6PDgL6IDtqtksIRamg8?=
 =?us-ascii?Q?CYGsH4+Ue9zQVKWcQzxtX1shGyu2ZtaMW/a3xqDcGmcMlGPe9QSE4IW95z66?=
 =?us-ascii?Q?VLrELYqqkFHcwShQnVxZPy9bstZHO9M3eUHnq95TG7danGo2kayBOM/xZj0r?=
 =?us-ascii?Q?P/raK0eo1irzPZF/W9E3Wr2wRujR+vY+OYVrCoZUEma538QD75vj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34bfe0eb-b318-4fab-ebe4-08df50b23357
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:24:00.7765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PJiqjE4zViWh/sDqsFOWImOta+xXT6oA4RjBwAKuTDi8ld+xWLq1XAkqWGBl2AZtFgdr60pyhQPJzG4xE9nYNeEODfljrb4S9jMa2ifxixDrbgYPhLUDOH31nuOhiBYj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11468

On Wed, Dec 02, 2026 at 03:00:45PM +0800, Yige Jiang wrote:
> imx_icc_node_destroy() drops the device reference held in qos_dev. For
> nodes found by of_find_device_by_node(), the lookup supplies that
> reference. For the main NoC node, imx_icc_node_init_qos() stores the
> provider device without taking a reference. Removing the provider then
> drops a reference belonging to another owner.
>
> Take a reference to the provider device when assigning it to qos_dev so
> that both paths own the reference released at teardown.
>
> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
> - Updated the commit message. No code changes.
>
> v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
> Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/
>
>  drivers/interconnect/imx/imx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
> index 9511f80cf041..f930a947a622 100644
> --- a/drivers/interconnect/imx/imx.c
> +++ b/drivers/interconnect/imx/imx.c
> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
>  	struct platform_device *pdev;
>
>  	if (adj->main_noc) {
> -		node_data->qos_dev = dev;
> +		node_data->qos_dev = get_device(dev);
>  		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>  			node->name, node->id);
>  	} else {
>
