Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443770;
	b=MVtjztLBvIxPps5MODCOjZ29Xbq0Y9fEhreRJaklNQrRxSfWyl04mcuE0u5qIHqqndkf
	 o+S05L73H9/AhJusSqHt7ldk+X9gxn7AY/3Fy2g2LKiH0s9/gMwYTVsvAEb1fpWy4hEsS
	 RC9zzr/7TKRB6ysFfks3SIyXI0xGb8a+bR/JdqHefKEoUqfptTEtU7Ua9NrLsyknZeRcH
	 Tchk8iYKk7b+Mmg5A1gpgpSWXymtRW/wAR3I3zSKSNlyjnOUDb0itx5+5CcaVlRs1aOv7
	 hf9Qt580oTTlOGi0S/Jl4bwK69rLVufMw92fxZG+J4zCF9Tp8AtCykkA2HcZ8zIXAXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	bh=lfkYNIWWeNyhIQMxiEJ8ofu5xPu5Ytmg6KXvyB0wJ18=;
	b=E51kp31CB+9ytzBzl3ylrUpY41tUh1J679KfCHtdgY5Rml37MiV2iFkWWUeqETpwY6jN
	 q7Lugd+jtDgGqQc57ptbgViKrOAe++VGjRu2YzS6TvVTa8MSDWXUT28mIgtPXpdVqKBLp
	 AEQtF4YvcqF7cAojdyHEFLOsXgIdsKTanCVoF5kGPkTewpINpAjD5ouiDa4s15uiLf2n4
	 15SJgcMt1KOjj/Fg+hcSeSHGiEPeqV5MetSySuMMPeT0mQsE2EjBSOA/DcycxskQcfkjr
	 P/G9N7m9eaDi/lw6EO+94Xl4R7z56TsNoOaWIUO9VY2hE5ONle6GlBYLNyYRWrcApqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WBrK2v3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013018.outbound.protection.outlook.com [40.107.162.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53933606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 07:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53933606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WBrK2v3s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oie38y/FpSiL7FS7SCj8wB4lO90IXimgk1NaONNSsQtkaklX98KGSVjRdJwzBLqzEki3lrgZHLS+rOkFAJaBh4xHyF8MmtUnE6nCYvi8M0vzjaCQ1uCMtk1/I23zylkQ4QHHTwePCB3n+jaRQ0Rr+OQQhl/CFI8QV5FR72GLKYtU+xCn4B+yBYSVL8/znlDfNcKs5PKhGI5+ZoXIa6pjikU0G1UtKzR1vkRyWSbL92OUa6rA+PkG78FLJZ4Q4bH/+bWszMZjQ999aDUw6PNHZGa6PgOjeI6owNCUBZIGuY5f2pRpWnFKYPnYNcE0dPa4AbETLn9El4w7NVOf+Jw2/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lfkYNIWWeNyhIQMxiEJ8ofu5xPu5Ytmg6KXvyB0wJ18=;
 b=ZuepDTjpwj65HC0tdKhttb3DEdYCdd023DpZ9h5Pg7t9CwwSYdiaOLH20DlK9wGEmDusOwL9ZoYxtnv9Kqfx8jv2FhaVe1cRqDfyPkN1/WK9HCsg65n2/1M2NUaEmUfHBlvIanOuZB6Q0jles9yLfaIEr8370nHC8yRu/mE2FTH87MfcfrGfbooOZqznHCKcGKIH+c+3feYU0dMS1Ratcb22N6lCwADsTJagT1yjLD2yH/5OkSeBvKQKcTMVTcrgiBqWlKOVExhLaqCI7XZJpX5sHPHIa09hle/AYiLib59hqyadAv6rdic0phvETlR/V4nfFeyRtYwo/Ckb775Mjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lfkYNIWWeNyhIQMxiEJ8ofu5xPu5Ytmg6KXvyB0wJ18=;
 b=WBrK2v3suBjC7T6BdT/o1CHgXc7ys5rdbrTbFrVGRgTI7esPgyiFiI6r306NqOSmRpfo4cLhAJlG6Bt8hIhYGO8qyUlXfn+O+2fYaa4+WHANBEi+YOb3hlniiBNPqRXxE31M76RRfNdfzRJyi88LSWjmCDSjVuewm1wv1mcXKxKon2O1wsx1U7KfGpFXpeeUdOqLkn0eQun6d9Uds2O4p6FcvGmntNE54lFxp93y1vv0isCehd3Fe80M+WBEV/ny8sUjeLAK9jQJTISrfhqGRtAgNUKqE/VFnWVsiKPR8HnUWfbi17xxG+SXxoeSLsBWr+Yqm8D0EQ4JnO8c3yJm7w==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by PAXPR02MB8173.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 28 Dec 2026 07:42:46 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:42:46 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>, "rafael@kernel.org"
	<rafael@kernel.org>, "pavel@kernel.org" <pavel@kernel.org>, "lenb@kernel.org"
	<lenb@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"dakr@kernel.org" <dakr@kernel.org>, "johan@kernel.org" <johan@kernel.org>,
	"stern@rowland.harvard.edu" <stern@rowland.harvard.edu>, Bjorn Helgaas
	<bhelgaas@google.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, "rafael.j.wysocki@intel.com"
	<rafael.j.wysocki@intel.com>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>
Subject: RE: [PATCH] PM: runtime: Disable stale wake IRQs after system resume
Thread-Topic: [PATCH] PM: runtime: Disable stale wake IRQs after system resume
Thread-Index: AQHdlBlNSrEqj21SY0OsCn9M/AXGnLdtD82AgAT9itA=
Date: Mon, 28 Dec 2026 07:42:46 +0000
Message-ID:
 <AMBPR04MB484752D38FDF51AF8BCBE117DF9222A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261225-pm_runtime_wake-v1-1-01f9c6351e7f@nxp.com>
 <sashiko-outbox-287859@kernel.org>
In-Reply-To: <sashiko-outbox-287859@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|PAXPR02MB8173:EE_
x-ms-publictraffictype: Email
client-request-id: 4e448e51-bb7a-42d5-82bf-ad30e23cc650
request-id: 175b53b4-5a56-4878-adf5-08df64b62a1c
x-ms-office365-filtering-correlation-id: 175b53b4-5a56-4878-adf5-08df64b62a1c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|7416014|19092799006|11063799006|4143699003|5023799004|56012099006|6133799003|38070700021|18002099003|22082099003|261021121427099003|261028144727099003|261102123227099003|921020|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 a1SqNEmjl0li3Ql5Ym4o2lq5eNwT1J1vuEPNLoCnImKBVj7Y5SEhyt0kr3UkbuEYQ/DdqVKmiI4rUQbWrwTskn04t/rmC1tso69NJ9ye284iv2as/AfWdkB8r4I6bczkjR9XsthnBBHr+HQySk8Xhr1Ny4216yLD0v9gSzxjvzC9vdCD+Ao+K5Q2uuAImQkfOzrIHbJrMIsDFm/tG7VxqQe41QkdpsaHbvo14gGS7MHV5SMGrPhfFZluqyGxIHyYjlFEiNtH/0iSWDgM21L+UhW/eNwBJYrSfaYZiI5dKeVFkAYbsIZ+/KVWXfcNVA9thT6EkIjnskomTarOStixUEH/aV53LBqWstE0bZaHMQvAMWjPI+J/1zAy4oE7pNgl7pCbzg6tDW28QZ72bIsGaTxmMMKACMIEH0LSiCGeMPfZk/jTICk+tQj77zIwGA/NWjLYrbCXV3Qxsw3PzbwJbAx5OVdv2lNdMpNQtj0qs2K7YK9UF7O2aeF5U+bGCQ8ylnpLpNpDTB58+63UJbrTwLRIOAXYCI4kiYF/0byHlPubsMU0/s7VpMcBRwtUIWmHVoQx16pAKri0BEx1ugoasHcdh6EPFJjpBf8IYICWZKlb0pyP5uKml7OedtUUDQ7qfEprG0GJiDQadU0eDodt+G1Cv4KTNenRbyF29zrj1uQc0/A70QPlN6OS6uTkVPcq8fT4S0XdtxUU6QOth7SSLtsGZShCZGWi9Yp80zDzKyzEkMj6ieGkCq76Ux7Mraut
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(7416014)(19092799006)(11063799006)(4143699003)(5023799004)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261102123227099003)(921020)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2t3OQdOooqbbNULML/mMCXdllniJNnY2gPhEYMpVeFmHo2f1KcuWGQU7GcPy?=
 =?us-ascii?Q?AOPBd9H8PLame3Adz7Qq/UVZS7Qg1NpS0/b1WocuxmUDzEFqwceSrNRSxmUm?=
 =?us-ascii?Q?eGd/6g70qMxn2n48hY1Yyky3M2xsX1iW3r87mCkVs0uS+XLGubXDtLXKKqTY?=
 =?us-ascii?Q?IUkz5jMfYJfd47vWLWofxVfdP/6NdKAU/4DoCvqgxrXN0EUxb9eK+zy7hpHU?=
 =?us-ascii?Q?26DJGtxlT/aXgGq4nJSkpmIlI4nEQUtjtiuy7o7enc5BseM9wIAp9gve/Lav?=
 =?us-ascii?Q?bKHnUrCvapQT3/PmwxCl1wu9R09kmI7fABPVBcRsSss2lVBBb9YBLoBPNye7?=
 =?us-ascii?Q?izhoMoCA+u8OLGK5ipjf8ctKMrlqXHJYycZINpVuoLYgkSbHMLqmMOqvT2DA?=
 =?us-ascii?Q?UCKhmKO+yc+6E0iHFi3XkgI73jJ5/RFoQyIR2gHkK4UO5RjTv5NqmZPpV4om?=
 =?us-ascii?Q?qlMi4mTDsbKzb+uwwXIOnPzgPjdp5NcD4emKe+ZAJMOG/gxWDDjay4qoXStW?=
 =?us-ascii?Q?E97C1okLykjAEgrrmQGodN+320e1pbittrT26mtAb6OjvrHTz1lxgl1FRLyW?=
 =?us-ascii?Q?VXN9f57AR/gwkaEYWw8kXKe3e0LwfjPI0CEP5H10jnIPRqDuy37OhSD/uhzI?=
 =?us-ascii?Q?3eRE8vIAAXievEWaOnJZqdxQ/+YbKSNRvE3EPuKzo+tXCjrW+VAeicQiXyj7?=
 =?us-ascii?Q?rac8T4EWHBC/TLfe15ZFr3RoPUi9pcMcyKt+Ofh6DaGyPVa5sR1pLth7x/zP?=
 =?us-ascii?Q?LnC9j/sYTKnRwTUcI+Ob4RZkTbz/KYbcgPXI3DY7nw9kYaCz5dzyscIll3WU?=
 =?us-ascii?Q?/TGAqYAcWlMQHfztxFnOVCDAQQAQki/PO9fxlN/BCI5ZkM1fJ6akccTmJm48?=
 =?us-ascii?Q?vvExxjpTrcc1s2/u4wA2QuDB2w8PUZDKJ2d90t0PF65Kcy2UXqX4YBTrm4ly?=
 =?us-ascii?Q?dEUbT8CMP01qK1xh+EgxHgW40WZ77f4KPD5YLVIxTBBZ2xGIj5zKguogqQkn?=
 =?us-ascii?Q?3jY9FzNkSSRsD/YeDA9XMeJJd0TbB9yMpNBVRZive/L/7Lt9D9FmgfXIdQyL?=
 =?us-ascii?Q?zSP2aMoD3+bOujCI1O0GF5fpwB8remn2/m32K4At1oIB2ZoT8IymUbexAlZo?=
 =?us-ascii?Q?Jb3nFMn3uat8NtS561fZlyARgXkqORro3j+SLxnkb6sl7wW598hhNjG+YVRu?=
 =?us-ascii?Q?2rr0jGeKUdbyHEVIliuk/CKy8bRu3/Z5Pi6IR6G98cRmlMw1AByHX+Z8XUbO?=
 =?us-ascii?Q?nvzOGcRW8xqX/vWtK5yrOP9hv1DVkM+TiSCO1oxZCvb6Ojypy2Sa5dL2Rew6?=
 =?us-ascii?Q?5Q7Agx37FvEuskklr2POZzsC8JXyclg49u3Ka6EeynQrNi2Hi5mS3CVBS5bO?=
 =?us-ascii?Q?DhpoiWNfLpEs0HcC4PaqtZsVgTKHPGO5s76CXqc3Im7tZld8GP9xQyfZBwLt?=
 =?us-ascii?Q?qTGegI5C3j7jGEh8M3/duzvvZAxvxu3nt5ija5qRDgbd0wzbyhVxqDZbemOc?=
 =?us-ascii?Q?cPJmkdIOgz/7lFCXrmbSVcdm9Uf1cWvnDKcl8hRKurU1NBPWRuMNNOFbiVV+?=
 =?us-ascii?Q?v7ergZOatVSbHkyXJC1u9oUe7rfWmTJMd4ElvJYs8YPHA7FA/3zt1cF91ugM?=
 =?us-ascii?Q?4n18V+zXERiD1GgJHjZNRhGsCHnVvLnjPpt1nHlQTjcJsyjIcCpUm8rpvxId?=
 =?us-ascii?Q?b0RBgCloqtO4dGran4UMoU+kNLwyXOmt7IYiG9rhY+58jOf0?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB484752.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 175b53b4-5a56-4878-adf5-08df64b62a1c
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 07:42:46.2211
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XNMZJ8J1HreEZ5HmOXP2dz/SB0vJ0FMsHIVrEU6DeFHVyl9Wm28ZVsMl7VhhekIvMrC7aJnWZPY+7tOsxdIyYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR02MB8173

> Subject: Re: [PATCH] PM: runtime: Disable stale wake IRQs after system
> resume
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e to
> consider:
> - [High] PM: runtime: sleep in atomic via disable_irq_nosync() in
>   pm_runtime_enable()
> --
>=20
> commit e5b0b264b30d72be1b6f68b750d2a0479dd595bb
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> PM: runtime: Disable stale wake IRQs after system resume
>=20
> This commit disables a device's dedicated wake IRQ in pm_runtime_enable()
> when the device transitioned from RPM_SUSPENDED to RPM_ACTIVE while
> runtime PM was disabled, and updates dev_pm_disable_wake_irq_check() to
> gate disable_irq_nosync() on WAKE_IRQ_DEDICATED_ENABLED.
>=20
> > diff --git a/drivers/base/power/runtime.c
> > b/drivers/base/power/runtime.c index 344e0c4372808..a4cb1b4145e6c
> > 100644
> > --- a/drivers/base/power/runtime.c
> > +++ b/drivers/base/power/runtime.c
> > @@ -1651,6 +1651,15 @@ void pm_runtime_enable(struct device *dev)
> >  		dev_warn(dev, "Attempt to enable runtime PM when it is
> blocked\n");
> >  		dump_stack();
> >  	}
> > +
> > +	/*
> > +	 * A status change while runtime PM was disabled may have bypassed
> > +	 * the wake IRQ disable in rpm_resume().
> > +	 */
> > +	if (dev->power.last_status =3D=3D RPM_SUSPENDED &&
> > +	    dev->power.runtime_status =3D=3D RPM_ACTIVE)
> > +		dev_pm_disable_wake_irq_check(dev, false);
>=20
> [Severity: High]
> Can calling dev_pm_disable_wake_irq_check() here sleep while holding
> dev->power.lock?
>=20
> pm_runtime_enable() holds dev->power.lock via spin_lock_irqsave().  When
> WAKE_IRQ_DEDICATED_ENABLED is set, dev_pm_disable_wake_irq_check()
> calls
> disable_irq_nosync() -> __irq_get_desc_lock(), which invokes
> chip_bus_lock() and chip_bus_sync_unlock().
>=20
> For slow-bus IRQ chips, those callbacks sleep.  For example, imx95-phyfle=
x-
> libra-rdk.dts wires PCIe Root Port wake-gpios to a gpio-pca953x I2C expan=
der
> whose irq_bus_lock() takes a mutex, triggering a scheduling-while-atomic =
bug
> during system resume.
>=20
> Dropping dev->power.lock around the call on its own would also race with
> dev_pm_clear_wake_irq() freeing wirq or concurrent runtime PM transitions
> once disable_depth reaches zero.

My initial reading was that this call was safe because the kerneldoc
for disable_irq_nosync() says, "This function may be called from IRQ
context." Looking at the implementation, however, it still invokes
the irqchip's bus lock and sync-unlock callbacks. So that statement
does not hold for irqchips whose callbacks can sleep, such as
gpio-pca953x.

The same issue appears to exist in the current runtime PM paths:=20
rpm_suspend() and rpm_resume() already call the wake IRQ helpers
with dev->power.lock held. In the above imx95-phyflex-libra-rdk.dts
example , if the Root Port reaches the new cleanup with
WAKE_IRQ_DEDICATED_ENABLED set by a prior rpm_suspend(), that
suspend has already called enable_irq() under the same lock and gone
through the same irqchip bus callbacks.
The patch therefore adds another call site with this issue, but does not
introduce the underlying slow-bus IRQ locking problem.=20

I agree that simply dropping dev->power.lock around the new call
would not be sufficient: the wake IRQ could be detached, or a
runtime PM transition could start after disable_depth reaches zero.

Could we address the issues related to "slow-bus IRQ locking in
rpm_suspend()/rpm_resume()/pm_runtime_enable()" in a separate
subsequent patch, and for now, focus specifically on the stale wake
IRQs issue described in this patch? Or do you have a better suggestion?

Best Regards
Sherry
