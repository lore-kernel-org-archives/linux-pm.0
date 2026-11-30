Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033319;
	b=GFHb6yAB4w3U6wzzhrmBsfQUSrVaVzDgkut1orLrOhud5Tj4VZJOTzOH4XirBUOf6LV7
	 pFey1KzSr63/k6XDcu1bS6Tj8bjRKtsmc+x6BHWX0QEF9wS4EFdwsN3YNsXLToULZw1Pr
	 b1+Wln/qS2puXJxN92719Ri35xedh8ziB1U7HmsOc92nBdxzfUHBwRzfAno1puWDW/vBj
	 uCNgZIhL6zd/maIWnVudTNDcMbSZO89FsR6Hlz8hcqpDOhDnRQMhHJ3r6u/oCG/kXU148
	 XynmdLRp0lu8B78tpM1hHtid0epbNxNGF10WDEXd8lxb2eaz/f8q66MPL9TmqW6w2Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033319;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SFat/ABlh1s0V3SbF0knNz9HZkqflStaHwyI3r4uBf0=;
	b=PrTtYcU/p7ChX8faKVJHjRm3e4CHkuGzteonR7UvpzlRDjaE76/wggPq9QSIEGQCeKtj
	 a9D0+EerX8l2ARX/4ZAjqWAIyuTpbrF07k7UMcETNSpeogHy2jPV0MmFCCJn1+SFVAI51
	 EeTCGKB3a555Q/qLJ8dX3NGulrfWZNpWJZR1DtN+E+/4Gt1eRvm2silPRTG65F5FU0oDS
	 pkVJ3LTCSG4Yt5fIRuoYEkRETbl3ryD4wRh8cQvBtvI4S/RzR6R1H6n/3VCuLio49suV1
	 lrlXP+w04YxkodrBZA5aTF5d4uMcVTpMXGFnJw9fnErAhsHUYJ9Jhq4rfg3dovUkojA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PFpZlyUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.83
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013083.outbound.protection.outlook.com [52.103.35.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DB5606A320;
	Mon, 30 Nov 2026 10:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PFpZlyUv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b/Kf0dbbqyQf4QuqZyEaW/rRykXM+27tCYbRLW4yC2ZTOQKrJ+wi0vwwlmReDag5DATbsMl2NhqL0klVmlAqGczdXWs8uygAC1QjmbO7i2XHWeaLboBOErLkZ4gjJ9Vv/EEKE0fvJOADuvpZ2tzG5dr8lbsGXRazc/hOigDpfjBsPoEn4zf5S7eMhNW7qGb7EEqYddhDkuj+fd1YMbmmj5CzwyEUa90b2gJVrJYj2r0NuFh48VeoW0Jocfi0Yj1xAq5HGcgnyAxQOS6AIuLqTHqbHaGcqCD4yY2K70Z0GOw/sU4paOc7V39oQDaBTub4fPuQB6eDs8rURuWV5FQujQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFat/ABlh1s0V3SbF0knNz9HZkqflStaHwyI3r4uBf0=;
 b=pXU2ZVnkmy2Z+arbzQK2bkvKbete5rF75HqnSHKYJKNvrwwHRuYkQXapxYfl6QeiBm4LDZM80ihJKLWW3LipliskyNTSCAcdv6wxSYmziS+NkhZvsdyVxXTYEyi5hpoziZ1iENOk+71iXaUBwlSU8ns/KULw8yDQ+QDZ80K234QvoNflVzfW7szZjXRD+EbcXSf38T38x96WHyX0VsPqrZX9SwBlZr6kUX51IaMe5f3KUtOs4yEVh5aDW52UYDwBA2ESiQGlJWeqEPDfhd3Kprpp1SO72O8GD965y/98b/Ao5sSJncr7PDRAvDebUq531MqGQYCxF6+QeVo42snb2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SFat/ABlh1s0V3SbF0knNz9HZkqflStaHwyI3r4uBf0=;
 b=PFpZlyUv6bFdAwLK+OFAK46LAtDoNC9ZBcZ+z+wyNBhqTuNNvsTDUdxEmaLYLxCVYopiE9XRQiuT64HYFeZvVWJCTqEIzy8uKRSS7kAlJd6XnjgBajuYcJU9MXcCUd6i5ZfwmhtKzAznCjNfSq3kZtWlHRfIoQ0CO08uTTF729oNZy/FsrkDnhRCDw3gOFQQjqG/mAf6nO4jYeU7d1akQAMmTYD78C267wrAf9uWBv4yCSVTQ62WeVN42e/PiXu070UbuDi2TcbYi5s37Cr4h9kiGku54/PRJ74Z12k7k+Y6HsHQCmwNP1QIinhabMlBbvXj9l9qR7jFy02krIltWA==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by AMBP192MB3482.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:35 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:35 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 2/6] power: supply: max17042_battery: Add Athesi RT80 present quirk
Date: Mon, 30 Nov 2026 13:08:28 +0300
Message-ID:
 <PA1P192MB32601DEF5A95F94B1182AB8CB74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0144.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:ce::6)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100828.12182-1-kkituyi@hotmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|AMBP192MB3482:EE_
X-MS-PublicTrafficType: Email
client-request-id: 79559483-7f62-4104-99d7-226554e377d1
request-id: 982f3b18-27a7-4602-0c8b-08df4ec9e511
X-MS-Office365-Filtering-Correlation-Id: 982f3b18-27a7-4602-0c8b-08df4ec9e511
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|4140399003|260925184616899003|24021099003|16041099003|19110799012|8060799015|23021999003|25031999004|5072599009|15080799012|41001999006|5062599005|40105399003|53005399003|30101999006|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?cNLr9jYUtdlWXwpg7l2RJDMAC4u6OnqP7yk2/+68Ya/r/id+F32o65nETDSf?=
 =?us-ascii?Q?nZnf5Aw2iYp5CvNtIpmR2CaA8P7wmeobJse3r3nuxXHHovL3p7YzsNEHbv5W?=
 =?us-ascii?Q?I90reT6u5RLBihzmFwcKCYqcWcuZwHwUqu96RSEe4PmH4Ki0kGiYFyLbgghd?=
 =?us-ascii?Q?GDigwk/0xWSXG63CN+Qz/W6K48N91lZ5S2QBNi1BE08lwUWS0OvJBb1xwgbn?=
 =?us-ascii?Q?PuMgdrb0+geQRA2/CnQxlmXlTHlE+iHeH8x750mlfu/gLQptz9thIdLH/+E0?=
 =?us-ascii?Q?dqnwKY9eucElFuOM33m7QfwhDKMdGTOTZgvjONQY85ZkgB3LRVe5Ry709Zd9?=
 =?us-ascii?Q?FSel1nZS7FrXxJvb7Lf+TamMkEh0o0TFsWKQzKT+KZu/mXlCVqbOehPv/nb8?=
 =?us-ascii?Q?yBHfVAYHFF3lAAHqS66rFCP2dO0o+4uAz+BzmTyvYyQQDe1hx1BhzNRL7z7C?=
 =?us-ascii?Q?yQIXEH4J+Eb1m1CinUjJcgnEbMYG+hDdLR6ZpUo1bixDji62Fa46g6oLW0w+?=
 =?us-ascii?Q?yhaBiKbdcvXd8JYZQy3EpxHMeKaV+C2ZjW+jyb+9+rkVC0DeFuJakRCmm96o?=
 =?us-ascii?Q?9KTmZgzBsoOH0rFZvuItEjR7diN7QxXWKOvv5ISdoLfzFiLOBmOyYNDfD4fw?=
 =?us-ascii?Q?YG8NWVKy3XvcY7H2bYlGUeItcrHwBZQ/7Sm/XyLtJSju65hjKJHNQpIt6svD?=
 =?us-ascii?Q?VdAsN7bb0XlbVEYdmlGRykTh2CJ3kbyzXj/JpxAOKyCx8i7gU3BCDzYTLc+8?=
 =?us-ascii?Q?U7elBtC7i7ksouuIx1jcf7xPznkLr6RP80Ry0wrgyey3UlOXW0mGba620pFG?=
 =?us-ascii?Q?xzpWGwAJzDlO3gt7dW7MKg6uSDggUS048XQbM4VSFJ/krC1sBdrGJhQimgUH?=
 =?us-ascii?Q?fbaTKJqOOOs69JpKVhZWDccDZhj48hAV1DyDTe8LMZmh51rYd7LhAiRQPQSo?=
 =?us-ascii?Q?zEVLvyyi0gl4J8SVod3YvaINfhk7uClmfgSZst09JDMo4neBBj7AdzASv64N?=
 =?us-ascii?Q?SrOPseuaUC4HiR3MaqXQBUlLt9oRbEhRM9Y3PzgB3z2q5fsRQbrKhnlX4Twf?=
 =?us-ascii?Q?aXy99zhIf4twyGh2wewL2wVD0dOfPrwu2W+JeO4/5h8G+HcUIFRF3/AhRFNG?=
 =?us-ascii?Q?4jsp9u5xTli/?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bgKHh9PJlmtIjOVdBF4QXN4lSyNmtN68Hkzs9SH0rnJKVZdVwGPg8auq0y0z?=
 =?us-ascii?Q?hHHG0FkE1KYjg8eF5vbNUu4Rq+dkLpJIzwMfBwqwqc3TXCa6e4uXOLNmNIfW?=
 =?us-ascii?Q?XkxTL06Au2mBTh7iQfKy+2JDm5lfMu4sUPVli9bkwdbf8xJFdn8Urr5uEcNa?=
 =?us-ascii?Q?RVrEenNudaB7I8XaWB+TTn7YxpkCal1PEYZFEuLgXbbbCoP3Z4xRCdnOu5K+?=
 =?us-ascii?Q?YS4b0D5zu4ne6OkfecnpYNYM4U2jLBE6G/GiFGi/piQ/lT54Z7ZOUvmJmWcL?=
 =?us-ascii?Q?nganlrJHUdVnWiPXNI00KwocfIrLp35mOPV0Kz0pfcW7ttsPLADUG3oRwMfP?=
 =?us-ascii?Q?MlplGAn6Q7i2DiAm7KGETMOPZwWhTIy5xGI+cEEme3D31iO7Q8DP5/O7hwZd?=
 =?us-ascii?Q?0iWnZbiMirAfHPDD/QwOAj6pq99DAo2k7m4OpErpW2rrHKu6P8vcQwpQJsXK?=
 =?us-ascii?Q?XE9hVZYmQkilDPqwkWnc/MyjlVYSVDjh+MBdmR3TaC3b/5CIz5W+8nNuLIoJ?=
 =?us-ascii?Q?U+9di30y+D+YX3cGVid9jQ1XHy2vMQEgYaPFuDC6ExUieG8BeifS5eq78yoR?=
 =?us-ascii?Q?LcQjmA5EbmI+lMt6Xd4GEMU9w41Y/tHnCP2Vwrsb/u7DqXTrDCSkLtyDcy5z?=
 =?us-ascii?Q?62kuuJCwTQXRUajYB/20AIr7p/De9OrddWI7LeZDmQl4AdiAn6kbwDQsFHaG?=
 =?us-ascii?Q?00QWfo15LCrrowDoZrHfJM/InaLHKXQguLl7xsK2KVqKPwsQEHJAfM5yj7iu?=
 =?us-ascii?Q?X4gXWZjbTn3cGtjQM2xVhC1YrWvs9ce7JPvaP/3EJXHh+10FcwY4CNN5NgXT?=
 =?us-ascii?Q?XFqDMi3bTXwCwRipzcjHa8M4uKkkLSC0ev14PtYiL7nV7E/zkwn/5Sf2YeE4?=
 =?us-ascii?Q?GbJtwpxnAws3ockIOsSMccxk1Jtqswzmt5+Faauh3HUmXPY6ga7/xF3tCcXb?=
 =?us-ascii?Q?YGFLKzKCq7FMtm/PPnQU5pnww4XZRjPQMLn78TlA3YT2hTr+VMYlc+fnOlk9?=
 =?us-ascii?Q?Kig46PK6BNLoJ5tx2Ga43bnSjoabnCi8KIpuFXQ1vL4TjD0HCJNYd0taEbb/?=
 =?us-ascii?Q?gOZ4CO4GJ6O2yHcBaFMhKSzCup37q+XdZ9vLPBDFFFAxx914TTwdmWId8TMr?=
 =?us-ascii?Q?ESoAnADf3KlT6WNa+8AF5g/A3mxbZysCiEOXoZYaQzkyppxW2VaSKATPNMQ7?=
 =?us-ascii?Q?rhxQkPhiEhZ0yMDR5cMJyS/QTs+He/5pM5viJBys/KEJ/Lku4RDAhfLb9xnj?=
 =?us-ascii?Q?4bM7XjeIPUAyx0UNTMfyavOyAFCdMDYfijW1/qdX+tuJ7z/ZxQCllQa1a/PO?=
 =?us-ascii?Q?oxKwSxtGi6apHZHpl6rykfieCSuJTQzqJm13ikj18HXTu2dnHCZKCmQL7bid?=
 =?us-ascii?Q?4L5hGvkE9U9WWEzvfuYC1tfxX1Ah?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 982f3b18-27a7-4602-0c8b-08df4ec9e511
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:35.2036
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBP192MB3482

On the Athesi RT80 tablet, the MAX17047 fuel gauge reports the
BattAbsent bit in the status register even when the battery is
installed. Report present=1 via DMI match.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/power/supply/max17042_battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index ae7e9b4..fd3c11c 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -15,6 +15,7 @@
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/platform_device.h>
@@ -282,6 +283,11 @@ static int max17042_get_property(struct power_supply *psy,
 			return ret;
 		break;
 	case POWER_SUPPLY_PROP_PRESENT:
+		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
+		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80")) {
+			val->intval = 1;
+			break;
+		}
 		ret = regmap_read(map, MAX17042_STATUS, &data);
 		if (ret < 0)
 			return ret;
-- 
2.56.1

