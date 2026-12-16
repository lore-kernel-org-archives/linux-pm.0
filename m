Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414078;
	b=RTU71ppHIioMaV1Ke69BnhvI9B9iL9ltQqU8dNarlr2NTXQmq5SibRSJnUFM1xJ/K4U3
	 igdAf6fIqzOYIUbetTjT4EUGQSFXOl1UnERemEhdA8aSK2oejheKkS2cq8zKWOWRAvHF7
	 3IOIZ1s/KOpzuzv9aLFN5GSTciBZ8zWLBr/ng+DTSD6vhXbuURiypNPGbXDpAv/090CD+
	 dEEf+qGW2yiHc4UpMDZ9vg3/iSdRAABJ72bJECVw8ShjGlsxfJTbpVQ4vlpkdAAiFBDt6
	 vxgTKgMflULsbyztHfN3ZFwTtqGE4SIxHDk7VJ7jmoKQb0tq2Pv3a3Z1Vy0RPgihIZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414078;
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
	bh=itsbewt4EQlbUjiEm1naAMTDT18BEN7/8vbdb8NVJNA=;
	b=OBgyc+yTTrfHYeYNsksAS0Tdapu7FIoGogD0RIQ4KBgDpA2fX8vu8MTdkRUcbL8C1H+N
	 7QEG4384pejw0Fot9usOhU/mgzOy3vRfI4JYix7ZS1hl0lUXY59+lcD4qp6nZdze35wOI
	 w154co7hUPEOHzCWr+UL44lmfA8M2evVL8dCZJSJ6KmDCg1c8XHqgekZ0NuFFsRf81yQ7
	 SoSknz2HbsisWqdLRjmkgvmw7nXaDkol2biuu+Q/uryUuN84bsNgq7k3lhE91pCjApaMK
	 v8jt7pe6g7zhTmsXPICkqObwljsJOiwzoMqEuvB6by7j7GCULC47VI5EVsv3H9QfDOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dxuLkIOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013024.outbound.protection.outlook.com [52.101.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15FD606A320;
	Wed, 16 Dec 2026 09:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dxuLkIOA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ixt7m6OYoKeePaN4x5kHUmrrCOZTPK5Ybnovp3qpCWuILwsgJWvCal77qu/NMeyPpiu/E+Qg2aSD6ZhGfYffaZziWUuN36QDSNF6/nDXrYuKLb6Jh6UkByY/smtL1qRdYbS53Bp9JhPHhYIUAhZJ+/Fxu5M/HZGwxAWcehC7ipFzShPpLUS/lZq06Oe6q1sFe+GtMaACsWW2HvVDtxPXm96xStiPa/nmw4tjGgLa3STCzj8oNNcdpizAu/98bdO7IicwyjpMbtCCxiiSPK30wV73Q6sensMVThIEEYuQBZKUhJdLZHYu7e+RxNJmaf1V6e4I6xsmMwUCxNYMU+Oa9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=itsbewt4EQlbUjiEm1naAMTDT18BEN7/8vbdb8NVJNA=;
 b=ljxAkpSqJ/VnWOCHeX5bB+7XrkQ1sJY8e7xJmPkyPnSj1tt41fc38TjL7Qe1jcSij/4b4uJhMGQIOYC+C3y8eQWwurZv6eXrjBznoFhKhddFip52reuFRkoIG/iMrZmx3qwbwi67NKXFPPVo9A5uknKwRGNz9P+VXWX5JubiNUMKUhUsQD9AMAGp2uvOh+V+SrTuDC958rEKj7Tg5jU1i5pBVEd47wde0Xckdnw4H9vTAMgKe/IpW111LnaA1nMk4bEZ1TaaWM2MN59A4eBh3oP2Jo6K30hpGOELElaiWlmk1S2tcnuoI0KjCFuB+zwyad+9Ey8YMNO/HDp6eKtVVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=itsbewt4EQlbUjiEm1naAMTDT18BEN7/8vbdb8NVJNA=;
 b=dxuLkIOAgm1XoaXKIEgD2tAscAjnK7YHJqYi5jnwemPLw4xseOPq+aCNPG2VyVlFDsZH/sWc1e6NxPekpu028A855KISyj2sc6Tx7G7GxUithLRqXk9uNvEy3Buyx/JFbQZ2mmOp8sDEqngGThALSOq3ytumEgWGhRNGxeStbolrOogV7+VNEacykmQP3w/RHA+ygYVC7s2L1QmuCtHxJ2aVrz1GeMivQtW6WCLNmGvt2QHsxZfcaUTIK4Zm4t5sQ6sm1Q2G5osgkBzown+QblztS7VaQRagnRevYcP3PibQSuqvDkDXg+LmBAyJRkicarIiVBe+jnnTsr+C4aenMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by FRWPR04MB11270.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:41:14 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:41:14 +0000
Date: Wed, 16 Dec 2026 17:37:56 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, 
	imx@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@nxp.com>, jun.li@nxp.com
Subject: Re: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB
 wakeup
Message-ID: <hyupsenwjjrdlhjh3htepipq4pugzga7443jmbt3s67kbtc2dj@b7zng3iq3d2e>
References: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
 <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
 <CAAPs2HT39TyaLJZ=iYCc8V8Zz0dabao0VejdhdyPBmj22hBJ9w@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAPs2HT39TyaLJZ=iYCc8V8Zz0dabao0VejdhdyPBmj22hBJ9w@mail.gmail.com>
X-ClientProxiedBy: AS4P251CA0030.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::18) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|FRWPR04MB11270:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28ec4b80-434a-43e5-b180-8daf8bd953d3
request-id: 0c6db481-67c8-486f-e1b4-08df5b58b9f7
X-MS-Office365-Filtering-Correlation-Id: 0c6db481-67c8-486f-e1b4-08df5b58b9f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026140227099003|261021123027099003|261009223027099003|261026121527099003|261022105027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ypuvWM3yObbBc8TjExD45Gnl8m1tFBsOfUiFnZSXC5gplRAYWPCq3QEK7PZsJxSsxY+cbKZVT20nS8qAkcacs6qY2fNWZLj2dldBx2Dlg8+Dn6z44vY2/3Yg2tHYTCmRugU/51JlYakLpiO+4RuuzYyJv5I7WXOvPsjVBw5EauOxIQZyx42kbt98LnvHwilrdQRkIW3yJ+YrVMBJC+b1sN1et0ittWfczLJGMFFbsqWB8R2Olw/ApTi+8/Irz/cT8qNQrSmIHlh7FemDORH6NhoQUk5yxGsgXWet7D7xGFE/XPTjYeCUPWkXpz+XYeO1TTwXewtXy2nQc5/qqVOM1jL10xzkruvZxqvuXiwWH9wBj7P9aHV++xNSD3qMvmmQuX/uLyv/dYl5yYbDwxse4XmvYM5IdxwntDoQ7f3Qq18dFAYex2j82vn3Omz5JIdpi9i3l5Lmi0GMnoMOPgKG581gSpU2hxG4Wob/3WQ7NJevNATPJQLp+/FqD80Kuhspw3jZhrxmc9ODkj5vShEapE045az6YkEYFSm7UCWqT49ipvHl6RfKjvLb8dWZ8Mq/YJM23mCqOYFutLnmFePYwFzvlgEKxcBkAGQncC0cYFA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022105027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NMao1h6GiJHozY1FVIxuhyQmzbyls9cx4jBu54fjFrPxG2DAV1m3W4swJjyR?=
 =?us-ascii?Q?z+MMIBsKexmtMXrm8eZgrgRfhzglA+pBX58AiDz5V2QJKrV6GFXLweJKH686?=
 =?us-ascii?Q?KHbMaY0MQn/8kXlTw9qyOV4aGytlbf7KD0SedT+a3kFvUVxAaYs6SKe1daXM?=
 =?us-ascii?Q?hIp4ZbAxngcWcvNl477S5UwDlV8uoOtFt8qq0ht9d7hX63U9lzfaz8ABtB93?=
 =?us-ascii?Q?zTOWFeEyJqBF81He+KFuAa6zzZAw5cet2+qJnD+oR6nEb6GAkfQoA69FY3qg?=
 =?us-ascii?Q?7cNQtvV2WBCDKENKWOautefkAeNfVH9KZdvDxLdsJ6Ug7VzQJI1OrqISbFrT?=
 =?us-ascii?Q?xvz/cEv8EmdREinuN1OIrgjuhW55AOutKM+VG2r8NSWFNFs4++NJNqecqzJF?=
 =?us-ascii?Q?1oyJz6WWly/gGLOCk45CLgs9knTjAZPE2uyH8homphxfIlxL52uOuKrCJeE0?=
 =?us-ascii?Q?8wVn4PUC0LDjba8tRk4qEX1E0Jcdn0SrJKgsBvPhgNwxjE2Rrads4zfP/1Rh?=
 =?us-ascii?Q?ucNoBh2aQbgg/HjMmg+B77gPrsiiGYViFlxcRyz0IELvTiQNLmDKP8d1vs65?=
 =?us-ascii?Q?at8fVxJLb/usWdA2mFv+QVlQCHIzDyW2E9+xaHUA0pGEtM6yl8klndKmdNQq?=
 =?us-ascii?Q?wrR9ApxXmN75Eu9TgZpLTxVXTbtgHDnCI2US2b7WG6Ue0OzRSDEvCh3z7Pw5?=
 =?us-ascii?Q?oXYPt/yNduH4eHYnL4HtciGs6zsiNfNPztPgWIjFbKYqNWhAFlhrK3Io9lha?=
 =?us-ascii?Q?ifwQBeDwXWXy1e8MOdy3gfPwtDWk8kxyQGqRXmO92oiaH4h+gX6ypq4t05oM?=
 =?us-ascii?Q?Cjnn35oEqVFCMyTeVsvD1WtUwATHkfqgGtwjZfbzd0sKk84JHeTxpKAjHLMI?=
 =?us-ascii?Q?HzH8J5a4lV5yUNpx85m701hH4uhUncWa4bewFVu3s/OoKmBD437iBy3l9J7s?=
 =?us-ascii?Q?RKCkipE/UYJQpB8+hLy2svsY8kM26P3axF0uTG14YaABpDt+1xA64lL0tsZs?=
 =?us-ascii?Q?LJ5RIvKTuPD/Db5Px8D1dfY6ap0cvpKR1e4Z2jveBOFbXdIrlO8fma9WUT0P?=
 =?us-ascii?Q?qfp0lq8Nt7Hn4odY/dTuFPQ2ZiTUJ0LbMnAiCPswlRkIRrnSx0FdK6jDFLM4?=
 =?us-ascii?Q?eiKvve3+b/zUSllEKjfkSSxbFRYYfNTC73A/Rcpn/s0bwriWPMigwZFGfbjm?=
 =?us-ascii?Q?MgWQ0PxFY+NBZr9K3wOAV6fGOaXgA/9HimZCyiZZqPB1rP/ihCnYq7vY7h6j?=
 =?us-ascii?Q?7hAyQWzk2RYtPwM7i73E9ZPcePSzx0dSZ5CX4+Xf3tk2XD3FuYGEKwKsq/B3?=
 =?us-ascii?Q?BwEC4RJmKLXFfiJugFs9KKbWAPKw4G6qgtNFYdOVJ02aNvXJ7l49nC2JLS7a?=
 =?us-ascii?Q?wDyXXzdt0HJc1Ckl1icy/30xNsx3p1Gdh6dWiB7jVru4MCmXoKZ0WgWueBcY?=
 =?us-ascii?Q?RB3wY4wWBlm3Y+xjHmWoGPFkh7bGh5Ih2bUH11oYWNeiqbu4BwoM7ynyLwac?=
 =?us-ascii?Q?RGz68jKKRW0vwMkjyYaNcAT3cNgvfks/TLi/uAW79S3Gc7cNQyUys5u5PbFu?=
 =?us-ascii?Q?kQyT1Dk72bMqn+hbbxtwOCWoizliihISxYN5WFIr+D7WygSd/954S1ZniwAq?=
 =?us-ascii?Q?dQMcvZuXu36IPtWqAf5BgVfkTVomSLzkvkO7bU0lCvDU6M5n3bJkN4bH3FOD?=
 =?us-ascii?Q?5cr1PpobdSelltkL0/x9qGj2J8AYKMJEup/6fBa1llQ/IG9Vy6W92sXKaQSp?=
 =?us-ascii?Q?LfvImDQL5wK8aH8jvSscOm1meNoLdBTSyRYjKxcukVQIF7ZIJgDE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c6db481-67c8-486f-e1b4-08df5b58b9f7
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:41:14.6520
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fbhXYrsW9nccKEazvKfvv2RWrYqoDoSHM28HNmTOIerrlZFaK9tjMqpY3ls3W9kk7MGM3eoW6SFxTn1ET5UI+0By7EbNIm/wneZBDW971ML2i5SS37sIJl1HT+Rpf+SC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR04MB11270

On Wed, Dec 16, 2026 at 02:02:43PM +0530, Advait Dhamorikar wrote:
> Hi Xu,
> 
> > Could you explain why the resume time matters for you? Just want to understand
> > more usecases.
> 
> The device Mecha Comet is a consumer device, so ideally we want near
> instant wake from
> deep sleep (think mobile phones), the USB reinit holds back the wakeup
> sequence and causes
> significant delay.

OK. I see.

> 
> I timed some runs and you can observe the delay (in milli-seconds)
> run  thaw_ms  xhci_ms  usb1_ms  usb2_ms  hub1-1_ms  hub2-1_ms  ss_fail
> 1       3226           0.7      136.6         204.9         450.0
>    2864.2            1
> 2       3224           0.8      137.0         205.0         451.0
>    2867.0            1
> 3       3225           0.8      137.1         204.6         452.2
>    2865.0            1
> 
> ```
> [   80.208663] xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS
> 0x401, Reinit
> [   80.208680] usb usb1: root hub lost power or was reset
> [   80.208684] usb usb2: root hub lost power or was reset
> [   80.483189] usb 1-1: reset high-speed USB device number 2 using xhci-hcd
> [   83.015586] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
> [   83.134731] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
> [   83.406141] OOM killer enabled.
> [   83.406148] Restarting tasks: Starting
> [   83.407259] Restarting tasks: Done
> [   83.407336] random: crng reseeded on system resumption
> [   83.407520] usb 2-1: USB disconnect, device number 2
> [   83.407774] nxpwifi_sdio mmc0:0001:1: bgscan already stopped!
> [   83.435375] PM: suspend exit
> ```
> 
> > I'm afraid it's not acceptable, especially for power-sensitive user.
> 
> I understand your concern, that's why I propose setting it as an
> optional `keep-power-in-suspend`
> flag, similar to how mmc subsystem handles it. If the flag is set in
> the dt, the user can bypass
> suspend for dwc3 core and PHY, otherwise things work normally as they
> are currently.
> 
> You can have a look at my commit based on 7.3 here:
> https://github.com/mecha-org/linux/commit/a59c1f748b1c4d0fc23931129eaffdbc45671b49

OK. It can be the last option if the issue can't be fixed properly.

> 
> > I just post a patchset for SS port resume time issue:
> > https://lore.kernel.org/linux-usb/20261215111009.3748103-1-xu.yang_2@oss.nxp.com/T/#m4f60a6e2c8c002bd2ccb5440c5678b61f011e698
> >
> > Can you try if it works for you?
> 
> Yes, it fixes the SuperSpeed problem here. With your v2 series on top
> of usb-testing, the SuperSpeed port is reset once right after the USB2
> one and it never disconnects:
> 
> ```
> [  252.719582] usb usb1: root hub lost power or was reset
> [  252.719595] usb usb2: root hub lost power or was reset
> [  252.998286] usb 1-1: reset high-speed USB device number 3 using xhci-hcd
> [  253.258639] usb 2-1: reset SuperSpeed USB device number 3 using xhci-hcd
> ```
> So kernel resume goes from ~3.2 s to ~0.8 s on my board. I'll reply
> with a Tested-by on the series thread.

OK. Thanks for your testing.
I will send v3 according to review comments. Will add your tag and Cc you. 

Thanks,
Xu Yang

> 
> Best regards,
> Advait
