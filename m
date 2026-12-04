Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381033;
	b=YW0/5qjMmxiy32GFIq34Hin25J6gRw9HT1T4fg/0e7QX7Vd2U+ti3aJoqFkoy9cSnVWN
	 IauHi0r8QUmc5jdkQZbKSQ8t1a+fxJdM7tRi9cxR1U/LMvSWr9z+I7I+mmkMD/RQvuS1a
	 vSPSCpYVerRf4f1ak3cr1eBbQ3JwEa7+VOPGi42IY2Ad5uIjdR3ry0upNZhICHaAnPYiq
	 21mBhicgVY4kBXMTB8PjBUqY/uAYRCD2nJgZAcvKnZMg4nm4wdUd1fcfI09np9c/AURrs
	 j+fm3NoIZ+CO+ezTtPS1M7W+tBvZe/nD5MWovhKz9Z3Fob093L9AorsTErBoVJQ2MHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381033;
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
	bh=nWlnFAfBOZFZAjD7Jki+l83sIMLTI1PTsWSR9YbmUx0=;
	b=KSDTUc/WvPcF07kFpd3ZXheBr5FM/mgSfK5M21EBrt+KTgXAXAgsdkYCQOhxvVv8/4as
	 91ETS8Wo2oupXN8I94rJi+L2y3BgC8/jEintKdb5wvUwvXQw36KXtvb1ONWgmSckQ2XIp
	 hUthU1fNl10YU/a5iB/khC+f9128XByU6pEo9jmfLcDtLRjtt+At0vNzZuAYwzLWUC8q3
	 pDdRqy8zZ2SaFAY6JnxOzdSId6waXKAu1ymemHEKyaHIXntZekEOhfsTzbWYkU6lWgKLv
	 nhcio4kbV9zh3/xHWORXjAl5aC1vL7asmeVSn+gO6gJRnLb30FxeaQ46TjiXpyCaCgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nAn1ZROD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD25606A332;
	Fri,  4 Dec 2026 10:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD25606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nAn1ZROD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LHs0wzvw/GuD0dtEWnUqfwkEi74iNuKc19AKvCQXUoThNOvWeALBqvNbIpSuH+V0ClF0dhBV4ZTw9hCpv+roh/tT19w1qd9dK7FYucXBZCbzPYF6zTor8b4OkWxL0thwEEXtAx/p36ppLwbFuqeLccs8ZOcooohu+y6+nmBU4d9IARgbty02ZHmcQsr+Z7wNq2r2Dhq6KAw7oqcbtR0pJWDLv9JxGnBvJguW5ECIaPzomU0ryFlU78Bw+dVrKIt96kD8/lv/Tp90cUKVPSu/Rvmomu0YMyu3a63O7wOy29EeCv7lzyizLta/9L9Tbzi0Q3Dn4IHBon8dVjNMYuQAbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nWlnFAfBOZFZAjD7Jki+l83sIMLTI1PTsWSR9YbmUx0=;
 b=BLXx9H+fZp2XuZNVIH6BpPkURfrJRxLlEZxu7N0PK22HWN71Djx4S2kYJKBWpXdUdjESKLVkEuLZQYu7CdUygz6bVshLak9lQFdnOTlV+6uh33McIOYwz3nRHwsZiXxdX5UdUfKLy0n3vUyrUb/DixFpTjU/FbP/qOy9DZj9Vsme0VLrw7ntalU0UWXuhRtfWc/128u9+zZ/gTBVpy923Z6a1Ngpcx/vPvVk1W3E9j4DHHVji70cvuGiJeGX09kNllzRrR2Pb2Ss8vMjTf+gbzlu4GZyKCMQZk//t/zno99RHTvyNRMhELl1F3VWgAqJWuK68K6QSQdFmPYrPfpv2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nWlnFAfBOZFZAjD7Jki+l83sIMLTI1PTsWSR9YbmUx0=;
 b=nAn1ZRODYZBp85p9srf6o2Ve67QyQq6r8NJTIEZi7lzvNfoTAv/MXQTJjkb6QYkEJgv0d3jVW7U1D17wlbnGp6Xtopog4qldoyzx0g/G92JkgRm1EzmUvfB/3x1/sBuN0LB9j25dTJKCjdpK7zTqSkAJovxvC9TjLfSInOQQpV1pD4dDSAa+O8/TiLSwwyuYeUiMEwSdOQHbyilAlpa87+D74baw5HzAw+7fwCSxVw5OHz182xw4htWE1xSUxhrgi0utGa2Po5Qq0V03ucGFSLdj23LxE0WHEWbYKEhsThgEiUHR/lqeLsNUjHkU0CpCiXCdokY+5rUn/IEnjgamXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVQPR04MB658120.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec
 2026 10:43:47 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:43:47 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Date: Fri,  4 Dec 2026 18:40:27 +0800
Message-ID: <20261204104028.481205-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0005.apcprd02.prod.outlook.com
 (2603:1096:4:194::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVQPR04MB658120:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f0d11dd-2a81-41d7-9a34-985d5fa7c876
request-id: 95c06efc-bc1c-4fe8-aab2-08df51f379de
X-MS-Office365-Filtering-Correlation-Id: 95c06efc-bc1c-4fe8-aab2-08df51f379de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|19092799006|10067099003|56012099006|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Px9XzRxeimDTz9RK2uQ5J53j3SzWTcUWfoMLehwo+qLJW5pwSbnvRD/5ayED7HKhIJ8d+HwqJB7BiUzSPiXLRgH2CEiiT3x7XyOoWyIDvLUY1rkqOXjqq+1K7lqwlnXC74WKsQQvA93hMDKpxoChoRRNyH4XsbGoOhsDPa9cFsefRSZmcEDDAVoLcVps+xZnQzeuhSmau6BSb0unvlwbqEdoCVmzSeb/9kNmD2Xc+r7o5n3qiNPzxMI8m70d4baWERmShd9djD5YAqm53NygTxvYx1CPfY2o/c6nS1oLQH7aIGE/V4BEzx2D8gwurKd6CMBHU7cUcyfu85nBMOXt3c3FDmy9xoLtxaBCe2mEJtXBsJqeCBbpOKh3fb63r6L/btoGyPsJtgz9gVMSPNEBU47rdCsE1/WrfKslvp7gNWmiMdGI4UWlMsrnxN0KXKyUC2u4EtwvIfluTvsnNm8TXsf6FYMSVZxEdAkKXgYGbcNAl+tznhuA3+qcI4eTeYQNbEqWup5iEc4dzLmyAStNKeiBXvDKjG8L2g6QlG1XuRI+GaKV6mijnnekqODnhz13G1xdZ6nig3/nGIffvCBrvkWS5M7MfMlvfhw1meizax4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(19092799006)(10067099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8WF5gTQitAnlYqrsLUV+P5cnchfYd6A20qqHJAi+GviUBZkspOhlb6wTNseB?=
 =?us-ascii?Q?ALAsSR8LIIS9ICqn34NKcjVoJIkA4Qn4cg2KGTkl1cds2tMsQ+OILOrkZdM2?=
 =?us-ascii?Q?atgWqtWhVPilljoUBnJ1eceaGDA8H1m0nY+E3juFLBOSDzRsqY8Edcq8e0/z?=
 =?us-ascii?Q?ipP3yj1oAE+HyCzb+RQC3J3yubVC2smvADtD8ysfrTLigy2XIO3ZTAYlG9Hc?=
 =?us-ascii?Q?1lMnAoaYdxK5ZheD6q5AjuaruGZxIjVcA058woCF+I9dcXo8WzIngz6bFk3b?=
 =?us-ascii?Q?FwV2O5gf/VEvAYaONLVmcTW47cIEoFlLftXjl7ED9cDcb35ZeaO1vtWYGEkI?=
 =?us-ascii?Q?ol+cOkKwJ0USmfHa3XzAXc9u62Pzai++n4lxMhwqwWHIO3OSNp4airkWxeZs?=
 =?us-ascii?Q?MrwK9qCdIt0eyKY64hKucJ8pjF8ErRdV6lsmo7rikUMTMjg7GVQGaz9ZhXdZ?=
 =?us-ascii?Q?aRVlp9k1Yh/VvN5aHpvHKqHr0foaAvnpdyRF9H5KXM5qcohbIxC/hKZY/i4q?=
 =?us-ascii?Q?b/Ur4bQ5QGB8zGQLsFPm8LKtV0zIETXYXQLvWWuGsV5lZcr0RXkrh3Q13rsQ?=
 =?us-ascii?Q?l6HuO45zchKdxQnZwfUc0gMbuoFPBCgMm6V2Xb5tTOa18MOIYXVzbox9k/x3?=
 =?us-ascii?Q?9NQBaa7pBOO1ZC8L7UzUL0ma6iOyolhmqANaKRymX7XI7bTtakEZu2+2TuIY?=
 =?us-ascii?Q?KNgserVGMHYh5S+8WcrjMU3I1VaDNK87FBxwbsCpEdh+HETZISBnpgNoBWc5?=
 =?us-ascii?Q?5EEiyPTgn9fCCBCgp1eaRjPl6F9fXmaEL+prksq85qI3pYFq5N9RMeRAkIaa?=
 =?us-ascii?Q?Znv7B4Su9Mu/dvqKVwZNi8A2T5SNkP0xpeSGG1Eq2SO0l36gV/CcxoTYThET?=
 =?us-ascii?Q?IGPjfh8KkiQnOCeggbzTQUS+BFNFOhP9MfVakThtZQvjpCFpm/czQYTNvQEZ?=
 =?us-ascii?Q?oFLf9vlpr2wCbLvflLinHg/b9c5hQb/Fiod5eMa3MScz08aBxoG8Q+kAiyie?=
 =?us-ascii?Q?ZeFBrparwJe7f95ltss79mcAjguFU6EjAJgwSujom8YjbcCfK+IyY920SeF0?=
 =?us-ascii?Q?9h2NZwZsbN0MynSqZOmdNFso4EtPEJDqa57XasOu4hONVQrIPNVw0GWwlpXI?=
 =?us-ascii?Q?OyZMIELAeIZf1A9PT3u+UUb2Vw5QtdmtEmTPmDtRoUoxDpczAtTXFGn2p56L?=
 =?us-ascii?Q?HLZEXR3tZyfMsjQ+5kCENpjtXon0TBCnoHNgOOL3RFdYRuT1x0h4PlJ9ilgQ?=
 =?us-ascii?Q?PCAOm+vZOhmDmHcGwweIiLBqoQLj+OBDjTlnQCmudISCycFi1OaJ82QwZ5aB?=
 =?us-ascii?Q?WesXIu8+Vz1reQtDT7DQ27hGoUPOHXqCt6B+Ueh9FrFDxFWKhWsC2HheT02M?=
 =?us-ascii?Q?/LN3M0PdYPAq0NBRYacrNkD18nXl8mwZDqwfecgI6AtCrKdfQJ/e/XFS0aWF?=
 =?us-ascii?Q?E+T+1Ylfy+PNRuq1e785/b6PpE2fdZL7gPKnZh3fCui3qb0vt02jwSrOKEAi?=
 =?us-ascii?Q?WChtruew7M4skhr4oL7ruk/NuKM94CbEald69ypP/DSWM947tWsvqH+Ap058?=
 =?us-ascii?Q?F0YL26a+PMmpxLO/+TaMDGKlOAMEg3PSv4UYTOCNQcuAp6zdkDiZWC9Esaq8?=
 =?us-ascii?Q?kUbazxZ69L9jHFcMIv/UzQabsnHDqT5oto3RdwGvNEiLMEAvUXfyM73SmRoa?=
 =?us-ascii?Q?Yal3i90/fk8KOt31qjGMNRh/DRa7EqMv5PX5bRsgt/0GThSBwkpOcsNcql/n?=
 =?us-ascii?Q?jJLMlMGj8DHefAqdnxCjBWuEj/7poJmoqpsGTwJ1tRMdLrf+Ax5J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95c06efc-bc1c-4fe8-aab2-08df51f379de
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:43:47.5051
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qH1NRb2RJ3SroiL645Kb9JypHStm4lZaOUIlxozDCFqNCNyGHBZ/k1lTQZXZt65v3d6EOyneSAzoh9MqPtp99jNZ6mNMWzYqLPYwN5YUk7aScI3CRdMXHchRUdY7jDeV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVQPR04MB658120

On Thu,  3 Dec 2026 19:54:21 +0000 Lee Jones <lee@kernel.org> wrote:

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

Reviewed-by: Peng Fan <peng.fan@nxp.com>
