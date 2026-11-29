Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951038;
	b=cCdS7eQtlDcpThhEuXIZmKVSU77cSdHLS8pkDFSCQsvd3S8NksPx9RApvgBObX5o0v0Q
	 Qzf6f2dVxl1HQnK/Dk2+R+5KeKlOpLbe8FPCYgKkTezEafiKDRapwNsqHyDsVZNA2w6v7
	 kASyjIdhV/FDIFsRdGHXSJDTlqc4Dr3zpFFEt9CJhJ5B2ejdqSemV6QClPOl+86EsM9c0
	 zDt3IFap68cBGWxr6YzUTw/s0o9u/vfOp8jPMIvpJUswMVw87Fspo2Etl3UntrZmJnREL
	 6TV5YcOhQJQdSjvN0mt7HUJsBRbOMEE2pSmgs/Lk+xcfnY6G9oa2EFSO7OWKv62UeDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=6bccOGzXorQ4Fnxg+x+l86sr4sw88dyx1P+F03i+Efg=;
	b=kLzXgOcmatmJzkFk7iqszlTmhQ1KkO383nKa+79XBzsPj8Z64GPZQzf0x9ppPGdUtRKK
	 Qjl3QxTCOO+tF7IAr+uLWJ/Az0fj8tO22Qi2Gf/PWSV6E/Ilwx9sL3GCyLzATpkgyq97R
	 dXEfTGLBtNGIqjAvx56DKfk2sjjxBAp93p4bUTcW1LPnzOuQy3RlFmzhwjylwwvS7LJtv
	 SsawD66z48IY14btuS1cQvPnk+/J6MC/pKaFmzHZ3vXpVEMdsFi5nRJcsChwI1PStmyMc
	 ohujkF1GwxdJGFKDgxe9uQfTl6ySnEYzJ6QI2/KrJdCsOWvzZTOT7KbY6z3rq/Ren2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EFiQADzs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.14
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011014.outbound.protection.outlook.com [40.107.74.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D19606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 11:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D19606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EFiQADzs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNdE5j5bXLfm/3MEnfGkaiLs5MDFqQ+aEqZpBssK91HMC/pY1aQHFo9w9jGapNXXMG0lAWnUAtokS8GetrHvXwl0vbNLODSW/4FPAmOCHA8M4U+A7NMVzi61gVOuiz65eBvGhl4Xecs9paaqvCZY8/OrajbSL2x3mv1hkTWHzbvpoHi5MiVeLCXMb0bw5EoXVm5je5qDirZBqNAVSxOWrMPP6lqGB7uqQDv0GCn0Es7Y5RUi2H76tnbgDqMWDBC/K358ry4E6v/GB//E8vKeKrObt1W8Prdfmf69bHk7NmYWq0gg6heze7WT0JTuunXLheapc6EyY5LT/JrD6qyxiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bccOGzXorQ4Fnxg+x+l86sr4sw88dyx1P+F03i+Efg=;
 b=pQ0KFC1lM90qN7DoCfJA1cWlAaOmtLKafar5D1XojiW/KwKEJDa8P0uNOcBIczC98tZjF//F01vkuyP8HcT2RmN4Lb4UPpXepQYjgrkvwusLTPfD4aeWoFHdwVY4yn79rdERElwJsv9pygb6fLg7LzZ3WZoM2xMvIetZbk8RT23nEOY0hDgPTxCD9jMdMYOH1ayhCUnmQDQy/Lcbgsw0IzL6HjxBv+GBho7voKHD6RdG2z5K0VuKRfXz10GjKG+79yzyd4wCtEWPbiC97G8Wse0SQca5H+OLjET0WGL3rVNlpx+i4jGrzVVoltwm0V62CEQFEMWe9q8SSg4tkb9iWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bccOGzXorQ4Fnxg+x+l86sr4sw88dyx1P+F03i+Efg=;
 b=EFiQADzsfKzUwiXR2xRbmYjtXMw9V4t51M+b4gOlESoPCG/fbQULBhtR9YdX3kV22c8LGx8Ltz9/X0YBuGLm3YwmuLXgHCvRk0Tpd9OSeWKWLxhQS62zmEKnSqrhGLhv6zIyKzjXuGQ3MOxm8TFEclk+z6G8FcCBg4PgN6JFyXc=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB130180.jpnprd01.prod.outlook.com (2603:1096:604:545::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Sun, 29 Nov
 2026 11:17:13 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 11:17:13 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "arina.kharlamova@mbzuai.ac.ae" <arina.kharlamova@mbzuai.ac.ae>, "Rafael
 J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Prabhakar
 Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
CC: "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>
Subject: RE: [PATCH] thermal/drivers/rzg2l: Release the TSU after the thermal
 zone is gone
Thread-Topic: [PATCH] thermal/drivers/rzg2l: Release the TSU after the thermal
 zone is gone
Thread-Index: AQHdf9OokwIBWVEFQEGnGLnnzhSc4bdE5c8g
Date: Sun, 29 Nov 2026 11:17:13 +0000
Message-ID:
 <TYYPR01MB66038EECDF6678EDED3CE86E864F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB130180:EE_
x-ms-office365-filtering-correlation-id: c74d18c4-22cc-407f-25dc-08df4e0a517d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261026140227099003|261022105027099003|10067099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|6133799003|38070700021|22082099003|18002099003|56012099006|11063799006|5023799004;
x-microsoft-antispam-message-info:
 pqtCYviujLF0pnZEPKxfdKW7P2vaoC4e2+NWpaKgv8J7+VvYFDouL8YlwGglLcEtXaG1G45+ALX3zmKi0BF4hNB1VNWf49h1oDpoMrO2hwrJsoEs6pQYh2LKR26/HmCu3ZJzys7+UOTRmz5lJRAbWybBYtUTMt4ZubJ4eCokAXcDv0GuULJdNo8ZWOo3fi42Imcs6B/zhMsIos3HBKBlsgS88l10MEg+HMPQ2zkcBQMr+HzQINQOcsXQXeh4evseuOlLFnw2GhvsBfn+TYyFwWtq0V1LXgQXe2oKjvzcWRcArKhcKG2F98xJDCmkbiBwILVstYvCiaUBzVT1cNgziFtzVwa4BMQiyOvDKpDSzTyVkUOUNRfwPrcVgtKHGEHx6BkyyCH/qCFe7yiPC7hifACi6U/0zmdEOdqnzmij3JOdwYOHXpkwD8z76I9G7a/qUN/SfIaSqqCQvpsMi5QKsOsvNw2n0iNRSJjIUAy6O7+OMH+C0NwtBGvHCtg1kNC/aihT0nuBwWhuv14v90afERYpsUeRVy20bT9IG8cN85tSxBsCWYgOeN5piylraXOiSfeUqMWXby7Lh+B5u8sN63f4ONuaoQfJvB0XX+oHy1WC50e2KeOLDN4+gAfqs/zNn+xJqhJvFTjIG0uTd7zucW64PJZqFYgaFs/5J8PlI14LZNZQpBZTX7LGYQgTMVrP1lNE82qZmf0PKeFzkf4UXJgO92YpNuFb3QL52ki1Uko=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261026140227099003)(261022105027099003)(10067099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RVBudS9NbzFNVE9oeXRiMTBJMVRUMnZTRUpVWFpSOUE2VXl0cUs0ZUU4b3pD?=
 =?utf-8?B?Tng5Q2RDY0Q1azdtWUVGSVZZaWtXNU9mS0kzb0RPTmt0dnJFcnV4RTZCWmVH?=
 =?utf-8?B?R1lNTzMxRVc1cFRyNXFTd2F0OFEzWEVGV3NWQnVZMXpKdFdUcXlQRjZQR1Fn?=
 =?utf-8?B?aG9qV3dDUHlLMHU3S1FwSThRd1BBczRpb2tocjJuM1BpeDZpZmg2TkgwQUEz?=
 =?utf-8?B?TU1ISGtVUUxtNXRsVlM0NFRuY283QjJxclJLVisvQWRmOHJXUlRBZjBqU01x?=
 =?utf-8?B?TkdyOHlVNjdNSDZSY2hpNDlNTHZoaUtxWGRpdzdCQnM5VVlhV25MYytVOVZT?=
 =?utf-8?B?SDFZZkNjdHY2Vk83Y3E1a0NHWDlxazdjMExqSzNlVGR5TjFlY0d0WkVxNzFZ?=
 =?utf-8?B?OW0rTk1SejVTR3BQSlBNaW9wVU9KWHNPK0JicGhSd1lxbnBmUnRIa1pzU29F?=
 =?utf-8?B?S3RIYjZrUWVNVkZmMmRwS1lUd3ZvOXg2OXBNMDU1WWt6Mzd6YVVQblUzVk9s?=
 =?utf-8?B?ajVwbVBuQlpZSVdZQ1c5b3V5MU1Db3dJdHcyS1d3OUJkcFF6RUsreEFpY2ZP?=
 =?utf-8?B?TStnOE9sSzByT0ZpeCsxNkh5ZDV2TC9QVXJ5K2ZJMDJOSUtvbEtlaGdOc09R?=
 =?utf-8?B?QnlET2RPTi9kTGxwbjlNUXU2VU1OcElBT2R4NW54bmF0OTViQ3MrbzF6V0FN?=
 =?utf-8?B?ZGRPNVo3NjNjVkhVdHJxMDA4WEJSQ0k1azNxQ1V1WlllekRod0xad1NVTUtr?=
 =?utf-8?B?RGVteUxTbDhFbXFSVm04MHJzYnVDNmNVUWxPNUprVERua1JodkRseENZb2Nm?=
 =?utf-8?B?VGQ5M3EyUUJMWWRpaWZTei94eEZ3QWVIbFllZjkrOWlCdkVRQVJVTzNXKytx?=
 =?utf-8?B?UHRVTERJRzVZdVAreWVISmNqK29KSlRodGx1Q3pvTjg5MW85RGR6MElxbHJs?=
 =?utf-8?B?WkQxZ2pBT2x0YnQzK3FhenRKMlhTeWpSWkxBN1BPekJDbWswNjVZTmY0RDg0?=
 =?utf-8?B?ekFjcHJsNXFnaUwrQlNRYjkxMDk3aE1ieG5ndW9GS1NjWGRPZjhkdVhlM240?=
 =?utf-8?B?OUtqYVNxTnZVcXlCcFNtWVFhbm1Sakd5eXFUVUhVQUpwSCtWLzBLbEQvVzdM?=
 =?utf-8?B?cEROeERsQnpPUzMzb1lxMWdKeXUwdmZsWkZodWNzUlMzbHJNWVgxY2daeTJT?=
 =?utf-8?B?dS94Q05lQUNCeEFBVFZOTDdGeE9sOEFJbEcxekRMWDNTSTZzYmhxWk9uQ3Aw?=
 =?utf-8?B?QlFJbjBXdjVvVmZLdS9IS2F4L0daMEltMG11NWVXd3VNczhZOGxBTkhoU0Jr?=
 =?utf-8?B?cmRObjlGeWdmSE8rdVZTREtHUFBTL0tsMEJ5TU5wcWJTNzlYRkxnVldSVkI5?=
 =?utf-8?B?d1FoVWxEZmV1bHZEckVxMnYyTVJwRjRsc2hvZGhRc1dVVFVDSjQrN1NkdFFU?=
 =?utf-8?B?NGwrQS9uQWFjRXRvMXkzSlFoOGw3K3VtNXJUODNjK2NRbE8zL1daeEkxVTlt?=
 =?utf-8?B?TTNHRzVQazVFVmRVeEh0WkkweEdkMnlsc2VSaytrMStLVnloWndoK3M0c1N1?=
 =?utf-8?B?WFc5VnFab0hVL0NuQ2hkNTljeldpYVVVbTZ2am5tdWt5TFdNMWNmMDAyWHhI?=
 =?utf-8?B?LzRlbGtEeDJhcWxJR3dHSk1ZdlM2VEFkVE05YUtQZTZmcFdCOGhZYTljdERZ?=
 =?utf-8?B?V1UzenR6eVZHOEtXQzFLeitTakxiV3plcVkxSmU0R2hiUTVVd3ZZbE9VY21U?=
 =?utf-8?B?bXdQSGhqNEtSejFab1Y1ZGl0ckduU0ZjdmpCVXdQalRCK3FhVGpBOTBiUHVt?=
 =?utf-8?B?cGVleEJJUGpGN3UwWnVzV0t4RGJqSkZWbVFKMmMwM3h4UXBKRElibDdtYi9S?=
 =?utf-8?B?RUlUa282U0Y0WUxkRXY0dGF1L05sbVVJemE0c2hEcDE1RmQwVXRzUm9FSjVr?=
 =?utf-8?B?WWZ2bk45TndEVkVsQU92aythdXpleG5hK3ZBNGo4VEhXeG9Pak81QzBoQ1lE?=
 =?utf-8?B?QmJzZHpBK3ZzbGVZMHJhY1dLTzZzWmdDS200UUUyZFcrWEhXV3lXZXVuSFVr?=
 =?utf-8?B?WWlzM3Njb2tpQUhabFdkZS9kUXhUQ3RVUGltNXJacyt1Z2xVbDE1d3RGOVIr?=
 =?utf-8?B?Y0xBUnRucVR2Sk5Qd012MGtRR0wxWFlZdUxSd1ZCWFZMcDQ3aUJXUG5BS3lT?=
 =?utf-8?B?SEZ4ZWJaU2puVkdrTzJqem51SVVxUStheVplSFhsUk0yYVFlUjF1d2NzSXNt?=
 =?utf-8?B?OThhNG4rbXBFblVIMWNab3NHQzR4cHRqYk0zS2hkWk1SekU0UE02M0VSWUdj?=
 =?utf-8?B?MFpnSER2Y0xXalRhZGlrWDdhRzlmRXBkTFR6MUhsWEZoS1NzMDFLUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c74d18c4-22cc-407f-25dc-08df4e0a517d
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 11:17:13.3610
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aXz967BlVlb2TsazNjTE1RVnghFdZEQtYJDLgBun632vOgTe42HL5FQMvotiBSoKJh6Ab2MLnW6luzXFIsNPAJ2dd0dw1Pvwgo1VviZUAFk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB130180

SGkgQXJpbmEsDQoNClRoYW5rcyBmb3IgdGhlIHBhdGNoLg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IEFyaW5hIEtoYXJsYW1vdmEgdmlhIEI0IFJlbGF5IDxkZXZudWxs
K2FyaW5hLmtoYXJsYW1vdmEubWJ6dWFpLmFjLmFlQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IDI5IE5v
dmVtYmVyIDIwMjYgMDc6MzENCj4gU3ViamVjdDogW1BBVENIXSB0aGVybWFsL2RyaXZlcnMvcnpn
Mmw6IFJlbGVhc2UgdGhlIFRTVSBhZnRlciB0aGUgdGhlcm1hbCB6b25lIGlzIGdvbmUNCj4gDQog
DQo+IEZyb206IEFyaW5hIEtoYXJsYW1vdmEgPGFyaW5hLmtoYXJsYW1vdmFAbWJ6dWFpLmFjLmFl
Pg0KPiANCj4gVGhlIHRoZXJtYWwgem9uZSBpcyByZWdpc3RlcmVkIHdpdGggZGV2bV90aGVybWFs
X29mX3pvbmVfcmVnaXN0ZXIoKSwgYnV0IHJlbW92ZSgpIGFzc2VydHMgdGhlIFRTVQ0KPiByZXNl
dCwgZHJvcHMgdGhlIHJ1bnRpbWUgUE0gcmVmZXJlbmNlIGFuZCBkaXNhYmxlcyBydW50aW1lIFBN
IGJ5IGhhbmQuIGRldnJlcyB1bnJlZ2lzdGVycyB0aGUgem9uZQ0KPiBvbmx5IGFmdGVyDQo+IHJl
bW92ZSgpIGhhcyByZXR1cm5lZCwgc28gaW4gdGhhdCB3aW5kb3cgdGhlIHBvbGxpbmcgd29yayBv
ciBhIHN5c2ZzIHJlYWQgY2FuIHN0aWxsIGNhbGwNCj4gcnpnMmxfdGhlcm1hbF9nZXRfdGVtcCgp
IGFuZCByZWFkIFRTVV9TQUQgZnJvbSBhIGJsb2NrIGhlbGQgaW4gcmVzZXQuIFRoZSBwcm9iZSBl
cnJvciBwYXRoIGRvZXMgdGhlDQo+IHNhbWUgYWZ0ZXIgdGhlIHpvbmUgaXMgcmVnaXN0ZXJlZC4N
Cj4gDQo+IFJlZ2lzdGVyIHRoZSByZXNldCBhbmQgcnVudGltZSBQTSB0ZWFyZG93biBhcyBhIGRl
dnJlcyBhY3Rpb24gcmlnaHQgYWZ0ZXIgdGhleSBhcmUgc2V0IHVwLCBzbyBpdCBydW5zDQo+IGFm
dGVyIHRoZSB6b25lIGlzIHVucmVnaXN0ZXJlZCwgYW5kIGRyb3AgdGhlIG1hbnVhbCBjYWxscyBm
cm9tIHJlbW92ZSgpIGFuZCB0aGUgZXJyb3IgcGF0aC4NCj4gDQo+IEZpeGVzOiA2NzNjNjhiZDQ4
MzkgKCJ0aGVybWFsL2RyaXZlcnM6IEFkZCBUU1UgZHJpdmVyIGZvciBSWi9HMkwiKQ0KPiBTaWdu
ZWQtb2ZmLWJ5OiBBcmluYSBLaGFybGFtb3ZhIDxhcmluYS5raGFybGFtb3ZhQG1ienVhaS5hYy5h
ZT4NCj4gLS0tDQo+IEZvdW5kIGJ5IGNoZWNrcyBkZXJpdmVkIGZyb20gdGhlIHNwZWMycGF0Y2gg
a2VybmVsIEFQSSBzcGVjaWZpY2F0aW9ucywgd2l0aCB0aGUgaGVscCBvZiBhbiBBSSBjb2RpbmcN
Cj4gYXNzaXN0YW50IChDbGF1ZGUpOyBJIHJldmlld2VkIHRoZSBhbmFseXNpcyBhbmQgdGhlIGZp
eC4NCj4gLS0tDQo+ICBkcml2ZXJzL3RoZXJtYWwvcmVuZXNhcy9yemcybF90aGVybWFsLmMgfCAy
NiArKysrKysrKysrKysrLS0tLS0tLS0tLS0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2Vy
dGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGhl
cm1hbC9yZW5lc2FzL3J6ZzJsX3RoZXJtYWwuYyBiL2RyaXZlcnMvdGhlcm1hbC9yZW5lc2FzL3J6
ZzJsX3RoZXJtYWwuYw0KPiBpbmRleCA5MGUyYmEzNzhhNGIuLjA4NDQxZWM0YjY4ZSAxMDA2NDQN
Cj4gLS0tIGEvZHJpdmVycy90aGVybWFsL3JlbmVzYXMvcnpnMmxfdGhlcm1hbC5jDQo+ICsrKyBi
L2RyaXZlcnMvdGhlcm1hbC9yZW5lc2FzL3J6ZzJsX3RoZXJtYWwuYw0KPiBAQCAtMTQwLDEyICsx
NDAsMTIgQEAgc3RhdGljIGludCByemcybF90aGVybWFsX2luaXQoc3RydWN0IHJ6ZzJsX3RoZXJt
YWxfcHJpdiAqcHJpdikNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFJaRzJM
X1RTVV9TU19USU1FT1VUX1VTKTsgIH0NCj4gDQo+IC1zdGF0aWMgdm9pZCByemcybF90aGVybWFs
X3Jlc2V0X2Fzc2VydF9wbV9kaXNhYmxlX3B1dChzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2
KQ0KPiArc3RhdGljIHZvaWQgcnpnMmxfdGhlcm1hbF9yZXNldF9hc3NlcnRfcG1fZGlzYWJsZV9w
dXQodm9pZCAqZGF0YSkNCj4gIHsNCj4gLSAgICAgICBzdHJ1Y3QgcnpnMmxfdGhlcm1hbF9wcml2
ICpwcml2ID0gZGV2X2dldF9kcnZkYXRhKCZwZGV2LT5kZXYpOw0KPiArICAgICAgIHN0cnVjdCBy
emcybF90aGVybWFsX3ByaXYgKnByaXYgPSBkYXRhOw0KPiANCj4gLSAgICAgICBwbV9ydW50aW1l
X3B1dCgmcGRldi0+ZGV2KTsNCj4gLSAgICAgICBwbV9ydW50aW1lX2Rpc2FibGUoJnBkZXYtPmRl
dik7DQo+ICsgICAgICAgcG1fcnVudGltZV9wdXQocHJpdi0+ZGV2KTsNCj4gKyAgICAgICBwbV9y
dW50aW1lX2Rpc2FibGUocHJpdi0+ZGV2KTsNCj4gICAgICAgICByZXNldF9jb250cm9sX2Fzc2Vy
dChwcml2LT5yc3RjKTsgIH0NCj4gDQo+IEBAIC0xNTQsNyArMTU0LDYgQEAgc3RhdGljIHZvaWQg
cnpnMmxfdGhlcm1hbF9yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikNCj4gICAg
ICAgICBzdHJ1Y3QgcnpnMmxfdGhlcm1hbF9wcml2ICpwcml2ID0gZGV2X2dldF9kcnZkYXRhKCZw
ZGV2LT5kZXYpOw0KPiANCj4gICAgICAgICB0aGVybWFsX3JlbW92ZV9od21vbl9zeXNmcyhwcml2
LT56b25lKTsNCj4gLSAgICAgICByemcybF90aGVybWFsX3Jlc2V0X2Fzc2VydF9wbV9kaXNhYmxl
X3B1dChwZGV2KTsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgaW50IHJ6ZzJsX3RoZXJtYWxfcHJvYmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikgQEAgLTE4NSw2ICsxODQsMTIgQEAgc3RhdGlj
IGludA0KPiByemcybF90aGVybWFsX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYp
DQo+ICAgICAgICAgcG1fcnVudGltZV9lbmFibGUoZGV2KTsNCj4gICAgICAgICBwbV9ydW50aW1l
X2dldF9zeW5jKGRldik7DQo+IA0KPiArICAgICAgIHJldCA9IGRldm1fYWRkX2FjdGlvbl9vcl9y
ZXNldChkZXYsDQo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJ6ZzJs
X3RoZXJtYWxfcmVzZXRfYXNzZXJ0X3BtX2Rpc2FibGVfcHV0LA0KPiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBwcml2KTsNCj4gKyAgICAgICBpZiAocmV0KQ0KPiArICAg
ICAgICAgICAgICAgcmV0dXJuIHJldDsNCj4gKw0KPiAgICAgICAgIHByaXYtPmNhbGliMCA9IHJ6
ZzJsX3RoZXJtYWxfcmVhZChwcml2LCBPVFBUU1VUUklNX1JFRygwKSk7DQo+ICAgICAgICAgaWYg
KHByaXYtPmNhbGliMCAmIE9UUFRTVVRSSU1fRU5fTUFTSykNCj4gICAgICAgICAgICAgICAgIHBy
aXYtPmNhbGliMCAmPSBPVFBUU1VUUklNX01BU0s7IEBAIC0yMDEsMzAgKzIwNiwyNSBAQCBzdGF0
aWMgaW50DQo+IHJ6ZzJsX3RoZXJtYWxfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRl
dikNCj4gICAgICAgICByZXQgPSByemcybF90aGVybWFsX2luaXQocHJpdik7DQo+ICAgICAgICAg
aWYgKHJldCkgew0KPiAgICAgICAgICAgICAgICAgZGV2X2VycihkZXYsICJGYWlsZWQgdG8gc3Rh
cnQgVFNVIik7DQo+IC0gICAgICAgICAgICAgICBnb3RvIGVycjsNCj4gKyAgICAgICAgICAgICAg
IHJldHVybiByZXQ7DQoNCgkJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAiRmFpbGVk
IHRvIHN0YXJ0IFRTVVxuIik7DQoNCj4gICAgICAgICB9DQo+IA0KPiAgICAgICAgIHpvbmUgPSBk
ZXZtX3RoZXJtYWxfb2Zfem9uZV9yZWdpc3RlcihkZXYsIDAsIHByaXYsDQo+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZyemcybF90el9vZl9vcHMpOw0KPiAg
ICAgICAgIGlmIChJU19FUlIoem9uZSkpIHsNCj4gICAgICAgICAgICAgICAgIGRldl9lcnIoZGV2
LCAiQ2FuJ3QgcmVnaXN0ZXIgdGhlcm1hbCB6b25lIik7DQo+IC0gICAgICAgICAgICAgICByZXQg
PSBQVFJfRVJSKHpvbmUpOw0KPiAtICAgICAgICAgICAgICAgZ290byBlcnI7DQo+ICsgICAgICAg
ICAgICAgICByZXR1cm4gUFRSX0VSUih6b25lKTsNCg0KCQkJcmV0dXJuIGRldl9lcnJfcHJvYmUo
ZGV2LCBQVFJfRVJSKHpvbmUpLCAiQ2FuJ3QgcmVnaXN0ZXIgdGhlcm1hbCB6b25lXG4iKTsNCg0K
DQpDaGVlcnMsDQpCaWp1DQoNCj4gICAgICAgICB9DQo+IA0KPiAgICAgICAgIHByaXYtPnpvbmUg
PSB6b25lOw0KPiAgICAgICAgIHJldCA9IHRoZXJtYWxfYWRkX2h3bW9uX3N5c2ZzKHByaXYtPnpv
bmUpOw0KPiAgICAgICAgIGlmIChyZXQpDQo+IC0gICAgICAgICAgICAgICBnb3RvIGVycjsNCj4g
KyAgICAgICAgICAgICAgIHJldHVybiByZXQ7DQo+IA0KPiAgICAgICAgIGRldl9kYmcoZGV2LCAi
VFNVIHByb2JlZCB3aXRoICVzIGNhbGlicmF0aW9uIHZhbHVlcyIsDQo+ICAgICAgICAgICAgICAg
ICByemcybF90aGVybWFsX3JlYWQocHJpdiwgT1RQVFNVVFJJTV9SRUcoMCkpID8gICJodyIgOiAi
c3ciKTsNCj4gDQo+ICAgICAgICAgcmV0dXJuIDA7DQo+IC0NCj4gLWVycjoNCj4gLSAgICAgICBy
emcybF90aGVybWFsX3Jlc2V0X2Fzc2VydF9wbV9kaXNhYmxlX3B1dChwZGV2KTsNCj4gLSAgICAg
ICByZXR1cm4gcmV0Ow0KPiAgfQ0KPiANCj4gIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNl
X2lkIHJ6ZzJsX3RoZXJtYWxfZHRfaWRzW10gPSB7DQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6
IDI1ZmFlYzljZTYxYzAxZmI0NWFiZjgxMmEyMjJjNWI0M2MzY2Q1YzUNCj4gY2hhbmdlLWlkOiAy
MDI2MTEyOS1zMnAtZDk4LTFlZGQxM2I1NTlmYw0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiAtLQ0K
PiBBcmluYSBLaGFybGFtb3ZhIDxhcmluYS5raGFybGFtb3ZhQG1ienVhaS5hYy5hZT4NCj4gDQoN
Cg==
