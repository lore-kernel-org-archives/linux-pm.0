Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796329330;
	b=jToVwesbSbt/G3XgizmFILvKJDySLYohhSNdI/PGgNmbCq4Nmshj7uz6T8ZcCvRyTMlo
	 dQH/0PYb3TAvkWlTItkSFLoM/Pd3Pm2YiFM4tkQC91nbrdvEfyjAvbxwk+ZIlMCKmu0E4
	 2YB8bzGxj4KD/imU7aOWr5IWSHvGjXZ928plw2qE5A6IyBnc+uzaOJqJlkUPwk6RbiXo9
	 4A8jEAgSnU+vikMV0TPjJIqRzw4TzX3/IRnEQVz/UG5plYTgELWKGs8EPVVASqeKN/Ffj
	 wwktSnsMnSWPzO3OY672Me/alWN5m3S72R1mcMvIWu/MvVJ9YqQwaU1jRQU5iIw4PzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329330;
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
	bh=ZqSHSFVcgM3BtsSLwlpAy4yDb2aEEL/9zVLB0r0G79c=;
	b=mUQJpqnKEGaKKAV/53DPMn/si/yCfvBMrVkQAG9+nWKENSDJ7NqJJREgVve/HN5400+I
	 V61BcPMb4mRN7GEG7lATaUmoSvLdi3EhmMta9io3wXVE+X5ELqpLb9PrOYW1kOd3OWDpn
	 zP1qrdfpYdsNE8bwbAet2AeLmOyrYvSl6xpmM1c3nq4FelGdrDHo+GwxapItA8mp6+IVj
	 UZbBw3Ogg3loA0Oe+HfFF/u8VkKQ3ibelPIic6ncQQcEE0iYJ4Wc5xyybFHrSP6WN9goU
	 8xyODxgeyZSe6i4RjzuW69plw/8H6ccs3k7NaltS0LY9AXPsUOhhfOLHAu3pXrOJqVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c3C6a9Kj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.24
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010024.outbound.protection.outlook.com [52.101.84.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BC0606A32C;
	Thu,  3 Dec 2026 20:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BC0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c3C6a9Kj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F7WB/YhNpAyNlIPlqP3a/ezjv/ytOa8k7yssE/+qCazvsjKE/5QWrdBczDB5L2xFlh+XbBTHF3jIGl3UNliK/73fiLQv9pbwWO8V+BhLJmQCaahACuW/kG4X7HlU2/XtiaaD2l1y5dWY3A/XA67qPxfx2Ud+5Lz1MCa31IA9ZmVMOuwdFWxJk0GAvNuoe4MvWf8MLuElrFEgjBYq/WSKNjlaA11Ry7r98CKBclvHYGFU6dMn4Vnem27VavAkUFXGTM0zsxmCsnq+ebKrmpeaBDTO0Z5hUGJZ3zDh6wcUfjWboMi4+w8kAUqKNsYxnP4ez8/xuTpo8sTlzPmuaQJRgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZqSHSFVcgM3BtsSLwlpAy4yDb2aEEL/9zVLB0r0G79c=;
 b=new2LFyBlszUgv3KpBbpJYlAjtp1QZ8mzZL4948DFa2NaqxH/KYwuQaeE3ycOabd+quJgbyI4bEPkel15MGKNy4k20w4uiSVN/zAc1nKJ39K2CDYEtvYkCntfTuLF00ygHN6pXVm+jz6K8k1OyqwezdyU1yhc/1Gqx73mJN2lsSb7zbhEjQeam06FBdTnV3N8YU4gqYo5n3NZBVEXhnO/06xuxP77y52oS3JQmPTXT7PX11QyNMpAOiKEk4HVez6LyHJNgp0siGSNoXoc4ObPaIOfogSDszSqFn6RsKyXkJsmAveWTknxMBnXPz33+7Cvnrqra/sezqk8Z7U+xbnhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZqSHSFVcgM3BtsSLwlpAy4yDb2aEEL/9zVLB0r0G79c=;
 b=c3C6a9Kjy9FAq4Cn8Ll88he1ig14Gsd7dFtmuBEB+viWpNgeRcnO3j56mkfQfnpx3cZJsK3P3zJZ2Gl14QKS0quapXzotwY77Il5jV5h3tSGTymJKXsS+W1Rv1FFYNtrtUUq8nbtant4mHf7Nu+OVaDD7Ku80LE+ksv2cRl1kA7nemRa6onAGMixqJLaSsM7NLqu9oSenvnUs19YVStcfxzO8zOSYf41aHindTr4s/gUDNqIJwUJ+5UKjEbPuLl/YFXqJw4k4z7byPS81XDcSHjrQ4BX86qAQLCvcaiJoJJGukmPu1tTBy4CYAq0pw0MGu5dTt/LeL/78JA/+aXS4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10760.eurprd04.prod.outlook.com (2603:10a6:800:25e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:22:05 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:22:05 +0000
Date: Thu, 3 Dec 2026 14:21:53 -0600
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
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axHPYcOjMnC-Liit@SMW015318>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-ClientProxiedBy: PH0PR13CA0004.namprd13.prod.outlook.com
 (2603:10b6:510:343::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10760:EE_
X-MS-Office365-Filtering-Correlation-Id: ea7d9594-e4f7-4708-26a9-08df517b18e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|19092799006|10067099003|11063799006|56012099006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	8DfJeU6A1CH0cKMEq6+O1BrlBies3rVRshMQbskd2PrTaPboKRothEh4/QOlVScvRHTxNjSbxo1wlqH+bo/juioFzsFVYEdfTpMPD25WGoO9nZh/SkifIicC+a+8lurgKb+tzkCaL1yG3YK8g2m8DN0p8nVOIwaxJtwYipNU/53tyKEOX4M53O0cF7mjqSbBVgczoJLsgfp0bDONtMVQD859GDVizj8Dp2CnSf/kwQcEV9HXEcNzvTJQdKEczV4XEdBaWW0FTDYSfq3hq2/zwb1JDNhKokR0aTfsROSL/pBbw/A9R0f0xf5d+xKvv+k1ho9xnA2jQtPQ74ahbwsbBsGvl4SZ5H54Bjdbo/xgbK9D39cQx9YwCX068q91XiixcrZFfcsVjqlvAbiNjeeVUxjXrq0CiTz9toxojYcnERDm94k5PO0MlEA0WtmrbBVwf8qdRagj0t7Z7hOGHcf8h67Vcf8LUfb+8hZTWd4gEAVaph/JrdIPnJj2Kqb0xKy8xiJKcF9fnWU3FfG7jKlwFIpxmrazgy0ZqBILYLY9TV+2wH7eo9bOIUwv1skcxLZ7eJCNPHYCXV5GesihIEIewcw4oQCslu2vTNV4hsgMpmI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(19092799006)(10067099003)(11063799006)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bHMAGEzD0DbBm3ZtzAqdHzE3CYQDQdzj/rhZHEFIu9JHm8/oshny9X18dr+N?=
 =?us-ascii?Q?Vv8Eh2fINKvrfw7ukKztqCKpaUw7e4m08AV0aAbZgc5OqTNlmt1gpZ6TOogr?=
 =?us-ascii?Q?vtXL0eEshro+g+nNnFg489yn3tyS/mwL8Br3mDdKi0ZZUUGWpxTXV6NOm6uB?=
 =?us-ascii?Q?HNxBRwCSzs8n8M+P6va19/K3Wlzz9OSocC3mkStYtI6jUSoSdb5hxy/9JTq/?=
 =?us-ascii?Q?iFCmukCMdQyjJGjZ6cHUpCP9Qy9K1SAIKLoqfeLwiX6zbhWLbgpeqDIyKNbk?=
 =?us-ascii?Q?pRFfVIjA/xqTud9QeNeESSUpw6TnAqj2JnpaiM4faVxqLycSaBd5H8mJe40t?=
 =?us-ascii?Q?x9MKqPE7u/tziab4POaBYmQLE6Ut+t+LiVKIYLSUKWV9yt59+mSiLDAQ+mtF?=
 =?us-ascii?Q?x60FzI6m4LS9GGQr+OExelAIIJ7f5OYRaOgY25zvu7J9RaKzjatPBzQUnxIR?=
 =?us-ascii?Q?LlxylOOd8kD301t5GZHYyEKeenWq4L4cbkquWI4UO5OFMFIYPuDWVrqpg1+r?=
 =?us-ascii?Q?3cwaScuTA72aSDIqsvQp5rf24J+mJ2Xp0aISRcZFKkNRQigV04Wet71lbs9f?=
 =?us-ascii?Q?qWa6rfUmeo5yBsOt6fxInITC4IZS6+TRAGej99gpXNwk6eQBbKobvMuMFnKZ?=
 =?us-ascii?Q?qX8Ztt67JXVzMNZs1vkEmwJOCKIoP2RxtbaSptvbxRK1MAyVS7/VHo63MBWw?=
 =?us-ascii?Q?wE6iDpKVxEtWo5QYDOQI+K0P5Z7sVcxhHcO5Kcvd/R9P4qDPARbMeNxJCtmI?=
 =?us-ascii?Q?bJk/VIa/cDy9LCGJpwC7n3uZcvjaMyOfZA7+DkriESjLmCV552DSFnhqaY1T?=
 =?us-ascii?Q?OToB9E23ZVTfTc9vuoplQxjxS0neH6qE2160dRerwqv6zx9Gggvm8C8lXOuM?=
 =?us-ascii?Q?yeAZWRKa+OeTYH6UlGTsRivt8whVLVSLJnX/xElty1BZGThlND5XwxmTahrA?=
 =?us-ascii?Q?aa+TBFOQGGOKtyB2CqUvIYFs93Y/V9Y0/pECWX4ysolDMdYhvj35AvwJ0dJQ?=
 =?us-ascii?Q?90pXE674kjdbIapc49NVwHHXcdl1xlgwobMl+yD2yqaBAzYMIw0kelGy/iWS?=
 =?us-ascii?Q?EKDBCJRTjdu8aio+DSTSUmLdFODNLA/BdPs/fajWT5E2WRwUlszbqxeA92m5?=
 =?us-ascii?Q?cePonIKJGl2QYQ5p6tjDB9y+41lNgAvjppwzR9qVhXcxOfmpXxzz4YgO14ht?=
 =?us-ascii?Q?6izlI347I9KZDKDzgX5g4yb8yRKIL+9GCNc4+atUx9CFFAnYpqbvOQ9/QeOm?=
 =?us-ascii?Q?EBhr3oDxGGuEBA1iavtVrudFqWj7SZ9sz4c0nSe58ouyIxS/ZC3FuMmPMiST?=
 =?us-ascii?Q?gaMyDB3nu3YNUqh9+8Zk6qN2K0C1bri6iMnD/cL4zStt3u0Rq9hjhYFHcg9u?=
 =?us-ascii?Q?y3iV5BQDNtUJUhhN3F497K9dnbXdJVepjK7mR6YIlmleEFgHbmVZCxLyIBxD?=
 =?us-ascii?Q?F7wM8vklrw5C2L2zEH2oxlgb6S3p5Xc6aFj1tXyb/649cA3SJAcwmPMm0tGP?=
 =?us-ascii?Q?2wsecb/MXcfutEq6ZRvHkx8VMJ9Cl8MJjSTbdjwoEsIWSbblihjMODWAYmON?=
 =?us-ascii?Q?/EraXCAhJkHuK+e1+CRjW4csrhso2uKfGgBpkXmbB6XAL5TG8siOSCbdV4ik?=
 =?us-ascii?Q?tkLe8HWxPMC36mWwFK3ywgGCZBA3RBkJG0W8DW3f3FC0gLkpymZmINdDGqk3?=
 =?us-ascii?Q?kN6xLNoA2gOHI+ZVX7cujxMjMaMRPYom4fenek/ymRl/6Z2gcL9QQ4oFHYT2?=
 =?us-ascii?Q?r5R2em3U3PJbT7Ig0bjJSHnxKQfChy2/KgT1QjElhR5Utt6W+iT8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea7d9594-e4f7-4708-26a9-08df517b18e6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:22:05.1444
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sq8nTxLlbrSvb+GFyB++Ov12Sn/I9sak56g3PwFEurBsMY6KKRDZtX1fD1jHGDP26+5kgJtidFPmvfEe36UjHabO4zjhVuKlqEq7KBH8yDNaWf5+sDAH48+D6sL8rpe6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10760

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
>
> Use synchronous pm_runtime_resume_and_get() instead.
>
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/thermal/imx91_thermal.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
> index c3a72df665a8..dbd45a1910f5 100644
> --- a/drivers/thermal/imx91_thermal.c
> +++ b/drivers/thermal/imx91_thermal.c
> @@ -213,7 +213,7 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
>  	int ret;
>
>  	if (mode == THERMAL_DEVICE_ENABLED) {
> -		ret = pm_runtime_get(tmu->dev);
> +		ret = pm_runtime_resume_and_get(tmu->dev);
>  		if (ret < 0)
>  			return ret;
>
> --
> 2.56.1.911.g883d8bcb20-goog
>
>
