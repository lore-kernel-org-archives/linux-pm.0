Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021183;
	b=g2s7uyK0gHr2uJRY9bM11QGQcqMB8Duejy5CYAg6V65+eWekEU+ZIC2dMQt+VzExpXEa
	 xcpx4dJWPHzQRY5BvUFucOwbGBDb2DpSku9/0C3Gr4fc2b4Tr4gcPlcazCs+kKOepkR+b
	 nyXREBmOyGfn6qdUluSGwyHk4vwbvwN9Jqq2RGe2YNp4ZGNthVMKIslrItQb8SR3m6xR9
	 Fs5GJ0HeE3cknsG9HZnxMiX5b8Isx7kH5Xg3cAjkS9OKBfgRQy1CC7jVCHcW6yQW/KGSd
	 tq9TQSfMj2cMTrDzkdttxC+UcjLe4JABFCfHk3SJR7abDnekCTmPZZRPE0VyMHw+fCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021183;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=jll7S4Wet3OcnJfVvrnI+zBYKUUpRVkeOha4sqtuj9E=;
	b=Ckj3lE9Da9aQLoBKS3m6FsoZW5bEAar7YQT6/KWcC2LUOjtDwYdzduc1GKfa6wGZTG4g
	 rd0pihk0+Zdxp//CV3DBo6J8J1QfgADrFqkBHdNQyUv46+iqm7+Cdkdub5vha0p/HAgEE
	 354n1aNpKWRAe6KiDOQEjafMrGMo7b+sQ0kpoDIcrNLs6NPPeR4vgzBD3ayunf5/D2tQD
	 ttdhDOhuvAfVipgfO9KZRTFNB/ty4drVjFSH/rSAdgY+Xh3dyFd8H3kpp4UFKF4wy0mQv
	 qkl18yYxm9ISNINNh1/63n3zvDfVor7MP6XArrCfbb8xhsvoRhAc8HGByFMtG6J01SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OGOUNgwD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.2
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010002.outbound.protection.outlook.com [52.101.228.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310B7606A31C;
	Mon, 30 Nov 2026 06:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310B7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OGOUNgwD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MN4Q7xqQ5ycUl1Y7THqnfUDvfe2ocUfdJ5puO3MHVIrt7g1QWcfUhKNpjEl//ndDpNIJFCh/3CpYKOAEqVvU0+PnJoepy/25awXMCaOeSdBfleIJ4ELeFUfD7G5qB/1uQz8PoDFtbTl/XTBMSrxsa9VhAinJ3g4S9Uk/8d4cXVY5w5xcJ1oqFDqscy2Te1dITIEonGH7ALGsxSDY6M+eVUxJ+sv2DKw5ssLQEG80kdgOsNEu7Nx9v3+eqcx5cABhTbiVmw8gVkkZ5+qoWoPdMg7HmENtnKtX79y7cOmzyBkcYifkuKl2Zu9pw/zI05LpTfURntt9373lCIU1Jyg+NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jll7S4Wet3OcnJfVvrnI+zBYKUUpRVkeOha4sqtuj9E=;
 b=Zpq7Z3bt5ThJMpvS9of8qjUky450X95/J3wkQnzgWpD6yp4aS2pSihQhA8R+Fbj8HQhw7ShK2bF5uuOTVBLf/FOnmhAcoKlAWa7jhkWwRA6uRxVe0safHpb8dx3Lo3vRP6d3P9Xjq93aovw05Q5pwJrDRg6oUQYpZtq+GoqJmQ+SzARIF0u4JH/GON+52nbBnDMN8iORfhDtk46VoswgSbsFeIifb8craJCHX2Wp8d5CMDiS+dFm7q9rD3glUAD34U5b5oOcG5dpNZXSNmJdiLouyy68lEcm0xr3sh+dNuUw5L2w0HLInvCf+CxfvqQKyyAhZRqp1MYyJMqCNJiJiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jll7S4Wet3OcnJfVvrnI+zBYKUUpRVkeOha4sqtuj9E=;
 b=OGOUNgwDnoOE2F8m/oIkPvGoTAB7jHvI2J0mG5RMi2ocfk8YyqLpOUsitwqzW9YAhTcUDY+mLo7tDb7Sf6MGl78VEqGL0JB63tMDupU/KZCkF0T5NmyekLh615iLfanyND3W0FmQXyeK8Jo8nSGQxbeDxgAQZla26zFK5TR/tk8=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB9921.jpnprd01.prod.outlook.com (2603:1096:400:231::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:46:16 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:46:16 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Jiawen Liu <1298662399@qq.com>, "niklas.soderlund"
	<niklas.soderlund@ragnatech.se>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>, Geert Uytterhoeven
	<geert+renesas@glider.be>, "magnus.damm" <magnus.damm@gmail.com>
CC: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] thermal: rcar: handle runtime resume failures during
 probe
Thread-Topic: [PATCH] thermal: rcar: handle runtime resume failures during
 probe
Thread-Index: AQHdgA2579J2ocIRr0ObfeLt9CoUZLdGLIuQ
Date: Mon, 30 Nov 2026 06:46:16 +0000
Message-ID:
 <TYYPR01MB660309318BFFA01D4A4BA8F6864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
In-Reply-To: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB9921:EE_
x-ms-office365-filtering-correlation-id: c35de1cd-6c4f-4ecb-722e-08df4eada226
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 kPUUG1N2YsUR1TF4cSvxXpCrYNleaX/ZsJTmWMJv6JEdBBYzbPZ169Vw0IHXNKsCEmaqGm7MVAojV7rM1xd19cFON6BIL109KWl9UZXyQtnzLuGkSvlgT/IIXjQZ4ZJiNAasdzDRf0iAdgDpvISzvbrlU81tiRk4vMpcX/c5caqoyp5yKPZZwo3J93ko3+oVlxUf9Sr3r5ZaLmI25M/M3G6FL4uR2hlca4jvXItPebExL4+ydxJinpmeJX0dCEvuSFvCvwBsIBJgpc38qru27+XQ+cWVJJSZ6FtLebQ7UsRpD/AY7sWrE1mMuvpfZR8SYzSIoLKlFTdmU2J4uWkA14qXNhx3wlXEGU1VNYgr6ACEBpiqos9jEVmXmGg8VwUFS+Jjd1MRZZqVVRkmH8pEi22Yx6EJy0mGw3Tc5lIvJbfRJeQnNRNIR36r6TBj9KK6+8vnD7DMscYOxPlzRnF2Hswjb+S3VlV8iaLA8PiCVib701R4RWReGNDxfpNNUzfZUuOZK/ZhtOgbf/knzEbEcs1uu8k337ZIO2k3U1ClD5mZvMEDA0LFB+lyvCLch8WOopM1GEM9APbDH9lOXOL1poYvwILJQRu15Z7bTePhReK/XHbwjWUYsj3nnA2w7MguFMxYBAhxgFzLBleIShQ0kdAp8cORRPwkyoviMIQ+gdhDXC5X9COjJdjFOHclpJiGpZBjwSRIHVsBgp6rT0lfp/6fZTChQkN77Nuu8u4jIS4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RmpDQk9mOHhFZkFFTXh0cmJuZ1AxMUpJbTQwbFRvUVI3TmdTbWhKOVBwTWps?=
 =?utf-8?B?THNxdkZNdXYySmtjWlZPTTEyTk16TVJzWDZkdHJiVUNudWZMNks4VkFpWTlm?=
 =?utf-8?B?aDhKblpWbDAwSEk5Zy9MNjZPVHJKMngxRDYyVUV0eDZ6dW5lZG9ibVFtN3JG?=
 =?utf-8?B?N3dUQ2hZMnJHS1ZYMVFRWVBSR2NTclZnY3ZtaThnbEFiQnl0cE9qK25VejB1?=
 =?utf-8?B?M09MWVpZL2crakMwSDJwUEJQM3YzZERMd0lZMFNxWlhFTDZkTU4vYzIxeHVh?=
 =?utf-8?B?Z3BLMFdsc2dMYnd5VTA2ZUtwYmhyYzZOK1dYdTJRRmdycFljcWpmdzFKWHRU?=
 =?utf-8?B?TUI2NHhYUm9leXRCeER4Z0NNN004blluVXdYRUVxY3lUVXBCdFh2R1N5MGFn?=
 =?utf-8?B?aWNVcGN3cFZIeVU3a1loTS9sWkJ2RmtFcjQ2T2pieWtjUzE4anFWdlpWM1Fr?=
 =?utf-8?B?c0VlNzJzQnVzYTJ2TUZaUE8va3FDRVl6YmlodmRFYWpkNU9pZkVPMmF0bTcv?=
 =?utf-8?B?SDcwQnYzZXFSb2Uxbmtlb3FySDVQajhLT1pXSm1JSElnWWFuVkhpZDExRDdl?=
 =?utf-8?B?bGRFakhpdVZWcHV3cGgyR1FubysycTA0V0JFdWU0QTNSd0RVZUNqRFFkbUNW?=
 =?utf-8?B?akpoRHR5d2hLbG9YYlIxSTJyREwzTDdEU3FaOXE5SEc0VXdNVU5ua1BpREZi?=
 =?utf-8?B?UkVmd1lsSXF5TEprcGh1c21YeXhIS0dMKzdYQTRtRUdQaHpFZjkvSnR3S0Y4?=
 =?utf-8?B?L0VkcHJuaFBwUnVaUWVKWksrNU0yZ1N5Rnp0aGJaOG5JNEVpRjhkYXYrY2Vu?=
 =?utf-8?B?TDdWN3RLN0VXYUsxYzhpeEZ6Y2xhYVorZWViVlUyQlloUnBIZHRLWHFrMjZq?=
 =?utf-8?B?K0Qxa0pMVHdWWnZ5Q0p6a3p4eUlaY0hnOTg5NzZSbFlub0FCRkZtN21zbEpQ?=
 =?utf-8?B?OHo4U3htb1Vka3FQKzNyakMrckovM3BpYU9xdXpZOTJ3NktvMVBBK3ZqalJX?=
 =?utf-8?B?L2xvb1VMbVBrNDh2S0pPMGFITjk3ekFlSElTS3pWSzRZQlJ3WlhQUVdmeENk?=
 =?utf-8?B?VXM4Zlk1UHN6bEJtbDk3SisweSsvOGl1bU5uMVd3T21mcUZDL29UL1hHaXFX?=
 =?utf-8?B?RWR2aCsxUERwclN3M0toc1o1WC9vMXpIZU5Nc0NxZmZNZmdZRU12MEV6eHN3?=
 =?utf-8?B?RGgvZDRFU2l0Q1pOQytDN3ZTVjhQU242WXB1SkoyQVhQa0tuSG84aTZWcXgr?=
 =?utf-8?B?T2g1NGZ1WTUwNjlud25RdGRPaUVrZVIrTjQxOXlTdEJUams2cS92b2RzVkkw?=
 =?utf-8?B?UGdJdHU1ak5NakJpeGV2YXFOZktSYmZEMy9kS2d5QjA5WG1rSXFyVjVFYzdo?=
 =?utf-8?B?ODl2N0V0OUVMSW1IbFJhT1pXZ3gxMHJtVkI5ZDliT0pMV1Rvc0t0TkNkV2RU?=
 =?utf-8?B?YlRoN0tCaWVQVVZtS0Y5YzNOTHhiTElIYlZvcXFMb2lhalVhVDR6SjcwK2RG?=
 =?utf-8?B?dTJtZXYwVklZSEZIYkVIMy9iQ0pieWxDaW5CdVk4SGVtUXdzb1RQNzFIWFRZ?=
 =?utf-8?B?cVhXRFd5ODlCdWo4b0pGS3dHWW9La3JoYVRjaFdWUVp6bTUyWDVHMnF1bitV?=
 =?utf-8?B?S3p2U0lVdHMyK0hLOU1mcUFxemZOVWF3cXJRZ2QzZmRFYTFyRnVvYzA1MWRY?=
 =?utf-8?B?S2Y5N21yZDdzWmR6Rm8vVnl3MzlSakRFbk5VUVVqb2ZqaE9Xd2xLQ3I5bnFo?=
 =?utf-8?B?Nm94MlRReEZGTWFhbHBJNldLa3VRdXRQc1UrZGk4N0lmTUYwUGhhbWZuRVJN?=
 =?utf-8?B?WlZMSnBONEc4eVQ0U2ZoRG5HR1BvdWFNYjI1SEd4cC9oTm1QdExDaVYyS3dM?=
 =?utf-8?B?aUVZSGdYVzNUZlMrZlU1Qjg1ZHhUMWIvaEJWc2lRM01JSTVlbE16dUFocFgx?=
 =?utf-8?B?cEpjYlFXRzVhOWQ2Q3RJK01tdUozVkFJdFU5RktrYXY2RFkza2I4WXpNNnk4?=
 =?utf-8?B?Y0NmdWZnYUVsa1M3OXFvTjVxV3VNT1oyYnBYMm5tc2pFa2NOMnZNdVBrQU1J?=
 =?utf-8?B?UWxIMnZLTmdpMHkzd3pjN29NVG1qT0xmZ2ZRcjBkdC9MKytPL1Z0bUVrcUli?=
 =?utf-8?B?ajJkSExkakRUNVErRTh3dVdwMzgvRlZGNFpQR3RoaHROakNMZmR6R3V0d2VB?=
 =?utf-8?B?cHh3Y3RDZVBCNCt0L3ZyWUlmdnkvaU5kaEY2Y2dEMm5uR3ZhMStONWtVSE1C?=
 =?utf-8?B?RDM3SnQ0Q00wcGkrSDdlYndVQVNLNEU0UWd0dFpSV01GclpTME1XVzNHV2VP?=
 =?utf-8?B?T2Nidk5mTkp6VkxOVlI5WUhseVZROEptZFpqUHQ0SktqUGhnSXQwUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c35de1cd-6c4f-4ecb-722e-08df4eada226
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:46:16.6154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9W122xphZg+ABd3jNuhDxQNba/hlR/n4QdBHjxyrJxnMFNJEqZobPWnwQTSDDJMoc+tyKcz4QvtPCNR9/DJqYdZ56MS0+2qTz4YaEPjRAL8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9921

SGkgSmlhd2VuIExpdSwNCg0KVGhhbmtzIGZvciB0aGUgcGF0Y2guDQoNCj4gLS0tLS1PcmlnaW5h
bCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSmlhd2VuIExpdSA8MTI5ODY2MjM5OUBxcS5jb20+DQo+
IFNlbnQ6IDI5IE5vdmVtYmVyIDIwMjYgMTM6MDMNCj4gU3ViamVjdDogW1BBVENIXSB0aGVybWFs
OiByY2FyOiBoYW5kbGUgcnVudGltZSByZXN1bWUgZmFpbHVyZXMgZHVyaW5nIHByb2JlDQo+IA0K
PiByY2FyX3RoZXJtYWxfcHJvYmUoKSBpZ25vcmVzIHRoZSBzeW5jaHJvbm91cyBydW50aW1lIHJl
c3VtZSByZXN1bHQgYW5kIGNvbnRpbnVlcyB0byBzZW5zb3IgTU1JTyBhbmQNCj4gdGhlcm1hbC16
b25lIHJlZ2lzdHJhdGlvbiBhZnRlciB0aGUgUE0gY29yZSByZXBvcnRzIGZhaWx1cmUuDQo+IA0K
PiBVc2UgcG1fcnVudGltZV9yZXN1bWVfYW5kX2dldCgpLCB3aGljaCByZXRhaW5zIGEgdXNhZ2Ug
cmVmZXJlbmNlIG9ubHkgYWZ0ZXIgYSBzdWNjZXNzZnVsIHJlc3VtZS4gT24NCj4gZmFpbHVyZSwg
ZGlzYWJsZSBydW50aW1lIFBNIGFuZCByZXR1cm4gdGhlIG9yaWdpbmFsIGVycm9yIGJlZm9yZSBo
YXJkd2FyZSBpbml0aWFsaXphdGlvbi4NCj4gDQo+IEZpeGVzOiA1MWQ0NWQyNTk0OGIgKCJ0aGVy
bWFsOiByY2FyOiBhZGQgcG1fcnVudGltZV94eHgoKSBzdXBwb3J0IikNCj4gU2lnbmVkLW9mZi1i
eTogSmlhd2VuIExpdSA8MTI5ODY2MjM5OUBxcS5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy90aGVy
bWFsL3JlbmVzYXMvcmNhcl90aGVybWFsLmMgfCA2ICsrKysrLQ0KPiAgMSBmaWxlIGNoYW5nZWQs
IDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvdGhlcm1hbC9yZW5lc2FzL3JjYXJfdGhlcm1hbC5jIGIvZHJpdmVycy90aGVybWFsL3JlbmVz
YXMvcmNhcl90aGVybWFsLmMNCj4gaW5kZXggYWY2ZDA5YTc1YmI2MS4uYzY1MzViOWNkZDBmZSAx
MDA2NDQNCj4gLS0tIGEvZHJpdmVycy90aGVybWFsL3JlbmVzYXMvcmNhcl90aGVybWFsLmMNCj4g
KysrIGIvZHJpdmVycy90aGVybWFsL3JlbmVzYXMvcmNhcl90aGVybWFsLmMNCj4gQEAgLTQxNCw3
ICs0MTQsMTEgQEAgc3RhdGljIGludCByY2FyX3RoZXJtYWxfcHJvYmUoc3RydWN0IHBsYXRmb3Jt
X2RldmljZSAqcGRldikNCj4gIAljb21tb24tPmRldiA9IGRldjsNCj4gDQo+ICAJcG1fcnVudGlt
ZV9lbmFibGUoZGV2KTsNCj4gLQlwbV9ydW50aW1lX2dldF9zeW5jKGRldik7DQo+ICsJcmV0ID0g
cG1fcnVudGltZV9yZXN1bWVfYW5kX2dldChkZXYpOw0KPiArCWlmIChyZXQpIHsNCj4gKwkJcG1f
cnVudGltZV9kaXNhYmxlKGRldik7DQoNCklmIHlvdSB1c2UgZGV2bV9wbV9ydW50aW1lX2VuYWJs
ZSgpIHRoZW4geW91IGNhbiBkcm9wIHRoZSANCmFib3ZlLg0KDQpDaGVlcnMsDQpCaWp1DQoNCj4g
KwkJcmV0dXJuIHJldDsNCj4gKwl9DQo+IA0KPiAgCWZvciAoaSA9IDA7IGkgPCBjaGlwLT5uaXJx
czsgaSsrKSB7DQo+ICAJCWludCBpcnE7DQo+IC0tDQo+IDIuMzQuMQ0KPiANCg0K
