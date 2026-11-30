Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796007951;
	b=kzMiOMZLW3YtZkDLymDWpguD3Q+PGZfUGm8RTcivURs4xGwyEiG6Q77yg9b4eyCZIrL1
	 rE42kQW+GbQ9uwdkkTeO0E3X+zDQn9XbDJtEkwXGJFNB/iwGP7r1tFHyt1F0wnsu8/cNC
	 60zUoGpfdpZNzZ74kpIKAOUfkPVPtF613Eo/HcXTlQjxvx7+PoaBjphOZGDoY/Ec6cFpE
	 dGqIBXwemRu19EefENr+fbaWgTWE4TeBWld/9KUMQP3m6kndFDMP5d90zOaF2IjnmF8oX
	 qLXEZCXf1HZ6LZnhxYBh4l+Uso7eNut7jP7194AsEGlNhvEoYzuSeqkZoZQ+PKgCVMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007951;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=pktaUYNJIdREiGzTWU1/4YUGJDDa/yI93BFImuCgPnw=;
	b=Yhza80C4KicNpLYSvQtILB3ZtO2QtE7F1nAX3QHQfvL1VtKpAG3d8Cca2my7X3NmVtNN
	 xnyFqtBvwnLfbQyJbLyw9AmBKLtCRdNNymvZqO0oBtFJM7S2t1j0L/g+vmRMHM5uUfHny
	 FjIAOO7YqQNfaDPd9l7fWJ0d1DR9RjgebQZ8mNALifJL3pEQhrumfenhSWLMJo4X0OQ+a
	 mpryvxjupjT5LLCydemMpoM+tErf2z4CxBgTIjLd/QEeCoYwh4zqbPs2iA1IUdyUSQZS/
	 mqtOlqpzLzwUh6up+XRrYNXrIiSS+K3ZuAarL+GHC008aYxuger51NJYpHAnp/KLk8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L8qB1Pxd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.13
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012013.outbound.protection.outlook.com [52.101.66.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CE2606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CE2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L8qB1Pxd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DlX0rOMGNBMH8YDYFA4r7WX6H1tagItbdR82uCoOWpFKc8qpy/IzJUC2jON6zRnT9Y0mxHC/rqHzWyLT3kA3gjgzO5TBcPQqNpupvNmwR5I4uGyJkPfD3EDGymIxfMjSzw2JdEFbtF+wr6FhAaADtaFF7RQeXe1SRDkgknoFWCp5e2qSRr6tNRsquSE9ie8MIt1nQzj46BfAR0yuWZWNXhDXNWTFuo7FbykvSccBp48IvxZlxcD+VAA6aFFxyeH1LOffrXN3Cdm9gmbzUW6HCu17cG2yFX+9I3uXHAvl9Vl0/po2qbf2KGE+Z9xXyGgyBvTKzuS6g6KfmabjdcmlVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pktaUYNJIdREiGzTWU1/4YUGJDDa/yI93BFImuCgPnw=;
 b=rf+FnRU5fd21mDuh2v4vNBKbpD8glR1Csdowa0QvN78Tx38HMQGj2R0Ef219VTEai0Xv93nXHRRvQ1bdvmr7QMUYJLE2S5vtJ3RqbTOF9AQ5YnTy+UTwHGm4RKqsU4ydspY3QbFWehv2R18JnSOde1OEdEfKsgoL0wrcnfcjIbkKKahcAgHY9dbGbDDTqGzxor7iNRs50yNHzWfRjmTYZFurrP4l2+H2BdjkyaB2yI9Ebru3QiJo+KFhi9UldcI2eT92kUrRKWns4uvqdfAFXn88WY29iKVGg0p13n/LtNFnWdHhLul7u7BEuC628iGYfoU+vfC23C3GvBPxHX65/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pktaUYNJIdREiGzTWU1/4YUGJDDa/yI93BFImuCgPnw=;
 b=L8qB1Pxd6l14zEc+8Wsj5KDhcATQXg1lFsO2ZaZF/sJdsKVOzAiixbhh+Jkl08+1o9QhJf102El5qri6OPT8VqCw9CVi8xjSAskPA/TJ7BHGh+RYUfXn8XthUQGw/llCRSBZ2uaLoUQlwONSxJvN68tBys+1fTVKosRAhDIBBoFfEtRsOM+r/Em6btL6NIwDTlCeAe13T28VQGtzLCaGqOtoNLwy8C06UzeRRH/9kMsdpNfynN/cmPrZKDEsJ5fybbGeYjIeNaysGvmZdoMSfeoUwnON+vtZUfINPhGYC5mlNWRc0R9A7cebPCOFxSaH9eztS5tmQay5D+muyvdPyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI0PR04MB12080.eurprd04.prod.outlook.com (2603:10a6:800:315::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:05:47 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:05:47 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Anson Huang <Anson.Huang@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] thermal/drivers/imx8mm: Keep the clock on until the zones are unregistered
Date: Mon, 30 Nov 2026 11:02:36 +0800
Message-ID: <20261130030237.109317-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI0PR04MB12080:EE_
X-MS-Office365-Filtering-Correlation-Id: bbb4acc6-1bdc-46ca-a216-08df4e8ed490
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|19092799006|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ytf/J/y5+ky0STdKflBpWDgPgSrMCWrcYLcEmh4BCGMTqjk18snpf//zB2b/iHhc4rPkdvcAvHKA0uRHMhI9/644PwTdVU07oBx8f8AsjvWZKLtRnlipJ8m0SjtcL/riicnIOmgPfzHu9G6+A+u1UA9KkiSQAbHcjCRGza2Trofqsk6EAck41xDWjFSTK8nNMEd51vGbpVqpXSgBBUc2hV54j5ckf0HPuHNvsf3efknYIqByfpfBuEzYGFE8nX2mA/qOVrPB57HvTNaN6nub//BdUwYkC7W7B4J8XJq9scNX0Ixn6adwYxc8qpwHGEcZmkqzbn9iGp/ztZ2SPm11DvrYb+Sjvp4sUtDUXVES7wC4ID28LG4V5PKxM5seIBCJY9ybCTABNAElbNL8CpwErAfVx+UP3b5Z0c/QuILaPcC3TiZIvrP1CYx3PW0uuUQcrlkNElmZA6git7tAmMJFggqRsiK+87gdM0sl4lTHFok3YEP78FOZW1u6Unuhkxez8rt0+DEXTpp9pO+TQ6yMhIXork3dymyVqg+HcKuvkvRAZhrwSU0SZG54MtRHZPJ0PUcdMwt2ltXL25Es+HpjMa8Duk6TLZeMYKaqIZQLkpOe6ousVGfci2PXTvDkN6+2mqrkixh7vS8PHspUxRDM/4/0l1x3x19J2EySwQdpqUQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Yl1asNMyOfwVP4uNvtEFRkeTkmHilgQbuqjTL4UH7gxlBRzKwaTXrRTF2mQJ?=
 =?us-ascii?Q?9RaWAELIhjBCzaUqavrurbkWrMcXJkVz+oM8Q9ptBzrZ8oOob6dV3QodpeMJ?=
 =?us-ascii?Q?FPeMktjVLFwtLMd4vjcyomfatRseFTh+TzULlFe7Zs8t92PgSDoBmEjSCiAG?=
 =?us-ascii?Q?FdY5stunIVyvEnopsg5xaasY35EFBkrhaxSKZPty+M55fzuVpk15MJcwcyQf?=
 =?us-ascii?Q?kSjg4vtPbGpHL8fc5I8nSNi5S6PGM6ErhyS+jxsD4m90EkdF1oqALkEWGIrG?=
 =?us-ascii?Q?mryiPssDMQ7Gi6TJv67cpb6bTRic4mb22U1TsolNZxA0kqfmsY++bT5hZYPK?=
 =?us-ascii?Q?KKXtVeBZNTfRa1ggvpYUyuM74tobRsTC8Pwv5Gy5eui7WJk1eok8c5yeiSVQ?=
 =?us-ascii?Q?tDeHuAuPoga18efhoG9K486rkibWt3EbA4GJorC8tRTpbPvVlzNpYh66WeJw?=
 =?us-ascii?Q?wxjVXswCUlGBetBX1bkGGo4OBzsrkWLb5KB8Tt1D4hc+oo15deFHv2sajVPO?=
 =?us-ascii?Q?9XTgYMIXDGFx2VABM5MgVU8aY5F6zDKJmSXlmLkwmHoz/+XH53qXw0ceqMl9?=
 =?us-ascii?Q?8ZfXDQQhGBIX+C8kiCfu1yeSC/dywlgZnDSuts52y2jmM8kV6LlnU4U8rY/p?=
 =?us-ascii?Q?p93F4ANPeaftd0J7VkXrjUBRhOWnHqpXanI21V6pUn6q4+e1nT++8X+6UFri?=
 =?us-ascii?Q?lz3EOVtr6XJIoen0a7A8j02sNRjKOmrvmCgcTZI9I0GiZ2nQpRaIPIFUYtHh?=
 =?us-ascii?Q?llGApGSSPg09o5vPG6h73VC+QyZ0mD8CkgFHqTkIgHh1KdbsBOYJwcLslS8C?=
 =?us-ascii?Q?IVNqFasppkVM17DQnNCXPVGOz6s/ridTnS0W8i2ryLcgMLCHs3vP070A35RX?=
 =?us-ascii?Q?ApmWdjxtLzWiudZ07N+jfIg2cqQUsLv0zQEoYPJ+sc7jvdAel1wdGjpdVmmh?=
 =?us-ascii?Q?K+Efq7ef1QWe9yH7x+LSqYrXUavWSt5smMjkRKQDseAsLhArqTgeu7wvFPZt?=
 =?us-ascii?Q?61EZfE7HbwSSnKQrIhNwnXU56P0LqaY8A/Q60fQkEOc0PMDjM011CPKUCql1?=
 =?us-ascii?Q?Ay2z69FVOY3TytanH901Lb8PfbhS2LKbOWgwyNGfPE6iZI0QhNhogFoWSxnn?=
 =?us-ascii?Q?pHyUx2UqW/gxnwThMiUfMpo9L1vRmBkO8tycqoPXTVK/C9Ie6SyTIZXc4Ejj?=
 =?us-ascii?Q?ENfEgfDLd4j7IRQIwyiLgNVjKLQvC6gKaggniOnQWpdVBXgvHNyMP6T332OP?=
 =?us-ascii?Q?mMVA6ybwpw05StTC71sJTfpzqPo870ABjPmbin4ofTal0Wo03MxYiBjU24Mu?=
 =?us-ascii?Q?eV9Q1t8daKEI+Fom1SjROfABhYZAnW5aq3wG+TABrUuKEVDKwikdkpIL6vyQ?=
 =?us-ascii?Q?gPtrpuA+9/am4By+hBLQGgl5pSqY2IJ2HhjzaP2SqeUIoXX5chfYEyCWSZnU?=
 =?us-ascii?Q?g+Nl6tfZK2NxhmUU6wRFpyw+S9nSqckbf4mNSaZzxT4tYNWyg+32HynH51Ut?=
 =?us-ascii?Q?ymD18YVnzUlr8iSfB9n9qyDIydBrmsv8jJUiY8D9m2dmYhtw8f4F5dWqHEkr?=
 =?us-ascii?Q?TggKUWavVJxZuSZMF20jVM71QlM/NmKGmPAwjyPyHRBelQkidJbj4cZSwGTS?=
 =?us-ascii?Q?HHN7cKdZ1firv4PWTiXAtmwPCRnwupDpVLnCPXdSY1aNthFZdYqBPXkvOpi3?=
 =?us-ascii?Q?F31ql4cT1I8qDbV8WwTRbcnuOt25ZALKBAW43Rgwm+g5HhooXNZvad/rFoD+?=
 =?us-ascii?Q?/NQKzcToVNDMNMq2RP9cfKv8O6QzowUM8m7k5GdhiQ7U1Wr2ceZD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbb4acc6-1bdc-46ca-a216-08df4e8ed490
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:05:47.0628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wuhna7KrIPE097T9RDONlEATwnfXmcp7mGwhrA3jcCgmqC071kio7CsL8Mb1h0cQcPNni+WCzFI9CiZk4nwZmBsXsshOHzcM18p+wqo67JC53D+jSmCgdfeO96CYaL50
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12080

On Sun, 29 Nov 2026 11:31:13 +0400 Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> The thermal zones are registered with devm_thermal_of_zone_register(),
> but the TMU clock is enabled by hand and disabled in remove(). devres
> unregisters the zones only after remove() has returned, so in that
> window the polling work or a sysfs read of the temperature can still
> call tmu_get_temp() and read TRITSR with the clock gated. The same
> happens on the probe error path after the zones are registered.
> 
> Get the clock with devm_clk_get_enabled(). It is acquired before the
> zones, so devres disables it after they are gone, and the manual
> disables in remove() and on the error path can go.
> 
> Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monitoring unit")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
