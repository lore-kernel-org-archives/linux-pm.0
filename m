Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665267;
	b=aIqsc4aLcsX954PRRBgWExCIttQZgV4hVOXQGN362v8Gj9jIvv342no5+1R/Wa3prGt+
	 qXlDiybGC7WbpNcKmisX4W3YDe83+P1v1YRmh9EPoVkcbQeBtMeFwszTBnAbAIxTTlK16
	 knCcbuFbuASJ1dfTQyzgOH04tgmK/v2yE25EvQBG4czt5uPSIRf2x8tmF5nVD6qf+OB1S
	 nUwTS1xdSKA+64eCellTvErrhN1lfdOci1QgdGiy6bLh8Q5V68OI4m+r+oKaWUIBzYICa
	 oS/kQh7YdIGCDVZmB24wz6YsGiuAWCswV8nCyTOZGNwNThAm6IcmihQUCktf/kMN/aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665267;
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
	bh=BTCHowF7lzmGfoKJFU98i7JGgsYKrrw12wahfq8jLcU=;
	b=C8b+y8u9HQnEmnVtn2k5pnLSHWLfFZAHXFXGcGq93oI0117rTKR0Fp/xb/e6GpA8GzkJ
	 TfyuLXt5UXJ7IY7xdKNSMKUak7igRar4bLDIYXNNXusc0hc0cyV2TAVo/wdp7t+zKiD2l
	 aDntkAVlioTn2no/FN9T4eSW8hqbsGruGigCNn3GyRMCX7wjWz4QsgqXW9OiwbuAPJLFP
	 ELTViyysysvr5kck75zKN4/VSaZz/M44u5fe1flE+6zaVJj1d40/2OJgY0vMCH4SlrQZC
	 QahRUP5rqKHv9RkzlEAojsvWCv/XHcvahu/Jw/PjtsxjJpU8s92MHHYtWkQjunfKpmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TXC8uVRS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.23
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011023.outbound.protection.outlook.com [52.101.70.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00145606A31D;
	Mon,  7 Dec 2026 17:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00145606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TXC8uVRS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vSlP1W8G9Cx5eIFdUSCb40WYc2KEyyTOznjkU0P6i8QEBOPBH84d7Wwi8TVpi2rMPvycoZPoIDRp5GPdG2FKjDWy7HdLzgsoqaqTTswMo+0emmEvJK3231hTPcbPzSF45e8kjg5QllvE89SSAMEfFMDsJ2SkvXELs/ofSdfhcFNW62P9JQmy2ecO0Wu/H6D+tDUmupUAijQkrMyKoNMZYEQyU9mRhtK4M9lR2Tp0PDPB8zw63NPB/E1sK+vUhwiVV46aF+OaJuNOi38rOEcyjEYrdLkHhHiQI7un7lDQDy5yilNlOarzDFCzKrsMglw08S2zjUdBddqe1GSMYZD5rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BTCHowF7lzmGfoKJFU98i7JGgsYKrrw12wahfq8jLcU=;
 b=hOv2Q3vv/K2DFKHDdVAVeoArqdyg/HSKXwQNhVWwzNRSDUMYX4IdJAsm+MLApVGZA3GCfke+Dep2mISPmFhThRpPXKPTSotavUGDxsjyCD+pjhAr4/Lm3nKRGmcJ2pBUjLwRNqehHOvBuzWs2BexP1Ko/PA98eViZy/Yd+g/98dzU2H6H33f+uWUBKydvOGZTZQRhOiLdaJxo/dfC+WlZlXRuHmKgAu4cIpJtnVyC/MyAmvJhFwnztO/EY2j+El+aEu24Js9XWiiOFqjJoX1NCIKfh8PeQMl1OK0evXkzRAM5xHPwu05T37DpVRWiHaja8D0xTJyuAKXsZk1I5M8Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BTCHowF7lzmGfoKJFU98i7JGgsYKrrw12wahfq8jLcU=;
 b=TXC8uVRS6Oqqq/bNkMQtDEXhGNlCUy3JzGD2y/Ut3IS5yA8RjTdsy8bCLoeCqIWaNReGf3fuBzmRYJHHYBswOpXmlSccOg4tRkY2LO3Y/V57iIZhTZYgskzNwxigHfGAbr6ZukWTc4mQjRIwsyHZ05M5apC8kA/pMFktsJ7wdmLkV9DeATfhQ9idJtPnCWAjG57Yg3KnwHkrSPDt/zzo7MwreyNPQXCZe/dmj9Zwu0xyJ+wZqGhMECr+vB5O2+wuTWdgW4SARTOCUy+Hq9rd6YGIxb8T0a7bMkAbu/VObHniPTPaEhbMAbjFMbrI+xRtioebx1ZVMTMtsc6yYlOmKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB752198.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 17:41:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:41:02 +0000
Date: Mon, 7 Dec 2026 11:40:53 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: qcom: bam_dma: Fix runtime PM usage counter
 leak
Message-ID: <axbvpev7NQN3xcIn@SMW015318>
References: <20261207171741.58862-1-s921975628@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207171741.58862-1-s921975628@gmail.com>
X-ClientProxiedBy: PH0PR07CA0095.namprd07.prod.outlook.com
 (2603:10b6:510:4::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB752198:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11c5e500-63e3-444d-9d3e-22d6a6e7cc32
request-id: 5456ed50-639a-4444-c57e-08df54894307
X-MS-Office365-Filtering-Correlation-Id: 5456ed50-639a-4444-c57e-08df54894307
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022115727099003|261026140227099003|261026121527099003|261026130827099003|261022075727099003|261022113327099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5decMiAD2zrb+RxLRav87xdiQnLdNAhE7P9LCpZ7mHoUnygU0BlCREo+PyXsEKWPL7kbyLEJY8twfti2H0toI+aZDNF20wIvSGU53vDSMUk+mDPAK4IG11tgj61GL2acaYAb3ntXHq5n+eGNARyP/JH3P38FMEv39QJuCpj7mWfAjieeOOz6suy/73BOokh84YuGx4OtwGEpMZYN96Nyxy9dnp3ne/TfrmRgmvo1LTCJtMsztcOFqA7oDkzgroAhyubppJ56ZPtryMlyklFCRyM7G7fXfdee6c0airRkentvYAlUGi1trUOg+bcZi0/X8t9srjp8qFKXVGRzsdhkUJ86k42vYptsuFLRfcmmhrBxRfJVxQybJMcjUKvWkLHrTWa3a9KkpltYLJSq2g07BaYnqUF7Cs52CFDmuGXqHcQTIFscp5jAJcHS5aUOaUaoAk+BX3BxGmP054tOkmAfvEkCTKGnGPrzsf3Ru2ctJsqidK7G543BsKF1wG49eYvMxpiiDYInYonPC3VoAyPM93xYGKTjq/AursUyw63MTdtymWOPwn7ic47sNnRFMgPKGxLCAcTAgOi+UyJiHmOmpE1OrHrFmcFRaoR4rVe1urBSxONKylSK+MBRTde90EyjnR+oexLqxAyi4MJE5DwduQQYzjC/bRm2wAZey1srHZc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022115727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022075727099003)(261022113327099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yvIHehSNyWlDtQectPjn0pBvTEprVYBSh+53t/3s8JgvLoUjC2QMFkxsd+D4?=
 =?us-ascii?Q?5iUNxjcEmDoVRiV6W32jnCB5Q5kS3gQBfdgvpYQcEP0K+BElX5RRrlpqgOO7?=
 =?us-ascii?Q?WXyJFOhy3BnuZHnBJlVbo5WLWb3d7k0RhOOXApFSwNk2lof7rYZWbmQNskE7?=
 =?us-ascii?Q?MPH93SpK385C5ANFn6s87uxOw6ud6Hn9V/8nMAMCWN820yJEI6N7DZfbjyES?=
 =?us-ascii?Q?MT+XyQUYBM7fybwvYEoWWdmoY5wDnQHTorpoOK+fq+kVH4FMY2v4PedB2o21?=
 =?us-ascii?Q?TaIQ1SAI3vedpBKIkc+Y78IghAerbJ/58SYahtGOpEEnuymHlBzpDh0ctfWR?=
 =?us-ascii?Q?4v35Bk0xDziOX5+xaQQmvLmufwxN/2am8hiISoUJPeSqS5TY4diYVJnxSQBC?=
 =?us-ascii?Q?rymK6Mmoo9vespmAPw2WYB7suEdU8kSJ8VQ8jrBn0f12EFMMgTnNFgSxugi0?=
 =?us-ascii?Q?zUt/F4EfWQCizRwIKxbLLPf6lTZ+tCVoou4+owlhezSpvGQy8Tin04BJsaCF?=
 =?us-ascii?Q?xXtPeSuTMJcg27eRFSOidXxi6Y5XJ1vx7vrTTdt+jLFJb2KvRlo2XNJHzl7M?=
 =?us-ascii?Q?Wiajm2x0oLykq28szLw4aWAz1XkeUErI4QKRYLOaGjSQQcxRlAe19t64MDKC?=
 =?us-ascii?Q?fsQKPSUBQnI3SyOXYzF2s5vbJjewpKF6SwisGiov3GxVn4aDtBYZkjECuks+?=
 =?us-ascii?Q?tiTrvyJlg7u+4/yORSDZV2qfELSFmSUQZXaZAYQ2OiAkez0Meq66OUtPG3b+?=
 =?us-ascii?Q?WKCLtpHw24cE6dvbxBQJgVJF1FXgwiMUTtd527xupjdHJiWTQYrJd1k8AKqE?=
 =?us-ascii?Q?Se+oGNyDX7dPDqRUVUjutttIYyPo8IoswSLUO+vE3kYgTe1gO+zzGfZzz5VI?=
 =?us-ascii?Q?WC2QAveRXkyKfS6gA355pX42cG7/R6x1uF8RDmShSODNhOf/PFWN132GvcYM?=
 =?us-ascii?Q?fkcZUDisXax+wHLwDP9T6n+pov92oBSdTRZT44FFC62xgJLjxJnFf0iecBOD?=
 =?us-ascii?Q?fDY052NguGKu5XRp9f7kCbqbbvEH00zjbLoS8zRoaw+u9o9E8ML8Tj1riv1h?=
 =?us-ascii?Q?PaeTmLxzRTNKbBP2E3q2z73NXjCPYO3HMW3tWGsJqrNYspb1tgv79SQjGLAP?=
 =?us-ascii?Q?A5qKJgvomFYC8sgNc4aDwdLRfRRjW/0eSRuMw6TaDyAURlUxX968RShQD6J3?=
 =?us-ascii?Q?j+TjDxu2yzdQfZcOK6wWcW+ELOVjWI7I9GiL2Xl7Ga4kGGBEu+nkGoqJ4xKa?=
 =?us-ascii?Q?4hkJy9XbUIK61OpScCcWUA5F8UPv6iB3+LzbPZ4WmFAaF1UnIzq8ZOQ1eAJS?=
 =?us-ascii?Q?v5zTO1pRar8QBmpyNn+V3ubUJLT7KySZL76ytaHGEQSN5T6qLl1dEoHA44Kl?=
 =?us-ascii?Q?QlC4umdKAfiV+xU+TtMLG8fWlf87FIjXT+/efjROTB/iqbMgbKhetMBeA7rM?=
 =?us-ascii?Q?SGAkps2+yhsNlisDhteZwmy99RugLl+3nZmudJsAgimALUskuiWRP8AXzVkd?=
 =?us-ascii?Q?/14V/tIUE9wSnSTljPSz0nOZuvMfrIY8Ehw2PXj8iZE1ApKtH3fXU/AqRxzo?=
 =?us-ascii?Q?ZdYvydy/qOcfK1W0jU+xHZc60snfZrGPGSsITg5OB46vAfHrnQ/fGHywNTTa?=
 =?us-ascii?Q?xesZ3QZ3ryhmj0enLGmhqxp1HT5sqoe80p2EH9Hiu/DdJwhLmtndhg5u8F6m?=
 =?us-ascii?Q?fQXe5K2jfWWbSsWXHv8aDWGV1Oay89pkBU4IRPeaUZLX5OIY2gXhEAaG4gdS?=
 =?us-ascii?Q?WYAnOLcXP82RSpf4ok1DHJY/bj2taVZhHjleE1NJwL+3OWQUkPPS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5456ed50-639a-4444-c57e-08df54894307
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:41:02.3854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vAAusWMFVVX/X2ygqSaoGfIjKpeqocFWpc3fJCwD4nOnV0OHopgNPjOyf6aT9+L4bHhc1E8b7Dg5CTkBLW0lzuRj7+cC/1LHRro4GKr+UMZ69xGwQ6oml7S/kpYoOHYN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB752198

On Tue, Dec 08, 2026 at 01:17:40AM +0800, Yiwei Lin wrote:
> [You don't often get email from s921975628@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> ---

Can you fix all dmaengines drivers instead fix one by one?

there are 41 place use pm_runtime_get_sync(), this APIs should be removed

Frank

> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
>
>  drivers/dma/qcom/bam_dma.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8b..20fa16dfe76f0 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -602,7 +602,7 @@ static void bam_free_chan(struct dma_chan *chan)
>         u32 val;
>         int ret;
>
> -       ret = pm_runtime_get_sync(bdev->dev);
> +       ret = pm_runtime_resume_and_get(bdev->dev);
>         if (ret < 0)
>                 return;
>
> @@ -795,7 +795,7 @@ static int bam_pause(struct dma_chan *chan)
>         struct bam_device *bdev = bchan->bdev;
>         int ret;
>
> -       ret = pm_runtime_get_sync(bdev->dev);
> +       ret = pm_runtime_resume_and_get(bdev->dev);
>         if (ret < 0)
>                 return ret;
>
> @@ -820,7 +820,7 @@ static int bam_resume(struct dma_chan *chan)
>         struct bam_device *bdev = bchan->bdev;
>         int ret;
>
> -       ret = pm_runtime_get_sync(bdev->dev);
> +       ret = pm_runtime_resume_and_get(bdev->dev);
>         if (ret < 0)
>                 return ret;
>
> @@ -926,7 +926,7 @@ static irqreturn_t bam_dma_irq(int irq, void *data)
>         if (srcs & P_IRQ)
>                 tasklet_schedule(&bdev->task);
>
> -       ret = pm_runtime_get_sync(bdev->dev);
> +       ret = pm_runtime_resume_and_get(bdev->dev);
>         if (ret < 0)
>                 return IRQ_NONE;
>
> @@ -1042,7 +1042,7 @@ static void bam_start_dma(struct bam_chan *bchan)
>         if (!vd)
>                 return;
>
> -       ret = pm_runtime_get_sync(bdev->dev);
> +       ret = pm_runtime_resume_and_get(bdev->dev);
>         if (ret < 0)
>                 return;
>
> --
> 2.34.1
>
