Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536387;
	b=ENmbRrF7PIzQ32lKcHlQAdnP62L7+TSu8Cua3dcxVnFi4ED9DaYFTVdZyXrUBVOE1TJm
	 1h5JQ79uhk9UDCEScyQLulqKB/d7xZ9z/4JE2Y8d1Q5bLv1XjW1RgTOI0f9iF0LIkrDjg
	 Uu1NhCLovzKYaiIqgIdG4f7Js8UC8pA0DCJOKizB4KNmKffF8bgQLHRDg4sXVHwjoaLap
	 Tv083lJyFdLnOTGQVw8Z6N5W61lBSC7PlQunPi1Ebr6swY7b1Ztnc5FlvgupUm4q2suL7
	 zvott3/n4xULZB/dRXtgsjwRLwevzZkVilxPtTtUnzwb4gyXQUW8CAl/MF/f4S6s+qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536387;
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
	bh=02IP3gG9KRt5hPMflmXA6wJuvlQq6fro4Eoyi3HjlTA=;
	b=BKJ7hF+pZYJoFLiTF0PHzEDXK3uUi/D447d42LynMefMO5yV/jXv4348W4c2ySTKj6H1
	 BkTuwgVZSK0AzyLOleNuVM4BdSp3xYSu+dZRv2Kdg/Hxrr8wkMZmd7eDVH8aQER+XfXCb
	 /nmFKPPjZvuNYysQkCwZ0agG24MnR2RZQX1M4DkObogjcsxxys8unf+JByFkfOPoQqWAN
	 dPKa10qkNNGnvYWEuaY9KUl+CcITRKzOD2tsPkJ5+SVidnVkt6BayxfG7amyhbyhZ/2Hf
	 yERtQncYTrJUQ4S1G9ttxS8laDN4TiGUW75tlNK7HSEkebVhN3WGidd5nisAQOxio/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GXfhwE3G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.60
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013060.outbound.protection.outlook.com [40.107.162.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C76606A323;
	Thu, 17 Dec 2026 19:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C76606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GXfhwE3G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jju2SkFfdhuPwIe6vNORQrruJblRoXsVH+ocOzm9KibkawVt1cxyBrzbgBm1yCkQsp0LTy9bf7+Cu1H88kK1H7RT8yMcZUPn7q6OkpxudvABslLOZBMMw/pbehhCu4LYKl+tZCsooj0J69tCM2+Sf4vBoTOhafckrI6RH9/903hzxwGcY488vOGz2N39gCVSpkVRFuCmI7RPLPh7wigiCTSA9lPj+QOBVozAt2Ja7iwj/6Efbalz+Gf6n0l/uFjbIkgobd2KJA+3KYe7fXb0ROlAcn9NhsgEqFGIEH4TKSapLJxBWr1Tre9o+UErA+MS0Z2pPSOPg7aDv5lNFjcHlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=02IP3gG9KRt5hPMflmXA6wJuvlQq6fro4Eoyi3HjlTA=;
 b=DPDRzgvhnc0cuaKlicKR56+sFk3AiHPBFHI1orpE709NvopixC3Ex6SbRgJ2RWJ09DLWxh2UVX3SLUxoguyKdyV6vySOCqYWyWqdUTQmI8yikGg7JRTCrFYwSA09ul1jx9ADcPceVBLanB8j2msmaNPSzb9NFeiZ+Pn0brqiaLvZcBeVedqUlWpzu90PXtdXcAT+IYqwseADOfdm8+R1hzVW/Wwgv58aF1MePIx3dYFUXJXVxa2ruFwD44cwd4x121FQP5wTys8JsKBGyr08wfLN34H4JG5O7wY9bSt4sFyyHM0WBG3dYKWBk0DUCEl5hFE4MsCBFB/4sKg2FqSNBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=02IP3gG9KRt5hPMflmXA6wJuvlQq6fro4Eoyi3HjlTA=;
 b=GXfhwE3GZMEmUj2Q2LbU5semEGz4Dpkm+wZUjJZkqrMXCNMBF+gPSkhiyv9/wczwYWhD+BDoPqHPJjB/+qGba5f2H9zufc/Ojj0MOKpBwYWTBtbkXuMIm7cWiRpm4WU7+WvFUxgT05tdhfxHWTyA+Pp1wETiBzbQl62LUDtgyIcTAUcoJLwghsi4qt8prc5jtjL4cJbsVyRWWdLZu2PcWF4xn5CpE1Cny4s3dpW50ZRtxWYvJvlKB9wCstB6VL8CX7OvA+PMXkJb69im5E/aB/T0dJgQ5lCuELCjAL6/gDZfuZs7ycWWYOIxX5eXOw6nIobxXOhWa8jQ3zDoStN5uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8984.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 19:39:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 19:39:44 +0000
Date: Thu, 17 Dec 2026 13:39:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 5/5] thermal/drivers/imx91: Return -EAGAIN when
 disabled in imx91_tmu_get_temp()
Message-ID: <ayQ6eRH1jUDAAahg@SMW015318>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-6-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162622.3203486-6-lee@kernel.org>
X-ClientProxiedBy: PH7P220CA0096.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8984:EE_
X-MS-PublicTrafficType: Email
client-request-id: 70458d51-ccab-4209-9c3e-e5ce32bac942
request-id: ed9195c6-1fce-4aa7-8367-08df5c758020
X-MS-Office365-Filtering-Correlation-Id: ed9195c6-1fce-4aa7-8367-08df5c758020
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|10067099003|261028144727099003|261102123227099003|261022075727099003|261026140227099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	pj/zit0k1rFcIfPn8/MZfeoFSu81lr5icc4G3U3ZzCB+KxSW+5GjnhQSrBcbXb0NZSAiIhp0g9zZ8mlC/9Bx4JUuSmbOidC1VcYWW8NtR4v8MjCGc1egrnzUVQLGPglSEq8QVPDE80the6TUkiwA29SITJGylBDb76/KdFBV5NdlxpOV/YG5/IZMnlzrltyGXP265yUyNlxrmHKAHbt9d/w/tWKhfs48qfvNN1Kk8CsA/H9RhcObc+ZWyJYDRrvjGNm5YNfscz6eo8A2ny41//UDZw8YW+GkGGJdHsNsDvsaEDdlzYT6pURewfeKBkExtEGpgT5ntTG5dNGpUml2A+Qq549pv11FIMt4hC0kRRNZR+III9F86jBOHmzVENYqjzZ0k35q23M/x23keviLYJc7PBb6HbDztWXWW6XxE9wkp3ejozs8Hkyo6DmE5iyJ7Ia/9cgr2VaCYGsxSAik6MdLO2tmclqOtQpWoafu4MruCHkU5jhasm6qsmyHSBimcx12bCA0AXHvGzUYRgka/702b6CWWXlRQMhb7Mig0AQm9d1AlZvpGaEYFLJlRq/pbNYfQfYS1+b6BlO3YD1g9GJA2mBWq98+L/qMOaGgcSQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HlmmHHdmnojyVBCETIPKhF2OPjhzr6wnXHnZ4vsy29uOgzMX8BSeQzhLzVGB?=
 =?us-ascii?Q?By/TNFm3uPzWfVr0rjWwb6HiESQCk9nBCUE6oJWyI+1u5CmNPLrrYohaV3eb?=
 =?us-ascii?Q?TAubKckopkf5X0z37TUSIyvTdPojyylKOsv43wGFyoFT1KEtjDTFzREw0J8B?=
 =?us-ascii?Q?AO5Q5lO+yWu+RRc8Lj9Vbb34lhh7To8sqYPep03piKPKg3XAeB1EypL6fA9i?=
 =?us-ascii?Q?aNuPi9QLmQenecFtbsFGoAC2uK6nksxLr/8ihg+wffdIzTJ9V3elVJGQ+bfg?=
 =?us-ascii?Q?VX9ZG+O47rg1Qq4nla4HNzsgks57eShGvX1fcgVaSp7kfEsopO6nWb3zoBlL?=
 =?us-ascii?Q?paG2FetRuuqOwEgtVUIm2uE7FW46LlX4KgOnu52OKcrK1o2fNYiy8A91nWLT?=
 =?us-ascii?Q?By5t7jQ7cfU8YYVaAK+wz3oT7VEKlZ7cSjzpD0d+J40FR6syPjEC1knTF+Y0?=
 =?us-ascii?Q?bRhykCunz4YTo9gBN/o+Vlt4YxluunKiWp7BNA1+TeYj8yz4s2kdtvOHYqO0?=
 =?us-ascii?Q?2e89FwuVOSJp10llPfhJYvQfrIuoQKf8eC/W3uDYzj17YraquUDTQwGzvrc7?=
 =?us-ascii?Q?clyrHdSsNqA7SxIqXQU6pKoAF40A0LfVPDrub07d1QfdSJeN706u0brFoXmL?=
 =?us-ascii?Q?p+svzD/il35TnDrSC2qiiVXW8QHvlzDcNlDzElevnZC8NFl7UHB5wpgryXqe?=
 =?us-ascii?Q?Sv1d72LE6BZVviM4JUFSf4HXV6/LXdw6fmsHA/EPJxJvMTfbKdjmJAuBG4M+?=
 =?us-ascii?Q?1TeXO5EnaY731eRqF8RORJ33Jg5CwqdsATYOBk6s7d5gOJT4nyjKVhnPbeSG?=
 =?us-ascii?Q?V3t5ZzB12hW2vKYG426FdTuAFqpgc8y+znrR1sxjv3TwNi9vWiOO7pNZuE3R?=
 =?us-ascii?Q?6r793n7nymLAUgPY3UpO2gJN/p5amXbofBRjjunRX1Dk9a+apsiZzXfoI44Y?=
 =?us-ascii?Q?YzZLcA1ssQ6fzPyRRvAV903ajozzkaPrrO1zwDpFDKW+1AchNCQWmRG2buWi?=
 =?us-ascii?Q?ZTPV5DiZoxsGix5eXc4dEie3D24+t1Z3fK8DN3mMR7p1MrtBc7JXIcgdWAsG?=
 =?us-ascii?Q?Xc4Csdvh/M3O9O+vcG6ELAeIGrWfVz2/+6Rq03RZLgOuACwV3u8m9Zw6n03H?=
 =?us-ascii?Q?x2BH23NL5PQFUvKqlhwvlJPJ+zx39T4+2k7EmZQxVh5q3POP8N98twfAGBQx?=
 =?us-ascii?Q?gah0+/iahhnoqxe7JKlUGbsh99O/X9IBvfrfXnbIKvRpHWW3DO9ky9l0eYrL?=
 =?us-ascii?Q?chV9/U0siab0H9u4+cJQ3xiCgjpTLHFkiAKViYC6doottnbawzls966ZLS9s?=
 =?us-ascii?Q?Z2YQidcz1PfUDyQLKSMeuNiDfsLq1zb3lhCdloFUHh/iaFQSbCuwvKqh3AV4?=
 =?us-ascii?Q?GgdqUMOWRmuQBmyuk5qqr6ZPiAk306/osJ05XQhoFT231qvqVWY27xKT/Gqr?=
 =?us-ascii?Q?RvSqnY56UlveuKVXIYwlgOKPrFXcQWQROUhKFjusZn2htrhGDHNEXQpaO/VY?=
 =?us-ascii?Q?8Sf0Uc1E2ZuuKol3LAKiU9JwOHwZ58eQxy4GSvu6xFlHS+9+ctaKqspdZYF2?=
 =?us-ascii?Q?F1UaIssJ+7nW6+Pn2QgS/D5L9SSxditE9EDL1xFnhalCb4q4LH8mfq8ZFVTY?=
 =?us-ascii?Q?+6M7vulqsun/VOx6dVzCuMBxLuL2vDu/5D4LlG5LrMVEMA9ikwmmM6u95T4+?=
 =?us-ascii?Q?T00df86K+zTrZO3jIGi2UwRw+w8c2WkeqNL6HxPYNjG7J4XZO3pjjrPfZLQg?=
 =?us-ascii?Q?mw0+mBEpc+LdyE3awUjirf5uHByStOdr57Q/N9AofMnaMlv01GGx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed9195c6-1fce-4aa7-8367-08df5c758020
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:39:44.2528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DUoW/NRwoSn20d0zl+o+kmh/7RDVNnsQ35uJRXi4uRWc+43IpjTu+JRnQR0dO1ulctY4m6qP7lSf/8x+UGp73qAdKkdOx5UQ+qj4mk17zbi1ld2p3vjNlwIlgEAszn42
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8984

On Thu, Dec 17, 2026 at 04:25:34PM +0000, Lee Jones wrote:
> When the thermal zone is disabled via imx91_tmu_change_mode(), the TMU
> is stopped and its runtime PM reference is dropped, allowing
> imx91_tmu_runtime_suspend() to gate tmu->clk.  Subsequent temperature
> reads via thermal_zone_get_temp() (which does not check tz->mode) then
> access IMX91_TMU_DATA0 while clocks are gated, risking an imprecise
> external abort or stale data.  The same stale read can occur during the
> brief registration window before thermal_of_zone_register() enables the
> zone.
>
> Track the current thermal device mode in struct imx91_tmu (initialised
> to THERMAL_DEVICE_DISABLED in imx91_tmu_probe() and updated in
> imx91_tmu_change_mode()) and return -EAGAIN from imx91_tmu_get_temp()
> whenever the zone is not enabled.  Because change_mode() and get_temp()
> are serialised under the thermal zone lock and imx91_tmu_change_mode()
> already holds a runtime PM reference while enabled, no additional
> runtime PM calls are needed in imx91_tmu_get_temp().
>
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
> Cc: stable@vger.kernel.org
> Suggested-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>


>
> v2 => v3:
>  - Drop redundant runtime PM calls from imx91_tmu_get_temp() per Frank
>    Li, add Suggested-by, and describe disabled-zone clock gating
>    accurately in the commit message
>  - Rebase onto latest linux-next
>
> v1 => v2:
>  - Track tmu->mode and return -EAGAIN from imx91_tmu_get_temp() when the
>    thermal zone is disabled
>
>  drivers/thermal/imx91_thermal.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
> index 081e9f812886..b5d3d5850a1d 100644
> --- a/drivers/thermal/imx91_thermal.c
> +++ b/drivers/thermal/imx91_thermal.c
> @@ -78,6 +78,7 @@ struct imx91_tmu {
>  	struct clk *clk;
>  	struct device *dev;
>  	struct thermal_zone_device *tzd;
> +	enum thermal_device_mode mode;
>  };
>
>  static void imx91_tmu_start(struct imx91_tmu *tmu, bool start)
> @@ -111,6 +112,9 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
>  	s16 data;
>
> +	if (tmu->mode != THERMAL_DEVICE_ENABLED)
> +		return -EAGAIN;
> +
>  	/* DATA0 is 16bit signed number */
>  	data = readw_relaxed(tmu->base + IMX91_TMU_DATA0);
>  	*temp = imx91_tmu_to_mcelsius(data);
> @@ -222,6 +226,8 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
>  		pm_runtime_put(tmu->dev);
>  	}
>
> +	tmu->mode = mode;
> +
>  	return 0;
>  }
>
> @@ -244,6 +250,7 @@ static int imx91_tmu_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>
>  	tmu->dev = dev;
> +	tmu->mode = THERMAL_DEVICE_DISABLED;
>
>  	tmu->base = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(tmu->base))
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
>
