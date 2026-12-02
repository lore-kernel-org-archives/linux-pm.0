Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796209175;
	b=VNUwy5dfDV1WNltTEy9GvDAfQiouTpv7LMiqM3wPc6xZNsozSiQaCnwqfYi5dek1xXXA
	 fPYhr3/9KO+RJTzBAwoJQQ+JwixQBqH9fMGTNn5e3E+7vDJao0f6W+gsWl9XXGFp9+v9b
	 W3baAMSNg29ILkjy27VLdkWui076z1wS3mxs14akzOwOzTlXwFohie9wzW6m431mkmcGw
	 gjr3A3DBgUz+dcmEEoVfwmeLmSJh7OX/kyaWO1oB+FXTsxxwCsE1RqkSSIeldkCE9t/F0
	 EDRT1w5ckuoOVHUMLqBlmsHNrG97ZTc5MWL3zUDt7h/+Csklstqndjo+plzwwsDdDtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209175;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oTW/5fM4Ii0nPd8fOMVSR+/E/RESFlBE+pgvxiEePu8=;
	b=n45EItkHpDROwLJHXO3qzo6t2c6Gec/w6/MaQhnnJZbH2G5VEac91p8FdHmva2T8zBSA
	 8bu/vvMr1LRWvUHtx6JQgR3dSqlWZY41g4FXiUOBBBolIkyBFaWzKcqnGuNTIUSQqb2dt
	 fBE7jKNP1tgWIhocxgUBFQ9VcZuJqtBo0SwEiS3aH/81ANKUUF7bEo+XgWdGwG3AFNO2y
	 94af8mWb2+XYw9DUl5apu+3GK3/1diBJRVERoxyNqHdsHLQJb91EcpxXG41YbKUP3cNBZ
	 69mAMnLOFmNDJLyB2/VFjlTgqMjaQbo51v/6QCi1G/rjqz+qxTL+vDgbsfSDLquCVqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.131
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2131.outbound.protection.partner.outlook.cn [139.219.146.131])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992DF606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=h10dDkKhy9ImOqumdN5itwcxY4LH8/GQjox/E6wjVwLifmuimGPHa0WBN0KcLHCoL81axB24qRWjwov9pAW77kvhiaqWvSQ00iiWRpsXLP2B8REL+U3MFhAqQpx41m1mCezQy3bkYtq9tAP6oaypRvmqLguSZmIm43Puz3keILPlcZSMzVRWxWHn7CjoxgV+MrEZuECVVVBEjTCVV7s6bGJ0wI/gWbamrQkc80JAozIo6lP0O9QuSwg6vgY0ZVpVFwvnVIAzAVm7Z6roeaJCa2desWSsUDYq7LBRu+QT3i/BrKR3jaKdK5/aFKTrjRrjm50Ini3jkHeEp9TEaWB6uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oTW/5fM4Ii0nPd8fOMVSR+/E/RESFlBE+pgvxiEePu8=;
 b=Y2DVmDJaJZr7Sk7vPJvcMEo/CKJJTP72hK5mh4Gado5vLeo3zQd4UOTySXtxtGFfoFPvYcsvG6lLrlO2rxkQ9FgNhDYsX5741peWEalt11umzqNELwTve6GPaBFKsLUpteuk1NeHBalB6nXmg4H8bpcNDhoioGoqkWiqC8TOu/q6peHPQPRPGtSCPZj79yXQ9C3Rr134JVyo5n+Az93BBK1Xr4XO0pHmz95Pw/x/vW4srFm1ashuThaVhtzxrmHKJR2JZHK5QzuzMzAl2gcnufzRdGaJWDTLk4qGKruBuf/ZGqYEJ0iH8IhK4qGjq5SqH4DOx6LgYuAZ93n8sh8V3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::6) by ZQ4PR01MB1313.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:13::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Wed, 2 Dec
 2026 10:59:21 +0000
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 ([fe80::e7d4:256c:b066:850d]) by
 ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn ([fe80::e7d4:256c:b066:850d%6])
 with mapi id 15.21.0639.015; Wed, 2 Dec 2026 10:59:21 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, Walker Chen
	<walker.chen@starfivetech.com>, "ulfh@kernel.org" <ulfh@kernel.org>
CC: "conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"heiko@sntech.de" <heiko@sntech.de>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: Re: [PATCH] pmdomain: starfive: Fix potential stale domains on probe
 failure
Thread-Topic: [PATCH] pmdomain: starfive: Fix potential stale domains on probe
 failure
Thread-Index: AQHdgZyWQDcXgF3JNE2QiXn7gIo7+LdJlSOA
Date: Wed, 2 Dec 2026 10:59:20 +0000
Message-ID:
 <ZQ4PR01MB120260A600F50AD89D8178A3F24C2@ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn>
References: <20261201140217.3318442-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140217.3318442-1-202300460064@mail.sdu.edu.cn>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ4PR01MB1202:EE_|ZQ4PR01MB1313:EE_
x-ms-office365-filtering-correlation-id: 18af9dea-3a84-4931-ced9-08df50635189
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|6133799003|261022075727099003|56012099006|261021121427099003|261026121527099003|261022105027099003|261026140227099003|10067099003|261102123227099003|38070700021|261028144727099003;
x-microsoft-antispam-message-info:
 QZ/XqZyzLqFT8jAHpXHoWxxZmOAztsPfOl4rU57WZiZ7VOZiuW2hdnZqplbPpYv8HYxEfbu1jZy46Xh3z+sCzhYuTtZZGVrQY+8Nc5qYEQqEYRVqMpUwF+r38zPQrHF2WVZW7FTWGG8ejPikUo1ptscEBUa+gXZ6Q8bxnWMlzcueKheKoB7eQhYg80XJkUWx0KuOF79zd1JxE/BTuCrfT+K1yji5A5cr7nUO5Q69hMA+2oJx9ZiEKkH4TIQ9QxAzk84MAtVqsyRy5sOP83WqSn6hVWGnFZ/QLG7Vx9rh6naxSnIn//bT6PcyhtK1bH88hzyIcC4qrCq8zxptkVohl1KLD4VNwuo4vFHYOcCZg+K2sHrEIJfsvp5NPl6jDtVspyWQE/j/zHNJ887E29pKn4S1eMB0//JAkViqoNmIePSYTBa/xpM9QwOXRYftqmhEPcL/+IwWFRl0R0F19cU+rzyKyYe93c69Po4z+7uW3VjhBCiHMZmPboXFvE5/ucxxf9y9SkPP6Ap8IjVh+3qoMYQe5d5Y5BKqfAZ8QK5kMh5sMLlblxwolKUnhBTNY+fM
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(6133799003)(261022075727099003)(56012099006)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003)(261102123227099003)(38070700021)(261028144727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?R2sAGwVJJ4IxXkS/DmHmmJwemrsk6s77dABGrV6FYuEmx882lUwmOtTM+3nr?=
 =?us-ascii?Q?hfQFiY2y22OwU0XmBbCNJl6WylZwudoQoyHFhdyXIfcEesyXFcHlQV1rRZsI?=
 =?us-ascii?Q?asYTLxPl0WUouagHAEzjoq2UjuFnsZ/9FKbsv8LWMlk/J8Y+svhPapQhads2?=
 =?us-ascii?Q?8smgLHNiscIw1nbW++27A355mB1sCbcATW6RnnN7iRaOC+nIYb3BBfEMZRHA?=
 =?us-ascii?Q?E9TbLUxkHysu5VDGSLe6EQ+aiVnvMgczNRAB1h9+hrwwTrViDdhJsILOAT26?=
 =?us-ascii?Q?KGchsGxgqmDanjAgj0Pjz/k6G0TV2xFfgielbxS2MEt0zuJpgLE/HZweTIaN?=
 =?us-ascii?Q?VF3oEzVvt5s0R/j9AV2jPwy3yEM0cyax5eUl+H/wIQ4t3d3THpyO0OKPaI7Y?=
 =?us-ascii?Q?JdoXHvwR8m2nNl2yPUKO3TWLjxv8PODwRpnVNqeuveKJ//3bAJpVMQJBWy35?=
 =?us-ascii?Q?EdyKXrZFjXBEJX14BiBK+iLHzWuhCB2Z2nigV6CrXUgnau3a06nu8e0IRC13?=
 =?us-ascii?Q?EiPNSLYNMM20ekuic7ZZ1aoGtDVGyoNbGAOLWLHbDDeync45Lms2pjAdQBiL?=
 =?us-ascii?Q?j0NnzTdwtmNaSdze2+hbcDvcyItsXvGy1D/6Cn5DdUGynZxM4pjUP7U3fiZz?=
 =?us-ascii?Q?8+kaT6H1UkL52ZCb3TTGr20VMQgmWihP4RQmg5fl2P6xHvsiPGyDxfYCXFko?=
 =?us-ascii?Q?zn24xRgLaFkBwi8tgjuIeLDDa9f/MKgWGZI43fKHrHOOv8QbDHuXKdOk4ogs?=
 =?us-ascii?Q?4CZqkKdGincKqLYETWDpODbKiOWMQS7ibhIE6tGlSIa+YKW3eBubMhMjL53l?=
 =?us-ascii?Q?xtdR4ZbIcrkQdZMzDbBB50JqxI8zdgHlSFRHHsIm66KTSn1wqONW5Vhxxy9P?=
 =?us-ascii?Q?MzQOyyxe5Uix9B7IOeFcYg/8nuyqyzHjC1Scl7tw5pbPTRku+wJ/13y0DHLr?=
 =?us-ascii?Q?RqymVR3+CSu1SVzxWfMZ4/6HtutKOQeOYXIqdTmaDdafDlXv9J76qYjI60JH?=
 =?us-ascii?Q?uoVj4iQrubHF3en0ysMiHkV8vPsJjFuKuGAhFoqBHentAt0PCwWMZ8xsILm/?=
 =?us-ascii?Q?hQKUymn6MkZ6GVOik0QPQKV/65Ov98LyX+Wzf+U3f4nIWgUqqKlND8qv2UDB?=
 =?us-ascii?Q?ugawkZ8Sk7pKN4yw1zi/Qny0nZSe9zTjpWu8mSl2Jo+xIQdN48qEcR7xoMs7?=
 =?us-ascii?Q?n9pcRqPTkbARUL+zK0H5b5P7zFkRH8FstbnKJwr75we7KVb5s4Y5OSLr/hAs?=
 =?us-ascii?Q?6mEfqSGzxA+KVj6IzfXDVgOGk64gSDlsKWeHS0c+cQ2zN4InsY6G53+y1MEs?=
 =?us-ascii?Q?K3FmxbZJieRmB+Wq5k0IbeNAtvsw4AVsYIeFo3RCR5zM68Dzutn2Ta1dgo6i?=
 =?us-ascii?Q?5JfcRowUBh4dfWAEmvRtjC0RwxJHWIpq/BP9GthXLhcPYdQ3+0P+TyQOe9yg?=
 =?us-ascii?Q?nZ+5uI9nAXgpMCW9RDbgwK5AYfp4BVCVTXaetrH10B5e2OP271JpP5+PKVta?=
 =?us-ascii?Q?8prdSFiB9luCpA8pu4QgjTSSCwk3T6P+2W8ml6K4yl7pzUVUn2PLBLR7Ton8?=
 =?us-ascii?Q?BfLZrkgqI1aY/gFwx5HJ1e2Dz2tw/A5vUAlDM0Sztun6/V5j+kCUxVJ56Q9Z?=
 =?us-ascii?Q?uJRdaYN5cdhC8FBC+A4iohnWgjrZQLTEPzn6mishHeqxySpLmFw1/zXLyIdm?=
 =?us-ascii?Q?JUrcVkph4DksRa3Hx/eOb/umbJsZcrmZGcooaW4TGDQyQgyEyRByXUoPHCF1?=
 =?us-ascii?Q?qwdpvccBPwUOu+Sq9T8R7FG4ORXWfV8=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 18af9dea-3a84-4931-ced9-08df50635189
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:59:20.9719
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: f1peJC6V5pvFN1i2dPq/1f8H5SxzJUjh6Hybiw1M2+s2FmPgjFISUm+VkpRmTDZ1EqlMmrJHQzQpEbeMYqiIlIKrYs5HT5stsDBkNPWD7fyVuvkluAzbRxG8JHO9c3JK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1313

Hi, Tian

Thanks for the patch.

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> If initializing a later domain or registering the provider fails, probe c=
leanup
> frees domains already linked into the generic power-domain list.
> A later domain-list traversal can then access freed memory.
>=20
> Check domain initialization errors and remove successfully initialized do=
mains
> before returning a probe error.
>=20
> Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Looks good to me.

Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>

Best Regards,
Changhuang
