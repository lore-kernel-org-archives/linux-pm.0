Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720503;
	b=GIq16Np2NA6M/344Z+OcbrvggtmlRciDDHBYkz9NtdaSUcFc8Q0UDg9sCyP/11zn7Itl
	 H1okL+BI8wyetkxR0aTuY8VXMhbQxZ+MQDDpUpVZTbOwgvYojBJw+l8kQni3rxL7LJ67G
	 eqOq6vjTQTTttfhwAGw0ntPvA9hGMj5fDGbQmE6qtnoq36wWV3r/070S70BgXjKed8pe7
	 2iEpD34sMVyzshHqBs95Y0oD2S8P/KT4kubz6eYC71swx3aaC7AY36VYDnOFw2kT9PEHJ
	 xAh2b7zwNuRk7FlQbTkZ1No3sn6VHfPooHPgu1I9ZrgkkQVE1Og2SJ2xrKyhKbWF1/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720503;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=80Gjr/0MZPGlWwYXzzb49tfBHWz6BloNBIiozOvzxek=;
	b=rhGa94WK0THeIdgdVMHSrnpU+yd2ioyo+7qS4rLdXOFtn6iVx2fXD3qq6cQnOZtw1L6g
	 4Kxrd9KaX5lW97IARx8Izc/6QqAFV+Geowd1AII+6vTodE0XlL7R+Jx1jYci2xbPh9r4H
	 wwLlzViM+jNoX7ucy4v5teQposFnwjofBpnjtfHHje7cTOzLczgVWmSein2PccB9ewuob
	 jzFonPB791UUPG/eeoyKdVlmbE70cdFj2psUDEMrghFksvG/L/61F/lndtPrgYr1O4FRk
	 g6HkLYjvwXymtFh+oECXtbG7U45Cvppwhln08e1cAME53aG00nFmtbxd2IQhAd9KukA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schellhasconsulting.de;
	spf=pass smtp.mailfrom=schellhasconsulting.de;
	dkim=pass header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b="LmE/+mgI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.79
Received: from FR6P281CU001.outbound.protection.outlook.com (mail-germanywestcentralazon11020079.outbound.protection.outlook.com [52.101.171.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61179606A32F;
	Tue,  8 Dec 2026 09:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61179606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=LmE/+mgI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hLkrAtB49c92eKLOiY9jJ1Amh/A+BvXwmZGLOpG/l9rYdvFl4ujf53SGzN6RY0suyAmciGmHxcRXjniDsDA86DT8qlR0xRdxzp7gMUHP26cK7TypDKvQ6OwWMYx4MYbx1t/AozTZOdX1J6JvIkS9+RaMwh4NFXSWi+Epiv2FWbd5+w4Iu/im9/mydvq/JWYRIVOaw27Z8ffNukEQnjdxidRFsl2AEjIVbnlEiixZGVjT+lvt7OnPrBhlPaXddc7SYWU17aspLVxPLI991VPsdgS88QarEyOE46p4NImSTJUYwSXfKDTBMVJ+JJifchw2gTBVBDFh891cR+5D5ieYGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80Gjr/0MZPGlWwYXzzb49tfBHWz6BloNBIiozOvzxek=;
 b=oXw8C2LtBpt1q/jVI9xMilemWnNR5PRUsUXpuXt5xQwGbGQWVjOI5ZbHwbPM4F9W/PVqklcR1sMTRfmBj1cGt0grMRgOSt1RAylKS+4HlMvU1ZmM7zEYoiK6YAH08HNHKJtmxHHtXiT6/2lB21asb86Y93Adc7Q8qZK8XMSD+1BwY6pk63S7GYkH6GG/GjBrwd0jH2RMIYx5bb0fKOr6xkSje5mk37hJXtZQXtlJJ7Tdo89mRQq48x0ro1JOmMvzZCbGVC9vznUngVKb/68pbRzt4cHaekw+3nxH1hhGH5fJ0Hd0gcq9Td1jtDlGWRi0SRtD+Roqbocn+Ra16ZGfsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=schellhasconsulting.de; dmarc=pass action=none
 header.from=schellhasconsulting.de; dkim=pass
 header.d=schellhasconsulting.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=schellhasconsulting.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80Gjr/0MZPGlWwYXzzb49tfBHWz6BloNBIiozOvzxek=;
 b=LmE/+mgIEIjAua67DXhCgydYO1q20QpOMupmRwDLgtUsGd7JYpTCklkDXgJZX1EOcYN6qI94ejSwRMU/weC5UjjzCcT6b+IRatLvNEH6zKmEyQglWpmdJqLrVjwcDi3pwhDuy1VssHauC/GNV2XA8g8bZ/nrFsOqFMG0TuKDUtDieePt1YGOqQ/iEHKuAzu1meAzlZw4JW1KXX7XczHE95SAqPDZ5Ha8j/rir+TpREsZpkZOLtELFEx4Ajwe03L7lRyz36ocJK+a9cJ1mFTAs3Wktd3mrQvs9akVEwJRjS1SRJq2/UHESMGWvawzHZZsGg2GtQP/nr50ic6XQkY6Ng==
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:29::7) by
 BE3P281MB6419.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:127::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 09:01:39 +0000
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264]) by BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:01:39 +0000
From: Lars Schellhas van Kisfeld
	<lars.schellhas-van-kisfeld@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, =?iso-8859-1?Q?Ilpo_J=E4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Maximilian Luz <luzmaximilian@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, Ivor
 Wanders <ivor@iwanders.net>, Lars Schellhas van Kisfeld
	<lars.schellhas-van-kisfeld@schellhasconsulting.de>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: Re: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
Thread-Topic: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
Thread-Index: AQHdhl7TAcK4h3+oCk+skObnsG7MubdS2GQn
Date: Tue, 8 Dec 2026 09:01:38 +0000
Message-ID:
 <BEZSPRMB0002BCDA0DCA25A85BDB0F13E8562@BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM>
References:
 <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
In-Reply-To:
 <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=schellhasconsulting.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BEZSPRMB0002:EE_|BE3P281MB6419:EE_
x-ms-office365-filtering-correlation-id: 6e8f683a-2e86-4f9b-0c48-08df5509dec7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|18002099003|22082099003|7055299009|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261021135927099003|38070700021;
x-microsoft-antispam-message-info:
 awBusbff0gkxgwgAMZUSXW2XMY2oAMEP1CPJMNcIqmCQDTVw7fFSSyhbBStK0ypmR6FTkXMoJKq82TN7JA3lrX0DlJNQGUIFkcIi+25XkBzx5ymeK+vx027ioZBG+W2aL20BBHGE61qThoBGXkGZQbukxXbENN2WRBt1aFkk0smYcuVjOzs3sfyAaVDYk+0UFwrTvt/wAJ2JdJSwSi2pnsxwGmSSKiBDDB/uVRVVnEj9B0AUEjceg0Y46RZpfxsOXrL1S0UcQd5kb1dGkGbvCMOa2Kkm05XBt6aTrqKDVZX2GwvQ3Ha3iGyJ+rgcFRmEzmr8JzCUSKZ2eNd4P78XAIYtUq3YWaCAeiyZkX3ZvUtE1Qcqu1MPgUEyod9BvAf9D7wzeeslcJoBYV2BrbRXqIEiuCaDT9SR3XjQi64lWoE1XLSN1d96LCHQ0gZoqPoJ+juWovo5O4Yf5HG1hJleZLv4wUj9PERFnUOGRiWo6DQw/M3RIsZWVR7Y8/qjPwce5tONvOvxCye7JMCTshlm7qu9AN3vAN9D7Ar1wyzJFv+11N7Si0iwWZJtvrf2+mEFwCvVy+7WVT2etNtDkAU215PnyY0jftZS0wVNHunEdu7YRT3pCu6DwX8cjF2v8iZep2yC5Fzhad/Nyl6a6VsXozLJMLkrYmvFJTgqgiDgn8dUqE3wTPsVUzogV1bKYUaMtcTedNZWAmdJRf+0O5kI9LwMXAmkXHXgaVuMAyTgP04EHvI958/pL3/RmrSA4ai5
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(7055299009)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021135927099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4kMQLrM4IwDbkSmzxzrp+4shUXrbmsAPGGVN51vv1YICcU46LjuTY0Z1CG?=
 =?iso-8859-1?Q?ht43mZuTkuyONX1hj48nwXCzkSq9/t2bYah3itYuPw9tiJsuyLP1lD+EZn?=
 =?iso-8859-1?Q?E6pdcljQiSIYQ5YdtmZJLA4OMUkBEKn4dtbxo5aMae99iFzbd8rp/m/3o9?=
 =?iso-8859-1?Q?nlAE9RbTZ/dhCoVReSsM0+sJgDbK995nZN0KrnjhUQAstdeWJ0DUJRLugG?=
 =?iso-8859-1?Q?RLUYJE22XzPXAMNqP6ocBlfMhIeszjDBua8Mwx3Q+8HS4pkMoXVK9lCsLO?=
 =?iso-8859-1?Q?FGpheaD9s0ytG9G/U/oE07lEGAVCBe/U9V95vbhQgtE662tVHpwXAr6O7J?=
 =?iso-8859-1?Q?hVZQHB11LJ0r394C9wg5huXEx3zj97x/2rREEITebVb8IybneYIP30m1hc?=
 =?iso-8859-1?Q?g0VZb0/ZmvtFEo6gM4NJ/sduJrD6tvrgTh+9GqvsbG1TnxAYteDiUcTpxs?=
 =?iso-8859-1?Q?bb9gmQtjiQn1wuwu1RKjQ9+E8Kgd3CW0x752ABtFj366wYVCtjcRK22IuW?=
 =?iso-8859-1?Q?ZQUK/9eqp06BiuquuLEMcDllrvEJSugwSxsgYjeJNF5G/PCkeUJZ8eARdW?=
 =?iso-8859-1?Q?o38DkkLWYGiAaWJvLEmF6G6IvAjhjAnyK2FsKzfa0lhJoeGgfHwKKUpQzg?=
 =?iso-8859-1?Q?MpXIMzCOq8c+4jMzKpRBBCx7QFtuRjJYtcgOSaypfjo6GrjX+CByYG73wo?=
 =?iso-8859-1?Q?OqqKbwMdIwK428i0T45+UmyPnTdyxzM5iCqc3PSolWuHzvUtdG7CdPe8mc?=
 =?iso-8859-1?Q?JV2+wfoY9a6c4SBx3zpjvfGW0x0iFmmR/gYUDQ7hCO5kuBNxBqYyi/JEUZ?=
 =?iso-8859-1?Q?MdF9Ji/L/jE3Sl2edyM6AU41m1+rYjR061WW8sKPH9u5OHWd/kG0/nS9DW?=
 =?iso-8859-1?Q?RwQYuHnzCWDq+xeS3Fc+SN+HHJDS0pvIDZWsXwRPW+Mh3K5zAigfK0WPzV?=
 =?iso-8859-1?Q?WN1KwCJOpK+gGTx7gfYY2O2y2vVM06xDsKOtpyYHj4MbyIQtSi9gVSk9Fs?=
 =?iso-8859-1?Q?FYG6Pb+piGbIohF/Fd3G9yOB3jz/bnl1WJ/ezrkSy3o7+C1p1LaFgYrUzw?=
 =?iso-8859-1?Q?O5TWNgqjfplB8xw7HKz58obLKld+HB8uH7MUiU8Cmp0gYQmiIbxukLcTBA?=
 =?iso-8859-1?Q?G7YjxiyiyJx0TDcTy32352SoxuDidVZdragOJEnjorYq3cr0QDLEhgQIcE?=
 =?iso-8859-1?Q?Ggwrp2PxBOuNLtf/diXRAUEilIvN2wdUkZjcWycibkWT9/J3hOw8i+yVCm?=
 =?iso-8859-1?Q?hNIJWQMmyWnpXTDzyyjBhsQ38RYwQ9yq49Ji+oeDb2EqKocYdfnlwQaYk2?=
 =?iso-8859-1?Q?p+u6h9S4hYAH3rM6IzbDKn3yd6h4lW5RVpn/SnzhoCaE4gcpgkSTkbcKlJ?=
 =?iso-8859-1?Q?YSUhBjrZ6cZ0OidQ8eP2L6DRVqZdWJEoj6WFFHi8s466tY8/2LlT2JIbjv?=
 =?iso-8859-1?Q?K4lVQHPplarGqNV/Y9pJQVAOQ3r/d8SK36dlcUsMq2lPBolTkFd4xgOiIi?=
 =?iso-8859-1?Q?7GVGJt3Z6vxd315EpYAt+1f7GTBnx5lQbiiai3urgPzTM6ZFqigKkNWVhd?=
 =?iso-8859-1?Q?PGq9+EBV4uHUfUOfSQZHrd895v+/AMwZ+XIlqCQeXnfy6s40epr+P3/K3y?=
 =?iso-8859-1?Q?8aHagZJm2MawtntJnJ+lZS7tWyH7PnXn8OOQBVhXGsw3D/HeX+SVSI/u8m?=
 =?iso-8859-1?Q?x3r4z92muAS08hbsDyoC6z4MF+BGRiOILBK5+t23TObwpEufAC5c5JqN/e?=
 =?iso-8859-1?Q?r97ziOr5yDDeIlYSe3th6vTllucycQfErgc6x2L4WgJv3COU8CMxEJ2SbQ?=
 =?iso-8859-1?Q?8FBJ8WBchn4xYDXK7+yBehAaavIbpYhtu0hvd4f49d06lMi1OmmgNHqjno?=
 =?iso-8859-1?Q?ZK?=
x-ms-exchange-antispam-messagedata-1: N06/6spMrqjbNw==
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
X-OriginatorOrg: schellhasconsulting.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e8f683a-2e86-4f9b-0c48-08df5509dec7
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:01:38.9353
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2749c6d-a11c-4d42-b10b-9f24df02f86b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HtGbymuMjMxDyXeHBdGWI3+wyx5Nzzf9Nuk93OccykHbVSHFrExZLjB+rJu+HXMul6d+eUUeoS4kCWayPuv+Y6GJtfbwOMYC17sbTaIOdeRg0P8amG+mECWiQOpcMvMa4bkJ0IBa+LeBfvkv0CXJvvZmmX75wR2j8mGmMa8zX0U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE3P281MB6419

Adding the maintainers and lists of the series, which I left out of=0A=
my reply by mistake. The reply follows unchanged:=0A=
=0A=
> Can unconditionally adding ssam_node_fan_speed to ssam_node_group_sb3=0A=
> disrupt SSAM communication on fanless 13.5-inch Surface Book 3 models?=0A=
=0A=
This applies to the base fans in patch 5 as well, and the concern is=0A=
valid. My changelogs understate it.=0A=
=0A=
I measured it on my Surface Book 3 15" (linux-surface 7.3.6) by sending=0A=
the fan speed request through the SSAM debug device. The three existing=0A=
fans answer within 2-4 ms. Requests for fan instances that do not exist=0A=
(SAM 2 and 3, KIP 3 and 4, twice each) were never answered and ended=0A=
with -ETIMEDOUT after 3 s. A request to an existing fan right afterwards=0A=
was answered normally, and the kernel log stayed empty.=0A=
=0A=
So a node for a fan that does not exist stalls every read of its=0A=
fan1_input for 3 s and occupies one pending request slot meanwhile.=0A=
surface_fan does not retry, and the hwmon core serializes reads per=0A=
device, so each such node holds at most one slot at a time. Requests=0A=
beyond the three pending ones wait, they are not dropped.=0A=
=0A=
I could not test a 13.5" model. Reports on the web (not a=0A=
specification) say that the 13.5" i5 has no fan and the 13.5" i7 has=0A=
fans only in the base. Both sizes use MSHW0117. When this came up in=0A=
the linux-surface review, Maximilian suggested merging it there and=0A=
watching for reports:=0A=
https://github.com/linux-surface/kernel/pull/190#issuecomment-6958488299=0A=
The nodes are in linux-surface releases since 7.3.5-1; I have not seen=0A=
a report about them since, but that does not tell much.=0A=
=0A=
For v2 I would keep the temperature sensor nodes for both sizes (the=0A=
Windows power management configuration of the 13.5" model reads those=0A=
sensors) and add the three fan nodes only on the 15" model, through a=0A=
second node group that the hub selects by the DMI product SKU=0A=
(Surface_Book_3_1899). I would not probe in surface_fan, because a=0A=
missing fan only shows as a 3 s timeout. Is a DMI check in the registry=0A=
acceptable, or would you rather have the fan nodes left out of this=0A=
series until a 13.5" model has been measured?=
