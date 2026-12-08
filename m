Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720599;
	b=Fih78SGvsERIxpxA6JnL/8dOVU5VVQGpIzveriCYxlmq5N7z2ko4WBnYjHK1m6x3JNKu
	 f5IZ2hJ0t37vCbRHxBHd1qUAzTwUydKJ9uShtkPQubOuvaqecwGa3rnXRdimtvuTcJZwR
	 GckLJYuT1F0WaHHb3gJDApIPBZKUAvUzVmD5iIivpSaEhf5qkh9+MY/Dr0rMtQAusrs88
	 Mi7aGje/Xp8K5C7j1yOicDnbTJyeex3K+iAgkN2LCSwZsJA72hg95qX5aDdlIvEelOVRN
	 6wx3muPcfFsvJQ2F7tCXPzchUesodCJPAs/t5sy/cvwLnu2fl9OpHTmkQ3UBJB+Rt2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720599;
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
	bh=GgHd/ziMWaov+VOK2QmmJ+wz0sQgG6/ktDXnMrvyuMk=;
	b=nZO2jg2nlTO4iKV2V0weC8oqFw6+XeGSH1AT6QONScmyzcfTv/RablG4gKypzSeHh5x+
	 nDKKPb6XoEPkTPNdcQdUretv4M9oawmxiRWKclgwURpPKhWv39hXFGxOJFLZlMuOqnA+q
	 racUo6mwVoCN1ihc3/iCxXOExGa4y+vgcNxBXBL5lBv0GAVWJKPlPDJrMuWQwyZ56V2fR
	 7ZHfSQkYYMwK8UWEvVJcSwPtmKx1ZYThBr9pDnG6uJuyCj/Zkx0nQ47JZr9p9ujOJrWFP
	 djqF47d+PpyZe9FLaxL/qpfUPwCDFQZP83WVF6JGiJd3DVJpt6INAlpeKJ25A2qY+oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schellhasconsulting.de;
	spf=pass smtp.mailfrom=schellhasconsulting.de;
	dkim=pass header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=FzhyCjzC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.90
Received: from FR6P281CU001.outbound.protection.outlook.com (mail-germanywestcentralazon11020090.outbound.protection.outlook.com [52.101.171.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF30E606A334;
	Tue,  8 Dec 2026 09:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF30E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schellhasconsulting.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schellhasconsulting.de header.i=@schellhasconsulting.de header.a=rsa-sha256 header.s=selector1 header.b=FzhyCjzC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cbiR9GO3x5g9mKQIvjYTSXmKSFSXyltkHbIS+Uf8v+arFVa7qR1CGdwdlHSNYV5jB/T7Q61oLiNtqFRxVOMvlT/iCkeY8H28aLvj4jbafjxpib9ajHtN7NhcdtnjTOC0uIqKajh2sCk8NWxmTXnIVWOFkcEsIhZELVbdbiyTHuhhaf1ItIipD9+9DvxVgrqxdcI/ME5CM+9NjwGFO+pKRljcsQ4aIsZudd4p86Iz/oNcikqma5yShax81/N/Jzxgl+wjtKxAwOXBx8ZVP/W8L1jfs+1gB8WPI8jD4FYAyclxV8exGTbbGMznS9BTnIB5+jcVULeP5YGqBWO15v7ITg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GgHd/ziMWaov+VOK2QmmJ+wz0sQgG6/ktDXnMrvyuMk=;
 b=zW6fLrqhnU0CoWLtbIijPK/RIFoxMrSsGA6+Dy2UffPj1cZbQUXgezg2WAOhFzVJV5lZDpVDOEyQ2PJBPay5wE5Jx3ktGUzxobtshkafQnn84V3KONUFwUJq9GI8MlQqixXNyb7Nys0Yw2AzB0T3aBa5gnsfRPUAdJusYtpQMFgMx7lw3bzEi7HseA716TFKf3iiQbqTUdJhjDvo8JEF22CpQvFRbVdR1JZBvIJsDb5Lx3nsx4cbSKdWwcDH+/smDSQ+g6ikzOslIAvlE3005URb8JJo5fAMHdcGZqcHBAOViFKdXtRp90y5YC6z8NsFSNBeDXZuRVTT/MZjHhkIpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=schellhasconsulting.de; dmarc=pass action=none
 header.from=schellhasconsulting.de; dkim=pass
 header.d=schellhasconsulting.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=schellhasconsulting.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GgHd/ziMWaov+VOK2QmmJ+wz0sQgG6/ktDXnMrvyuMk=;
 b=FzhyCjzC72ueSQWe+IIkP7CBeevm8vabMqfvNxaIzE8vnD28tsFlks2Fu5Avd2h3OtawdQdnQG0XLQm0TgxiKbn/OlT9YnMZqqhPj+yOF1dBVfnwpCcNNumyF8IgMeZLJ7vRkMyqJgQ9XxNp9XR13IIOPDjbK3BmvbLJpJ7ODoyPudXIlZLOKivDUVb8Q/7+QkZq1+bU4C8+Ac+ujRhIl4WfvdC1JKmjWmpBD9oU7Ni4sBW2vnGcb+ZGrRH6e23iSZojP1OH209L8zl5YmZ/irp9PTwmgyKVYPNwFmQ/AQjtrgLfowUt9NuYGryGkPJKF6gmfXXvONIU66T/wgwQqw==
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:29::7) by
 BE3P281MB6419.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:127::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 09:03:16 +0000
Received: from BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264]) by BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
 ([fe80::58a9:6dd5:d6a6:4264%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:03:16 +0000
From: Lars Schellhas van Kisfeld
	<lars.schellhas-van-kisfeld@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, =?iso-8859-1?Q?Ilpo_J=E4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Maximilian Luz <luzmaximilian@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, Ivor
 Wanders <ivor@iwanders.net>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: Re: [PATCH 7/8] power: supply: surface_battery: Add DPTF battery data
Thread-Topic: [PATCH 7/8] power: supply: surface_battery: Add DPTF battery
 data
Thread-Index: AQHdhl7UD3W4CaFUTU6AX0MZLFrfN7dS2ORk
Date: Tue, 8 Dec 2026 09:03:16 +0000
Message-ID:
 <BEZSPRMB00026E8D5FFAD209855C5A87E8562@BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM>
References:
 <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-7-491025abc4f8@schellhasconsulting.de>
In-Reply-To:
 <20261207-surface-sb3-dptf-v1-7-491025abc4f8@schellhasconsulting.de>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=schellhasconsulting.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BEZSPRMB0002:EE_|BE3P281MB6419:EE_
x-ms-office365-filtering-correlation-id: 77f3cf80-a2e9-4a10-2e18-08df550a18f8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|7055299009|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 CgbvrOC5e/hbTvGNuBpPj/jDwVtsntQc658ez2l8c4XAJo0XQ6h6T7JA1dgAjip1d9eEdnEKGG7ujPgLTpYusmcKwTl43oSO9gGFkbLKbBEraX+GTMl/hvt41ajk5e3DeqgSYPcx7Bb4DQjaHvJhhC74OcnqWRuYpGcyKUVVGVlpJgLuwh8QNIghD0/fz7QbP78vjf2M0e7aBVPeJ6i3Tr/p7u1Cpicafr4d2cem3VhXSMpulPb14M99VsMZxzjppQfP9ukZD+21Qh1aqygZYyotgX6gHrIMEfslw2RCeigJtfgUo5tvxJx2D38MXprYB37ct3Mb9V2n1KsSuQh0vU+uPFbynLyY/M2iziipvmvU0RX8k8xsb7kVXNt0eDcwUz0kmkZee9DS/c3XyiA7k8R6AtRhk88bY8uk2V703AwzeCcqiNRuF639HJao1ofXobr78AlgDjeUumYLzCZ4vRcDb1F8nG5NiCm5oPXIbnU4iCIs/C6/dRO1EhN/AxKm8iHASCDqb2daQgqU/TymWTGqVi+a1WHw+YgLXbIKj3Zm+xUI0DWOzBXR30+E5LyBKQs1ly5nSXkh4EWRfdgjOfwgNNqkkJglKoza6I//jIUBO0b0CYk4JC1SoOIkYfJf9iu5ZGhiHykzP3zu5bo0sLXYwFQHXEtBLKWHefBOvDlG+VHubqdVoeCTwVgiTNsfx6GWG1oJ81yYOq71AQBTo2gEJ3xgXEXsF+gO7cpv+sRWaHmIZ2X1uRrO2audfqjD
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(7055299009)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?aYCzO6iKUfRvYa0X1Rwqr++9v7czzT2ybIEGWpCn9av6tV7HYZN2tfuUDz?=
 =?iso-8859-1?Q?sYy3KgduNNPUV7Ifms9nbV+QtC0TA6rdYAhn8Ug9jerogfPduEsNnnWmrt?=
 =?iso-8859-1?Q?A55xZfCX6Q5EZ/fnoN5LTu4fGinjT9VNQHhSme1DdVwzC8ysrmSpsVpSkC?=
 =?iso-8859-1?Q?XxBW8UKoluTx1wx50We7LU/YMsqhJw0G9R0OymnlhuWYIIxMl7hFCnQwtd?=
 =?iso-8859-1?Q?dvfsrII+dks6JVWHRZYKk/bt7INv4r6H7FOWTUn3shVLQrl/6tY+khMM2X?=
 =?iso-8859-1?Q?I/dc7kyIGghkxM6xEC90GgvaraJw678KKLpXYZqj8Pql8TDwm8ZWBnaQ3C?=
 =?iso-8859-1?Q?Z/zD51RBRBdQgT3wIkjgx4SWZIGhQqkMM/yHvGL7w6Ia55UT/5il7LMpXf?=
 =?iso-8859-1?Q?dkluFY8WOb2QEjLivEN4JxkJN1eE5oWNlMuu+XGZ2oD04j7x1zjoqEJrsj?=
 =?iso-8859-1?Q?IzUClp44uklqMoNmHbmC9ZPzQGa0fnlS39tUTZ6ruBgjFQm1LFRfvRuQ/8?=
 =?iso-8859-1?Q?Jh0CGPmRrwIhJbo8R2rKFSkPpsAf2UJ4CB1u+s5xg3NaLWN3YilY8XXY6S?=
 =?iso-8859-1?Q?DUh2xb30VlrND+2mimWBztVEIhBfueS0MDj3X/mDFKIulhDajWv/Mi6YCm?=
 =?iso-8859-1?Q?SDz/3SU2n/CHW9cFx22XzkRRjRxIsFluHFE0J556xaptU5ncpLaL4BaM5P?=
 =?iso-8859-1?Q?yNdAkcMmZbEHgMG+FZnkZGHhy3O/76C2VjXbeZHqADojVpU0Vwjl8BE6ot?=
 =?iso-8859-1?Q?lM6XMAeBeywTF0BYAuF83krUx9bxN9yIoo4YvCtfj0kebhD9TbHSo0zUsJ?=
 =?iso-8859-1?Q?1VwlRXaf/EhxnDmX41KduV+mzPP4Lliso1nfmveE3pro9E3i/Ygh5LCjwX?=
 =?iso-8859-1?Q?RX7ZkQ/V4rhAMKyslM4/WRuTeCH/Q1Edcha5Hm06ejSYrpDzz0navVBda+?=
 =?iso-8859-1?Q?NdFiwSa6iFgoDwn/vYrqnK7ih5g8Vo2s88CcpeQpmncvKWlVav4ZqPEzXs?=
 =?iso-8859-1?Q?Uci9uvCvgkofiADkT6iHNzxYcQDyw7HLgrDgf52t1Xw1t6qKe4zeuQNuYU?=
 =?iso-8859-1?Q?l+stVzLX3wpCVWgoGPcN7Z3UYcaEcszAjD+fdUONpsH1nO6g2RZfqgall3?=
 =?iso-8859-1?Q?npFyOZRLxpQk0Ea8YXSb8NpT3qdV1y0iIZNKt/1MHmzbZMR/tHbQrQJMck?=
 =?iso-8859-1?Q?3fQxyHIHqYRatiPwcpREbxOYG+Gu+mE9r+0hR9/uwsLojU/Vqc2FoGaOQb?=
 =?iso-8859-1?Q?efYWeOBherVCmqWQfXQuxS+naqEYiyNGgemOv2r2jZ5orLYUSkH97KVMYm?=
 =?iso-8859-1?Q?+oJFU83Gi9rOdalkdOuVX4HC5ihPf6VKSMer1nUu8KTZjUK3stiQFEKRm1?=
 =?iso-8859-1?Q?y0jC4vp/ZivZEc4jPp/d+wWmeYc4eJ7SlXsr9MFJZ+PuVifVv80wC/OoUR?=
 =?iso-8859-1?Q?cJALbfJaQ0FD0scElkXS3jp1UXwmwi+19vS+8BSW/ud9lA/ivrMAZXP5IH?=
 =?iso-8859-1?Q?xUfASES89M2M4V4ztRvemyHYO06FkFZh3rI6aNLCkVcOWEQazTnkryd788?=
 =?iso-8859-1?Q?hFTBlh5hFR1Eog0hJvyJVtg+LiOknOvQINmwNUHkoBk7a3M046ueDO2G/T?=
 =?iso-8859-1?Q?8cGEbiVGJ30i9NSrdUSsrW1rLJMj1rV9DR0zC6nIqi5FIrbIvD+Vj5Q9vh?=
 =?iso-8859-1?Q?RTsZzdPdI+T9N1u7KZPfEmhZHepO2ns0l/PG/H8XDCP8sb+Di9ur9lwJ2S?=
 =?iso-8859-1?Q?SFUDsyCFayJgLx85kOFzpO5IL/+Q6C8mQcNHAbL3e7sAiwuux8osgm2UTL?=
 =?iso-8859-1?Q?EL94oVggxNgrvbysfe7F/6xcZsluOIrggKZn5SaoN214fMXG+lk8TS/J/X?=
 =?iso-8859-1?Q?eH?=
x-ms-exchange-antispam-messagedata-1: /xFJdl4uywPgZA==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 77f3cf80-a2e9-4a10-2e18-08df550a18f8
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:03:16.6553
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2749c6d-a11c-4d42-b10b-9f24df02f86b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tahcmdTTiN8858Apg0aNfvpBt4RaOVNG3Arx3XpKJUqv5abAB4FrHs+x+KSZyMgY8bnPp0HbTciOE8DisKV6MmOpcTJ0bLCYwGGVHgrUEKTdLz7Xy3zmqaQV8q1/1N2qXzSd2u/r97nq4WVq8KdlGTn/UWs9cO4tyxs4LMIgXgQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE3P281MB6419

Adding the maintainers and lists of the series, which I left out of=0A=
my reply by mistake. The reply follows unchanged:=0A=
=0A=
> Can a short EC response leave bat->dptf partially overwritten?=0A=
=0A=
Yes. The response is copied before its length is checked. In v2 the=0A=
request goes into a local struct, which is copied to bat->dptf only on=0A=
success, so a failed request keeps the last complete data.=0A=
=0A=
> Should this driver create a private dptf/ sysfs subdirectory with=0A=
> milli-unit attributes under /sys/class/power_supply/<supply_name>/?=0A=
=0A=
This becomes ABI, so I would like to settle it before v2. Some facts:=0A=
=0A=
- The review is right that rest_of_platform_power_mw is a name of the=0A=
  power participant (INT3407) in drivers/acpi/dptf/dptf_power.c, not of=0A=
  the battery participant (INT3532). Four of the six names are battery=0A=
  participant names, available_input_power_mw has no counterpart. My=0A=
  changelog is wrong there and will be corrected.=0A=
- The values are per battery, not platform-wide. On the Surface Book 3=0A=
  each part reports its own: with the 120 W Surface PSU, the display=0A=
  part reported 72.7 W available input power and 9.7 W rest-of-platform=0A=
  power, the base 119.25 W and 13.0 W. That is why the group sits on=0A=
  each battery. The neutral group name was suggested in the=0A=
  linux-surface review, because the data does not fit the=0A=
  dptf_power/dptf_battery split:=0A=
  https://github.com/linux-surface/kernel/pull/195#issuecomment-6927029485=
=0A=
- The no-load voltage would fit POWER_SUPPLY_PROP_VOLTAGE_OCV. For the=0A=
  high-frequency impedance I am not sure it is the same quantity as=0A=
  POWER_SUPPLY_PROP_INTERNAL_RESISTANCE.=0A=
- For peak power, sustained power, available input power and=0A=
  rest-of-platform power I found no matching property;=0A=
  input_power_limit is a configured limit, not a reported one.=0A=
=0A=
Which form would the power supply side prefer: standard properties=0A=
where they exist (in their units) and the remaining four values as=0A=
driver attributes, or the group as sent?=
