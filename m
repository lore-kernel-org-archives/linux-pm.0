Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392128;
	b=wLLRnZ3L+nIBS2jYxSrfAuVECOvIIDOdtXufQrVYlOeO0clajaVNk0i3QHfFVmsaUsrt
	 kVav0FMqKGrARQByxDlqfPDUULV54Ineq3JvbqVD/Xu2itlH8DbBl3un0NWHm4mQT8xqO
	 A2quxwpDkGG2eG7WG7fCeinwzeeGJCZSjq7gHVnLucN36KDQ0LiLUTgi7tEPDPUc3atLC
	 6JV6AcqJjgaE1p1yywmNgWSoYipO8ektR++VRXAg8PJCHMPiaRDFJMqwc98nwdX2pTF/o
	 UTWjSQLJMhb1CY5DqcC2wkv0HQyQHuUtYlyQLw/U2IuGkdtTOWtGyRJI+wqL2QKkwMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392128;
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
	bh=ry4nKzHHl8K3utjDo+NuVirMuzdFOFLsDxN++DEgnPg=;
	b=BPfiXRdHBq+IQfSmWQeFQ6eBE1AlovROfnY3XMYElDZRxTXJbJurIp2mxeFTS+daDF+8
	 fGVB+yUO0On7e6sdG4fF6Q7q8uc+CBRH2HXTznYQqJAlBDY4rM55/R7zzX/l5TjG0Ety9
	 xXm7bqMOQNiNRl5kMqQ4GYb0Glc6NYy2/xuU0rSGAGzzZ7sd15Ng43qax3TQmzA2QVoNB
	 7dkDtYrX5fXkeIGS6QFKhpdI1rE058kXG6OHfodGTQF26jzvbZ2Zup0phar92s/l7RRVY
	 AN7NFfgh1OY1i679VPPeE5jI7njhf3yIGcfIl3lglktJYnT60H3Dh4JtU/bbn8Arz8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lzJoIVl0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013063.outbound.protection.outlook.com [52.101.72.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442FA606A31D;
	Wed, 16 Dec 2026 03:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lzJoIVl0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aCA7rlzfipGAsmNJSkK4nZhGbtcnk4x1b2jXyf5Uf4IMOGxQqBSpVym5KkKC/5sJZHs4wFjvNI/ILfUD5Bs8ypl7Cu4tnt31UjumJPfNferrB6+sNqSZnrlLRf3hH6e2hQnnp5wVyiTTULM1ZTyusvKpo5hvn9bv6b1P5egBpyIOyv12DokVSLicMVo5GomI7JVAzRaYcrgORebE1qUJCZLMtibW/EadMlRpH9hmZU6pMkFFdnKXqqo/KnzxMm84vI8NRQ+SdjdlTWeOHinzPUX9+xIi2BsFMTdyKR5MwZLOcKEHIoMjrLPqNBRaPxn5TCbb3CfJ3gfXk5DYz5fRcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ry4nKzHHl8K3utjDo+NuVirMuzdFOFLsDxN++DEgnPg=;
 b=xCR5pc8SWsYKK1nG/SlfE7fvfNhhMwlkcXO9G5bZVRAszjNPFuMi5ZHU814uObJVoI7oNNaHWXXdFnVPKslnOeR7YAib41It4zYQDdNPb8RS9vk9vNuzO6R1oZ9DzrglyXWiAD/NsQVtdXO1Y7FQZU8IduBi5egjEhYJhRmQLHyMCY5FADfnZkAMEzUVk60IqowrsDeDpP1mQskbhVRpPuKFrdnSN0g+omZnWW5sqczJn7Nl4tIj7ABjZpGr5Jpn/5g+9oNJm0qbZ3xXgQWan9kxrl3Pl/lDPwoXEUm8lOWvUHBb6w+sw+8vrHkG5+r66PeMqYJvwkNvseCP9NjRmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ry4nKzHHl8K3utjDo+NuVirMuzdFOFLsDxN++DEgnPg=;
 b=lzJoIVl0tVr3dFysWlOt6U8PvHfzZtZIIphF2pf1gCCAGqTExZ/sN4zkIwk5uLIvMJO4+5msDLd9DZ0O99WHkb6FPRqlyri1x2+y7VFWra6zE8aeZDzJq08I3zEk+B1V4kZkMFgpcFP1s2jNC5OMwGzu2F1l9RoEu0KvktY1ijeyZ0zW96axULbfPrHpbmZak9E3R7G0eEHc92YdF6N36B8zvOyU+pMu4rAnJkh3DTf9PzZT++3AGFg/Y7VnD6ULGsNP/kKWdsDvZ99+uWcwM0jgW9IPuy7F3YneM2GeiQkQJ8mpSJbyWIz/2dL1gRNQxPLfMQ2IcdrYpLksr6ioBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by AMZPR04MB244878.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 03:35:24 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:35:24 +0000
Date: Wed, 16 Dec 2026 11:32:07 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, 
	imx@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@nxp.com>, jun.li@nxp.com
Subject: Re: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB
 wakeup
Message-ID: <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
References: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
X-ClientProxiedBy: AM0PR02CA0178.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e::15) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|AMZPR04MB244878:EE_
X-MS-PublicTrafficType: Email
client-request-id: b71c32dc-58a4-4464-a9f4-9df8742aed74
request-id: f216c174-1447-4077-e300-08df5b259eab
X-MS-Office365-Filtering-Correlation-Id: f216c174-1447-4077-e300-08df5b259eab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|5023799004|56012099006|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	bd2vhf9ZmEAsGY02d1z4Q1e8R01J9oAvszlCerDV3PIHFZjqpiesOiOAoCL0oH5wEl40Tu2KMskLXXyxrAXfKKSASBzJjNz3LpIorz086enrdzGRKnmwSzVXSMUpN4CRMAn2DMbjby//XCLvA/CiC/2ji5kK63yQANGB23JcUMHvNm9swkPsmHGN94Ly+k96KuNG65tiKnFtu1X7KpaKatdVw9s8Vox1ow3r7BsMsHTwpfP5V0N60dV9LQXrC4+2lOJIo14I7Yt+JmERtT7U854QBSZPMjqsPrdwep9Hh8tjZtxqUweaNEAXTwVoi5bcd2vmXjh4imUIkBML783yk4YDjHierBKc3nMrPLu7uRQyJAZLLoHGf4nM8u80bIIqfyKIDKFXk3A0+gGwYOu27eg/CtmKhR1Q1+y3A+keBBLo7vx/HOmN3XiD5Wk8IXwXcYTqMTlQlJDsFKuEw2SzeWPj5lNL863idi7+H2kYieTfgLaJeNmY8oC2fWPuUQD7wyHVH+UJm1sHlkOfBTO7QeV0erGUHbtJ0sG6DTxQ0VtywCEgQ67l/P3JJZ2i74fXGC3Tbf00RhfLXkGm8F4/JbTu3/qa7lEu29RKwK4HO1Bh/KuxS5Tiy8gI+uooToOm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tLLZ4w3kTKN7vVp1c4ee3cJnsB3C0FcDIsfq+0r9h4Mwby3NgQNal4eIm/vT?=
 =?us-ascii?Q?7PdXOMWH9Lg3vOgBEJPr3fDe/Ww72vKUTum9Vau94VDkUTJ9SvUxRcLxu9G2?=
 =?us-ascii?Q?b5Kct4P3+bISh85POY0yKyYOSX1sZWki8QZ0tUt76QkFl9I43jaLlcVBN20i?=
 =?us-ascii?Q?jtCshDPL/Z4cgp7/F02zfFfM4sHo6Xw9J+K2Q+pecaZlQZHm9X9dzjeX6mzG?=
 =?us-ascii?Q?SrbDONeMCnlifiEiRUzhVsjJOKj3ifrLjfA83cOKQIFleQM5d9/cwvwqU0Y0?=
 =?us-ascii?Q?OI0KwQo9eI5UkDIAYuXLoobjksBuiOHXqa90ex9cqQJhsfcEo7VEQf8Le0MF?=
 =?us-ascii?Q?QyqMMFJ7Q/P3qvbDZy8Z38nJa3cXGW9VqnsOlW3aBIm/MAYQlVMLcDQQXLCM?=
 =?us-ascii?Q?fqQ5yxOAwgvT6G4H+BC3a3wCbdWzmqkOEFabuflAGQ73S/dmZ7CpSXLwBSX6?=
 =?us-ascii?Q?/1IyjhZHdAvjsEnmoV/PZca7QAspvO+ojDI85VbGMxLfGWk5O5be8fubImzM?=
 =?us-ascii?Q?vBX5U612DCSUHUd2xDe7MqYlUraKASC1RhCIJNiGJc/gceIQmA1D5OcVt7x2?=
 =?us-ascii?Q?RUdcFe4Klgb2Y7i/OhMseFRLH+OX7FsG7VssIIBWRQxxCA2kqwVceQ8qju5T?=
 =?us-ascii?Q?XscDIwlRuz9nVhpgb8IxDeQLFEop1D4XAve+Csd4bSs/sq/Y8vLWmTgmTG0d?=
 =?us-ascii?Q?XEzux2RH781+8YtqUFc97M3Fz7i4lgRqgNf/CACMhpurRULGtVb8Kcj7sFn+?=
 =?us-ascii?Q?mHt2VOpta3E9EWd4K/Yhj3aiLdmbuSzTsdpnv773fGqRqHitRdf2fOVT4zFI?=
 =?us-ascii?Q?XFpEy5LWQoc/bn3T0L3AfndJIs+4T0QUjH+wCFMVfAzqZQlP15x+eZdbxbyT?=
 =?us-ascii?Q?SPCTMEAu2bN7nn88tFqMzlZppGOucVaBsfRkQjbUlYpxzqWqCPDlrWYDHJmg?=
 =?us-ascii?Q?nxGU59c+OVC/J1fOz1ThJQpPX1opT9D89QflBjOk/6iLxu4EVj8Lb8IBujWE?=
 =?us-ascii?Q?d1ZGfY/KS73XzS3XcsW3tjQBGl5GIVBgiEimbyRJLhFmuuPwFoIoX4jEP/Wq?=
 =?us-ascii?Q?/EUT7m9NXGGh0M04UxOCDCbWrQfbMhOlUEDddM6Lw7IsNtssC6QitldhUmCW?=
 =?us-ascii?Q?BqUERdxYmtQHx+o6ZarYdJhk5ja8MRGi2u09aWRvY9P9iTFw1+D76MjEIekU?=
 =?us-ascii?Q?4aB2RWgD1VpKHPJyzM1K0NK6mapRZc+J4IdserPm38ae9Y8YR5Pg1Dx1zLwH?=
 =?us-ascii?Q?Stj8pzBYH2Jx7hy0VR2ybnJ+IjLxQR6PaazKE5ci2Ivw5c4KTNd2bHD1EPpf?=
 =?us-ascii?Q?bs8mqlIqpLzLH58l+tetHOrq5trBFrfZgNhNCijWxRClKArVd2pHlXG5whYE?=
 =?us-ascii?Q?jXIxRofQzu4i89TdA2C7bj3oA0Vf6XG+855WAUymIjnvdD1369SoVOMxl+KM?=
 =?us-ascii?Q?jL52EiudUPEJzqU6TkFNdVrPBVlT5vrKzHe4xo53Y2/jJmyTnf1xHNd+fErN?=
 =?us-ascii?Q?VAUJUn8dSCGkDZ6bSX3iqLttGgqVKsh8baOVhLBbEeTWzMHI3XJYEpV1ztG2?=
 =?us-ascii?Q?18Sjebt53O/jvVUYWSmVtaX+YOBxLS7UsmbXSjToDXm5w1Ab8mGh8wWh4UfS?=
 =?us-ascii?Q?5Wj9XGcL0j+9hvgmRRCMu+CkKMeD7MUtq9Vfyao6wDlBdnUuS4wjvXKJMEd/?=
 =?us-ascii?Q?svMyY89mtZtMv639o8AKzaXyE2eVJtw+rx50wX8WUJ+qXKQP02JowOPJ8lJ6?=
 =?us-ascii?Q?J5VwN+QRGE1NahQot16P9ogghdy7xjvshXYqtX6kxuQO4tUE35Pe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f216c174-1447-4077-e300-08df5b259eab
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:35:24.5896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BtXQxwlj2hBrBvy8XREyrz+/5eD5+PVJzAVGozr9Ji8T+fNEoY0uExJTQqR3e0uyF/efeQlL7dHMnBE6xOKpDouYGoasyyUN8e/n2MYT/5kSGQvN3rpf198uuDJvcCMC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB244878

Hi Advait,

On Tue, Dec 15, 2026 at 08:25:27PM +0530, Advait Dhamorikar wrote:
> Hi all,
> 
> On i.MX8MP (Mecha Comet, dwc3-imx8mp in host mode with an onboard
> GL3523 hub), USB is not configured as a wakeup source (explained later).
> So, the glue's power/wakeup is disabled, and the dwc3 core child is never made
> wakeup capable, dwc3_suspend_common() always takes the dwc3_core_exit()
> path in system suspend, and genpd then powers off the HSIO USB domain.
> Every resume ends with "xHC error in resume, USBSTS 0x411, Reinit", "root hub
> lost power", and port resets on both halves of the hub, costing about
> ~2 s on device resume due to the reinit. I am trying to bring total resume time
> down and this seems to be the largest cost.

Could you explain why the resume time matters for you? Just want to understand
more usecases.

> 
> Making USB a wakeup source doesn't seem to be an option: with wakeup
> enabled on the glue, dwc3-imx8mp arms USB_WAKEUP_DPDM_EN and the
> wakeup IRQ, and the system wakes up immediately after entering suspend.
> I don't need USB wakeup, only for the controller to keep its state.
> 
> To avoid the reinit, I kept the controller and PHYs powered:
> - set GENPD_FLAG_ACTIVE_WAKEUP on the HSIO USB domain in
>   imx8mp-blk-ctrl (the USB PHY domains already have it);
> - in dwc3-imx8mp, behind a `keep-power-in-suspend` DT property, enabled
>   wakeup on the dwc3 core child only (so the core is kept instead of
>   dwc3_core_exit(), with no wakeup armed on the glue), kept the
>   suspend clock on, and set the awake path on the glue and PHY providers.
> 
> With this, xHCI resumes with its state intact, the USB2 side of the
> hub no longer resets, and device resume drops to ~0.5 s. The
> SuperSpeed side still resets, which I am investigating. Suspend
> current goes from 0.029 A to 0.036 A.
> 
> How should I upstream this cleanly?
> - Would dwc3 accept keeping the core powered when USB is not a wakeup
>   source?

I'm afraid it's not acceptable, especially for power-sensitive user.

> - Is a DT property acceptable for this, or should it be runtime policy?
> 
> Happy to send a series once I have some clarity.

I just post a patchset for SS port resume time issue:
https://lore.kernel.org/linux-usb/20261215111009.3748103-1-xu.yang_2@oss.nxp.com/T/#m4f60a6e2c8c002bd2ccb5440c5678b61f011e698

Can you try if it works for you?

Thanks,
Xu Yang
