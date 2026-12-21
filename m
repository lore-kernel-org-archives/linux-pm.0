Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871541;
	b=mYLByZxH3ry6MjTMW9+AZCK7y6/k1Fu6eeYg/VxoWLJJIFJsqpeLrJf7UyrZ8Sd98cQ7
	 7pRmq3E2m99A0CiVNhv0uvEGrX76nXYLQqpHaMkuK5JbgnnnQx8DUJmUZuxfVvZU4Kv3r
	 N3MDkyNkcCkw0CIXEWR4ZVCVpCv7E0OMmJsoCp91aT+0gOxnnb7fChArGIDvehWR3syjx
	 fE3ioc6CzM3HuKnfGOwDUpjNIvfkdQjECf9S/KxpbmpS+GyGgFYBmfV952XYGx4cE/mer
	 MHRVDefd8n7gmW4riIfB2wWwB2lcrE5KRiPxnWY8JrE4rlVR/UNqmekkAZzZI1kSimQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871541;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=eCNb7wQUcW1nVfO0q+uy9evh0DjZyUdn3trfqVHbVwo=;
	b=EMvCmo9FoaYle4DeqMLhhyT8d3OmoODS3NxsBpQKzU+cl4uru8swOTcMOLdUC7o97h2M
	 EsnaA99RHpgN1ES6d6A5LZJz1Lml3lODMQRzMLigLEkP/EZdCCdZN1bDZOdT0HI579zLm
	 NOMrzck931Lf6AW/EsQmDXpHP8SO6Bm67limSXwVMKif3aQXHEWmb8iBuWmEazycQ/HYN
	 /TYOLAp3Chb/7peEIAAAdpwnj+fBMt13rdC0w19r0gKwyOd85/z1a8fWR+dhVmgOUd2jz
	 nETnEbNAU4bZN6VKyXOgT0HTgfyiXki0c9L3OmmCgPNXBQjpwWGxlfwaPeW/RAc3Zog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=lVoKmAcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.94
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022094.outbound.protection.outlook.com [40.93.195.94])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FDB606A31A;
	Mon, 21 Dec 2026 16:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=lVoKmAcd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lki1XdyBW/ZJBGRwmseDGtccqFStQ2epuf8KYCNgxAuN9dE1NI+ssbaHvuPfaHou5PbqtHXLmVdFYaLe3zkffKnKc+AkZy22I3/xyHAmRiqkzylUC9+vErTfkGvVfqXi+/rCkP1RI4kHWIdn/VRf3JQDAZ5qMKQlXZbLvJZAehq2Nechd/MbbAyFwtQDI14C9mJdSr2WdNtQnoOmM0FzKyBxnaCgp5MFBMISYRT/hGb38k3FU8wus8J46stKA365dTvh5wyt7VtIEsYjaSYFBjL1Btv+LmMDAM3ckmQnL1arq8VX2wdffA5uYUlVYBgbug/Pyt6OCDRuW6uEg8KibQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=eCNb7wQUcW1nVfO0q+uy9evh0DjZyUdn3trfqVHbVwo=;
 b=qXTiyqsazbQgGdW1uhWh+eFHSJF3NtwmqH9DdMT6ZR0HqJN9pgOz3gSgr4nKaB17N5CgRelO34ebteJk6by+VXRDZopCU1QEq7sTCq+5ztBWZ0BSLHkLpCf5Fq4XrpwycbWXDpxL1cE1+n4AWU9q+1kJWxdld4e3gFL7jZdUf3I3tafnSlQFYUOF2XSQyySB6bDsMxT2Q5aCb5yaTewYeBtkr1RSfA+2Eiv3TjeZvZ1GUjE1VvpRq/Ku46VGUJP9laYnEO4psrDKesnKwSsYeMhczw3PhwEEV4DsvZD/dvNQgY9ZuJ5qZ84MrcdZC2UEBfsq9eAdWvPlfLq7GV/I9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eCNb7wQUcW1nVfO0q+uy9evh0DjZyUdn3trfqVHbVwo=;
 b=lVoKmAcdzVnQAwzisx7CbwafUsq6FmLc3ki1WE1kRIPatwC58EpiojM17FqvLvZ+d2Vc2KA0IEOn5zvAQgIzMFLLKJS6KgXdwlvEOsxjLSY59v5sbbaYtEiFQxnjZgmjT3aOemBweiehhdqod8VbLuwbLIAcDFspsgVvyoJnZTw=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by BY1PR05MB10727.namprd05.prod.outlook.com (2603:10b6:a03:5aa::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 16:45:37 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:45:37 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, Stephen
 Boyd <sboyd@kernel.org>
CC: "ulfh@kernel.org" <ulfh@kernel.org>, "zhongqiu.han@oss.qualcomm.com"
	<zhongqiu.han@oss.qualcomm.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
	<boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, Benno Lossin
	<lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl
	<aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo Krummrich
	<dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir
 Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
	=?iso-8859-1?Q?Onur_=D6zkan?= <work@onurozkan.dev>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"rust-for-linux@vger.kernel.org" <rust-for-linux@vger.kernel.org>
Subject: rust: opp: set_opp() can race with ConfigToken drop and with removal
 of the required device
Thread-Topic: rust: opp: set_opp() can race with ConfigToken drop and with
 removal of the required device
Thread-Index: AQHdkWoJcr8XfLqRiUWjvshvFA67dA==
Date: Mon, 21 Dec 2026 16:45:37 +0000
Message-ID:
 <CO1PR05MB8380859395EE0FB47D40D29EDE592@CO1PR05MB8380.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|BY1PR05MB10727:EE_
x-ms-office365-filtering-correlation-id: bb2a209a-33bf-4e64-a8f1-08df5f81d719
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|786006|366016|376014|7416014|261022105027099003|261022113327099003|261026140227099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261102123227099003|38070700021|11063799006|56012099006|10067099003|18002099003|261009223027099003|6133799003;
x-microsoft-antispam-message-info:
 QaqSA4eq4oG00P8DjzIi1LZ0wejFIPo1kbWydnP0V/xaFPUfyQW9Bz3u1TL54Qr5FMfo7pVE21tAZ4DuDprUR3QN5gbwsvJTtdOnmLiH+2u3AwckftIQS2S3kpy23VUHZ6w2ryOO7Vn46xvytSiFLwNpkMePIWMjn6MIl+RzwGY1XF2Vvy53youKxpp8iQyzRmUQxluSo8PgIAjOpMe0jo6a3gQ847vez2WpDYjqgHSnT+X7tG5o792pf0sOX2Jjs70an39OHW8pXj+bgIrzuOdQSvY1zKtweRquwv9ILEcACC7hWQFw3Qpsd6iSv3KLdPHpSB1r8zhOCQetQnOIpPA3cd9SmHl+5ylLSTRhdiozXSkWqjpxJCdqPf2B1sTjIT2yrfs9Zs063yRDV/mF24x/J7PnEOwWQvvjcocXcA9xTL8T+/3J07MvNT31FUaVTSZLwnFHYUcY83ZjJlB+BbvrhcZHMd4yfdTlrQ1uKt4IYdtM9OFRKzIrLw7yP1Ts/Y9F3Sw2QQfe//y+vIN7HBcO4Qeysq9TKJGJfUfxLLk/zCFIU18PW3OVcxDNnhTfFpBDGuNeu2MiyVTrkEINr+T0oQkFc9WimEq5603sEtngZh4tIrNEbFe/p5oY2MXLt1gRHg38Saom2r8UnUjDT10AVUTWIftSnTc8oQPs2Ac=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(786006)(366016)(376014)(7416014)(261022105027099003)(261022113327099003)(261026140227099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261102123227099003)(38070700021)(11063799006)(56012099006)(10067099003)(18002099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?msEheMo6iU2o9geNbcyQId+ZetqV+d+yUxBfctYZqegeeRyjbUQu7MppmO?=
 =?iso-8859-1?Q?fdKNIdkZz4WFwt3DYgr2dGgGBh/g5yIXrzQlwY9eflkVJsBkT7utRHs8PA?=
 =?iso-8859-1?Q?USpivUy2TNqgj3ceo7urUVwqOGLwH3jycy2WobmndfooCV7310fww2NGeo?=
 =?iso-8859-1?Q?lNnXgVuLLQwqdzsty35/J9fBAdckKstgeXLNB1wkvRK8+7xanNsbJMCjTb?=
 =?iso-8859-1?Q?DvxDioaDakQd/DRXzTna85bKdXnHILn8/ABJa2CR/MR56Ja5huR7VOqq1S?=
 =?iso-8859-1?Q?v/7xc1+CX+63hgqgWpBTfropcckq1v/oEW09+WsRs4uUpmAdV2BlnIRdAD?=
 =?iso-8859-1?Q?aHTPl8E+mWrthnCc1VtNJY4HhiW5dP+YkMayCZElB+630ySjUxClWfF9zG?=
 =?iso-8859-1?Q?eeH8iz8KUwNlLGDr9I160yweZ0rVVJeA3l+NVOsH5FY9FPG1SyqRRTz6FH?=
 =?iso-8859-1?Q?paLHubg1PS0XhDvZ7rd4T/JCDurXGAaiS18asu0by/guVNHoH9rcSElWVR?=
 =?iso-8859-1?Q?oPTF07bcQbApQ6JUijZJmGT7A4rVgSR93FVDi0N9AqteOtM4bl3/w/iLFI?=
 =?iso-8859-1?Q?1qw6vqqFx3jFThKM2kwUBXHscltqAzMeirUc+PKXpyA41Kbcobsyobz0ne?=
 =?iso-8859-1?Q?ny658kVXIb03l5HNqkFthl9u7jp5D9sSKUD/5iF1HNDZuTm1y6mrU9uVmH?=
 =?iso-8859-1?Q?8kGCgclSZw6iKiDaxpS/L1g66x0D5Fbo4GmjJWhAL0wIAo+yy5oz6H3htJ?=
 =?iso-8859-1?Q?7QH9ycR+1xq8ukEuV53xUuNoJXI+zC9YymnNYTouU0d524OEOSY/WIpp9z?=
 =?iso-8859-1?Q?b1sYlOddwzHFjImLgbwRYWGpROC6IMTfn0CAc9PxGrgNmU3Y9axyFILdvI?=
 =?iso-8859-1?Q?jgZQiZ8JYzEplEAYZmOPoFMK4sIP4gWAHuXNL4JxM0aWu+qibn2zltMWpy?=
 =?iso-8859-1?Q?v+qIwLKjrqy9zIIxnWuT6xjrTFqGwgtDiNe/BEkazs5DxuaPX6/LZ36W86?=
 =?iso-8859-1?Q?2Tz1+pr1dt1877aZhGRkUnaQx2bcPYBeaWBDMomAG/ntmt1LlyA8p0IBrg?=
 =?iso-8859-1?Q?KoXBipVeZML9JUAYYMkX1B6rdc25UbLfSVKXa82WvGfCN8qGVp93I7YvJI?=
 =?iso-8859-1?Q?7etgrrzAsGA6Hea498uwIBGI3s1iuZSDf13ypE0icTLOKGcX9nFW55qI2g?=
 =?iso-8859-1?Q?zvgR7kjsKCa/0IVUTfQ71yIH4hjSQhu8Absy2FPEc5jHPw3p/K/pS53qLu?=
 =?iso-8859-1?Q?rr0DrIBunbHbfyaZAC/xTzeYZQVyE0eYG63r/FN/QzVYQUCi/a+acitzPt?=
 =?iso-8859-1?Q?3IBaPylr7ZfQrAy9IRUh96nE4PXRDDj1qOlGpBOad7AVcFDevLhV/Jwd7z?=
 =?iso-8859-1?Q?V7NUaCh8ISo01WpGH/s75MrSLFDixf9tB0sSixmDwSRjmmh0d5gNevRYQK?=
 =?iso-8859-1?Q?jK7llh5psWVwzQH1/MnsNnKQ8VgvixXApFQVgiaSutB+8a8iJ9ID9wxp4u?=
 =?iso-8859-1?Q?i10GNo9d3x7m+07EyqIBWOI83lZaLIxCM8GMwV2bJMAxhb76JARTP87/SJ?=
 =?iso-8859-1?Q?FR+E4xQX78DGpqXChhkqAsEYB7oW0BAzAti7WqZvabf4J6OOe/fSaMkHI8?=
 =?iso-8859-1?Q?et80raQk5qgCmirK2IxQYAA/xwqQWmf2TX2HPlOsqIg2Nn9Yx3GuWdiThO?=
 =?iso-8859-1?Q?RUFSkaDsYzYP7SiNi0OV68eT+4oLpuzGV7yWLZD4Wy54pWqRAGBwNaH3te?=
 =?iso-8859-1?Q?PFuxZ814Feud8iY/pAJPJt2PI=3D?=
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
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR05MB8380.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb2a209a-33bf-4e64-a8f1-08df5f81d719
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 16:45:37.3702
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6U6YB+ytPT+ycsocboQEUGKepE6V58hatARCYs2tAWJrdKOiePCVle73OsDqZQNt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR05MB10727

Hi,=0A=
=0A=
The Sashiko review of my required_dev fix [1] pointed out two races in=0A=
the Rust OPP abstraction. I checked both on v7.4-rc5 with that fix=0A=
applied (arm64 QEMU virt, KCSAN). Both are real. Neither comes from the=0A=
fix.=0A=
=0A=
1. ConfigToken drop vs set_opp()=0A=
=0A=
Dropping a ConfigToken calls dev_pm_opp_clear_config(), which sets=0A=
opp_table->required_devs[index] to NULL. set_opp() reads the same slot=0A=
in _set_required_opps() with no lock. Table is Sync because the accesses=0A=
are "properly synchronised by C code", and C users clear the=0A=
configuration only after they stop changing the OPP. Safe Rust code can=0A=
drop the token while another thread is in set_opp(). KCSAN reports it.=0A=
=0A=
  BUG: KCSAN: data-race in _opp_clear_config / _set_opp=0A=
  write to 0xfff00000066b82a8 of 8 bytes by task 53 on cpu 1:=0A=
   _opp_clear_config+0x5c/0x2e4=0A=
   dev_pm_opp_clear_config+0x2c/0x40=0A=
  read to 0xfff00000066b82a8 of 8 bytes by task 847 on cpu 3:=0A=
   _set_opp+0x1ec/0x70c=0A=
   dev_pm_opp_set_opp+0x70/0xd0=0A=
  value changed: 0xfff0000005ecf810 -> 0x0000000000000000=0A=
=0A=
It came once in 10,000 iterations. Each iteration drops a token 10 times=0A=
while set_opp() calls are still running, so that is about 100,000 token=0A=
drops during set_opp() calls. KCSAN samples accesses, so this is not a=0A=
rate. The control drops the token after the set_opp() calls end and had=0A=
no such report. I did not test whether set_opp() can then use a required=0A=
device whose last reference goes away right after, which would be a=0A=
use-after-free.=0A=
=0A=
2. set_opp() vs removal of the required device=0A=
=0A=
On the genpd side this is a race with device removal, whoever the caller=0A=
is. genpd expects its users to keep the genpd attached while they set a=0A=
performance state (the comment on dev_pm_genpd_set_performance_state()).=0A=
C users avoid it by stopping their OPP changes before the required=0A=
device is removed. Safe Rust code can call set_opp() while the required=0A=
device is being unbound, so the Rust API lets that be broken.=0A=
=0A=
genpd_dev_pm_set_performance_state() gets the genpd through=0A=
dev_to_genpd() and takes its lock. genpd_remove_device() then sets the=0A=
required device's pm_domain to NULL. genpd_set_performance_state(),=0A=
inlined into genpd_dev_pm_set_performance_state() where the fault is=0A=
(+0xec), calls dev_to_genpd() again and gets ERR_PTR(-EINVAL).=0A=
_genpd_reeval_performance_state() then loads genpd->performance_state=0A=
(offset 0x690) from it. The load goes to -22 + 0x690 =3D 0x67a, below=0A=
PAGE_SIZE, so arm64 reports a NULL pointer dereference.=0A=
=0A=
  Unable to handle kernel NULL pointer dereference at virtual address 00000=
0000000067a=0A=
  pc : genpd_dev_pm_set_performance_state+0xec/0x234=0A=
   genpd_dev_pm_set_performance_state+0xec/0x234=0A=
   dev_pm_domain_set_performance_state+0x48/0x64=0A=
   _set_opp+0x4d0/0x70c=0A=
   dev_pm_opp_set_opp+0x70/0xd0=0A=
=0A=
The work item dies holding the lock it took through the first=0A=
dev_to_genpd(). All 5 test boots crashed this way within the first 27=0A=
iterations. The control ends set_opp() before the unbind and ran 2,000=0A=
iterations in each of 5 boots without a crash.=0A=
=0A=
Both come from the same gap. The Rust API does not order set_opp()=0A=
against the end of the configuration or against removal of the required=0A=
device, which C users do by hand. How should the abstraction handle=0A=
this?=0A=
=0A=
The test module has no unsafe code. The genpd provider without hardware=0A=
and the bus whose unbind removes the required device are C test=0A=
scaffolding.=0A=
=0A=
[1] https://lore.kernel.org/all/20261215-opp-required-dev-v1-1-a50d8108b663=
@vt.edu/=0A=
=0A=
Thanks,=0A=
Juha=
