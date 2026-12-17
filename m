Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519494;
	b=c29EuWuim2sxZvx/CI3aRhRpEY/Bb054f3xtIZQG3oX428l/UAzpK7KhQ9BZ+JnaxcMu
	 SBgst4M1wRfdTRMrIR+J4oczfWhERjE/04ln5RmncXjawY3hc8CU6cVGSdakrOdSu9Os2
	 cc1lKH/ls2JYbpPfiu0K2tSza0i6Jtaa229W01MLHU7Q4ExwhwAhR6fJiNPo64duvrxPY
	 28WK0Nwt3yvTjKJMfZkGJQb72x2lFWmdvlo8KdWInVzkFtof+i7Ok3jzu/jFuZhsxQJTc
	 +OMvvcOeGsv75BmabfYpp7/a6zpG1zQIhA6GV/ApmOibJCmfwcyCFZW0ZDB1wyH6YFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519494;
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
	bh=2F1Ms3MImhJ1J1Y2deMOJR5GUD/HexRvVbgnil8Vpfw=;
	b=Q5M0x5mE/qzyiCKq46joSwuTQx7Lj38J23KbvXUREmCMSMsBVnGMg1cIr4wr4eg7JvtW
	 mHg/GXf6M3vWQejqCYCho9H9DQQoFalgq9czVHTgOByYEdSJIYyiUf28XDp/KMarOcYdb
	 bDGPAvTUuQ0SR7GNWVsD9aPwWSyAqIf+1GllLbEDvsu/X2VSxUdPLfH1yU/zJiHOmSig6
	 SNl/V8xawUqJzbbd0+83YlzcObKhZ/ss+rWNUwQAyNvxnu6wVOfbQxe8E32HsKrLqkFFn
	 P48yigko2kWW/Fd9uaSmEYdGTi7b0FFoRh/4r7JIioqabsszwaE1ZUNeukHMWW2et6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XZLGcvyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.31
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013031.outbound.protection.outlook.com [52.101.72.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3084B606A331;
	Thu, 17 Dec 2026 14:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3084B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XZLGcvyH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hjqcnvqUEWCWGmzPXPEq4hiSdmO5IXyd00UedpJhMK+vQaZVyELkv/J/ud8vJrUht4XZXEY58n2l3uewPnz/EbvWJgpZ6Els+GYei3aBf6cguU6D4LHf1RApGp6bmJPZw4eZNOP9qv1mhp6ihXhHCByUxAgCkMoi7B/vp8HU6ASBPqDjIC92B5WTi95FIC7iW46b5PEUGZbkHe2Za8qbOnL1IGmLYH8s+LLmoz3UfIr1j1cQ+bOZtEwAY/Id0A5olMkj0oL8KCQyofMwX33ZzIWSNavhwZilBe45Q0ybcE4UDyU/fDfA//2uweo2ZihefW5fvjSbygGZU10lo4fkSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2F1Ms3MImhJ1J1Y2deMOJR5GUD/HexRvVbgnil8Vpfw=;
 b=WD/6B+3/C2Qmn8ZyDNshN83TKVo4NMO7Gf0MjihIspsZFU//aO5q/nP88Sf4ppUKaO4fxuqclVf5dr+sS85MUAdQwZYCLOE71zMcySVlKPm1meXDX0/mZQs06XFoGMebqaw97FXnd2lA2USaLoD5b+jvkijxE3bvq4UHBDUQfk/7YFio5K0furTbk8h8dlJ6uPi7kWmA2ce3XLF8kxEJjZvSpZaS0i1CT9+3aYZM4+hBu4GbUtjtrpwiNwasx30vEHNxBwNfrygZDiWyJmbwWi8519F+p75UZnRi4fXHHdBTb1bSRjhYqZitKO3MLoMs+zdFo4AVDOTAM7HHqLhr2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2F1Ms3MImhJ1J1Y2deMOJR5GUD/HexRvVbgnil8Vpfw=;
 b=XZLGcvyHjZ1ntXBxT4yV4faDtsy94vk3ICeGe3YPasnfWWFa1V0r1zyhC6DVbOkWtZYnkyq6xdyb5rIXwY1HtQbzjQuTMUOIAk0OvNIXWeLMxRmjqA7e9wnxfX4dx5EVZ05MApabDq1MdTCMIADvPCVvphZ05r77BUVQSZCmz4hSjgpd+F7tYEhxlskDodrkiHfDJPD1D54ZrR4vEn/2/gGKG/2CSs+kHcgbLY2fN7/b5i4DKygqAWDzbK8Pw75vfZPTwIqRerr2sazJIfIWpBr9QQMMBASpN+FHagWU8BBmzSh8RWo1shvEI/AIFMxkLo02PCaiKSgMNHFQmOiXYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by CPHPR04MB050331.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 14:58:09 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:58:09 +0000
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
Subject: [PATCH v2 2/2] pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered off
Date: Thu, 17 Dec 2026 16:57:54 +0200
Message-ID: <20261217145754.2601603-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
References: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P190CA0017.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:219::22) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|CPHPR04MB050331:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3c900922-da8a-420b-a513-4a4240fc84d0
request-id: b123248d-5267-4260-506a-08df5c4e2a31
X-MS-Office365-Filtering-Correlation-Id: b123248d-5267-4260-506a-08df5c4e2a31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|11063799006|261021123027099003|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ggey7Tvxc4GqdhCBrlJjf+P/5KZ5hhAnm+8cTCzZVK45MPru50zgpXplns4L7t1DcDpIounqKZEoEoLKkw77wF0aowvhZkNaCpQ3MDnDplgo9BJx24WWhUnpoOxraheQUJQf7T/FdtYJ9sN2aNXiAmlbYGdpzada9cFiYqf6IdKgq8EnYjhRRT1l4Atk4LSJDa9ZL3VBdERfGOlPSFjVB6p0fuLd/eiM1nQNrcneUu+iXKazYI0txmr0Re+rSW0JzuMAawB40awecArwTlAWOLwdnkXBVFjOY71LLrnMO05NLITbXkGyHMO3lAoXkZNSsrGTG1VFy1J3fPT6RO1uqYhNpA6CXBA32UYuoAi99/VdVb2BNwtKj9VwfHx2m+D9o3fXQzHEm/syLdzbVWnMTkhR7wJ7/ZafgzgTEjfDu+cSQGr3PKoQYpr0wzkQveRNVMOXP0iSfDpyre5yjeIGmWvrXeOvytxKbQOUvwe+upi/7LCGHQi30RNHIafoPwTD0Pdl9HYLthr60jfkpNtkrz64hNzVJFwYw+sadIxF1YAQbIgsmwgZgYFxGy/JSNn5+n+0IXRqYHnhvVEFMM9L4SH3zMZm0UbDTPk/G8K3LKur5R6ZOgm9x2skpWRT1c1d
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jngdk3ztohMV/SpyubuZ0WlegAFiXHHBjAPZ538b/2yRTTlk0DlLv007rNcS?=
 =?us-ascii?Q?lpqKd0DURGNESrPKZ365kJnCitvdqh61p6qeFCJYa+/Rv58qrXVvAHhB+QdP?=
 =?us-ascii?Q?245rYrAPHzb1ZTlIp5/+K8rji164ZuXfqWufl5SH6JpEPSv0ALWMREWJ2pxm?=
 =?us-ascii?Q?cPT0uBTE1MKhYnPMrwo2GR3kMxeLOwTnVNxvxtvke0Uv77n4dErK39TYeAZD?=
 =?us-ascii?Q?PfKWYSSNQgGrONxtSQZx3yzStSm3VsGLskmo/FvaDUJUPIiESPPmJbY2Advu?=
 =?us-ascii?Q?UAEnt4/KAyKiFLP+TI0BtPb+yQjfAn9eGMqTEnVGsXng7B0vuxnykzZe4HqJ?=
 =?us-ascii?Q?oEZg/6Ycu7FXtRMICa+LDp0SmTXylYV4Emb4S3uUUbN39c352cwYRbTiVN2V?=
 =?us-ascii?Q?8C/VpvywLIhwqcEBJq1IuvTyB0psvIV2+M7/MgZprcTx6lWyaafJi6+smFq7?=
 =?us-ascii?Q?C62OUlmwYkL+VBdxBhXxLIiaZuFTGfTjw/9Amb7M1pLb8RcUjlcrCDLjo58Q?=
 =?us-ascii?Q?+4WM40F5OkgByNG0Lug/e/zJeKJNqsZFEBfuNi++nPU1SRfk2pDYmHK+zs+P?=
 =?us-ascii?Q?QeOid7SJSROm01Gt51dj+H/Ko7tyZ9VgucXEQ1NyjIgBFAY5fGA0V/4IaE54?=
 =?us-ascii?Q?0HDYMawDC7IaBqw6NVftTQMMNC878IVDmY3hJf8zS37wS7XutqggWM9ET00g?=
 =?us-ascii?Q?9YAaxBAfb6RQBcnBmin+hayEJtjYTqcxFhNkoZpbIdXmP9/nPpyG+MEIC/a+?=
 =?us-ascii?Q?/xqe/D7NFE2GV5A/anVKX9ka60vXzbKzTPm/aLH5MpzhIRhlQ0ZADPOR0WzH?=
 =?us-ascii?Q?TICXb1uMqQrZ6WBkVqJsy2UHlM0+pyezxs5j4Bw3O1jyuGh2P0MOTKKr3NVQ?=
 =?us-ascii?Q?fT9rG65Mqi43gTFWw9+7tYPnAuh7lIipLmUFyxQ05kyC5vNLNUwcx2dncMUl?=
 =?us-ascii?Q?MXUxx/lZEBY3IAE5B9aa6ceoRihIXlFGS1C5oXMnzKy5jKJv1oPht1j9ivLC?=
 =?us-ascii?Q?jzqjKxffzSoxOU4aLENG22XRR5oYCDwLXALVqwGA68bZvaMIVIpFNfQExomS?=
 =?us-ascii?Q?q677onB+VfTFHCo7K4LDANnv91+nCuwffBh8EHSuKQk+m48VlrFD+Y/YzVOT?=
 =?us-ascii?Q?YYQiISoL9Gc73TlkdiWsu5iLZQGwgo40gFEFua5C+89gtVfw1ce8UBLwrgHI?=
 =?us-ascii?Q?W63SbkDtREi/6FC4w38PymoCYwW2UoT79/byHrUZp9lIavYK0GBfYBAhlnL7?=
 =?us-ascii?Q?gRQpU7k+sNINWGhDFiceWxkzfjHuVXjQsAE7pLdsoHgMhJq5riM9oYDO+Vtv?=
 =?us-ascii?Q?GRZkn6RYjDG3c1xX757ftJn3uA8xcSIIO+yTQB5M0Rqu1VxhQUY0t8JHUeWA?=
 =?us-ascii?Q?jur34Xq89dBvA1T/DHIiHeGdqxEpmoOjqcJGuBTgRA+bSwu18LqotSakKG60?=
 =?us-ascii?Q?KyK1WSgBAoIYOv3WT/NGHcs4TDCuSzeLsHgN2MqJO/E317GRwAujZW1/qNx5?=
 =?us-ascii?Q?z0PLNYZRNnUwsZmV4ESkyQvHgssfi90g/N/j+YyN9UJZgnf6cIAsuJt/+u1+?=
 =?us-ascii?Q?IWxeS/mcaKWr/yiHz6AXPMX3aLTKiRosUbBprAMHi8M1/GsLb7ZHbW2lKfRA?=
 =?us-ascii?Q?maHgpQs7QTXvpkva+dajkf+fzS5e9gXTQzy5yEpPlHwqH9og+odqHgHlBZim?=
 =?us-ascii?Q?TZ1uEmKJes+FoN1S0Qs9I3H9GSs5Cb5GbzDG9W8NF9ukUoji?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b123248d-5267-4260-506a-08df5c4e2a31
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:58:09.6552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YzbFo2o1VxTSr8EfZ81gFaZU0w7uWOIHiyXxmrUHX3SOsI4UqFfhQE2to/ldFNlh/PX4Ae11oKglR1qqJosRJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR04MB050331

The blk-ctrl registers are only accessible while the bus power domain is
on. Accessing them while the domain is off, e.g. through regmap debugfs,
can hang the SoC.

Put the regmap in cache-only mode while the bus domain is off, so that
stray reads fail with -EBUSY instead. Leave cache-only mode on
GENPD_NOTIFY_ON and GENPD_NOTIFY_PRE_OFF before the per-SoC notifier
runs, as the bus domain is on at both points, and enter it again once
the GENPD_NOTIFY_PRE_OFF handling is done.

The regmap starts out in cache-only mode at probe. The bus domain may
already be on at that point, in which case no GENPD_NOTIFY_ON is
delivered, so resume it right after registering the notifier and keep
it on until the probe is done, for all SoCs instead of only those whose
boot state is read. This happens before the boot state of the domains
is read and before the power domain provider is added, so neither sees
the regmap in cache-only mode. On a probe failure, power down the bus
domain synchronously while its notifier is still registered.

Put the regmap back in cache-only mode when the notifier is removed, on
probe failure and on remove, as its state is no longer tracked then.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp.com/
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
New in v2.

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 59 +++++++++++++++++++++------
 1 file changed, 46 insertions(+), 13 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 0b70797e758a7..25305cc1b65b8 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -41,6 +41,7 @@ struct imx8m_blk_ctrl {
 	 * VPU_NOC and the not-ack-verified ADB400 handshake (ERR050531).
 	 */
 	struct mutex power_lock;
+	notifier_fn_t power_notifier_fn;
 };
 
 struct imx8m_blk_ctrl_domain_data {
@@ -198,6 +199,30 @@ static int imx8m_blk_ctrl_power_off(struct generic_pm_domain *genpd)
 
 static struct lock_class_key blk_ctrl_genpd_lock_class;
 
+/*
+ * The blk-ctrl registers are only accessible while the bus power domain is
+ * on. Keep the regmap in cache-only mode while the bus domain is off, so
+ * that stray accesses fail with -EBUSY instead of hanging the SoC.
+ */
+static int imx8m_blk_ctrl_bus_notifier(struct notifier_block *nb,
+				       unsigned long action, void *data)
+{
+	struct imx8m_blk_ctrl *bc = container_of(nb, struct imx8m_blk_ctrl,
+						 power_nb);
+	int ret;
+
+	/* The bus is on for both, even if GENPD_NOTIFY_ON was missed */
+	if (action == GENPD_NOTIFY_ON || action == GENPD_NOTIFY_PRE_OFF)
+		regcache_cache_only(bc->regmap, false);
+
+	ret = bc->power_notifier_fn(nb, action, data);
+
+	if (action == GENPD_NOTIFY_PRE_OFF && ret != NOTIFY_BAD)
+		regcache_cache_only(bc->regmap, true);
+
+	return ret;
+}
+
 /*
  * A domain left on by the bootloader has its resets deasserted and its
  * clocks enabled. The registers can only be read if the bus domain is
@@ -319,6 +344,9 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(bc->regmap),
 				     "failed to init regmap\n");
 
+	/* The bus domain state is unknown here, assume it is off */
+	regcache_cache_only(bc->regmap, true);
+
 	bc->domains = devm_kzalloc_objs(dev, struct imx8m_blk_ctrl_domain,
 					bc_data->num_domains);
 	if (!bc->domains)
@@ -351,22 +379,26 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 		goto cleanup_bus;
 	}
 
-	bc->power_nb.notifier_call = bc_data->power_notifier_fn;
+	bc->power_notifier_fn = bc_data->power_notifier_fn;
+	bc->power_nb.notifier_call = imx8m_blk_ctrl_bus_notifier;
 	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power notifier\n");
 		goto cleanup_bus_link;
 	}
 
-	if (bc_data->boot_state_readable) {
-		/* Keep the bus domain on while the state is read */
-		ret = pm_runtime_resume_and_get(bc->bus_power_dev);
-		if (ret < 0) {
-			dev_err_probe(dev, ret,
-				      "failed to power up bus domain\n");
-			goto cleanup_notifier;
-		}
+	/*
+	 * The bus domain may already be on, in which case no GENPD_NOTIFY_ON
+	 * is delivered. Keep it on for the rest of the probe, which also
+	 * allows the boot state to be read, and bring the regmap out of
+	 * cache-only mode in that case.
+	 */
+	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to power up bus domain\n");
+		goto cleanup_notifier;
 	}
+	regcache_cache_only(bc->regmap, false);
 
 	for (i = 0; i < bc_data->num_domains; i++) {
 		const struct imx8m_blk_ctrl_domain_data *data = &bc_data->domains[i];
@@ -482,8 +514,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup_provider;
 
-	if (bc_data->boot_state_readable)
-		pm_runtime_put(bc->bus_power_dev);
+	pm_runtime_put(bc->bus_power_dev);
 
 	return 0;
 
@@ -497,11 +528,12 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
-	if (bc_data->boot_state_readable)
-		pm_runtime_put_sync(bc->bus_power_dev);
+	/* Sync, to power down the bus domain before its notifier is removed */
+	pm_runtime_put_sync(bc->bus_power_dev);
 
 cleanup_notifier:
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	regcache_cache_only(bc->regmap, true);
 cleanup_bus_link:
 	device_link_remove(dev, bc->bus_power_dev);
 cleanup_bus:
@@ -527,6 +559,7 @@ static void imx8m_blk_ctrl_remove(struct platform_device *pdev)
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+	regcache_cache_only(bc->regmap, true);
 
 	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
-- 
2.53.0

