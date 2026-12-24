Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141822;
	b=uaP243L3xkDKWDFJTIJD//QOnTDX38SOHsIy+IZvCaN+MRg3xUBa/I0GmxnxbRZbMurS
	 jJOrTSGdBvH3Hd4tV7SjZXMmkpBHSKJrEtvan3uznzlMuP9RXOaEh4gP51gkvdAvSd2R1
	 ACdsbjKzTub581LpqXfj5Qo+FFSTVptfCc7g45lvxWij6U2Oa1H1VmntKIhfSc4wFPcqL
	 mEvCna98w84HFPvoBMzbEyrLTUVfmepa062EJXB6IQ3LkTswnT6Fh/+iq90n/Z93OYECY
	 s6bsVkxK3v0b9LcSerW15rMUvHcCHVyQ+eac+MCpiIn0Yr9DIghuBd3BsKpww2He+MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141822;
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
	bh=Kw0/CAdV+zbsq9jPnJSdcPoQEHw/oqrxQfeDxBykW/g=;
	b=D7nyaYP084tmvyJTTtmcsrldSNa7om9JN68hLVSfzZbFM9VZju7YSje4xiPnaL0DmMJ7
	 vRW39Ha+A6sfzKb1cH3JKOJUJ2f9Nc0i0GdNhj2fwcqi4J2YbRvMguVRgeXZwSNq9tmeQ
	 uhVXsu5EgWtZ9nvDNCQKHOaCMvqWfukY0HbBQO9NYUJLwrP8JbKIcdFH8mvvG5+Dzb9iQ
	 c+ZEMClM/0o/qhUcXDPoi+qPrgii7znkSlsX5PZczDoJIiwojsarnhGZ0XeN4dIsv0kfj
	 4LovbENm9Y+o+bfusByoLXr1ETzvoGQpHaQxAifyTkzWu3t+70NviZuo2PibVBd5C4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hDj74s0Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013001.outbound.protection.outlook.com [40.107.162.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118E2606A31A;
	Thu, 24 Dec 2026 19:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hDj74s0Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=muVb8lesRmJLTFAR/AdzU/nQk9z0pLSgf4Mvhj+og9wzlruyWBt6sjOVcoVTAgEn8mBmAJ314Gpj1pNGW6kZnwrv8oIkC5nBcIMif860EpDRv/vzUaUVtfw0+eniKvMrAv5fnf6FppdgX51TA74RbVoIWAETWtmMTRWMncT+vrEOOfosjguMn07qESQuAWALzValksXh+t/m4V51avyJuezx+TOFtgQYBUf7BK3DJVlWcCfMdmsTqM2JkloXW+B21PhgQuc2ZpYvp46mMW7actklZITNLLnG/01pqZsMoH7iPR/hqVy09bcRFTfF0VnmMeR7wZZM8128ym8HGfwuhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kw0/CAdV+zbsq9jPnJSdcPoQEHw/oqrxQfeDxBykW/g=;
 b=HNXwF7d8/zfdAI0zh+/p7iyl8MI+CrlihCJWMOu2xFr0N87B2R2T24VHAa2x7x1UtmkA8XDatFgM61i3ufBbID/uRWxAl13GINaA//gFDjr0zzUsULt2DiAibCmM8LQcsyvMSM4K0Tr0KvBP2QP+zcAh2+GEPNn3RXaooUQrWWN4IsDXgBf2bMVDBcutqQ8sk+BaGJ47cT5x4m9zjOnIUUS/nlSK2gQz6k0At6frvu0vOTEy7dxaecNAYFIgUsz5t6ho9ksAyhIKhCe2bvXvvm0U+CD++RTH8rPQ8jMuZenUouvE/RKTiJHefrjlho9p/kBmr9rGvq2ebqLscZf4iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kw0/CAdV+zbsq9jPnJSdcPoQEHw/oqrxQfeDxBykW/g=;
 b=hDj74s0QaRkIswZSsL0I0hsmIDHp3Q+EUYGjAkoZo46UU0bYzTT43pfN7MvvwnZkLMIeo9P5wRI1FJ9wEexiq4uYlpKysHvdEAdfJyifchy8Ozjs0S0YFUx/o1A3s4WRu7RSVCZZQ0826zTpBlk3PPqOJiJAD/RMyUTEMbTdcOtGMMhBRpoJQUH+p2ki06wZ0Gx94/BEyiNCDT45bYNv1m8rIn5Xz6RPKdEw6Q4WZ54g8XICmGDPQ9QxKB8hJoXem2gR0YOELnBDeBOWbuvGtGDxmKqbqI0OFuryIhQi4JcemdVeI2+qEjCzfc4GMmxd2y+jsaDSPTd+QAXq3+OG+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by MI7PR04MB145570.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 19:50:18 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:50:18 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v3 0/3] pmdomain: imx: Put blk-ctrl regmaps in cache-only mode while powered off
Date: Thu, 24 Dec 2026 21:50:05 +0200
Message-ID: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0096.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::10) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|MI7PR04MB145570:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d3578ce-45e1-4de0-8afc-b33491955a52
request-id: ec3912a6-5797-4b2b-f53f-08df61f722ca
X-MS-Office365-Filtering-Correlation-Id: ec3912a6-5797-4b2b-f53f-08df61f722ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|261223233116899003|19092799006|366016|23010399003|7416014|18002099003|10067099003|261022105027099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	HvCap1a3kZxsIAxS67JYygwlD6tq8VcXOM+2rL649QvMDCpICiUmX3LAQ9mu4rE+W9OHGRICmzEQZWet+n1MEGsmnEqYYD7H0sE3i89k1SbB+RFIZ5ML30fJ/PjSJcF0RGb5sDo+BSAr6X9rfk00oX5qt34TWx9VMDW1NK3Xw6omZGz6j3gskx0QhkA6NxdhQGrEbbcP8C80zSWG0n0xtomubJx0MqJWZC6xXYE6vmRTTrZTTuVC8jQTSmPIZKmGZAkSVCsxWuae7Y7K2fdSds09274HIuqfg7ZuGcfYr2C+vF1g20S8UkZYuDekGqRFqifdvUXcL0cEeUvvhSrdczEAoXp+jB3i90biGuhBibi2QtMjjGGFdLqJGEaaLeOniAOdK5PfbQycuN3O2sqwhU3OKcONf06bPlEE2EsDJgd8jT8Y/8rDCB2tt8jOkA7EBpUcOm2Ux+5msUSMGYNo7HCj2enyDBEV1ajwCpmh75ztspaWLbVOS4pw/0/pu99y3ciBb7/at7l8zcckwNF6r7z7LNWFZwu/H6+IczKCKfwipHJAdJVd/CrL8SZEfcti9Sxd+yySOO79/rgWVE1t87caeSQEqYA0VZaH5Kp+rHs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(261223233116899003)(19092799006)(366016)(23010399003)(7416014)(18002099003)(10067099003)(261022105027099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wWt/kTTgaW6UtwRcPwGtIktzjm9rRskhoOj+w/9tQrESFtVc/+d3RPrpVAKd?=
 =?us-ascii?Q?Ny9FJAeQUfLlJ/rCEo+hxz5DWidPE3C2zvx6x1EJD78cT7T83YD0A5RM9k1a?=
 =?us-ascii?Q?ZGZHt4dD8mi1IOyfYVmLRQnFhMZNhBUMp3hSgbm72N50Z8txzdn73i1jJB85?=
 =?us-ascii?Q?DV5Y/vTFe5oKMtVP75TjPlWqUfVJIOeA2+0EC9uNjzcTtcJQ4utS6UKz90yO?=
 =?us-ascii?Q?SWBVHv/1kMJT87UqI900zaoGlTKpL5iB302UivXdgl+HyjUn/TJqKBvh70sY?=
 =?us-ascii?Q?Bfoxp3OdXuGGg8lbzPv930A7g2zeMC+TS5+hkOlvNESPCYwewIZNksUC3MZe?=
 =?us-ascii?Q?mXddU3xCleC1clk2Cg7rg0pMnpMkv93cioFgUAIHOSsGxp2aDdAF8juPx+fi?=
 =?us-ascii?Q?KsGW3lZcuGBwpak9I40NtZrfuoHjZ0fLysZ2XQQe/pao3Elt4+WA1S49diz5?=
 =?us-ascii?Q?DgqwhbBf/yU4+uEzFcS5rTnsuAFz4tRgv2y2QSB/l86psvp1KTV0qjdg9pba?=
 =?us-ascii?Q?6TfHtr/4O+dYrHpqv0ckCVHtk8riHuCXG1+858LOokaRmlZO2ygduQm4kjzO?=
 =?us-ascii?Q?W3NlzGKxebe+wN9YwdRd3f3jmFFvyP5AnryRecWz5zSSGejsFL/MoPOP3RGJ?=
 =?us-ascii?Q?ycr3h632Kr5Re2CiGKh1sPp2D+BH1LzEiYo2C/fF8i9Jiw0Q+1jkTm6/WtFj?=
 =?us-ascii?Q?pLXxjWALwMxoZFjVyMoOvnOXQMkcyhDAS2cYA/MjOchPLg4lEDUm6khmGqR/?=
 =?us-ascii?Q?dyQ7bH5tcRZBsZpDCCpJTOIfO3V+KL6UAzPf4KYpnU1rZz69qAvk3YT1zyYt?=
 =?us-ascii?Q?HMQdJE/EMz0q+7VQMObiff62CtvPAF7/GvN/+YEKsk4b9XIQHcHs4tHq/7b4?=
 =?us-ascii?Q?KiE/GTEISgB9HKAhXvVt4eGRS1URVULrrVcqMHepGs+bM6oa55f7zmtPJnKx?=
 =?us-ascii?Q?nuNh3fkvoDlxuvBWsiK3yKgnxSnTIyVt84LGGZ+mXyxASZUO4wNKtlHoFyha?=
 =?us-ascii?Q?1Qoqhf1+BtJSUotPxOVihuG1er95MWZDfZMrS51okhJIQhvCGQS0iCpN0mG2?=
 =?us-ascii?Q?tC1OnwsjIYKOGNRcmNKH+kbRUOsYqtOlcbKMRbebVPIRj+nqGfWR9wgKKmfO?=
 =?us-ascii?Q?v4Q3DO4zjQrMmtULcyBT9DvLdWx6MOgCnl7rCfqFiItqDVA6LJetlYVbDsiD?=
 =?us-ascii?Q?uiRyQ94la3G4MB3cZKzjAdzzhSbZy3FSFNMzAZosj4wtHAwYfAksL6OBARib?=
 =?us-ascii?Q?ZQV4iNhbaACfkAs9jCW2mGJalR8SKfG7CTXA81gjZg3LTTrn+I+0Ke/wQBA3?=
 =?us-ascii?Q?F095ee5i8zj9RYG7W7eRYa6AKqbquIYVjZ2OvQwxXjhgGDl4iv4btoGt6hBl?=
 =?us-ascii?Q?tEjBrhZ4cx2Z0cdSxuBdXrLF6B10bb6YTsBOyy92ZFWCMzoSpIGJgSeTC8xh?=
 =?us-ascii?Q?y9dbLwvTQWt6jb8BQq/zs0g9Fvppf3nHHErVDm3j3buqS+de822FADeLVzsj?=
 =?us-ascii?Q?X2xkksZyR+ZJkQU3Z5q8e9+gLSsH6DEYdwp3eoTcH64+PPvITFPEdpniLPhU?=
 =?us-ascii?Q?RWNXF/YJSwtD6GQJpylQZ88rUGzfHB3tLZaI0qtjXK3iyaSDPMYAOC4AG1hk?=
 =?us-ascii?Q?JWReAIiZ6ApiCe6nOftz64ypPx73AS18pNpxnGWW5lrZhZeLJpFVxP+vD94s?=
 =?us-ascii?Q?PTl7oIA7nMnInr/ikervplB/BK/wj0gkI695/6mjj7zgXU8ufIDwY7+xAsuJ?=
 =?us-ascii?Q?f3FbEGhlww=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec3912a6-5797-4b2b-f53f-08df61f722ca
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:50:18.0548
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i92Y5wd1fkBoV1SoCMb7KH3MZgiU2PkHZqOibt8CNLKvBuKO2ZMQzL5EwtVZhpbEMv/PndSc5Fbod2Idmcd58A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB145570

The i.MX8M and i.MX8MP blk-ctrl registers are only accessible while the
bus power domain is on. Reading them while the domain is off, e.g.
through regmap debugfs, hangs the SoC. As suggested by Mark Brown [1],
put the regmaps in cache-only mode while the bus domain is off.

Patches 1 and 2 do this for the two drivers. Patch 3 fixes a separate
crash found while testing: reading the HDMI blk-ctrl registers through
debugfs aborts even with the bus domain on.

Tested on an i.MX8MP EVK, which uses both drivers, with a debugfs reader
running all the time and PROVE_LOCKING enabled: bus domain on/off
cycles, unbind/bind cycles and failed probes, on test kernels with
unbind allowed. With an asynchronous put left pending, remove no longer
fails the ADB400 handshake.

Changes in v3, for the Sashiko review of v2 [2]:
- Create the regmap once the bus domain is on, so that its debugfs file
  never exists with the domain off and cache-only mode not set
- Suspend the bus domain in remove(), with its notifier still registered
- Don't let a concurrent GENPD_NOTIFY_ON leave cache-only mode when the
  notifier is removed
- New patch 3
- Rebased on next-20261221

v2: https://lore.kernel.org/all/20261217145754.2601603-1-stefan.ghetu@nxp.com/
v1: https://lore.kernel.org/all/20261217142839.2591554-1-stefan.ghetu@nxp.com/

[1] https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
[2] https://sashiko.dev/#/patchset/20261217145754.2601603-1-stefan.ghetu@nxp.com

Daniel Baluta (1):
  pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered
    off

Stefan Ghetu (2):
  pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered
    off
  pmdomain: imx8mp-blk-ctrl: Don't read missing HDMI registers

 drivers/pmdomain/imx/imx8m-blk-ctrl.c  |  97 +++++++++++++++-----
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 119 ++++++++++++++++++++++---
 2 files changed, 182 insertions(+), 34 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

