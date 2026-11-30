Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020770;
	b=KQssKc63R4sG4cV2RGUBApCoyvr2YsyR1OHgkVCGr/CQbLqHTbOzw6j0Ym2KBI/1iwPd
	 bYoHPmczWnIZ+1UYwpNAAT8ek0bu8pgdyRVkp6GApOnx3bxUEop7SWkDGPdJ16pg7dCWL
	 6yqmCwDqGKJ2qBjrOEyxSfEF1D6aU4RNpAWiBCfz0j4YdHSTXG4JxG2vyEIVS1raWqfsR
	 YJCB6K+xssWizkhCC7Q+S0N9+kc6qL/PlsbkOl64qr7Jy4bvtWY2Ac8osgZIPTShsuNA0
	 3mNJISYxQgir/fYHfit9BZFZUa+Z9HJpuN59P/kxEL7EsPqy19qHD8LljRhIy2xHgZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020770;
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
	bh=oXm56I9WUG08fSNn/a6bHLPFZDOO5/4kUXtbi8mppgw=;
	b=bL4Z6wgJy1mF1FJJmWa+IZb7wVp1BbrVrKH29pyp112uJYgnUcmo7rs/sP/JNFJ2thy2
	 sXkIjcGA8AxCo+oGr67SrYyW1KbQsxatCkWl7WDeRKTMHec8j+M9h8y7LLFAz9w+lMXj9
	 ge7cXEkjV74CfIE4deZj03+qP91eK/Bt1wFT1dYaDHct/SfnNJOjH1SmlNmt4OOprYMU9
	 Q7ZkhKHddJraCHRatAWtyQ/NPpCh9DpG6q07cKvtsY1dFaRprsUITue9unyO88wGRwyed
	 tPHXdxjkeo/Z+Iz2Sq5X20rfZxkG/fQOWQbCNJal1muRcY8w1orO4vmVdwIHSeEtXzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fSLBbl8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.0
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010000.outbound.protection.outlook.com [52.101.229.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2057E606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2057E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fSLBbl8B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCxvH/+EpzxuOGNpw7sIVKKJlmkH+HU5b/s4LCAkGHaR7GwEDCaIiTDtt24Mic+1Q5ur/RqclAHJ0iELCV0effqea6bX9uRYS61BUNMXl+mHjMlfTAZp30ktTRPX5JEOMsNNMKh0bsqWA1qJDGIbU5X2E/PaTe8SLY+r3OR0C9s0qUrnIZ6nJ7yjCAGFDuLxh19kCooKpi1LMooeTD72bdcKjJE21dv/31gIk3ufsEl5avO/sL3z8XWa7Yf1ihOCgRlDcwci/3mXdIYHtRMUktbx9BF8riKp9bXYaKOo2zI5WHQ3To5meYNrrDZ3fFq1ZYJNWmwNRmRdR3k02lIRpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oXm56I9WUG08fSNn/a6bHLPFZDOO5/4kUXtbi8mppgw=;
 b=qkHsHFyZY1KRL+qy5K0uZtbHs7f+h81dwkqDhpLLdkJqRnOSBgv2lb0nPzUDgejGAus6bNyn/HU6ntC8tn+OXgNaWdr7qe2uG9AaFgI/bFQ/tG3cfcNx+D4OwHer4hncZVzIG5FBUET4vLkT7+BQWb40B2YtJ4ZXRCeVw/OkAAmtNR8gono3bkBVsHyoQINS67KYjOYRMsK8zdN2zhD1wMYOf/cmO1G5DofXSPiFu5Ac3qmDFMdFhEGOeVFCuc/0YTBoCTSYzWibsV/nsH820GtfpmhXLe5w653b12jmFtC/aeEMgL2D29UW+0CUuk9N4tGOdgjownnOss5IQ+kjgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oXm56I9WUG08fSNn/a6bHLPFZDOO5/4kUXtbi8mppgw=;
 b=fSLBbl8BYBtDH6tBzwqIDjjDgBGKO5Wjm0gl3PSSYNOfhGA5H3PgpU7ciI1bp8ZuNicV7QcNf0BXzLKa/Rab84zn4niNoRe/5slxIyUsixIr8dekBpfzAm51hZsJ1plt0jHDM4vHcAPtkru356UjFJM1j8q1hmXfaT0PLV7UrHo=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB8246.jpnprd01.prod.outlook.com (2603:1096:400:fe::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:39:23 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:39:13 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "arina.kharlamova@mbzuai.ac.ae" <arina.kharlamova@mbzuai.ac.ae>, "Rafael
 J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Prabhakar
 Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
CC: "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>
Subject: RE: [PATCH v2] thermal/drivers/rzg2l: Release the TSU after the
 thermal zone is gone
Thread-Topic: [PATCH v2] thermal/drivers/rzg2l: Release the TSU after the
 thermal zone is gone
Thread-Index: AQHdf/TQCe7ebypMm0iomxIpWzMMV7dGKqUQ
Date: Mon, 30 Nov 2026 06:39:13 +0000
Message-ID:
 <TYYPR01MB660387C41A6B91E0C6B1C950864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB8246:EE_
x-ms-office365-filtering-correlation-id: 929c7907-51f4-45ed-06b5-08df4eaca60b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 jvnKYbAF908JhRJYfrRxKumeV/+Yfpp8CHjrtRJ90hQOJpfNs9JedmvwwFByXtkQe/wxg3nMFf3TMuxckV92HIbsgVQGdCaptr2WfoBrKPXuCMNvcSGrWvNHo1y0eGGdgbizEUQyGs2yXPTjZ+ZbgLmNL01qZrX4SVSPWAyfTAxFIGkKCubwM3aVSin91hru672v0hOXAa6qrfFI/GbuLvZWz5HFeQpYsoosOv7+MeDngs/WyjTLGkEPL+E/3RSQaJ8ZWZCm4oD9MLL3KApp0UZ2UXXkS5fTgwStPFhJ0rFeu6dEpfPqarAWwhVyx+LsT9683atmrCNHKfbYUPe2HDo79yfVnG1Zjv0zfsYAUCxRs62UZ/UcIKq31L449/Vy3Z0y9KwEpsWEz0Pbf9ZsMTDSbyJKlh/vU18mbvr/gNpcpClgY8nPHK4DPkZ6Tg3BWqzp0CTVyiEzSxVmj+G/MCasZy3g/o9YVWYs8ZSeTHnC/m6GaEW1jHKg1NuYT8QVioh35/BhVAGbni/aHDe2967XOheYawx1x/yvhj78UPGvM9qULYbHU3yl7XK2ae1N7+O/FPLJgWOentWPiP/oJmKJrn0fXZkyu6GcwdrCdTbzoudBZlPnHOv7AdvTeI2yvd27JOUVlXjoJvy0NwQwP89CJ+1CFNBsLPuFo63AJJHO2T6XtXnALyBlrgSGn/Qg
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aThEcXdUOVZZd2pjam5MY2RpcUhyQW9hM2R5QUpWSTB3Ky9ZOVVPSGtGLzFD?=
 =?utf-8?B?aHBseHFzNTVLSzRlWWhlRkl5MEhFWVVQaVhFZ2RpWkRvZ05zYjBHS0VMTkdm?=
 =?utf-8?B?TDczb0NMQzdyK3pwbUxVekhKOTkxMjVLTE42OFMwUHd1c001cURicnZZejVM?=
 =?utf-8?B?b1h4am9ackNXVU8rcEhaVEI2aHJqRkt5WEFja2dVTGpWK0xxZS9CSzlkWDVz?=
 =?utf-8?B?M2pMQkM3NDhDNndIQk42QlA5MUpNVTJrSjhDSGIxYUFnVk0yVzlJeEdwWk1o?=
 =?utf-8?B?dkFYTmZzQzZvcW1KaEZQbk9LZkZHQ0ZEMEFaSUxmM0Noa2YxdStjbHV4MXJa?=
 =?utf-8?B?VnEyZHQ1M255ZjN5NHVRZzNrQXNYY2Fod0xBa0VBL1ZXRFI0Y3QwMXNBb0JW?=
 =?utf-8?B?L05rcXNBbVI4dHppVHk4TCtTN0MrdGdNUFhVaUx4WjhhV2xZTzBIam1ld0Fi?=
 =?utf-8?B?V0VxcWNwZzVmWHRwMWlMQkFPV3JFd2htRVhSdXFiMkdDYkNrN2wwYW5SdXJC?=
 =?utf-8?B?VGI2RjBrTWk0MXNDaGhvSzg1dlpLQzNBa0FvWHhSQWpIV2pSZXQyTzAxWmZa?=
 =?utf-8?B?a0gvK283a2haWDd1MVNqU1VDZG55STV6d0FiUWFZNG8rRG44a2tVeGZZZytX?=
 =?utf-8?B?UmtEOEw1R2pCQUhMMmJvWWdId0Ixc2lVS2pzSWNyZGFJMDJQRFp6em1xMUZW?=
 =?utf-8?B?MEErR3VmaStPc2FJdU1PV2JmN1ZETm9SbXNwcWFmSFFKU21PblllTFNQVW9J?=
 =?utf-8?B?Y2cyaTRTRXBqWkVyTzYwS2wxYkNHNjFFcUJPNkpsakZ6amF1NGc1SE1qSjNr?=
 =?utf-8?B?b1NTM002ZTl5a1NxM3djVGdVY004VW1uTTBndnRkYjM1YWk3QXJ4VFFQNmhP?=
 =?utf-8?B?dmFHa1pIeEtpOHNINEhEQlk5ZDJkaXlvNTV3ZzBLbE84NXExVHk5NTU4SEE0?=
 =?utf-8?B?a2E3c3RnNTUzbmFNZC9aR0dDSXhwZ0lRZFdNaHpXM3RnTlNqVmZ5MDg2REl0?=
 =?utf-8?B?Y0FBQTJSZTBJLzExbGhwT0xsNStrb0M1NkV6Y0tlYVRpRGRsUFpMS1M5TVRQ?=
 =?utf-8?B?WjdHRzN1Tk9tOElyd1F1Q0c5VW9Kb0QyRk13OHcvK3pxMDBCT0hJTWpEZmdW?=
 =?utf-8?B?RVM5M0wrWTJqT1VqalMyNkExQVdMMDFBQWpSNkhHZlRGWjVFTzZuOXhhOEN4?=
 =?utf-8?B?OS82NkQ4OXQ4ck10bUgvWlRoay8vMHk4Qm9FaWM2Z2FhdjhkaVlpVWJuTFBC?=
 =?utf-8?B?YVk2aFZ1NldOUlc5ZFQ2K3BmM2JVYTNqV1pLMkJpdnFSWmJCU1NIUkdEVnZq?=
 =?utf-8?B?YzRERWxlZTNOdTdoMGVjNVVERWJJSGl2OGxIaE1VbDlvMlFDcW1qRG1RdDVW?=
 =?utf-8?B?d2pPc2JhaTErbndVVW5PNGVDWlJKMDkrOElIZEpXMjdPenpoMWRHQTF3Q3o0?=
 =?utf-8?B?dXZXWllTaUd1RFlzR0t0R0Z2UWdJY0hwQzJ6ZHRPNWdxa1pGYW1mbGtqdmtD?=
 =?utf-8?B?SVBHSjlhLzJXOWptN2pibmpXcHlpaThXdG1hS1A4YnJEUmdUYzZRN0p0MjBB?=
 =?utf-8?B?SEpGS2RKMmJEMG9xcUZMMDB4T3JCT21lWHU4MDVCVjdxeW9aNTJUNHdrVUtT?=
 =?utf-8?B?ZmtZWWIzUUFBR0xNNG52ZTFaQVpiQlZudDk0M0ZZeW5sMjRKejI5U2w1dG5w?=
 =?utf-8?B?Wk9USVkwREJsWVBGV2w1cUFpQmRpRzlZblVDaHdiV0hYU2puSTN5eTR5OENI?=
 =?utf-8?B?eHhoVXlYbU9FUHBqcncvNUltSVNSUjduMjJCRlE4R2t0TVdKbzEyR2NiaVFt?=
 =?utf-8?B?Y1pYcExlZytHdGVCMis2M3FUb2xraDlqRUdQNDBGTm41dkkwWXBhSllJL25W?=
 =?utf-8?B?STQzR2lhY29NL2NLRVZ1Wm8yampqOXl6OUZVZVRjMWxrcjl3WXB5Z0ZURkxP?=
 =?utf-8?B?RTFSMC85YzlmWkpoSDBVRWkzODA0UGk1ZFZQaEpTYklySWFVQ003YU5zVFAz?=
 =?utf-8?B?OFUyaWhnZWszWW1GQzhSU1hkUkxVV1lxQ1FTelJqcG41Zk0xVnJIYk5JaWdm?=
 =?utf-8?B?NER5a01XQWl3eENkbmZRWGU2V0lBd01nZDMzaHpTODg2dW1weERPMlNnY3Az?=
 =?utf-8?B?U1RwRFo3VnRQSS9zU3cvWi9mQnVOOXRINzRTMzhPU0s2eC9WK3c3Z1VweTM0?=
 =?utf-8?B?U3paV29TVytreEg0U0Z3T3hLdEo2b0E2LzBEd2dVR0N5K0NWVmZibVE1aURF?=
 =?utf-8?B?RlJZMEsxOVZjMCtoMkI5d1NTQ21VbzlWWGRld3dqOXdjRjZmQ09TTWRvQ2My?=
 =?utf-8?B?TFRpM0o3cEJrRTBibzY1dytPTXk2RE5WbElNemYxa0gvdDl6Q2hWUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 929c7907-51f4-45ed-06b5-08df4eaca60b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:39:13.6227
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YCWp12lQHpCt51aMLpxjZDu1IwJbelRMfNY4TUWQp2q+5qZ/3Wj5MhNdtE+DzyTSaSlyoCzb+zRPzN8LMOEi72ODBbG4n4wT6cfHKyB1QZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB8246

SGkgQXJpbmEsDQoNClRoYW5rcyBmb3IgdGhlIHBhdGNoLg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IEFyaW5hIEtoYXJsYW1vdmEgdmlhIEI0IFJlbGF5IDxkZXZudWxs
K2FyaW5hLmtoYXJsYW1vdmEubWJ6dWFpLmFjLmFlQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IDI5IE5v
dmVtYmVyIDIwMjYgMTE6MjkNCj4gU3ViamVjdDogW1BBVENIIHYyXSB0aGVybWFsL2RyaXZlcnMv
cnpnMmw6IFJlbGVhc2UgdGhlIFRTVSBhZnRlciB0aGUgdGhlcm1hbCB6b25lIGlzIGdvbmUNCj4g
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
eC4NCj4gLS0tDQo+IENoYW5nZXMgaW4gdjI6DQo+IC0gVXNlIGRldl9lcnJfcHJvYmUoKSBmb3Ig
dGhlIHR3byBlcnJvciBtZXNzYWdlcyBpbiBwcm9iZSAoQmlqdSBEYXMpDQo+IC0gTGluayB0byB2
MTogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMTI5LXMycC1kOTgtdjEtMS1iYzQ5MDY1
M2E2MDRAbWJ6dWFpLmFjLmFlDQoNClJldmlld2VkLWJ5OiBCaWp1IERhcyA8YmlqdS5kYXMuanpA
YnAucmVuZXNhcy5jb20+DQoNCkNoZWVycywNCkJpanUNCg0KPiAtLS0NCj4gIGRyaXZlcnMvdGhl
cm1hbC9yZW5lc2FzL3J6ZzJsX3RoZXJtYWwuYyB8IDM1ICsrKysrKysrKysrKysrKy0tLS0tLS0t
LS0tLS0tLS0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDE5IGRlbGV0
aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGhlcm1hbC9yZW5lc2FzL3J6ZzJs
X3RoZXJtYWwuYyBiL2RyaXZlcnMvdGhlcm1hbC9yZW5lc2FzL3J6ZzJsX3RoZXJtYWwuYw0KPiBp
bmRleCA5MGUyYmEzNzhhNGIuLmI4MzMwNGJhYjA1ZiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy90
aGVybWFsL3JlbmVzYXMvcnpnMmxfdGhlcm1hbC5jDQo+ICsrKyBiL2RyaXZlcnMvdGhlcm1hbC9y
ZW5lc2FzL3J6ZzJsX3RoZXJtYWwuYw0KPiBAQCAtMTQwLDEyICsxNDAsMTIgQEAgc3RhdGljIGlu
dCByemcybF90aGVybWFsX2luaXQoc3RydWN0IHJ6ZzJsX3RoZXJtYWxfcHJpdiAqcHJpdikNCj4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFJaRzJMX1RTVV9TU19USU1FT1VUX1VT
KTsgIH0NCj4gDQo+IC1zdGF0aWMgdm9pZCByemcybF90aGVybWFsX3Jlc2V0X2Fzc2VydF9wbV9k
aXNhYmxlX3B1dChzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiArc3RhdGljIHZvaWQg
cnpnMmxfdGhlcm1hbF9yZXNldF9hc3NlcnRfcG1fZGlzYWJsZV9wdXQodm9pZCAqZGF0YSkNCj4g
IHsNCj4gLSAgICAgICBzdHJ1Y3QgcnpnMmxfdGhlcm1hbF9wcml2ICpwcml2ID0gZGV2X2dldF9k
cnZkYXRhKCZwZGV2LT5kZXYpOw0KPiArICAgICAgIHN0cnVjdCByemcybF90aGVybWFsX3ByaXYg
KnByaXYgPSBkYXRhOw0KPiANCj4gLSAgICAgICBwbV9ydW50aW1lX3B1dCgmcGRldi0+ZGV2KTsN
Cj4gLSAgICAgICBwbV9ydW50aW1lX2Rpc2FibGUoJnBkZXYtPmRldik7DQo+ICsgICAgICAgcG1f
cnVudGltZV9wdXQocHJpdi0+ZGV2KTsNCj4gKyAgICAgICBwbV9ydW50aW1lX2Rpc2FibGUocHJp
di0+ZGV2KTsNCj4gICAgICAgICByZXNldF9jb250cm9sX2Fzc2VydChwcml2LT5yc3RjKTsgIH0N
Cj4gDQo+IEBAIC0xNTQsNyArMTU0LDYgQEAgc3RhdGljIHZvaWQgcnpnMmxfdGhlcm1hbF9yZW1v
dmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikNCj4gICAgICAgICBzdHJ1Y3QgcnpnMmxf
dGhlcm1hbF9wcml2ICpwcml2ID0gZGV2X2dldF9kcnZkYXRhKCZwZGV2LT5kZXYpOw0KPiANCj4g
ICAgICAgICB0aGVybWFsX3JlbW92ZV9od21vbl9zeXNmcyhwcml2LT56b25lKTsNCj4gLSAgICAg
ICByemcybF90aGVybWFsX3Jlc2V0X2Fzc2VydF9wbV9kaXNhYmxlX3B1dChwZGV2KTsNCj4gIH0N
Cj4gDQo+ICBzdGF0aWMgaW50IHJ6ZzJsX3RoZXJtYWxfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rl
dmljZSAqcGRldikgQEAgLTE4NSw2ICsxODQsMTIgQEAgc3RhdGljIGludA0KPiByemcybF90aGVy
bWFsX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQo+ICAgICAgICAgcG1fcnVu
dGltZV9lbmFibGUoZGV2KTsNCj4gICAgICAgICBwbV9ydW50aW1lX2dldF9zeW5jKGRldik7DQo+
IA0KPiArICAgICAgIHJldCA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldChkZXYsDQo+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJ6ZzJsX3RoZXJtYWxfcmVzZXRfYXNz
ZXJ0X3BtX2Rpc2FibGVfcHV0LA0KPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBwcml2KTsNCj4gKyAgICAgICBpZiAocmV0KQ0KPiArICAgICAgICAgICAgICAgcmV0dXJu
IHJldDsNCj4gKw0KPiAgICAgICAgIHByaXYtPmNhbGliMCA9IHJ6ZzJsX3RoZXJtYWxfcmVhZChw
cml2LCBPVFBUU1VUUklNX1JFRygwKSk7DQo+ICAgICAgICAgaWYgKHByaXYtPmNhbGliMCAmIE9U
UFRTVVRSSU1fRU5fTUFTSykNCj4gICAgICAgICAgICAgICAgIHByaXYtPmNhbGliMCAmPSBPVFBU
U1VUUklNX01BU0s7IEBAIC0xOTksMzIgKzIwNCwyNCBAQCBzdGF0aWMgaW50DQo+IHJ6ZzJsX3Ro
ZXJtYWxfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikNCj4gDQo+ICAgICAgICAg
cGxhdGZvcm1fc2V0X2RydmRhdGEocGRldiwgcHJpdik7DQo+ICAgICAgICAgcmV0ID0gcnpnMmxf
dGhlcm1hbF9pbml0KHByaXYpOw0KPiAtICAgICAgIGlmIChyZXQpIHsNCj4gLSAgICAgICAgICAg
ICAgIGRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIHN0YXJ0IFRTVSIpOw0KPiAtICAgICAgICAgICAg
ICAgZ290byBlcnI7DQo+IC0gICAgICAgfQ0KPiArICAgICAgIGlmIChyZXQpDQo+ICsgICAgICAg
ICAgICAgICByZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIHJldCwgIkZhaWxlZCB0byBzdGFydCBU
U1VcbiIpOw0KPiANCj4gICAgICAgICB6b25lID0gZGV2bV90aGVybWFsX29mX3pvbmVfcmVnaXN0
ZXIoZGV2LCAwLCBwcml2LA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmcnpnMmxfdHpfb2Zfb3BzKTsNCj4gLSAgICAgICBpZiAoSVNfRVJSKHpvbmUpKSB7
DQo+IC0gICAgICAgICAgICAgICBkZXZfZXJyKGRldiwgIkNhbid0IHJlZ2lzdGVyIHRoZXJtYWwg
em9uZSIpOw0KPiAtICAgICAgICAgICAgICAgcmV0ID0gUFRSX0VSUih6b25lKTsNCj4gLSAgICAg
ICAgICAgICAgIGdvdG8gZXJyOw0KPiAtICAgICAgIH0NCj4gKyAgICAgICBpZiAoSVNfRVJSKHpv
bmUpKQ0KPiArICAgICAgICAgICAgICAgcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBQVFJfRVJS
KHpvbmUpLA0KPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIkNhbid0IHJl
Z2lzdGVyIHRoZXJtYWwgem9uZVxuIik7DQo+IA0KPiAgICAgICAgIHByaXYtPnpvbmUgPSB6b25l
Ow0KPiAgICAgICAgIHJldCA9IHRoZXJtYWxfYWRkX2h3bW9uX3N5c2ZzKHByaXYtPnpvbmUpOw0K
PiAgICAgICAgIGlmIChyZXQpDQo+IC0gICAgICAgICAgICAgICBnb3RvIGVycjsNCj4gKyAgICAg
ICAgICAgICAgIHJldHVybiByZXQ7DQo+IA0KPiAgICAgICAgIGRldl9kYmcoZGV2LCAiVFNVIHBy
b2JlZCB3aXRoICVzIGNhbGlicmF0aW9uIHZhbHVlcyIsDQo+ICAgICAgICAgICAgICAgICByemcy
bF90aGVybWFsX3JlYWQocHJpdiwgT1RQVFNVVFJJTV9SRUcoMCkpID8gICJodyIgOiAic3ciKTsN
Cj4gDQo+ICAgICAgICAgcmV0dXJuIDA7DQo+IC0NCj4gLWVycjoNCj4gLSAgICAgICByemcybF90
aGVybWFsX3Jlc2V0X2Fzc2VydF9wbV9kaXNhYmxlX3B1dChwZGV2KTsNCj4gLSAgICAgICByZXR1
cm4gcmV0Ow0KPiAgfQ0KPiANCj4gIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIHJ6
ZzJsX3RoZXJtYWxfZHRfaWRzW10gPSB7DQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IDI1ZmFl
YzljZTYxYzAxZmI0NWFiZjgxMmEyMjJjNWI0M2MzY2Q1YzUNCj4gY2hhbmdlLWlkOiAyMDI2MTEy
OS1zMnAtZDk4LTFlZGQxM2I1NTlmYw0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiAtLQ0KPiBBcmlu
YSBLaGFybGFtb3ZhIDxhcmluYS5raGFybGFtb3ZhQG1ienVhaS5hYy5hZT4NCj4gDQoNCg==
