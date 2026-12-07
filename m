Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664657;
	b=JcoLy1bFcr5/PrZhJE+sA9tz4OTTkMT7ZdBAJBU57btFxVwD9PP5X4O3wJxO0n0DMUDN
	 5PPChel7pboiGBvIIHgLgatsLJ9avvAeyvCYGFvVEADFq5a/wHy8jbhiHKPiB5rj55M5N
	 5uzRkmlSgwNho2n52DLFJaai7HlR2jg1XEIF/TqYxybg40+oeR3lKwgQMielgoPyYdhN0
	 86IHsqFtV4BWtFXwPe5pO5wz+A0SdCadyY/gbfGEHI8pKrAXHDDwdNSJTY01vOTig6G28
	 WIDKlCnjm7smUpPLZEYUyyWmo1hV7vD/S1hc6Dg6vSiXeb0qqp7wpqhj6xF0ALkjXEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664657;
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
	bh=/xJWtQ563Ikiqhtw0BNaJRUov6YRlHMhMWFt4EuDoNc=;
	b=dfRr8KPEL4OjMzeUjOwALzsMcrIeoG96vWx9c980frSM6DXnwie3614qwdSD21OfjzNd
	 yUz6Fd98iN4z0MDDCQuFNxZJh3rvvwcx0zm6EBeWcbFr6pXv32WHJMXzTdF3L3bo120i5
	 Q5WlzKDHaSiHzKMUnsOGcN6JdjW/genNNoJL89OPYvf/5mJtbSFa31D7oJ8mzdcqfQOMC
	 JTZy31FnuKVhMZSxSenxK7gbvZTyb6+tA/lyj+qbKAvnLVLVjWdGPGX36GqruwpjE8TRY
	 raomRtHEaCpH5hNvwDD6EjQNXiimqGQtN4TwNIrkF6ftOMz5PQywoVOnzXXgBCVUHpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H2z6++YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.5
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010005.outbound.protection.outlook.com [52.101.84.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84648606A31D;
	Mon,  7 Dec 2026 17:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84648606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H2z6++YR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X9SpONPu0hAzBC4gVYes60zb0Y18yB6DDpC6o4l9v6UWDTg8Yx/lbDItlIeSRYAXFrtzy3xD8V3HeF6jn79w07kSHilsJGhzDhnYEJdxYWVpDN62ybFnwXcZwxUzEtwoBUcyOBBxzARfNp55zsdf3pqCEji7BH5Yg7r4hVNHVDxm2wr82PMHDMvbo28ydoFvdkVPLh9yPHidwymOC3cqeHNVB9GL99KxjiEkAzUGyPW8sRrtfdBf2jAovtUDoKt6QZy0/SP3lVAAblIYr3mwJ6LW1ncamwNHYtF8WMFT+fhqEDzEZJp0NV0Oz7VvPOnMDobhMd5Iqb2Sqk1VvaWQpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/xJWtQ563Ikiqhtw0BNaJRUov6YRlHMhMWFt4EuDoNc=;
 b=Pvx7PEBvEosUFtSfcCJYweADDHEe8L3PhXdMEqem7N6oqy1S+houmibz7y7HOA1XCHx3C7Q8cB01m5E+H1SzEbriPfUN0kTnylUZ379k6bFVSnad7wrVIo7Ak6VJKrE+VxSoF9Xg5tmBhXeTL2W0s0d+xEsKJyJU4OpkKDeDJbWN4oRpfNTku6mzDUzdltyU91Ef62tINLIXGZktwHQc55AdRcQODr/b9ktfJsaSp9bLi6+MoCRNStl5o2cnEuxa4P+0OBd98FJd+9ULtU7RI0bs8NukhI3XnhAg7ImcvR5mFvu84DyoXbqNX8GULSJgKuanDoTfM7ipJ+mOuy55sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/xJWtQ563Ikiqhtw0BNaJRUov6YRlHMhMWFt4EuDoNc=;
 b=H2z6++YRKruOM2airvujRLv0zkr/qACQ8PFDO+MLxWrt/hJ5Ate8pXUQicRz3rZC27ff1zak2rYrWi5h1I6ioNKhLJ0jT3UjTzPrxVLEiMdvMMB1Q21HiirnBbWAih1dy0lvcQqZ/GuSrZTQ8wHOH+KOsMqhk5EA6MxbY+uuWWemgZLP0HirjZlG4o0CrCHEgEgMcW6RbQp/Xxkf4bWOZBRVFHujOYN3Wq4epELLu5PTt86VskTmiJSV2alPTyS9uAl/YsfjcUkVXpR/r/XR/FXcTy/T4acR2zMFAEJFJhwzjikwq/oGhkoy1M2BU2oPW2Y9ZxNP2ZY7Dg0Sl6oJFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB10622.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 17:30:53 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:30:53 +0000
Date: Mon, 7 Dec 2026 11:30:45 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Han Xu <han.xu@nxp.com>, Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in
 exec_op
Message-ID: <axbtRR9crCH5hYGu@SMW015318>
References: <20261207172003.59613-1-s921975628@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207172003.59613-1-s921975628@gmail.com>
X-ClientProxiedBy: CPBP307CA0008.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB10622:EE_
X-MS-PublicTrafficType: Email
client-request-id: 77723376-46bf-4f67-aa39-6028946b2d4a
request-id: ed6a4331-3fc7-453a-6c92-08df5487d828
X-MS-Office365-Filtering-Correlation-Id: ed6a4331-3fc7-453a-6c92-08df5487d828
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|56012099006|10067099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261026130827099003|261022115727099003|261021130227099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261102123227099003|261026121527099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	G6De/BFdxht/vif5U61G4skSf4PBnu2ogOzdW/3ovx0kA48ZIDRz0aBxTaI5wEOKAGJd0VSnLD8yZDTHeHUgORa9Un9KQHUfLi2zrzBpW7ny0DEXX2zGWLDalK/6FomA42VoqODlHBQPrZy6AW1hBvof1ljTYEZUEjmM2pDDDDJRFUzzn5+MQSoVDEOSODQUXcc7jVEsADE0MYbFWPIIbpmtbAhETT7x9OpA1qiCM1M42O0TX0yrIiT/rWuFfwZRcu/wo/PQy1sKPcNTbuALQBbWnBDl8dGqpMOP+gMrCTwdHNZ6FW7VQb1FVrKwzGNwUG7/tQ3GGGECGrmBAsD8PSQ/Jt1GnkASFvF7kLBNjKKHbTtKR1AyG4EwewYLPGeaueXnUH0V+iaTh2QrkvEDdIK92OKmSIsEVD9lB0ovgiYZZqZzAbuxeoUr2x17hH53NPo8TIwPzpWzqNKoImEIr6DOg3ciaT7GxEGBqoOuMFJmJcE37d9TU6ySa6/smpS7VAuoRyUJDLINq8X/C3WMj4N8edO+dKj/eKbOdt8QJTBBc+VFZKUUsZRbp3dlQPJ1sEIJtfWMvujwGcdSJl/NBpMvMYR2/h7TTzLk/Le/A2mBFzcALnCkNyI6A2I79NRcn9Lco0tBSArY38a+EsWV/HrpnFM+2zz8ZFJyzBP9u3o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026130827099003)(261022115727099003)(261021130227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261102123227099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/AlRtmnpwH26S/KJBYHHvejoUmiFEM9VQuT41v2OYrTACzsvwXzVBuuwyMon?=
 =?us-ascii?Q?yE9KE+rHRPybG66MM9S4RPFol7UmUwNvAhJVIXVOL5MRbW2lvDm6KcQt1LRt?=
 =?us-ascii?Q?AixDv0iroA2iiWkeOjp1p7yS31H5EwRouNcP+sUSZdO3JKbJsmqRYYmXDiQ9?=
 =?us-ascii?Q?82ZRGEUJRrPkvr8EhJHHLSeWjoY7J1ngwfuOFosM1ywg3eJMful7i5ToI0sL?=
 =?us-ascii?Q?ZSWroJp4301SatmM/c9gnTH/Smn/GtIziJNHYAnmEltJdi2kDmEZdtVeXxdM?=
 =?us-ascii?Q?MrMAlL9ypM5o4QSx9edhzOshEsXfrap6AjLA7E8IvX7uEKfxG4E7+Bms8VrI?=
 =?us-ascii?Q?puwswuzrHuMmTV9qD8Y7n6kLmM5mHWBLSVu3YUQoLUno9+W3pHfr0Z5kp6TK?=
 =?us-ascii?Q?vMqs0/kD9T/8dxppBsbAZ4ewHPr0U+GlyU1TE0ZyErsMM2+yHF9qjc1USkgb?=
 =?us-ascii?Q?Ja3BaiEZhmreXTn0SHQjGJv/eZLpX4TNIVhPcv/JjEzxisVGyc+V+Yiqzmwf?=
 =?us-ascii?Q?V40lF5JklZwGpuP0XMkIEHvJmb3nmG8J9nhBYVC0zZkQK5r2f6d1FUbuNF6x?=
 =?us-ascii?Q?bHwJEnczfdPiea5pJR196l4Yh89wo1yjsCEOkXLJx4fnh8anqc8zbptaPjkZ?=
 =?us-ascii?Q?P9609Ir0pNCVT+ndYzSqceX4CN8xOi3IQ1G+tf2pjC5+MdQy1nprrDBv8cqD?=
 =?us-ascii?Q?Vyx4O/01ueHICRThYeP+fJfN/MEEv1FrXIvi0TZMbx79qMHJ4yyX4JqljHFE?=
 =?us-ascii?Q?9px7HZT+NV309RNWiB49kdQNfk2UcEiga2IEdYKa2o3eGs4c9A3viSsexa6f?=
 =?us-ascii?Q?lv1mDuAp9QVVMEPuDi2vPcWruIIg4owKq7VZiHZ5QKsOz/EUAkd5OraWPWDU?=
 =?us-ascii?Q?XkNjvX+lg6jWp9BwYNUIeWrOozekJYLU4fg6d3cUf1SQljz4RTy5x/WV6QWc?=
 =?us-ascii?Q?O35ESaT/cxQOri61ncbXjoXoPXXNsBsxlPgCjnRBkdMWwmLvAADCHvH8rGJs?=
 =?us-ascii?Q?r7FqFE4Rzkr5WvUO0XU1DBh8wOZBgFYF7tmx+YMrewL+OBqs2ALrdwvtsSyu?=
 =?us-ascii?Q?wv0K4Rgy+p88Da+KgiSrRzEoBJkEwUK7hi0E5YaYr+8FVqTwKT+xp471qmMI?=
 =?us-ascii?Q?29YnsVxuXrjUnrRpAqROezzcy9zeNZk6oal3gJHSHBdlY2yCSSQOtOGLJUFG?=
 =?us-ascii?Q?GTS3ohTtpiJC1OA//l1wx34pJUvvJXJ9oQNynbNRKAav3UuJFbkdKNdI44Q5?=
 =?us-ascii?Q?wdzJY6Re2euwTID3xwUo8ardOsj+zpMvRjuHeLz6OoujC0WN0a/s4Kiy537r?=
 =?us-ascii?Q?qAAT4RhBkrZPbxNiPqVVRV/KonGBrRdByo4FammxveaqB3VsfP5H9VCfWYQh?=
 =?us-ascii?Q?9Kfy/3vvNo6n4msgXuB1AYflkxDwjtKlzjYvP2tBZCaIEL50S/iq1Zu+7uV2?=
 =?us-ascii?Q?UUCBL0aFn4SzSVZANGS1s65rGGvAJG/wC8B0TJldJ+1mbrxRQEYGnsrdF33s?=
 =?us-ascii?Q?OBUZWesoEOW4seI+5deOEmvIY9bxfWCBQscVc8SEcCIo3jxDratT3TBE7jeU?=
 =?us-ascii?Q?WvFDIL5RqxAHAuJ9VzSs5qh6gfTbXysaHGjtmpRn5WUOLA27L3eUpFvfluEa?=
 =?us-ascii?Q?gehoc/ItChhH1aFgjqmbF7v8VXkj0LXBklB7ojyE7lF67WjCA3A+xf2Ugc3w?=
 =?us-ascii?Q?R+NMfgAFBfzPTgA+BU3K/m4L/06mZTCI7QIizc7vz9tzC3jtfmSJGYO9W1Kz?=
 =?us-ascii?Q?IzklHNc8x7t3jl+9thJegHSmznNrcQsCcw92xjCqN8xcPBvqjR5d?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed6a4331-3fc7-453a-6c92-08df5487d828
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:30:53.6707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jk270a0IFozYAx7Hq/y7KyIvh/kIrNThtU5W+uxJ7zOA1D9SaayT1pXUfB62OBUUz2gooOs7rCRn95BUxz8vUWTu5FMj6S5XbsHqqiCLXi25KRc19FBZetDftud01bms
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10622

On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:

Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()

>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> ---

APIs pm_runtime_get_sync() should be removed after convert all. Can you
grep all for each subsystem to fix all instead fix one by one?

Frank

> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
>
>  drivers/spi/spi-nxp-fspi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> index 66cb58f95fdb1..814b4feefc8e6 100644
> --- a/drivers/spi/spi-nxp-fspi.c
> +++ b/drivers/spi/spi-nxp-fspi.c
> @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
>
>         guard(mutex)(&f->lock);
>
> -       err = pm_runtime_get_sync(f->dev);
> +       err = pm_runtime_resume_and_get(f->dev);
>         if (err < 0) {
>                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
>                 return err;
> --
> 2.34.1
>
>
