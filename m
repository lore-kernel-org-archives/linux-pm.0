Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381003;
	b=4KDID6vjqcWVyclFVbE7N7XGs09oHhy/xYq57lxXnrb3BsqKeE94vrJZ+ASsidAypdlt
	 XFns9t+6sNCb6KNKDEFb/F9B9yIj5ZU4zRGDpAtWsmaJATWV+ACxKOczyqlWf7qjf1F+Z
	 0mUOHK8Nkzn0TxplWvzvYm4cvFspuqkf7xpTArypsqvk9iJoGtq/7E5RFeXztZaozVy1M
	 xc6tvYdGu30rtBNhG8spYW4WRLY1i629rUSbkMaaS1lelDXoE9mi94ss21WuoJSFmx/+Z
	 DTFjEKDQF/wJcMbk+AkklGeCNX0HOYs4lubLPdyUz4XNb815kzgGv83Pfrhp3fMoEJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381003;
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
	bh=lhWm4eHVAl2Wgtr+xB+5mfHKSLhTIS/0dElW67vFRj4=;
	b=C/Q+Uy4BH4FN6MHf0/X3ObNLAuJKQBGi2QPCYkdgUndAzfF/ladxFgzqEG0yI+fi6eBQ
	 iE17BkRWWmNZhNp3mFyuhUWYtSYQdJnKCJwpShbkeTeWTSbpUYqwhnkuqLvXwW5kHTu2V
	 j08Eu7BDhCgyUXIZ7J4GB3s3BXcHD/CQcNwJWj6L8LRgZijHDgmpQWkkPUEMy9jRaVN6W
	 abK5PYBNl6kIXmJ1mQwv288vQI3uQq9YhxcxEX+Qkgg7c0RGSvwDzQUi738LVDA6Vqgxc
	 LP0898pAmo9in4MfrWJc/6VA5594FCa8nZK+qJPIswWngjirojMUqpZ+LJQjIxOzAhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WWR7gpkb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011060.outbound.protection.outlook.com [52.101.65.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743D5606A330;
	Fri,  4 Dec 2026 10:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WWR7gpkb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HYmZkHKqr1fOFoJ0GAN2thLy5H4Ee4mu8PtB4zaSCq+XWap0Lb2cCbdR0gKi2DTH08YnxicPGi+xieSMygmEg0z51AuG68Krqcqgty/Y+pOq6ZsocPQpkrUsBlSwiOI0Wbfr/Y9r2PYnlUR2tSIgSsecIZDYUqG3BS/JmoYlISRnXCoeqdUy+8XXQ++2gQWeQj/a6nhQkdPE0z/1PmtkbnjURjmirq6T/qsFPArbnjNc3M8fxOYLmZNIq+7VN/7Ctzz6nmkTD54C3LNJ1LV9hlEuOUHmW0ei+Q+EfN0Ux7T5C+z0Jtt2KjJcBgFjEKsUFwe4TYFnBQ3KdfWsFai+Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lhWm4eHVAl2Wgtr+xB+5mfHKSLhTIS/0dElW67vFRj4=;
 b=HTjJW3KASvd+KALowUd2OTKuhf+1KCN2cJY2CNezYkvJGrGPd9tHLm5a3rJP6KDVi8Lo5ngjOqXNWB7CDx9Hk1uVgnAdIWuov6yTBGXI+oGL5uatRbKhKW9/WiBn+/SuuY/nylc8+RVglBC5g3xclmVdQul/dG0T3YiWwyXzbo6sEzbZNIK+0/EG5cB4rfnj4wnZ7ioZC48n89tspw8wDJHt6GkmB+jXygTtJfEtPWCgYGstz/Xhivt9yfYuOY5DaUn8yiP8tkxSeGqNuR2RJMuXTsZlhxMkXf4B8mQHFcj1WfsSYS4SvIRPjMcvrJaad7e4Pp3nd67/7C9FpUTRJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lhWm4eHVAl2Wgtr+xB+5mfHKSLhTIS/0dElW67vFRj4=;
 b=WWR7gpkb8G8pcCmyLWrgoorOfuLZL5IMiCsB+QhMhHHXbqbrWsewZcXzGO/b2AR5drqI++Y8U7/Q0ajua8lAjdmmfWgCi2ZcWlI07jm5PfIAiSi7RneHsNpgMfOK8cZaxKEwSmy2oL9kmN0z1SSFx6bvSIAsb3xFN3mELHKynh7rYsgDqNmMX9/XkPfZ8+HLH/lSpVYjt9y6tsCnJPobDgNtoRiQqrHIiBCuk7/M2WLbLCz5XsP9j6uEIcAUVQNg1B/grOu9ECug6Yxw30U0xDkYYs0o+VTiFVTcweqrJggajxeGuYc0D03iTCVgEUwSVYC4jwAtnR+fXaFBaphwew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS8PR04MB7590.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 10:43:19 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:43:19 +0000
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
Subject: Re: [PATCH 07/10] thermal/drivers/imx91: Acquire runtime PM reference in imx91_tmu_get_temp()
Date: Fri,  4 Dec 2026 18:40:00 +0800
Message-ID: <20261204104001.481182-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261203195529.3063246-8-lee@kernel.org>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0003.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::20) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS8PR04MB7590:EE_
X-MS-PublicTrafficType: Email
client-request-id: ff704eac-834a-4cec-8214-ff440a85b283
request-id: 71f7d35b-4ddd-45b5-dcb1-08df51f3690a
X-MS-Office365-Filtering-Correlation-Id: 71f7d35b-4ddd-45b5-dcb1-08df51f3690a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|376014|7416014|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	4LYaE4L7ofSrqsPD4jwNSv0PfsTJyPR5wT1SHG/hljZfqKq3iabAivrIIpHZM8jXXpX+cLRgEwuCE4b8gmI3w2EFtZlsQXezjPUf9HCPgGNv+ps4HIJYBMPsskO88PEKwGgKDbUnasnblpkoc8AGUo7KzkrFz4udpwQuFlszaoYtiLeR4Lq7NdTdo2CtEKJZIfDW/P5tklzcXTE6arNKhQHRioLj74hLT1EvZm7/saqpL5ShLI1nPBC2pW1MvJI9OiPYcHhCx5Eq/rrEtDUofWszyu6IuD+Su/9p0DhCyrPrswrqBNO1l1sbBBj3UE4GuHYnkhuOluU6EK5PVqA9k8zyAJydnJWG0ElIGb8Y2oPXhOyccPDy5NtvPRkBmgaCNp0uFvh1OsWY4CdapAOud0L5Ct0vS6PibaoEsV+NAiQqpOzTlS1LPWqEUC0zKIQkddYdrXAb09O690u45X9k6gWPDg6KymLyZTDC3LK/IyhtKmpMnpfOpr1CkX2kgFGG21AwnS5pnIq4KwiNFJzm3pFPyOCWu5+8BmIidP6yYFaHQs1jrA5YwmWSeliiB+HKkdnGZn5/mxw3gAhr1OZH9t33ZAbaCeInmaxsuKsihnY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(376014)(7416014)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7lQeZoc+aaeY/yNBeRYnlPy31M9NxQ7wT2s4zrdCbArDJZ12r/fjtUHT95b0?=
 =?us-ascii?Q?KB6K3HYrl+IVlKtSBjdW1A3TU69stV0fdqNygmokHTGnJe9m4AqNSgAmcT/n?=
 =?us-ascii?Q?ruzGzRYuMF2MHIvJlEgVOfo7gQT0k6EebIpmK8QdBLb+7yMkqKstegcFb5LE?=
 =?us-ascii?Q?CrBBnblc4IjkEzfKyz4uxcAoh48O1hjbJBuZx5QmmTx/XWotSELxU4rYXKyN?=
 =?us-ascii?Q?QYrO3LopLrBWwMSQLnHBg7UuYzGxWp9IEuUQvhXUbda50jbs/80Zqw7bOEy9?=
 =?us-ascii?Q?/DTMlefXZSLnUfcNoELb1wGOWqUS2skIyjDRFVE+i0qi5hB/O5AS6ff11Clh?=
 =?us-ascii?Q?nhB8jx+IfsJCl6vzAZr7weeE9J0I28aTS9qNoTk40wla3uPDt1slG5sDS8l9?=
 =?us-ascii?Q?iorAwGcQLYhE3OcwMZIqEiJ5xVJ44OJhJRFka8LvgRr9F6dlCiCkf2Wpm9JU?=
 =?us-ascii?Q?ORRAqoQAN88itnTWmCjViYhtLDZCDq5rKhEShHpXhHtA3nE4J1mMJzl95g3z?=
 =?us-ascii?Q?wYlF5+vI+APw+UJZ/AlGRK/AFxU1McLe/AgXCTTURRWUmVq8YkeZEXQI6S65?=
 =?us-ascii?Q?6NZ/pF5ADbgZZNId+zuYYjfBjaPuKwIUIRno6ck7UiA7zjr6m2/betIbxQ5C?=
 =?us-ascii?Q?4qJd2d6gNMzIkpmZfhcxFYVZrF4ydg26fIM+DRyDYmW83AoAYnMsNNofu96R?=
 =?us-ascii?Q?YYosF05nKDKvpjrWyiY9L5ShdJ7YchOMet6YBnWSlG1kofzf+zhrB3OCXi5f?=
 =?us-ascii?Q?MsBIpHz2ELjukZYoBQbktasHNnz4T6M8PpA4/1qNbYMvtFor9sa/PycIAmg5?=
 =?us-ascii?Q?XcQGXIiapp+PJXebv2oo6vPCX0dL+5sDKPUk88vIzMtY+5XS4vPeeKrxsYx6?=
 =?us-ascii?Q?Tmip0TqfLBQQQ7KcQXi+LatIxoQ141xPLcvkV/nD0gbV1sgzsqMQQljimmPP?=
 =?us-ascii?Q?Qm/lWPBcJbNhBNEedanRDFk2abaizrFzLRsnexdmmqTqXEx/wYalpjz44gjo?=
 =?us-ascii?Q?vgOYUuZ7T14tT5H/mJObdDIY7F+58MbBW8b3ss8rdU4lIlwD7K0m+NRX/lk4?=
 =?us-ascii?Q?Tbj/x91wC4Ilkf52d2WyjZOQ/C1nZ405KVe3NcKUFM0o5V9k9l+QdXOXj+Qc?=
 =?us-ascii?Q?evnjLdqGeq3lrqo8iW/LCL8mX0fw0iCJdi46aMByxDZJYht9D3pPqyolX/K3?=
 =?us-ascii?Q?BNJyehL//j4iTNk9FkEe3eFRUUczz1ZFS1CyJ4CrnFCwevm4bYa/I0oxOTWY?=
 =?us-ascii?Q?tZeGYvZXYxAA41nR642mzpYAmfp5bVOP+Y97mO5fUr662hkuMjffG5tXpQfa?=
 =?us-ascii?Q?ILLgronDHg71MibgZav7+/FNFhHoZdtlypYQTKwMd677CbPcRSwpy6QhuYJT?=
 =?us-ascii?Q?Ab1v7d2FwFAAKlmorHSsn1LgQ+yxX43MBq/n34rghN2hy7h/Pg2EuQAtlfE6?=
 =?us-ascii?Q?geLT0JMdDt7EYS96hvEexK+coIrxXjntr9uZU7v/HRe207eq0pmy0AR2mqBT?=
 =?us-ascii?Q?dKcPnm2KSHYO11ylhnScvV7ZufS5zhMkkmTYg9770fbc13A2Ew/+a9ALwuaB?=
 =?us-ascii?Q?iqnNKjtF0LWb8ayR0KmbffTOUbRH76lnJwNdbwCJrGY/RbVO9IxIg4JGot73?=
 =?us-ascii?Q?s71JessMj6uwYRGk6CaEmH6rWWLB/P2Y5hZ2C0z8282o5wX0EZDQVcUjp18T?=
 =?us-ascii?Q?sn7AYdvrqgIekb7Wb3hkmnJ1yHO6enwHpxC2EfVnY25WUPRTo740U3pEtvFh?=
 =?us-ascii?Q?ekGFbhuRA1v7ZUBtfghMBkBrCAxk4WRRXqvQf49sUfYPwmeHyBVL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71f7d35b-4ddd-45b5-dcb1-08df51f3690a
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:43:19.3404
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: peQEM6IUEB8HFcPncbhhR6lO0wpzhLS5mmHSABHGNV9cTFL6fus5AJElfInRslvkP0Oo3zHFC24U8GEETbM5rvv7Uq5WA4gS4ez+tmHdBN1E5yjMnemuDK9NUwO/wC/+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7590

On Thu,  3 Dec 2026 19:54:18 +0000 Lee Jones <lee@kernel.org> wrote:

> The thermal core allows get_temp() to be called via sysfs even when the
> thermal zone has been disabled and imx91_tmu_change_mode() has dropped
> the runtime PM reference, gating the TMU clock.  Reading IMX91_TMU_DATA0
> in imx91_tmu_get_temp() while the clock is disabled causes an unclocked
> register access.
> 
> Wrap the register read in imx91_tmu_get_temp() with
> pm_runtime_resume_and_get() and pm_runtime_put().
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
