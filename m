Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018804;
	b=rY3oV/4XtcacL9Nd63bE/9YcphzplDei6Q2qgmRzvNe2vSfX/MSNotnPcvwbAhpESjx7
	 ZWfGMs++Bi1u4Utm2HX1NHf8xp64bk4jvRvs2A8VTpX1YPKqNMu4uQCdbsoQr5kQzCTI/
	 pc1cUdC0meF3qCORCM4uC70POGQYgt/qwFMNCuBQEvs0Ak289HS4utpnM9+y3vM/9EDwW
	 ribZbZJZY4KjbPw/kVAoCf1SrCHsK+JsVPgVKA1G2pPn7BJqO1ri1ng8BijSvQWYQPEd9
	 suBnDq3Qbye51VdqNR3WmXLsm0Ws8Q9WymfmjmJPpOxJTUST3DBpxlNPVzvAAe8Dpqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018804;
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
	bh=x29N07Ji2nsMedVEbzyckcwSGQzPcIBnrILmvysfs5g=;
	b=EvZoDynptRCAsCTo19GY+xPaVAw2GxN9/vnl16hx5bNK6r6iBt2XemT3b2Acj2SkPrWE
	 95Yu2jY5bMu4i3HBgUo7lMfJC79zUbnguj9YBnELrkVAgTpszLcBa/fGJdnz+PwIu7IcH
	 QxEtZLl49vAwu0uiz5hxF0+tQX8iTsFRzMs+3Tu0uI1MAucrtTopHdmD8M9z1h86C/he+
	 GUBaOh39r8U5JY787RF64LJASCANdwiZT0LWGZanZWoIQF8e6LdJwdyYX8vrRcwcb7hCe
	 2auinE5MeeXgqZ9V5YxhvS2Of3RFqJM/178icQxEBK1XOA6ZWQNAZEwdHVelwNkCmIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n3LReB05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010000.outbound.protection.outlook.com [52.101.69.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C83606A327;
	Mon, 30 Nov 2026 06:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C83606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n3LReB05
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nn4NZcQqa7feIo46CH6VOe559/hy7enFpqaWcpkzC0b32idDk0AXp8C8ILrA6JKWjfGL4fxaOnyxuB6lmL4U2BYBJ+e2jcz9IwpyjnC2WAfL8eSDNNr07cH3+PpRPoL9kdpwNKuRLvgGusng6W8xxb3fbAtBPEb+64E872m8KJVlmnVPbzawQ715v/rWgo939/VGTr2CPMNqZywlddTMpVYgrRk0aqbN4kB0lxDGJI88G+PltT2x3svOF8iwZsLGYUTTiTaRtI5vbaI+971MGCOcrKpepznJ10mCs92+THH6ecOxSTpLYo2MMBNQssL7vO+08mNtBj23Kfz1+XREZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x29N07Ji2nsMedVEbzyckcwSGQzPcIBnrILmvysfs5g=;
 b=X6cmkSEwid9ECm61JbyqqwiyKyGyVo2sTxCmVT6tnrk8jeVOec54NQZgDt0hIQ5ZbwZyNk1IKZwFVYooD4Wspz/FQgKM/FAuIeWmlulisEFPLSpD5GpoPwaj0taFWpohZeWyY3edvqcS6ewQlwoxKlwHKOQ38ACAKQeyXytWVA6m6+tq/K4D1musVfiWod8DKXdhEx4n8GzKknQSgUDEoTQzkBYQhNkxycxEEueLRcSRBy/UsdZDL+mp0VMBm/98BH25/u/fcMDbSsmArMqFdR6ZxhTenzZD8+2l8jMD2y0T5uSlWdF5runU2arDUaYkOnEadY7uvKV0Gu/YUdu/Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x29N07Ji2nsMedVEbzyckcwSGQzPcIBnrILmvysfs5g=;
 b=n3LReB05v/P+50rAAH4hTXYdW7Bb7HSEFW4Rx2qKKjCh3CN+tpDh94nEwHs51hDeTh2J0a3cyJ98ojMX7UC/Aww4r4tiX+tyrKbOfA2G2gJIhC5dqGuZGG9VBAc3fX/LUnUgP+gquAzdzY9rHG/RL5zeuInIFmDQ0mDnmAbLRjFnl3OqpmjIs4OCk0zODGwh9QeL/+RBFheJPYNFvJW5m149iyDRi3oayfi+MSno5ijaS/K2/+6rCa6evX7hEwxA+FvzYX3STo43CheZW/f/cxr/bc+Q4DK8/B3sJZR/6gsnBpl+qG0u23O4H2QSvAFTT9db1CWK2z4jwodmzCQjrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DB5PR04MB12202.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 06:06:39 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:06:39 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Vitor Soares <ivitro@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Marek Vasut <marex@nabladev.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lucas Stach <l.stach@pengutronix.de>,
	Advait Dhamorikar <advaitd@mechasystems.com>,
	Peng Fan <peng.fan@nxp.com>,
	Adam Ford <aford173@gmail.com>,
	stable@vger.kernel.org,
	Francesco Dolcini <francesco.dolcini@toradex.com>
Subject: Re: [PATCH v2 1/2] pmdomain: imx8m-blk-ctrl: fix suspend/resume order
Date: Mon, 30 Nov 2026 14:03:28 +0800
Message-ID: <20261130060329.109698-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261126164058.2373605-5-ivitro@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:285::21) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DB5PR04MB12202:EE_
X-MS-PublicTrafficType: Email
client-request-id: 304167dd-3a30-448f-bcd0-f9de17c5d085
request-id: 60c7d98d-6de7-4a46-6c1a-08df4ea8194e
X-MS-Office365-Filtering-Correlation-Id: 60c7d98d-6de7-4a46-6c1a-08df4ea8194e
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	3qmQIBJJOcXaTXkBRmwTz5VEyXo/iEaq4ky90QZgyTF1b38TGJywCxXov3FHlAyQQo7omkYEHxcTKvgIdpul7dNpJAr+CIfYgEAlbRvICrMkMSp7pU6MUYz4P7cnsIYaywkHFra90g8ASBqoygmrLE4khbH+R9M3MWQsYCMtlXogX0kjxZJnXIJjfyeQA4Sx4OWkN+j+mlnIRMWVKuNS9AwRhoazH1mb7p2hdwHo7rQc3BrOeuOLM2NQDxKPqMsjNeJXxi1oFdaMlXTRrOZ37xgIxkR2yo5vJZbsUAI6huksCIGKto/15WMzbD2zToohEFkK2pXb7+F5kA+2bcoHmZhdQ9+0B90HSGuE/nHid7Eigz1+Xp7sfbQyq7BQ5zvtxpNtyb0esbJfF9E6kjzP74V4605m7QrlN3ttSUttM3c0hIiIjUCZC/T8wtzP37rZ5OUY/e9wWHQzEqWAW5rnJt2M59L4BEd3V6Tv2W+F8TiaCTHcBGhbF1pD3m+4kcGJJhWsOVwO581GCRsXt3t81sOAJJi/Fc8Yhc9Y0Lyi3GzWgAO+rTQLEAz3cTNaXfusU5isQYyi9Z7Ya2ykUUWNnMNF8ufGdU/wBF9sqb0jXzI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?izQ5GxYmVXc3EGuKBw1QtrFhq9R1P2kk44jzjcpIOf2mLolUSugeWmVo5WdG?=
 =?us-ascii?Q?oBHei8uJJF5e0iCmrlVg/h4YsNpssDCOKkInWG5kYsbPpCzRceKm76wZRZ3b?=
 =?us-ascii?Q?u6vVJH15o+/QIQR7aVNfFE3/XnlNqjyzHhzAlWaiXynn0WEJfW170qpDeFO6?=
 =?us-ascii?Q?dTam8QgK5QogtMR3WN9NMhGkvmdZg7SmsXp3TwtDPJiaqdcrlfQV4nZzFO/o?=
 =?us-ascii?Q?foLjMed1act8esmYkqQS682MEmRX7MXNSa4SblFPIRFa1kdIqMxUwH3JEUZj?=
 =?us-ascii?Q?g+IZG8mFSMUNYeQod0UXKbEC+VO3iKdw77042J9DB5ZCFWCiKFPXtiqzooD8?=
 =?us-ascii?Q?Vg7fZxcPUWHUu/4C4tTGbU/2HFDeTd5Ggts9TVdJq5v8auslsQD8P+zba5Kb?=
 =?us-ascii?Q?MGCYeZzxILDaeMRiwnp2CxW/vO20FeE+Pq7s9CLfjgzqCi+0M2sn+2zpaYml?=
 =?us-ascii?Q?4VzSkIr8MuMFyTiQ9KAm2WTxNRo2IqqGlR+jPnc7kWeKnBmi44jSYe2g3OpH?=
 =?us-ascii?Q?KsDZGjwoIHoGY9zcr9i3gLTj+Hmk2QvGmVXNSxx34whe5o2/ERrJEyseLeTW?=
 =?us-ascii?Q?WBtOqnSxMMJ5LgzeBLpXyAgSHBQgsBHDiLXWVevkBtEx4x7Zrc6hIKSCsWMd?=
 =?us-ascii?Q?6ZA7sLZLn6idXQcqAIUexZqme8OQn/F5g0Lulv6KqUeDEn9wtCnmSI2Svjnq?=
 =?us-ascii?Q?7RkLYn/uIa9dpgsfO/w2I+BKYCsFDactkdOk9qBzruweYkq4k/Mkp1IN6ymJ?=
 =?us-ascii?Q?FDCtR9bKG+xZpRqKJKkeVQaTpJg1jk8VLzeqRZpiFADOKqnVEeBba1V7fDWv?=
 =?us-ascii?Q?PrtngnjUV8lpLPhq+/w6xWZoIr9cl0UhPh4hXsW3K7ZFgAFf2NJWGk3aJAQq?=
 =?us-ascii?Q?gJaOBKVC5fcKLMdJcemfYJGVhqKZsxdJAgdfkQRsYvMpmL0jYXW72wxM2e9i?=
 =?us-ascii?Q?dlf68pTaquXZeJYwcyVBD4kLAMwzNW2VLT/UV0fgUvENm8/rLMnIhhTIa3Y+?=
 =?us-ascii?Q?JibEUok1Vvx31DjMd853EZV+GRHi3T2Y3Sa9omYFk3KwEi9gw2+B2LIMwGhU?=
 =?us-ascii?Q?ealt9XCLxfcAj2vLfqeX0D/cESNDQ9QOFQ8Fb/u/xvkNjQWNWAfjAFgebQTG?=
 =?us-ascii?Q?oJFxi8qgC4JG/LZ48gaML0bj/HR0hEXVvo3wiafMj8vNl9XnMp4ySUKh0I3D?=
 =?us-ascii?Q?EmdKzUfcuouUmzyvf85wa6LKGuaIH3fP/oP/kUm6SNFdR0FHBMQZNng86PTS?=
 =?us-ascii?Q?JJOfF2JTXlBaHvzGb0GvHFRgWyJA4OwPa7E3T/yJ9EiYvecS7P8ncdRRkAnM?=
 =?us-ascii?Q?ku6Q5SkkntQk9lE0bRhSEsfXeyHuR8PC5fEOVI8p1PJZw974UJA45TsJgRfk?=
 =?us-ascii?Q?mxzOYx+shr6KyIvbTsjZBEZ7wsRdtriXWNWIb9gDJnxtbBn8TgzPEyuA81ca?=
 =?us-ascii?Q?GW/YO+dnJTXqNYCpvshZmL7BXQ08+E7QyImLW35FTJ27ouNKu7OzSDnRp0wT?=
 =?us-ascii?Q?p5ctAMXpG3RrTJen34wwSVCx3i6BJfLOSV4TtiPsl7A5c9fNcvkikTLBrYt3?=
 =?us-ascii?Q?mZAXgOqRJGpk0IYRH7T+JVn1glaCWS2wMcIsYYrv1WDXH0saMzbi148Rx/6I?=
 =?us-ascii?Q?UWekLMvOBeRtSemXKd2vN1sdRTMOuK/LNCda/8uwaQmrRrzoWl0ZcUCEf0fq?=
 =?us-ascii?Q?i7o6m+iTaYHjwtwIwKnWfBaP2GObUSqzBjiHgx3eOE9oW3Nfi+lzTAHk59jn?=
 =?us-ascii?Q?KGHlPhzTV6gtbxkHc68VqOH9nD62fv7QUjhIQpjMlESXJXlPjRwO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c7d98d-6de7-4a46-6c1a-08df4ea8194e
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:06:39.7909
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ujgQuS8w6izu2RO9BE/rE0e8PQ685FB2oNrUv4JwKx6HAmadrOkms1BnJw7de7t+r7Trf37QxKoKzL1f+ZGuKllrR/3DnBxSHoEMVqIsxUhJz9fMt7qX18yzODO2nlm8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR04MB12202

On Thu, 26 Nov 2026 16:40:58 +0000 Vitor Soares <ivitro@gmail.com> wrote:

> From: Vitor Soares <vitor.soares@toradex.com>
> 
> The GPC domains behind a blk-ctrl are driven with runtime PM on the
> virtual devices from dev_pm_domain_attach_by_name(). Runtime PM is
> disabled in the noirq phase, this is why the ->suspend callback exists:
> it keeps the virtual devices runtime active, so the runtime PM calls in
> imx8m_blk_ctrl_power_on() and imx8m_blk_ctrl_power_off() do not fail in
> the noirq phase, while the genpd core powers the GPC domains off and on
> through the virtual devices. This requires the virtual devices to resume
> before the consumers of the blk-ctrl domains: genpd_resume_noirq() of a
> consumer calls imx8m_blk_ctrl_power_on(), which accesses the blk-ctrl
> registers expecting the bus domain to be on.
> 
> Nothing orders the virtual devices in dpm_list: they have no parent and
> no device link to the blk-ctrl or its consumers. On i.MX8MM the VPU
> codecs resume before the virtual devices and the CPU hangs in
> genpd_resume_noirq() of 38310000.video-codec. The system never resumes
> from suspend to mem; with a watchdog running, the board is eventually
> reset. The same happens on i.MX8MP with the media blk-ctrl, where the
> CPU hangs in genpd_resume_noirq() of the MIPI CSI-2 receiver, and with
> the VPU blk-ctrl when the hantro-vpu module is loaded after the blk-ctrl
> has probed.
> 
> Add a stateless device link from the blk-ctrl to each virtual device,
> bus domain included, so they are suspended after and resumed before the
> blk-ctrl and its consumers.
> 
> Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
> Cc: stable@vger.kernel.org
> Reported-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Closes: https://lore.kernel.org/all/CAAPs2HTo=4+AEw1+vcU6c9vt_O2BfF+gv3FFvx9G3KLLzCOsHw@mail.gmail.com/
> Closes: https://lore.kernel.org/all/fccbb040330a706a4f7b34875db1d896a0bf81c8.camel@gmail.com/
> Suggested-by: Lucas Stach <l.stach@pengutronix.de>
> Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
