Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519492;
	b=H2sphTqpt1Tvfum2JrAOj800HsBS5ReHcxdA96lQfHSZVJvFwvNl8ckvkU/qGNubjUNR
	 6jaRxZLuyXp6shtNqiP7VU4HvtuZ+D/FMYY9ZPskb6f2gbNVzfrwPUsvtnN6HTLUDAFgz
	 C0mdZxO8cSHhEyypNckTyObWqrvC3Mt/rQBtoH9pkXCcbT4NxtA0kkaHfPIbpatFp8It4
	 jfDhWIMPOSRX/IWVtsvMV+j/Ct6Lpp00GScxD097NEfeQiP82bRtJLU4PuWvgUUitWsCP
	 8c40qfFmIokpw+NAO5JCcURNinayT2jrdQUBn9kmjzSutn91ptVaG19NTa+iuYV3zqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519492;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=oPMrMFPIgCklAui/i5iCCzHgonua11HMxrOqeFp91rc=;
	b=ZlbFRUgHqXBC89o6GJtUd6Mh0D1rZbN/8wWD/mNJz79j2ZcRjDSpU7bM1YKKEGKZmiX6
	 bnl3dVrl3RAMoz4JXL80LuTkdS5R9+D9rX4qng3/yETLwRyhMN/TOttB7KO0VGWffOUJL
	 fPKU9QtkNcwqeqBZsD77nlnBW+7paCpF8u4MtLFEDXysfwcyhjOX8/w1gb6E15BQY6+a1
	 sdP8t6L/3DISjTqy1+dzMzA9sHNH1fSis81DvL/zj6+Cmeud19x/hFfc9koJA1XIFjg6T
	 EwnYsMqu9Qdp/lhknqJ6L9kr44l1jebkB9X/yq3MpyY+F1fTKOrRUpX6qWVUpDqrJuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=CurXdTh1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.58
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012058.outbound.protection.outlook.com [52.101.66.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1CA606A31D;
	Thu, 17 Dec 2026 14:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=CurXdTh1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BF6ukTvjzx1dk5SP/XUhjoJ1j4nqfXxZLVKkscbtjsibZt3yj1+7M4zBoe+nXBDethbja/SW72OWW6EF8iRrxC/ZRsYiRIxBbWR5HFLyTfnC/6aJS2vOJLUVJU1hmI0vBdnALCaYWqnKqmb5by+Ud6EnM+OzZ2jEfvNH+qVatmtbpvRRo8esuVsGHpoIuSLe0kjeAOCb6s+jD6o4aHxCoklkXd4eRtNBOT0+r3DKLEBonl4OcD8/GDEz43cTzYOQNxiiOtLgZBcqY2Y6tSvN8gl1SUxiabtlJ5wj6QpHpBG1re5MbsQcq8YJsJaKLfVcIFHbFjlceDm96RdalDvbdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oPMrMFPIgCklAui/i5iCCzHgonua11HMxrOqeFp91rc=;
 b=o2rNBaCG8bk3r7zB78TSQwkB5QxmOyrpedl7/x1YmoLAtMbdXYc9erP62eF6OPh6kUYFCHES6JEwOfp6PggfJWPEAdqpYYofPDiWy6s45JVtU7kLBhSnizXeA0okVrMMlnAcJtVPWOqRJFkaT1MRBVw9WHHSw2aCvbkwM1w3kt/I52wcldDp0PtpFveXX7xGvonBNYay6LqqPIbX8eGnw62zQgJD1CQs/x9uS+xpmyD1y3udl4nBE9nL3jylnhvpwdhMZ8x+J9OG8OsoBNFC3dJfC09h6mff+/d+D80FzN9I6ebOn20g1XQ91pVnd+i2+BNu8ovIGAHdiGiasLw7fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oPMrMFPIgCklAui/i5iCCzHgonua11HMxrOqeFp91rc=;
 b=CurXdTh10GCFM8AFPzcjhirqz3yMMb31sH6Z/n7msMtv2tpdyqm58vIP0tKr6o7Eh6D9OrnsRA0Lr8SUg0bqs7wiclkJCVypcPLpxm4cKO7PQPugrYaWOQ6o42eNbARGqB5n/pKtPy8EH8V0CJ6iqvJbAXenh2ojvl+cLnjEC7LDKnMRF8jkWqdVnQkEwvw2ygdKH9OUseKz87aEduZa0F33EvE9v3b0ErWz88wmC8GC4Q8TcfnYK2zGBvMQSCYU0ZOWcxhd/WanmE6JVRa+5Xd+EKtqJJWSVzNuQlofLrJh9OAulgNXsoTOArK7xV8HdeqRqQdsxsZDVZ8s88MnuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AMBPR04MB11787.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 14:58:05 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:58:05 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Michael Trimarchi <michael@amarulasolutions.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	LnxRevLi@nxp.com,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 0/2] pmdomain: imx: Put blk-ctrl regmaps in cache-only mode while powered off
Date: Thu, 17 Dec 2026 16:57:52 +0200
Message-ID: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P191CA0001.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d5::14) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AMBPR04MB11787:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6bc18e99-46fa-4b0b-b5e2-b13eea27333a
request-id: d560ee0d-ed22-4e58-fa4b-08df5c4e27b9
X-MS-Office365-Filtering-Correlation-Id: d560ee0d-ed22-4e58-fa4b-08df5c4e27b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|18002099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	I7Gcod+la1PHxkF03IsTv/PmKEom3mVztuImg4RBG2tzn2E6SyoGlAuYkroNJSTq3dHIxBYmEe5Af7muas08OmJuJL4eTfzopbfJ6nsxrzIxNMfw3T0matwqnhYxlVI7hrXFmkf+4EsWXXylPmcTz82VhmSXR079M2nv+BVj+kglGK3htRbwtTXbMOl0WaHdDcHqYXzLxFtHewWfbpbB54kZaX1m7vEXcAugSXh3BP3A56IO4bCkZwukSOIxdTc9A6ahG/aRcYaqg0R1dF4MJUMKzIyHS+NXnrU7Ni8Wbh7enuik4TNyY2uQGJF7M1s1Z+sJCePPAiOfpyP23EkiZgbYfVpretwICR+im9wDrZD1s/upNHZ2kIQ+2upm3GIhPlyn4JINmUvt4jfeM7Ob9ODA82acnUR+YVCSuHcywgasM9wC8P8WhehQ2Z6PFKc7y5CD68JMHa1D0+RWJNc12RP8kC6OqIJ4tfRdV/J+bDnpDo2s3xiyOLHLu55Xrrez1ObGha9DYDOZj4na4ZEfT18uNZY/RhYPItLpHvN0ebdUV3zJHqFZNemxDjWgjElds4+QtLSL1aDeRFjUBifYVj+GD2AUbOSBOvsVeSYa23g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xMqktTjwhBs/Y9dtU0qdLKz2IZ8wGWJbgawh7iK8wXnBYtSx9sIQjKc9IMA/?=
 =?us-ascii?Q?8NwIHz5nEeCI/FK8cTgmxvHPRUlhoSV0eeRmVj3O57avTqaH58E9EpZvtOGi?=
 =?us-ascii?Q?oKqF5xpG/FrsTd99GY/A28iSaGpjRZFiYDeERgAaIqohx771stXy4k3iOm/y?=
 =?us-ascii?Q?miLw+LXhJY5O7+nkbhrUjqw6iKeG7yoe/7BeoevhwEF6HZGbb7oecwofL5LQ?=
 =?us-ascii?Q?1hzrHf6PmGakachvEIxSIUNdLzffAoy5/UvWpqPRGVWa1WOp5g0uSbX11tYG?=
 =?us-ascii?Q?opEU+32ZnGUuzyHz5i8sCjBUcgpzxc8nqieH+4eOlBV6rQlUy0sGfi6k7D8m?=
 =?us-ascii?Q?QZcN0Hcap0LWP+R380Bd4K4/b4Dtm2TAuTZtxnUNq0InYqZNne4QBPPDxfEe?=
 =?us-ascii?Q?7DhNJ1klJcVDtnvCGsQZsk0jTV7FQb8VZUcdBB3cUSjdUbV1cdHMtCfH6+AQ?=
 =?us-ascii?Q?+wKOOXorofSVjhVnmRMoucfuXiPgb5iV9GVBX7hnuULzH2+OVyCLt3+m0rr/?=
 =?us-ascii?Q?Mpzz8WNxYMiWD9YgTCJl52m+Zbm3rwhjSn5Df2SSZZ8wyxP7uNMqRZ1LB1So?=
 =?us-ascii?Q?WdgMVXBe2EfF6HaRW1+8w4VMhx6X68KYo4VjlkkAtiZ30AMGw7MEWul5jbhp?=
 =?us-ascii?Q?U+wNtX4niLIcOnfDbD8CY84FXv6xtK+e1JVLFSPHsCAbf7YvsVonYwcbN7Vn?=
 =?us-ascii?Q?kbp8iVjNdyXZyP4clB/2Qdee9cmmcY5BdSA2WUXHbxPYq+Ver5m/bFmFKjJz?=
 =?us-ascii?Q?rHHWGH2o5jHGkODSbcXcQNYmWwwNEduNTrrq1/Js0T2A72jzxPCPL78nM2l3?=
 =?us-ascii?Q?Mx9S8qUXa5oLmLR4EQPCgB0qNvwSQCSzw5FXw1ysDhqEibX/i7htYJInwiBM?=
 =?us-ascii?Q?FOvpEcxYrddGgWnWjS5uP0hUFWtmZ3vHu/tIO3QpDSD+JnmO7tOj4Mpe2MPg?=
 =?us-ascii?Q?cXmB4WryFmEdrxENHDWWxzg6BrCnJ6mUAe7PphdBjm5co6FrCfbiRWeHg8Sp?=
 =?us-ascii?Q?R9U1ZHhG9MDqZOXT6lxDOC8ojVz4ABEoKhPI5zJXg6Bn8Qqb6SUAbZ2LXzig?=
 =?us-ascii?Q?84DJfIyR68WtJkHZhrktCYBRDP3sIWzHZccRcoImmIznMY/ArjCoZFf3mtte?=
 =?us-ascii?Q?7sYZjNLS8VlJ6RGzJdwvctVGVSYSahSBfFvTyFcLt7HWqflcnEsWSBjCitIl?=
 =?us-ascii?Q?CDsrbOu2qZhxKGCs15Xywz/FuEMTesrlI0CDxct+AeVzLCKQ5mrmTNU0lrJ7?=
 =?us-ascii?Q?UYm177Kcimbo+ODk4zbl+zDdPYFd318IZcrAjT7YPSBZXy0W2Z4oJxTtt2lf?=
 =?us-ascii?Q?NcK98TchAU10lID+vycHzLDZWd/Jl0otHboRU4r1d5pP8xg+Ti8ZZ+784qAs?=
 =?us-ascii?Q?DoIXQ0/Na/ORDmn+UcVzp9pK3IngU99GWbbjdtMUUozm63MvWfJzlN4lZNIG?=
 =?us-ascii?Q?wvgjlR6+TD9/gav5c2zEk4XYS2wKl77Kxmv1U9YTJSqfTV5MyGXMtVXTr2gH?=
 =?us-ascii?Q?LGz3EZZDXWDEmEqaZsKzWMA/WL8ZjfjLYW6XbMIBb5GoD52KKgVK0M2mz7Tm?=
 =?us-ascii?Q?vxqOvU9uSafuHsaQqmWxu+74U9VFU9AHrcOaicKVtzy8NTHo3LN4iJJBrerQ?=
 =?us-ascii?Q?F6C5GFiG+ztLT1g2SBb1oIGNk6rl9iv8X92D3BiXjS3pYfOWp1nOkqlQapUF?=
 =?us-ascii?Q?dKslrno2+C7KRX5ZDlCa5ViSAYbXaphVsCOVPJVhbTEaIGEp?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d560ee0d-ed22-4e58-fa4b-08df5c4e27b9
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:58:05.4568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5EptJAkXJGrBMtjI/NrTOTE/Fho2hWUsLWYu8oPrdVoRxgmu9Uc7X5cNY6ycYnudVGJMjcet3QGTmy1vWqhGMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11787

The i.MX8M and i.MX8MP blk-ctrl registers are only accessible while the
bus power domain is on. Reading them while the domain is off, e.g.
through regmap debugfs, hangs the SoC. As suggested by Mark Brown [1],
put the regmaps in cache-only mode while the bus domain is off.

Both drivers get the same change. imx93-blk-ctrl is not changed: it has
no bus power domain notifier and only accesses its registers from
power_on/power_off, after the bus clocks are enabled and the device is
runtime resumed.

Changes in v2:
- Add the same fix for imx8m-blk-ctrl (patch 2), on top of the recent
  boot-on domain support, whose boot state read now happens with the
  bus domain on and the regmap out of cache-only mode
- Address the Sashiko review of v1 [2]:
  - Leave cache-only mode on GENPD_NOTIFY_PRE_OFF as well
  - Keep the bus domain on during the whole probe and power it down
    synchronously on failure, while the notifier is still registered
  - Restore cache-only mode on probe failure and on remove
  Not changed:
  - Writes are not blocked by cache-only mode on a regmap without a
    cache. Neither driver writes while the bus domain is off, and the
    debugfs registers file is read-only.
  - The debugfs registers file exists for a moment after the regmap is
    created, before cache-only mode is set. Closing that window needs
    regmap core support for starting a regmap in cache-only mode.

v1: https://lore.kernel.org/all/20261217142839.2591554-1-stefan.ghetu@nxp.com/

[1] https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
[2] https://sashiko.dev/#/patchset/20261217142839.2591554-1-stefan.ghetu@nxp.com

Daniel Baluta (1):
  pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered
    off

Stefan Ghetu (1):
  pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered
    off

 drivers/pmdomain/imx/imx8m-blk-ctrl.c  | 59 ++++++++++++++++++-----
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 67 +++++++++++++++++++++++---
 2 files changed, 107 insertions(+), 19 deletions(-)

-- 
2.53.0

