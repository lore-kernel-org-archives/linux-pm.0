Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472577;
	b=Umy1joYP+GmCrTddF79rLcGd8UfR/wxJnY9JDTfHS4nNcEtD+Nxfw8/botlmBIYnkJaA
	 4dQZoYNR0rfZ3HolZm/1OOaF2fUt5kQ1JFN9VwWOcmdr8GvTG4Ay0+TpIWlepiqLEULme
	 cYqPjHE6BJJhxxKuFy4tAvrRsuotyr3a+4ATcKHFkDpdPYP6suKHWoAYTZFKlVmo2OkIL
	 4uyPuLjdd47eI9ciERc8NnkdjgmsBlWp67rMb7hOo1L7dbsZa/Y1HpgD4rrBwpJymqTDX
	 epnERwlB3HYRBW0XkTI0Xa6FCWKHH/crMlE3phNVRgsZg9mJ9BH5ozQsmGnYWdmx4MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472577;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=2zrfJcAYqir6XdttS0fstEQGXO+dXCf6z3nSqnHF0hc=;
	b=H1AMmjV9otO8BY4EQzG8wY29bVnozpV1cEPXo6b8nfc9jfYU6PLL+3fOSEW2oZfO9hIe
	 QMizBqTkLrj84LnJzAGDsEHPstF3B6WCF8s/OCJQvvYIGTss1rLdXtG6W1nHGx3PTtjwp
	 pMjjDW89Ld6vKX2zHfdUuoMHj0WWWDsrKdo1KkrRL5W2Jl82JkdYsVvyP4rD9eJkIKTIP
	 pWNvBdcnsRTPNLO4/cErORpoYbf8GEpKchj3WPMqHZWdQ2Hbyej8U0HXuhQV2P0be6S/2
	 s/i+xGVbE6yUCESfmlspkBM/MIfeX1fhkikLE4S+LcEGA5I559RXqZjGCAeae4DJoAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=Ws69PIsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.88
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021088.outbound.protection.outlook.com [40.93.194.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC0606A320;
	Thu, 17 Dec 2026 01:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAC0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=Ws69PIsL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=prJepNspb4DANPK0Zagb30moTVDLkYwst/JdnxEMJWSCAkzrR/0qlzIf9k4R1Z/UHqv9vtPjMznckcinLPYW6g8F7lRGgFVlWq2KTs+ByR7iZbmW/KtnvF3FJiNUxz4fLuK/qG96tmfKCcNbvj4hUi1y9XxG73nOYOkkP60+T4tSQUvNo6ps/pEhch566izrw+Z8SmFXTbKepsSbhahG9FhN0CyBhd6Y+a7E2wdxKdaofiUmCm3gkcEde57ot78zqAqhX5mGWug7yZ9+fgLSqe1yu2nWpdML4enxDp9GIwrNQ1VBWuiHHtgULfBk+ePr6vWtRCE6pYcQZzpYThgJew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=2zrfJcAYqir6XdttS0fstEQGXO+dXCf6z3nSqnHF0hc=;
 b=KBXIFp23V7dLOPVN2uDDzG40UfuQSFl+PK7iU8Iau3bDSXR4OZm7pZpoUFBRbH1jgEnE/c3WLrf4j+fQQq10TrX1ty9jMP/rztTttVdJB9R3lguFfIqQFXkb1LmTe8evy+shKVB2WXmN4QRkh0Ws0V7aHEMvlZAWkILU1e2rm7q8xsrb5WYzfo/xjzaZDYZVJkxdCJxQB4ukFz48mg5xydQDTDiqaL1v+ZOEf2M5ejl0KRWguqgN7s83TvOtbIrXJaLoKgUxayupt2GofK/CrCNvTATNZlB+S59JNjJbsFhh6dIw3oMqX53LScZlm2q4xhExcCXApkZ+AZUsWe64bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2zrfJcAYqir6XdttS0fstEQGXO+dXCf6z3nSqnHF0hc=;
 b=Ws69PIsLQTo/g4ZbEK3wxNAI22aVFlX80gDD6dfZYG1U4f0r1w6eO/AveUsz7RGc9yoA7nTx4ow4j+Ek2kf4w/n0ZO19Zmz7IkQmaBwsktP2PKXEurbyIQMLfwguVtF4n0i4v1gqVJMvWCuiQ1yprCTS+eKNizCt3AElCrbxW9U=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by DSVPR05MB372316.namprd05.prod.outlook.com (2603:10b6:8:37e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 01:56:13 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%4]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 01:56:13 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: Andreas Hindborg <a.hindborg@kernel.org>
CC: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, Stephen
 Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
	<boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, Benno Lossin
	<lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl
	<aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo Krummrich
	<dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir
 Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
	=?iso-8859-1?Q?Onur_=D6zkan?= <work@onurozkan.dev>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"rust-for-linux@vger.kernel.org" <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: opp: hold the required device in ConfigToken to fix
 a use-after-free
Thread-Topic: [PATCH] rust: opp: hold the required device in ConfigToken to
 fix a use-after-free
Thread-Index: AQHdjENM/dETEvKu4EGLwbNhZI0QirdgBcCAgABxzSg=
Date: Thu, 17 Dec 2026 01:56:13 +0000
Message-ID:
 <CO1PR05MB838051ADDF069932D35B2088DE5D2@CO1PR05MB8380.namprd05.prod.outlook.com>
References: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
 <179744738164.2646357.1991874788323370117.b4-review@b4>
In-Reply-To: <179744738164.2646357.1991874788323370117.b4-review@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|DSVPR05MB372316:EE_
x-ms-office365-filtering-correlation-id: b2c202b6-9060-41af-13cc-08df5be0ee09
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|786006|10070799003|18002099003|22082099003|38070700021|10067099003|261022113327099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 1LeGAFZvM2h7fLZtM3f7I6YpSrsC/XXs2KaRDCoUVHNyi/w6Pg2SongBPGwBduwDpgd3rMRgYnODVXbz12Siq/gAMPn321AdtdA29KNQc/0lpqb9HGeL7Ua+qpW/+x0QQtDZ09kPSABfX27/NYDT1H/xX+SyumeFCcDZ14yIuBcfYmiu/YNIrbypLoAD8dEQPxZqlFXJhP8j3XoD060SDgmmM2GO8vYZzMesSOk123wtopJmzpnNZBfjKHwuns5MOVm+PeBv1kIcQiN+GOLai8V1HbjF0y6aNVH8vffWca5c0ADFlsLUg/V+45tJaSqlC23DC+YsP7LRSU6+elVgoMwZkXMsdjzqtZREUpRN2f/6YBggR/XR0PPaN9Am+d0Qd55vj7+DwqUnL0WrKaz2nl6NVpAlbGlj6bYl6LBHELDlsJzUwMsIqAqq/Bd81eym9HHYBsgeaEX/ZB+enuDbGaAb/EQi2ldY+2sjj54C5maGVAumDD0AhU+BZMSr14d6AV6l8tjutJLn+yqeQpsW44H1piRLA8pI9URr3FIGRqKGr+z+y4zu6g4XHxUvwhze0TG3AT+ZmpsmcaoZQNa3qLyvpvIHA9/7P/JHmw9aXnLE607Gsb3aCsqGbIjUbeXHYpLHJ7eYD1O0phF09eyRJAMUV1Ffat8eWTOEco84fL84dxnKfnuJ4Gu6idLW3vegkLPAIQXsNlcAKSShmOYEIA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(786006)(10070799003)(18002099003)(22082099003)(38070700021)(10067099003)(261022113327099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wE4GkWDLFJHWWNUcCCQ5grcJ2Z3XUuXCx012WhLQB6Mi33Ap1MjjE2Tj9S?=
 =?iso-8859-1?Q?wJmMfjNuRAJbB4WInhHYIXRPMQ84mV1wdfU7eCxaPghNy46OgLJD4oAa8B?=
 =?iso-8859-1?Q?F49wETCnbOj3fzogMSx/fIrQJLFNEAq0edJLtOu60/8F5W5ccjihadnpiH?=
 =?iso-8859-1?Q?XL2f6QUIH6x0+8Wy0w6oMmhhL1oIhmT0ADkV8j6bmQkYxQXFddcqVqFxyR?=
 =?iso-8859-1?Q?tVokY2Jm8gpb4i6zz5J3UFNpxfzten7JPlbJh5IbkHq+jysVkp2aqocQBG?=
 =?iso-8859-1?Q?y02ZPRKizguemH9BixvwkOoIoswZWmCPLlVR8Uoi+3Fj3v0JkokC9FZwlt?=
 =?iso-8859-1?Q?K6XHHMBLfWe56geSoQsuhnuUGC7gulNjuZLCAuaIHavUi5eA2RJ8HqSMM0?=
 =?iso-8859-1?Q?3QGfYu7PyiDXVcFgIIrnIk6FrOXfbgL0Mt/ojeSmMHn9nX0ltex3tPcpjk?=
 =?iso-8859-1?Q?N/w4eH5L3SDj0p1ydbrkiik0M8nfzPGaIbMZFYCY22ODS31bJgRivZ8/AZ?=
 =?iso-8859-1?Q?CN78NO/FRb0KzGcob8pRMo3wA01gDc8lyoiQbfeSZYT6TXPRuNHV6G0h6d?=
 =?iso-8859-1?Q?4wpbvxKwBQuFXu+VkZyRT4Vqsav6W8C0FP/jjKhhBMLbIBPD9YQcQkp/Al?=
 =?iso-8859-1?Q?5Hm8eh4BU3bNmCRGF4yM8Xn+KPhQtIr/8VH3KsFSs43hzPziVGd3vnDiDi?=
 =?iso-8859-1?Q?Hpe/iaIcZ5Md5r/UpE5l134EwzMI/v811Ivu2vTJJB6wEGH81cape97z4b?=
 =?iso-8859-1?Q?ldARmg6FaLnTxU1dYXUc2UWcDr7d5hj+V7dgrWUjNr5XeYcRm0c+flLVYu?=
 =?iso-8859-1?Q?KoNMwfC3Xufe7JpmQ75SQHDbumk4JApgx1Kt2pfVoCv58WZt5oD/mdbvx5?=
 =?iso-8859-1?Q?0leGYctWMllslLKiZdLb/0ZEAafM96Z4fPOqKSQapdyiBad/XSPLOnBfwc?=
 =?iso-8859-1?Q?CwrK1mpdknGW6k8LcwcCfrw0fnIYq2tPsgheX/DsCvFKlsdYzCFh6bJvKW?=
 =?iso-8859-1?Q?uKL8GZT0MmuqGx7vmkbdUvkt/zZLU5Rr9WkkWe+xQCUD7T874Bq7O34+pl?=
 =?iso-8859-1?Q?9ZJQyYm6SNt8qdO26a4pzcEy7ByTFuXdJkGubZbx938+W2oVb8EvkwGhi5?=
 =?iso-8859-1?Q?CzdVv+Ef6UtoEUoVCBiEcm8S1HehOA6FcTnR5mwzKZhyBoJuRRhslmp125?=
 =?iso-8859-1?Q?pv50S+yq0hzRCeMZhVFd+dRGFTNnYs6U2VScDxOhUXR4Ppoh/NHj7wIpLF?=
 =?iso-8859-1?Q?Ezb9mXc4P+stgtMYR5zgDU83WBon/fyj2rVTnJuWyvFYzEcomtFfUkrv52?=
 =?iso-8859-1?Q?RnTMMzFFJVeI6RmjRUAxRm+fzXqG6BadoYDlCZ068Egy6oUYe0pvX+cVmP?=
 =?iso-8859-1?Q?hyGU8bz6bprUDVeMv/s6IWJrdocUCOMx/zaWClhxLL2A9t/UmAR1PtJ1gc?=
 =?iso-8859-1?Q?QkRIYwBgDE0qEHqTy5QBeq+MLsg93SKmLn86/UyIylWFuevA3E+ZoFCdzH?=
 =?iso-8859-1?Q?5HcG/AUkqMU2a9UR60t+07wjoaaS8ZlL4hLNqKIBWBVC2OITs8AtWQ42PV?=
 =?iso-8859-1?Q?I4w8g1gPC83hAoH1SE1DHHezAHAGxvCCPIxxjHMZSARUP7ajDjnbJKunvG?=
 =?iso-8859-1?Q?APLKU7n1uxOgxC9ufjjJvGaWp9lSvyKTgV+ybfpjRlkR86PSNhhyKKmpiE?=
 =?iso-8859-1?Q?/gdt6prnymaF9gkduwGXcZ52Wm/tjFqV+lh2K9CAJm9vt166DJZCu24RuW?=
 =?iso-8859-1?Q?AgbUc9rJBeYCKP1MpKNRokO8mNFyn1mCIdl1GDt2DxmMiu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b2c202b6-9060-41af-13cc-08df5be0ee09
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 01:56:13.3803
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tac3pGCcVY8jef7odEKwMW1POTvSTwshXYC7IDkGawY6T92RijQiAy+RahwLXLm4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR05MB372316

Andreas Hindborg wrote:=0A=
> Cc: stable@vger.kernel.org=0A=
>=0A=
> The commit is in 7.3 and 6.18.=0A=
=0A=
Thanks. I will add it in v2.=0A=
=0A=
> How about "The returned [`ConfigToken`] keeps a reference to the device=
=0A=
> until then." ?=0A=
=0A=
Yes, that reads better. I will use it in v2.=0A=
=0A=
Thanks,=0A=
Juha=
