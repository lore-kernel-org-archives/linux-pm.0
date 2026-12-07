Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672150;
	b=O2gvPwiqgIxdxTL3GB7Lew3sPNZmwO7MOGZcXmSLXwGoSmfK2pQO3mL4+QGkKXPkL6gr
	 q9hZtDP1X/6iYN1FtvIkiOIeA6wQTHKfEz/CPNT8I8B0ZF1xjk9kWXgXX32LJOcfWEHnM
	 RFxtqgpMFJfkmPLxV4eudaqizyqrPuDWSJRIOlYpjgweohxJZtAYdIlKZ2zruiyOvx63p
	 EzNn/WAJlC/nDcvckqJaMnJP8tgoc+2FrYLt7nT1NOLvDiobLkJFa8oRMXqA8n7EA4Vzw
	 kUo4vyT9+6alNL8feOLoynHT/rxtbKhDJFcol4jlpBIx1pW610iU4MpDUyyWtnEAJSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672150;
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
	bh=hiIDLzLTBkcqP+0GQX6ayfvWmt4AdVMNE1xvUuYptA4=;
	b=sZxV3jj48spxS+4nTDQdKkzVHmZB5RDMYLapOWz9JEPJ3DNtJrM2KSPsHD1rMN230Cmy
	 vfFdVBlX/o4eHU94ueVH+KYCpDEnCBPLgN+WnxTsVc//aiTui3hNhF7iHZlHLLtf08uPu
	 KYKEqgGpuOloceBGtPFa9YYzDF6jJHL3TJSQBHqfwg8EHWtFRL6mUgGWfnQ02gWVLcZJw
	 wKla4Vsom6dVgkJmNPwthRkn+dHUhkaKRMAt50pM7m6bynp+ymjOCFML3Q3CZ8bZ1X8jm
	 +KVLGYUO5I1logCGy9pvnJnZAr4UKN4ghb7prXO1N2FU3dqGCxkfggl6TFeZakTLe2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bbH5zz3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.3
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013003.outbound.protection.outlook.com [52.101.83.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6338606A338;
	Mon,  7 Dec 2026 19:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6338606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bbH5zz3a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QHsf4WDO9a4CgYK1Y931HEZAuWtaHuUzqO3CHGKMNf4XCpBSRragUDzUAIofy36zqHaqw8sGW0KLa5YOEe9wT8mFWKXnMS79cfUfaPeNz26BRETvN+zmdrLb6EfY2ydD5UXEAoIp/9q2dLjEyQNr9DSaE8YSxuxFIIwrPU3ae0tufrjbd52bvvWKCfhmOjEVxf0GOMMRwpOmQmyoveIG42s52yNdaX8akEFc0YTPx5cclsqcIYQRbXcyuCRv1kBcIBX37WibFkLUUHOyPvgd9tu9GDPjrWh+IXIFhVERA1NyOeJO3YByAz+s+GHMUaJZvg7z8MWwIGH5deXiOeHzOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hiIDLzLTBkcqP+0GQX6ayfvWmt4AdVMNE1xvUuYptA4=;
 b=UPCzmYXzO91edD/sE1qfIHguxHYOdRtoddG6cIKKhh0NftkgEMmrXNgJqX4ssTb959ACAJDo94FE26yrX84VtHAL6TFveF0qZAVHLWVMTF53qJAy+OtDbtAbA5G7GCsxMg7xpoRGpIILFVbugWKCx2mAMDEg2+XQLXu69V74/PDKDzFAy6I84zarI8YR2aMnivn4uAClIe+5b5B/yTXDLguYC6nK9LCtJTpfCQGtt4nD9WTQbTrc4WTrZO1ZYQnL1iZH/rQ3ED9+3z66FG7A47RBc1RNM/GgJxpD64tLhtEIu7/yx5x9LfkXlNYz86KaaKUF4pHclMkorWt6kDUsHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hiIDLzLTBkcqP+0GQX6ayfvWmt4AdVMNE1xvUuYptA4=;
 b=bbH5zz3an2DWDrbLLUlB21f/xJH1qJtHRBUJPsw7jwOVz6EUv+3AECQOnJbD4swwFyXAkSWaW2zlsnY2WoCyb/5LmaziJuGsczv0o5aymhJICKOc7+zrvhW8dj11TOEqDz7CWVj9TXHY569A4aZbQmbaHf3y7uNhCY9hWa9pdzSI1nXFxuLwgIjJyXMUisH6T5VaJAOfwg1FdGUcVOWGHql4mA6oVcnSu/k96VZ9FWEPfyrScY3Dvptsz5LIU9CH46Om3lvu7SjGe9l0YsIOEcQhq2ioL44SmETaUGtTczbsU7rTA8KW0N96CF5JA2ZRpYwz0dE6T11xOOOZB777ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8735.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 19:35:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:35:45 +0000
Date: Mon, 7 Dec 2026 13:35:36 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Han Xu <han.xu@nxp.com>, Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in
 exec_op
Message-ID: <axcKiLF-Cu8Sm3Aj@SMW015318>
References: <axbtRR9crCH5hYGu@SMW015318>
 <20261207174805.4047-1-s921975628@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207174805.4047-1-s921975628@gmail.com>
X-ClientProxiedBy: PH0PR07CA0054.namprd07.prod.outlook.com
 (2603:10b6:510:e::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8735:EE_
X-MS-PublicTrafficType: Email
client-request-id: 534ec29e-df18-43d7-902d-e3c98aae546c
request-id: 78bdb87f-b1d1-4ac4-e77f-08df5499499d
X-MS-Office365-Filtering-Correlation-Id: 78bdb87f-b1d1-4ac4-e77f-08df5499499d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|10067099003|56012099006|261102123227099003|261026130827099003|261022113327099003|261026121527099003|261022115727099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261021130227099003|261021123027099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Wc59irVKevCPJZulZcwEKu4OTaej9fh5t4kDmEZrnxR6rZaSvk1ylU2vOIVwkltt1v6dEPENB7Au3PMl8x8sDhXftfwGkcSZMPoS7/HizWjw+m+SYKALhpPQQRRJk4dwE5KJBeOez0wVxfBy4T6/2p0vlueWObTTxmE4Y086aj+LzDJJ4OJRAeZqIivQP6trUFxzrFQebZLf10sSy/vpuGKk6qm+/4HSjUKge7LIM8VkwNfR4VobePTqGVFdTOEJB43slo9fckDMzVACwr5xjjprnEYL2fWamf7KMhkk+eEG2C1iuWVJGJD6Gt3bLoDKX1HixfqR2VoFnUCe4wTXT0T1oZMUbUSW4RAX9MzALT2j7tHCH3AMdtxgNag1FRhDmPUxVB73LVhTo1u78YS0uyeKeyaHRqobG98qT/6ekhELWVFszQQIt/jQzaoPCNoxj5IV418wZMkFm/p2gUkpch2FQeT2/vHvjgJEkS+PniOA2X6KGS/Aia7flO5NyuAaR97/wdM1J3bDEjSD18qkfB4aGXKIsIILVN2XmA1xA3/CjXCttYqXiJmsrNkyNc+jEEqrOaSxMeInED9FyHqRcSZKyZ/9amEt8BsejsXtcDHm+YhcXM8An7YHMWO109zF/DHFg1PAPEsB1P4bG9sII5Xc6e8EjcJraw+wLu/CdLc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(10067099003)(56012099006)(261102123227099003)(261026130827099003)(261022113327099003)(261026121527099003)(261022115727099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021130227099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mzv0butWcKkIdH8fhghQdmoXqawAYM0zTYFddKQTbXP0rp7y1kVfjexLYzlZ?=
 =?us-ascii?Q?6iWea/My/Gqwzxp1RtwHjzgMaZvbCWUTkrhmj/KILfd/N7U/EMxZPu+/q+K1?=
 =?us-ascii?Q?nHz+Dybhg2pQArsXH4GnxwuHpmLOmtYrdquhUiKg5dX0lscz8UbIYopk+Tjs?=
 =?us-ascii?Q?sCo+An2Oq22GQ3+mqImd3TGYx2ilgsLb6ZtjPZaYucxraeATSH9ih8vFUoir?=
 =?us-ascii?Q?1H2Ubv4/7/W1/dFWmcsacykr2HWr3sYU32BymsBgUk0JyRWhZVgx8f9XfEpj?=
 =?us-ascii?Q?dKRPT71jelykH8RdMukNNJl1q8/SV1+EOuZ9v4/XVVgKRkMCiC1FzDnB6wOK?=
 =?us-ascii?Q?vfnXP+yaZzjr+CpP1NV33/HWJl8I7wGQb7cZpI3W4eFoKbTQTs40PcO+auDj?=
 =?us-ascii?Q?aAasJ/FX7IaFD4Z/VhyxyCBr4gHJUbcuOVCecdh8GwwfxKdcAR9AbWzNGh91?=
 =?us-ascii?Q?VXoLizA/uH+wUDzyQjhi82mPAWi/A+a9BpVHGJKHWwksLDNK1bJFK+zQPpIv?=
 =?us-ascii?Q?XJJI97YUdj7VirofWySMe5VV4FpomWgJaKNLVuVwGSeWW0VH7WW/R2tE7DpP?=
 =?us-ascii?Q?Wsl7H7JxEzXckde0Ahd4QaKv7S0zNt5ot6K09mVomw2yDfFGddO1SIXbBrJf?=
 =?us-ascii?Q?cwo3dLTLX6qqHQQ+e/MUdNExjM2kLfpBiQTbZ6XokXY14afUgPPXGggBrgD1?=
 =?us-ascii?Q?NWHmcY02pQSfuwxBfUltMTOAyYdAlrvxw/DY94gQpLwX0J+ALhTgUsSznnG3?=
 =?us-ascii?Q?m1sdq+xGXiUiKIB0t4Ol9o6GBdJPLyyuO8ao/tqwdXRCptXt4iCzOQF/MLVv?=
 =?us-ascii?Q?pv7/U2ODlcCDl+76oyyn3Q+icCT0GnF+bkGXJ+JtKmupCh1OgYGZiwTpyoVK?=
 =?us-ascii?Q?Dup3nlQakc+ICKrNBDDxlmzIx6zHlkwOzfctZhZkRzdnvQFH5SOQ8ABW4KNG?=
 =?us-ascii?Q?FdIT9e5D3li1xHeW7IiBouqXa6q6q6QcXRBo1+PjliB92ry/GkBQg5vYv004?=
 =?us-ascii?Q?v3dLYacOABaOivUU3uFAR2iy1J9pkHgmlYz5L/2713XksZjzY1SgtjSCjjJZ?=
 =?us-ascii?Q?+jHWX5jAYBZe/dQn31IOJ/qvCkczjRY/ZzjxhPYG8L+E78FSIrSxSemDs2dd?=
 =?us-ascii?Q?imfic3KWCSFre82P2BihM5EvXr74LslZQOUec6jgHTr+OOujYgnNXEoMRoQH?=
 =?us-ascii?Q?STQ+30v45U0EI/nvDkPJMxNLKIyRXFypsyIG2clqHv9bNIFQCt9TDOPOpVs9?=
 =?us-ascii?Q?pe+CyL4vUr7vGWUvIE0DdVbPvUtph6ALasR3G7bMobXkCAvVWYMc3h1wplQO?=
 =?us-ascii?Q?xJnHXFEdJtiUCzTbzluxPr5yoIkTmn3O6FNxuPMa9079NmGQ7LKZ8W+xK2nP?=
 =?us-ascii?Q?ktE1f83S2IUgnGRJHLNfTVgh77GKuv72SRE9qLaMFuT8J/F7oLIes8Zzkqbb?=
 =?us-ascii?Q?PagC7IjkSeFYGJkA550ZHb1Qu4mNdQAsjfAVlNyuZxUySjWvYHlgpheUQsvs?=
 =?us-ascii?Q?4+Wlo0QQb9b7sxpEUKv2m91iDPDHfiURwuQys/7Qvua5kR8Cr+rXJaUF7udz?=
 =?us-ascii?Q?I0t79NipX0uX9N/ylqmeO/as4j7g9v7y7sH58cUVdcw+Lr9pmLrU0F422RGu?=
 =?us-ascii?Q?Od2z0bxTe5BA4GTCrSd7VaNXyCCv1XaciiPN3SpepPWsrsFNd8Izv28Ftxu0?=
 =?us-ascii?Q?d1OHEdwd6nkwjvwztFi7kjoDyVPUG5Tv+tC9Ny21ZVZqsHhf+b+tvdq8u13Q?=
 =?us-ascii?Q?1G08p2Ttii5hvpki0XZ/rGHiPS3LnatsysiGRDQNY31+BaxR4b7j?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78bdb87f-b1d1-4ac4-e77f-08df5499499d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:35:45.3058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8gEe2KCC88hXPmBc5uojoyNwGd+wlrhuzYFQZ8hDeqT34x0OOiUUKZhpdFtn4Bv0ky+imx8HpozKhtCsD0xR9KkC0W5wa5BlGGc48kB/GPrWKmPiVlgoOsphXgRkX0pw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8735

On Tue, Dec 08, 2026 at 01:48:05AM +0800, Yiwei Lin wrote:
> On 2026/12/08 01:30, Frank Li wrote:
>
> > On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
> >
> > Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
> >
> > >
> > > pm_runtime_get_sync() increments the usage counter even when it fails,
> > > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > > instead, which leaves the counter unchanged on failure.
> > >
> > > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > > ---
> >
> > APIs pm_runtime_get_sync() should be removed after convert all. Can you
> > grep all for each subsystem to fix all instead fix one by one?
> >
>
> Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
> without proper error handling(leaking the reference).
>
> While replacing all calls to `pm_runtime_get_sync()` with
> `pm_runtime_resume_and_get()` is a viable option, it would result in a many
> commits. Would you recommend applying these fixes on a subsystem-by-subsystem
> basis?

One patch for one subsystem. at lease for one pattern.

like this patch change.

Some driver use

if (pm_runtime_get_sync())
	pm_runtime_put_noidle();

Use another patch to simple codes with pm_runtime_resume_and_get().

you may find other pattern, just group it and fix all.

Frank

> If you prefer this approach, I can follow up with the corresponding changes.
>
> > Frank
> >
> > > Found with a Coccinelle script that checks runtime PM get/put balance on
> > > error paths. The patch was prepared with the help of an AI coding
> > > assistant (Claude).
> > >
> > >  drivers/spi/spi-nxp-fspi.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > > index 66cb58f95fdb1..814b4feefc8e6 100644
> > > --- a/drivers/spi/spi-nxp-fspi.c
> > > +++ b/drivers/spi/spi-nxp-fspi.c
> > > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> > >
> > >         guard(mutex)(&f->lock);
> > >
> > > -       err = pm_runtime_get_sync(f->dev);
> > > +       err = pm_runtime_resume_and_get(f->dev);
> > >         if (err < 0) {
> > >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> > >                 return err;
> > > --
> > > 2.34.1
> > >
> > >
