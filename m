Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987565;
	b=Nyn2oMORqOAL/9Vqw+4rR8Vd+5Qom28ZmpuSppYVxxw1DR1xJWbeYhxAaGUmtiE1RPwP
	 aDqt/TI8jT6wM0jTZ7rEYVSCRn+ZRQWWsJMHsacCQazQfYjBkNvn9QwssXQBPBnaLOPgR
	 OU+G6eAkKBTZidNMpU4uiY/UUodKGSoCn4Keo53lnRNQ8T6q+KwY8Xt10w44LMuta88Y3
	 7/1/QSfi9HyH4f8ZDNQdF5DgPFl85JnjyzhacwzroE5RkG9MDbHpnK16cCZ0xsV35lyoh
	 JFil3pSeQ8hXmElsROEUssxAG64pSnXoIaAw6CL7wwtT2yXhcngKgLRVjrhMghNA66A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987565;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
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
	bh=C9bIGEVwTbCGXjS8Xib8Pc9yUAPZYfe3XII5iNg8RIM=;
	b=OA3NvbOdgTLGn4nZO8aZMhr0yNGKSkiG9ubO1VvLzYp45+rU0P8e32DC44eZzw1dVBL0
	 DOObgeODPUyRbL7mNvkV9p83fD11i0dbfmHBcxJVbFg9oKOEwDYFoFGxcgZcg5Y1N3yOP
	 8EOffdBu8RFGJy44KS2rIa0PZ2krl/XOI6tWCD8f0MWliSXcvtIKcE90osKHKzoCjxF2O
	 GQt/XR07QJuVmvcW537SI1i9DDXFUoEEmPKhAVKcnQOR4lr1wjm60dJudy0nmbc+tjU6I
	 raDhkhVeGH6AZGM4j/esZE/i4i6Q0mlNXLQVHKkHpKE+xEKXqx1viWRFiWWk4kO15FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=Ie2UCSco;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.47
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011047.outbound.protection.outlook.com [52.101.65.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C872B606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C872B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=Ie2UCSco
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QGiaDiAnb8qRlu0rABGCkAXWvyRZd550Dq3lNkdReyd49F3HqeveGTsh+1zmsLCcaTq3GyxTREB2Nxppw/GneHWdNxFv7zfVRmr8bmMbfhN1Dv4+7hc+HtUlmao8P+Ym5uxYS6ScJ032OyLAqwm7bAvwANgSZBok0xZdmLM265wmvMUIWDOmHnLCLHcVkCL9YbAC1ktZvzhyh/ygCP0kS1yaHNmqgQLfXJ3YvfLc+3bcBqGlI8iXFiMjuQuN0p5PnY1a/rtcLuVCAV3EApkR7DzJpg+NafM7+lATyFiYTijrIB7uG+kf1KFsilycnia9myB8HhY1yBii0jg1yegehQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9bIGEVwTbCGXjS8Xib8Pc9yUAPZYfe3XII5iNg8RIM=;
 b=jaX1N337dRFjd/RsFfW6GD/I+rph2LTeVkB81NF4VBHgDpom59xMiRF/7uku6WgGzuR7hl0KYD+NNmaBI/f1XFEL2M0n6Pfxp5IhRn4RTgUe7iGGGwsyzP2MQLuVDs6B6VQeDc8li8+kvZeLIOHJ7uwMpJ9+wSFF1W504LMrKycwrcV69yrpt0KVfrLocPPFz2e4tQ3xJp/G5zyz9OLIcZqdI8MuHKhYeMA6XXuHgkv7Hkt8yJpNYDSXkZZuP6JNuQvNc8IIICpf6qFK+N+KuAgBdsMAHE72K6EPzn6ldzN7/RughV2Ub2ts5IK1cL5+r6+tx2fvZQFdtpy7+1Kw5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9bIGEVwTbCGXjS8Xib8Pc9yUAPZYfe3XII5iNg8RIM=;
 b=Ie2UCScoEU9Vb0AhvLhrZ35LTwKKhFfy5kLKPamR22e5kdewJD1+VU5hh2yDSOiLeY+1H3j1PDlBgYgg/+9n/DCAYXUq0Az2fI4/zrKl7Xhv4eUmyPH+/MC6hd4TUHyuh7r01qgQQZLH+DTg/FPRs5ixnfOT3ynyEXRo9my+knHpD80mipl0jdm8/aMPQvoLKf+/uCrbzbv3rbv/hf1iRGGRW/U70lWpi1HsKZyytLQ+0hRPI3P1oYsoC4IeQJ/6FX31bH+jHndY7/R7BdlAEj6j6v8rr77ctSGcPXMLCc4sAorJVz+2mZ/KoLnWO7xrM9Pk1e3xtmZCfDUfUVlXoA==
Received: from AMBPR07MB10688.eurprd07.prod.outlook.com
 (2603:10a6:20b:6a7::16) by VI1PR07MB6333.eurprd07.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 11:12:41 +0000
Received: from AMBPR07MB10688.eurprd07.prod.outlook.com
 ([fe80::893:3b00:dc0b:78b0]) by AMBPR07MB10688.eurprd07.prod.outlook.com
 ([fe80::893:3b00:dc0b:78b0%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 11:12:41 +0000
From: "Xiaoping Yan (Nokia)" <xiaoping.yan@nokia.com>
To: "rafael@kernel.org" <rafael@kernel.org>, "daniel.lezcano@kernel.org"
	<daniel.lezcano@kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "leitao@debian.org" <leitao@debian.org>,
	"luoxueqin@kylinos.cn" <luoxueqin@kylinos.cn>,
	"artem.bityutskiy@linux.intel.com" <artem.bityutskiy@linux.intel.com>,
	"lenb@kernel.org" <lenb@kernel.org>
Subject:
 =?iso-8859-1?Q?Fw:_CPUidle:_menu_governor_selects_C6_when_thread_is_block?=
 =?iso-8859-1?Q?ed_in_ppoll(100_=B5s)?=
Thread-Topic:
 =?iso-8859-1?Q?CPUidle:_menu_governor_selects_C6_when_thread_is_blocked_i?=
 =?iso-8859-1?Q?n_ppoll(100_=B5s)?=
Thread-Index: AQHdh/Cq/6jPUADIH0q7/Yi3KwdHc7dXk/+KgAAbB54=
Date: Fri, 11 Dec 2026 11:12:41 +0000
Message-ID:
 <AMBPR07MB106881137FE00BA8596ABF07180532@AMBPR07MB10688.eurprd07.prod.outlook.com>
References:
 <AMBPR07MB106881077316358CE2FC01C9180552@AMBPR07MB10688.eurprd07.prod.outlook.com>
 <AMBPR07MB106882739B13EF32FE384FC0280532@AMBPR07MB10688.eurprd07.prod.outlook.com>
In-Reply-To:
 <AMBPR07MB106882739B13EF32FE384FC0280532@AMBPR07MB10688.eurprd07.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: AMBPR07MB10688:EE_|VI1PR07MB6333:EE_
x-ms-publictraffictype: Email
client-request-id: f44a3f3e-35d8-432f-96b4-bffc620bc218
request-id: 3a8d3393-89ad-4238-da9e-08df5777ac6d
x-ms-office365-filtering-correlation-id: 3a8d3393-89ad-4238-da9e-08df5777ac6d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|38070700021|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|10067099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261022105027099003;
x-microsoft-antispam-message-info:
 N39ryGBXzyqSTm7Lmjf1fgb2Jqy8GMihs1rKFGIgS0iRga+K5WuXfydwh+sKVPRzke3cdw5GuwVd0NyB8iuKk9X14uLA34bEd07I4Ci1TWtE9R3laUpNG1ucuDFZ+wQ7Y59Lsgh0SOS8QOJ8+MVb8o+q0oBiJdQz35e8+3ViRpCLTTfMWe7Oec535vHXU1Zm6ia3YX9QV/Oq9reLXML/zq8RgIq18jh+HOScJHYkiBh1kkNS3aQHjEbZ3ACwYJGEZKZ64MLEvEumbeI0YYrrJJePoSs8N94/KAtNLbPemqxv98RV5wfjlC4CM596eFdRT8zoMe6FgV2fm7TkdEJOJgEIZx0wAD6i1vOuouIT9HWV53ofO5hb4b0nXzXabTcyZvKqaCuYw/wYQntONcODwwu9BEB9fSSklKzj9YnZ+trZ3leHHaIGD+yW+J0R3VfQHnFttwxWCHv9F3UQpdUKZdxikh3XyRMzs+3Ry0tZU7t6DUMRnaG1aMsLl3cBuWnyagAbhBebmSIWmxBPaY4EqXeHk6LfiQdWQKlhD01i4qNgpE1KEDfS/mfrmd2mSw0RVYQp1zfK2Fg+bWDFBdjh1/EBP0le5/FP2CJZUJDSCjk6OJZMwLgreco5ytIyZck/h6qHix9gvvJOYXVh9rCjEz/f9sYhvDHyn+PowlC41B+ma8WYjOTBudysbLR+o1/jpdT2Fp248GG7pLMrtl6kEfTMAtMDF5NH7Vg/L1XJiNc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?9dLQ34x6yhqlW7AhMg1qs8kMTVwtDSdQWn3sm86LodqNhbgdF7v1fcGr8c?=
 =?iso-8859-1?Q?FJZc7tYwMebTU2WVqtQamxhWLAmRnVjp0BhnJEdoYP8HRci7DqLf4wcLXE?=
 =?iso-8859-1?Q?ft78aaYX4vPeiyOepnRomrLWGOdztXdOPvUFEnRXz76Qv9Gb3lkQdQ5sTX?=
 =?iso-8859-1?Q?ZFeh1UQMgAEGvtroVShOIFzLQCkFBRPtZNyZ4lFrCw5uLUiOVkD/lVCAFw?=
 =?iso-8859-1?Q?VWSzK4cLa0c3nwGG1z4f0gEJAGs7Rp06442YmdihQ4V29H7M4GZG6vKyaG?=
 =?iso-8859-1?Q?58sHaqpOPAOQ8pxW0A4ypANQSA8XbfdGls0iCSBUfy4xvu0BUgvRGtDZsK?=
 =?iso-8859-1?Q?5xKjy8bcWeK4WfeX/sztash3LCmAgsrdxocBX+/JoKxQlRSjYDHE3llF2v?=
 =?iso-8859-1?Q?YeFme9P7gj8IhFjSPGM9pFCggHhwIGwxWiVNlPcTDQ49klz5NjPiXPHVvO?=
 =?iso-8859-1?Q?aaH3kVY5BUBWtem/T7pJX3aKV8e4rHXJoFxSJ3XZ+nXWcCbMyLf7VSHzaG?=
 =?iso-8859-1?Q?rg0+nY3QfV3T0fRpCi8aDManGGMdh7yr8wbvwunnlamBzhtDZukXvptkD0?=
 =?iso-8859-1?Q?zHHJWswU0VWb1V2A0hPPWKh/e6j5lo0Hq6XEL82+yz9wCvEwYVHaC6uBNv?=
 =?iso-8859-1?Q?z9vS0DqNyG9nBTygPzJg1lhkaPdPY211cTyGsgrbgc6ysuedX/9hg+HuhH?=
 =?iso-8859-1?Q?8eqbjL2vxRc0TP6MzthYAEX5I0dOcsjyOBvxrCYMx2UbREefZr7Er3ynii?=
 =?iso-8859-1?Q?ol1rlYZTG/DGRc2fICFqN9OmJHCvCGoxR8xzumV+nPOY9md2OnzDfO/RXB?=
 =?iso-8859-1?Q?9GkA0a3osXq1yqazBCDLq1d6pSgLe/BuFDL6/nGQBWToKa3CJxxnuoz3Pa?=
 =?iso-8859-1?Q?M3KfMkr5iV/ycWqb4dYg1wRJg+/PCT3+jb5sbLe/4vHaCZM8gjLND1uoyk?=
 =?iso-8859-1?Q?XOMs0zpZRLv0R2sRkfQYId/uXAp9SmvTFIvOV3jow3YKJGYaFfeQgtoFAZ?=
 =?iso-8859-1?Q?jtZWPJhKMYrH5LhmOt4MO2Q4e9xpCs/kq4Cbh8XNaWvrCCa40T3HdYdhnv?=
 =?iso-8859-1?Q?RqUtAuhoDLtUzmSwzmRFxf1FJzfD4dUfZXxj8OqWbfRUX7FEPm9vROmWjt?=
 =?iso-8859-1?Q?bEbafU3THyvdHD7WtBoCy6mY32r7uJxgc+d9jOH0hxS5hAVFzIRYPz+ikH?=
 =?iso-8859-1?Q?k36KzpmYEyfUw6zVckOCUT5pSY7IvIW5aLi0r97Wu4d4E9KfOMto1AAchf?=
 =?iso-8859-1?Q?0xLd9PA4PlaQZbCru07aSFliEMcanDjN/d6nHd2MozFboBG7dKI+TcyjoR?=
 =?iso-8859-1?Q?fEAs8PXiXc3zQjhN5z5OU3OuNcG28B7erjp2BZXgva+4cRFZilkspJzdgs?=
 =?iso-8859-1?Q?0ZoNor2Wq+5LelUHzQf6RORKr/NLxUXCy/SbxfUSYb1Iaq3rDKJiDbsn0K?=
 =?iso-8859-1?Q?KR162cOE5KTPukXhx+Rjx0G5cUQNZeyf2/RYibiabv8OM2tc+wXBSRfxUx?=
 =?iso-8859-1?Q?4KamntvpM38ydg9Tt0TqjUsMME2uOwzC7GPNBOxep9SDX9pIqpphuR/7Mi?=
 =?iso-8859-1?Q?goEaNxRyWo0naXarq0AsKzU4vWE9F0MPIddKrXv0CNTIYtRVK0B3JApyZK?=
 =?iso-8859-1?Q?hTHJmTUrz10LYIG6IwAIUCEHwh2oqXRMKzwO8JsEyhlMUqoNiD+q7F2dZJ?=
 =?iso-8859-1?Q?MKeugMf7U3N5+GTNCgqNJrQ1EQ+HW2bkMQbzesIwbJtaKreHpepyc5qUPt?=
 =?iso-8859-1?Q?nuqZQBnsjneLKIQ0fjeKNc/tPZuPLDwkczMIqdXn3Zy0qyIBwLk87YqtjT?=
 =?iso-8859-1?Q?FspSMMy+rSID+wqg0C+0hWk4itldBC8=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR07MB10688.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a8d3393-89ad-4238-da9e-08df5777ac6d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:12:41.4939
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eA17enb9OAVauhYW/o7N9FpSBCs23IPalICjjhJTsRpb5//7AA905yV8YHlflk0w3PCGQS8tLLvlyCrXNO6Fmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR07MB6333

Hi,=0A=
=0A=
Sorry, resend this with plain text.=0A=
due to this error:=0A=
Your message to <linux-pm@vger.kernel.org> was not delivered to the list=0A=
because it contained a HTML part. Only text/plain messages are allowed on=
=0A=
this list.=0A=
=0A=
Br, Xiaoping=0A=
________________________________________=0A=
From: Xiaoping Yan (Nokia) <xiaoping.yan@nokia.com>=0A=
Sent: Friday, December 11, 2026 11:29=0A=
To: rafael@kernel.org <rafael@kernel.org>; daniel.lezcano@kernel.org <danie=
l.lezcano@kernel.org>; linux-pm@vger.kernel.org <linux-pm@vger.kernel.org>;=
 leitao@debian.org <leitao@debian.org>; luoxueqin@kylinos.cn <luoxueqin@kyl=
inos.cn>; artem.bityutskiy@linux.intel.com <artem.bityutskiy@linux.intel.co=
m>; lenb@kernel.org <lenb@kernel.org>=0A=
Subject: Re: CPUidle: menu governor selects C6 when thread is blocked in pp=
oll(100 =B5s)=0A=
=0A=
=0A=
Hi,=0A=
=0A=
Add C6 info from the test env:=0A=
[core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/name=0A=
C6=0A=
[core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/residency=
=0A=
650=0A=
[core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/latency=
=0A=
170=0A=
=0A=
=0A=
=0A=
Br, Xiaoping=0A=
=0A=
=0A=
________________________________________=0A=
From: Xiaoping Yan (Nokia) <xiaoping.yan@nokia.com>=0A=
Sent: Thursday, December 10, 2026 17:42=0A=
To: rafael@kernel.org <rafael@kernel.org>; daniel.lezcano@kernel.org <danie=
l.lezcano@kernel.org>; linux-pm@vger.kernel.org <linux-pm@vger.kernel.org>;=
 leitao@debian.org <leitao@debian.org>; luoxueqin@kylinos.cn <luoxueqin@kyl=
inos.cn>; artem.bityutskiy@linux.intel.com <artem.bityutskiy@linux.intel.co=
m>; lenb@kernel.org <lenb@kernel.org>=0A=
Subject: CPUidle: menu governor selects C6 when thread is blocked in ppoll(=
100 =B5s)=0A=
=0A=
Hi,=0A=
=0A=
I have one application which can handle 4500 application events/second when=
 system has C6 disabled, and handle ~3000 events/second when system has C6 =
enabled.=0A=
Now I'm trying to modify the application in such a way that it disables C6 =
when load is high, and enables C6 when load is low.=0A=
The application is aware of its load already, and the question is how to en=
able/disable C6 from the application at runtime.=0A=
One way is to set PM QOS by using /dev/cpu_dma_latency file, but this requi=
res root privilege.=0A=
To avoid the privilege, I'm experimenting another way by setting a short ti=
me out (shorter then the C6 target residency) when application is waiting o=
n socket message. My theory is because the timeout is shorter then C6 targe=
t residency, cpuidle would not select C6, and application will suffer less =
exit latency in such case.=0A=
=0A=
I wrote a test program to test this, it does not work as expected: latency =
is indeed lower, but the CPU core enters C6 even more times compared to not=
 setting timeout, and every C6 enter (usage in cpuidle sysfs ) is too short=
 (above in cpuidle sysfs) to match its target residency.=0A=
Is CPUidle making bad decision here, or have I overlooked something?=0A=
Any idea?=0A=
=0A=
=0A=
Test env: Red Hat OCP 4.22, kernel version 5.14.0-687.65.1.el9_8.x86_64, wi=
th Intel(R) Xeon(R) 6781P CPU=0A=
=0A=
Test program:=A0=0A=
The test consists of one sender thread pinned to one core and one receiver =
thread pinned to another core communicating over a Unix domain socket. Send=
er sends 1 message in=A0 every 1 millisecond.=0A=
The sender timestamps each message with its TSC immediately before sending =
it. Upon receiving the message, the receiver reads its own TSC and calculat=
es the latency.=0A=
Test (both run 10 seconds, sender pinned to core 4, receiver pinned to core=
 5):=0A=
Test case 1:=A0 receiver ppoll on the socket with timeout_ts=A0=3D NULL. Ex=
pectation: the receiver core always enters C6 and gets high latency due to =
C6 wakeup latency.=A0=0A=
Test case 2: receiver ppoll on the socket with timeout_ts=A0=3D 100 us. Exp=
ectation: the receiver core does NOT enter C6 and gets lower latency due to=
 smaller C1E wakeup latency.=A0=0A=
Test result: Case 1 passed: 8984 messages received, core 5 enters C6 8990 t=
imes, most message latency > 100us=0A=
Case 2 failed: 8981 messages received, core 5 enters C6 12195 times, and al=
l of them are too short for C6 residency. (latency is indeed lower)=0A=
=0A=
Attached test log and source file for your reference.=0A=
=0A=
Thank you very much!=0A=
=0A=
=0A=
Br, Xiaoping=0A=
