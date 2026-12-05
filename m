Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796473439;
	b=TCD+LCRmu0cZOn46mJaPPSBV8E/v0QFsqBkCB1Sb8vJagniFSF6x/FmNiayEhSdMmHNe
	 lpplZvh/jfkhCm0JnkkfUavhqP6i3GLlS3N4mzDmKUtvDh0XddYWHsOEVh4lYx/msE0X4
	 051Us/+emELmCwDauvZ+mM+F2plWqrIG5ip/rIjohHaeAGfx3k0ajVei0qN9Ifh5/G1l2
	 Jogfuo2rxhQPXmqYPXidUzVVFfrT5zeYXc0y9dbwQXRiXrGaET/07g11fC3XMj3wTIyP6
	 WJApL5rMqMqEmixJAcnZXNqq94ycp1kegBBc7uHQbM0qyamCoDBqAHfNQTMs6flA6Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473439;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=N/kPVtuum3iIPtgj9R/aW+c3THNey1+dIHrbm4LMK/4=;
	b=W7F+2p/anJVKsHfA0OXCp2ixid5/5iUCcxbHfiHo+kSXl1Ldj1EHmdkLxGnKpeQsvFEW
	 WtcBE6wGjhcY+HLmbTfUwCyuFLj5kE9TlL2gkZVOr46OeinK0JnguJ9hQpgNDOCYPLd5f
	 4V+Hgru7b6k0qfGr4Nr8wWBqeDF5Kxn8jG8H2lUshOJ0J5agCII91nKI1ac8CCsgJk8pS
	 invGncPtRt5UK1xiD8KBUarvv/Y4In1WK7Rlgld9Nkuc/xhI48ibPOxCGnbVnRfyBOZtI
	 ph2N7jk99ooOzDAOX7fuwj1yq9ngtegPSWp94oPGr+lrBh5yaLucttWuKLN0dFlj2Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=f0ZmLsAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.41
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013041.outbound.protection.outlook.com [52.103.14.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C057606A322;
	Sat,  5 Dec 2026 12:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C057606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=f0ZmLsAa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFRFOzfo+Y8nXd9CSsPS49lSbYcm8//aV4XmrRmZ64iMkj6CSyrfcmI3j6mEl19LRqCvmAwnUK+0hMfv3SkqTHQpV7vt7+U6/ICiv8Ekp6HZrM/bBlUvV4YbEAOR6eW29uwQsQ5cmodCDAa8vZL0RUhH2NTR2CPZspqBjAnlkHIBPBaskzejTETBdOgdIjCZYOv/eF46fzS0xAP8fyOnkcjN2UzTtMzguKEphPc80/rq5c60Um2TmfXWJiEuQZui6ackd3vUyvbuH9hEdWOMGi+hx1JXQ1R2y+iBWUOMBHxZ+safLwTD3Z+cCrA+kY+Q4CCyAkojeXRXqbM5RHxbWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/kPVtuum3iIPtgj9R/aW+c3THNey1+dIHrbm4LMK/4=;
 b=C99VKDQlfzO9pxHU2GycesmAaHM3RAh83j6jfJ9I0oLdHvBQA5Ft5WXNCflQHCKuNYL1FYnCnRLm9JdkAu8hhgAgR4pAYcb0J1rYhasJngq69VMsmPaXQ+Fkfe1uHaMq9JtcN5Y+an4v5Kn4H7jZbDCCsKe9xrg6VoQDncmkWv4+qjKY2NxN+bfDR7p66/9UjgkKhjSUWtbS0klFArKy65yk+TKpl7mj5DXCB6jHpFqsfTpNg1YltZijOwDrgoz0/O2rPERGFDwiVqivuP/gfVklbC1/YmCtdWsYLkoV5hpUk7f5fBYFsbAUHUvmNUg/VNwEkuaRZkDlLyopWlpQ1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/kPVtuum3iIPtgj9R/aW+c3THNey1+dIHrbm4LMK/4=;
 b=f0ZmLsAa3YkDLNHB0ktzZm+putibubnKp8WpyhgDKa7571SF1PUZPQ+SwLtOY83NsNKRiwroBAfGRcPXvyjBRZ+QrbstBxmEbKcW4Ff7pYjCqSfeB8PCzcOGHfrNPWBYaxiuMZ2UdMgGY141ObyhQO61MhiP8HN0c77TFHntbO/lI+2Chg8B09Nof2URcEn0cVxvrvHzCZAO6NLTHGukNrjqYIY8T0NDVD+8N5eweEREzrM70NuyFfgseIZ2U78CT9CiOwgxrOy8tfYuYGDPaQu2UAOpyep+x1U/nMuN5EL9Ku98/LQIBdArxiiBxsat+H23oJlNb207zcq74vbdXA==
Received: from CPUPR80MB8902.lamprd80.prod.outlook.com (2603:10d6:103:2b4::7)
 by SCZPR80MB6839.lamprd80.prod.outlook.com (2603:10d6:300:5e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 12:23:54 +0000
Received: from CPUPR80MB8902.lamprd80.prod.outlook.com
 ([fe80::5175:4cb7:f4f5:27f1]) by CPUPR80MB8902.lamprd80.prod.outlook.com
 ([fe80::5175:4cb7:f4f5:27f1%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 12:23:53 +0000
From: Imran Khalid <ravian_609@hotmail.com>
To: "angelogioacchino.delregno@collabora.com"
	<angelogioacchino.delregno@collabora.com>, "ulf.hansson@linaro.org"
	<ulf.hansson@linaro.org>
CC: "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: [REGRESSION] pmdomain: mediatek: scpsys: MT7622 audsys domain kills
 USB (xhci-mtk) on boot
Thread-Topic: [REGRESSION] pmdomain: mediatek: scpsys: MT7622 audsys domain
 kills USB (xhci-mtk) on boot
Thread-Index: AQHdhLM4oL/sstfzc0ieu+ywNSthBw==
Date: Sat, 5 Dec 2026 12:23:53 +0000
Message-ID:
 <CPUPR80MB890228D5173822D37A44D665AC492@CPUPR80MB8902.lamprd80.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CPUPR80MB8902:EE_|SCZPR80MB6839:EE_
x-ms-office365-filtering-correlation-id: ca2d0432-55ad-407e-12e1-08df52caa05a
x-microsoft-antispam:
 BCL:0;ARA:14566002|7071999006|31061999003|15080799012|4140399003|8060799015|19110799012|20031999006|39105399006|15030799006|25010399006|8062599012|24021099003|25031999004|24071999003|37011999003|40105399003|3412199025|440099028|102099032;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?ulSJ1yPcQpBLaN+vVYBRFN0xXz5hLPW0gPwPTiaNaV/rjMgp3CZk1ABipy?=
 =?iso-8859-1?Q?dHuz1UXyp53eHAT/zkKIGo4ttKkrYg8MsFXvlq20pGfObnqon2FB0lIOKM?=
 =?iso-8859-1?Q?S+gHHONzOK3m4o5wSpfJFqcIKgndgqwsFnQPXyn7LWZ9wkd0gMI2IXlEUr?=
 =?iso-8859-1?Q?Wf9AsgDnfN16fpd1f77MG55FFX4vSUsKTEVYsk4tokYYCkkZsoI7uBF4st?=
 =?iso-8859-1?Q?3RnE4a317Wr8u7f68fDfroz2PCbHvhq1Gg7HtcfegBLskzUfZ8WW79w571?=
 =?iso-8859-1?Q?tFoXzrUysKcWttagWJZPZsc6IcMQ6l0gHo9e+FVfqb3jaiFVmpnk1qNst2?=
 =?iso-8859-1?Q?ODxIOI6Gsf5lsqex6AbUkYZN2XUJ6s9+KvWs65WeUlforKOcElcc4gHYuh?=
 =?iso-8859-1?Q?wi/PEGLPFCvMtvmUgkxtxft3esC4c0KZK4+t339kwEhcJTLBliKMzHoMg0?=
 =?iso-8859-1?Q?fdpJD8hWNO8zfYQ/mbleKoUzCLNi4olWH0umTQtnQEQodsREs8fvAyrIKW?=
 =?iso-8859-1?Q?dgBcMN45eqgC4LOlvHCO13WUP6xWP0rIcEftz0h1Mn1FawsGGdGv4BnWvQ?=
 =?iso-8859-1?Q?GxdtXJk3UB7T0PKo0+qmEfiGxZ1tZm4aTXD5KIxO3VHENj6EE6dRoS2gh4?=
 =?iso-8859-1?Q?GoHINL70Un5jYcb1dfZMi4TrdqD9Dy7OpplkbcbRTM1sWaG4zinrlvzzRF?=
 =?iso-8859-1?Q?iidcSE6/O6FGVfzk4OTmayKHsHAgo34uZQgdZGkQ85Rqrev2mKnZRYJvaz?=
 =?iso-8859-1?Q?xoPO95G+AaHZNHReSylsYXWSbS6nFzhahKxLkHvYYC9LafAUKAWb8rXPgD?=
 =?iso-8859-1?Q?k81N+TR+X16Dx/4VyHh+c6LHQUosNUvZ4WzGBfTV13eLucYpY4jqabWb5F?=
 =?iso-8859-1?Q?YtVH70rfy1YFu1xeMcyDjxTSMeywF2hcp/8JL1tHFL5N+V8BQYNG1L+/FO?=
 =?iso-8859-1?Q?0wblXPqNcBXlBtNM8hldd2JZve6OumKKZNliknykhJmIV5nPDNc2Ex9qQZ?=
 =?iso-8859-1?Q?l+dbz8S0Id/NS497VHrTJnyLNfvOeJIWoFnbz6lVcWMtG0l/kwYUWCX51N?=
 =?iso-8859-1?Q?3xQLoP4qCUCfD5GyOzgQRa+cgD7WpBpcPrCIMnBoNfCqFgHf6aMT8/w1Ce?=
 =?iso-8859-1?Q?1Umjm9Kj5VysUNsrRSQZUGwKcad8HMZvVXHwFX28en2Cdz0o4d?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?x/W2sa2xXEw9kOHgGQO7DUYGhtTvLadFqRwkgDL3/UE8a9Vs0c/e74dcnH?=
 =?iso-8859-1?Q?AtlGkyRgxCH2VrAilztyDMzN3Vvl1rNMoOv93pFjnIPZ16wEZqXNbKWma6?=
 =?iso-8859-1?Q?hwhA1MRTEvj93QTA9k9Z0RtrZOf1/S4nXwScQAeNBpHScIJDyBJVYCUBX+?=
 =?iso-8859-1?Q?DManc+03Orl2xGj2G+GwVaNgJOIxNCkIml2edDck3QcVGw9rGIVfd8CN/o?=
 =?iso-8859-1?Q?wiFnQXyzDsJRNsjK+f2Dl5uPHIp3w5i73h0GBRaBssfmbZOYT1PQg1oLCO?=
 =?iso-8859-1?Q?6iS9AQ+zc94omUYniRaah8Ew59EbpFdFzQHibMCLtE81PrJ0IVMPBcRxtV?=
 =?iso-8859-1?Q?RjIHbMsvj3m8J6ztnfWBdXeqhw0DZ+SywJLgeBvMhs53l8A9jA5/tGMMTO?=
 =?iso-8859-1?Q?Y6i0qxa/kyDaOwIzG4I1jE414J06rcL7FgU/C9oshZ9qv0fiiMXX0GgNMl?=
 =?iso-8859-1?Q?5gRRnF/x6jko6X0Lu+QhIBWTaNsVq+U18cSZ0DE3v6t2rY8OWdhX8XRzeH?=
 =?iso-8859-1?Q?p3hEb3Pq1OeDwdjMzJZ40LeKqb1o9ojvPaWPcMypRB0ApHPQOAnHY4GXnj?=
 =?iso-8859-1?Q?GFuF+GkYz6jNRnhRR0fjMtwBguJO9UgETIIw63AyxmBOwohMCU0ibTOm2r?=
 =?iso-8859-1?Q?t0Fyd4DoaL9o2gMj6//zDOXZcuwTfNgEZbDjbtyjFzNx44DtDNP0qOFb7s?=
 =?iso-8859-1?Q?i82uDfz1Bx7ssILxz0hid++QFS5wgSJKljkndVkm97+rcSyU6iKpSfmGrv?=
 =?iso-8859-1?Q?wAyOHWuUmlLXSBLcVsLPtMg8fR2JG/IuuMi7zO/yzeLl0TkDH0wMRWu51x?=
 =?iso-8859-1?Q?parrsJ8r4bU0NDP3k7swNED52RUiK0z7BCtcc0vpSrL0UQa69VjTaFPC3N?=
 =?iso-8859-1?Q?g4ZWPlFu7beib5/jAirr7WonTKZ+IFwGgD+tGkZbisPS5ZZjAkO8MOTRuq?=
 =?iso-8859-1?Q?m7Tw/QHbhgUyh+xQN0Gr3ONsd09ILGIAF1XfjvhZchv6A1tSa6NFySPROG?=
 =?iso-8859-1?Q?Q3luTM4KNFgtoNUxpK9KMPRIHD+FmOTX1BOZLtFUOMF5UfJQQpn0QQYig2?=
 =?iso-8859-1?Q?r/yajjqU9MjAwzRk6vU2Y/Xq6uXJLAUIq+/INKv/wbUSutRn30k0zakHVG?=
 =?iso-8859-1?Q?Uq7w+bFpvYlF/PhX7KfPvZQN/hpgJd34VWhi7FKQwsRpiXxPnZEvo74YTM?=
 =?iso-8859-1?Q?BlbMyoqbphunHMiT8Ip9ge0/I5qgjNu4Qge1SaK1KuFgT8sB1ZJGOBhG3h?=
 =?iso-8859-1?Q?CiHGYbTBts4QVOka34f6ESMcUq/Y2P6RezELbjsysTi3VI4nve3p1kdflG?=
 =?iso-8859-1?Q?hV/NrNhJCEuxlYZRREAL0+x5Bmghg5YI73/hnKQWtlO0MrYfyBw7ypXdYA?=
 =?iso-8859-1?Q?XSUhdbH7QqUE2N5vaPHFdACEnxpslR5KA89dP9B9OwuVLgxgmaspc=3D?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-665fe.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CPUPR80MB8902.lamprd80.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: ca2d0432-55ad-407e-12e1-08df52caa05a
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 12:23:53.6971
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SCZPR80MB6839

Hi,=0A=
=0A=
Commit 6d1fdcfeb026 ("pmdomain: mediatek: scpsys: Add MT7622 Audio=0A=
power domain to legacy driver"), merged for v7.1, breaks USB on MT7622.=0A=
After boot the xhci-mtk controller stops servicing transfers and is=0A=
declared dead. Removing the domain entry fixes it.=0A=
=0A=
Hardware: Linksys E8450 (MT7622, mt7622-linksys-e8450-ubi.dts)=0A=
Kernel: 7.3.7 (OpenWrt main with a 7.3 port of the mediatek target)=0A=
Good: 6.18.64 on the same board, same userspace and same USB devices=0A=
=0A=
Symptom=0A=
-------=0A=
Any USB storage device (a 2.5" HDD or a small flash stick) enumerates=0A=
and its partition table is read fine at ~5 s. Then:=0A=
=0A=
[ 12.167565] mtk-scpsys 10006000.power-controller: Failed to power off doma=
in audsys=0A=
[ 46.626175] xhci-mtk 1a0c0000.usb: xHCI host not responding to stop endpoi=
nt command=0A=
[ 46.626196] xhci-mtk 1a0c0000.usb: xHCI host controller not responding, as=
sume dead=0A=
[ 46.626240] xhci-mtk 1a0c0000.usb: HC died; cleaning up=0A=
[ 46.626299] usb 1-1: USB disconnect, device number 2=0A=
[ 46.627594] sd 0:0:0:0: [sda] tag#0 UNKNOWN(0x2003) Result: hostbyte=3D0x0=
3 driverbyte=3DDRIVER_OK cmd_age=3D35s=0A=
[ 46.627644] I/O error, dev sda, sector 0 op 0x0:(READ) flags 0x880700 phys=
_seg 4 prio class 2=0A=
=0A=
The first read issued around 11 s never completes. The SCSI layer times=0A=
it out at 30 s, the stop endpoint command gets no completion in 5 s,=0A=
and the host is marked dead. Boot also stalls until then. This happens=0A=
on every boot at the same point.=0A=
=0A=
Analysis=0A=
--------=0A=
The new entry in scp_domain_data_mt7622[] is:=0A=
=0A=
[MT7622_POWER_DOMAIN_AUDIO] =3D {=0A=
.name =3D "audsys",=0A=
...=0A=
.bus_prot_mask =3D MT7622_TOP_AXI_PROT_EN_HIF1,=0A=
.caps =3D MTK_SCPD_ACTIVE_WAKEUP,=0A=
},=0A=
=0A=
Its bus_prot_mask is MT7622_TOP_AXI_PROT_EN_HIF1. That is the same bus=0A=
protection as the HIF1 domain, which is the domain the SSUSB controller=0A=
is in (mt7622.dtsi: ssusb power-domains =3D <&scpsys=0A=
MT7622_POWER_DOMAIN_HIF1>).=0A=
=0A=
In this tree nothing consumes MT7622_POWER_DOMAIN_AUDIO. The matching DT=0A=
patches from the same series ("arm64: dts: mediatek: mt7622: Add missing=0A=
clock to audio-controller" and "... Add missing power domain to afe") do=0A=
not appear to be in mainline as far as I can see. So genpd powers the=0A=
domain off as unused once the provider's consumers have probed. That=0A=
power-off fails, and from the symptom the HIF1 AXI path is left=0A=
protected, which cuts the USB controller off from the bus.=0A=
=0A=
The only kernel messages that are new in the 7.3 boot compared with=0A=
6.18 are the audsys power-off failure and the USB errors above.=0A=
=0A=
Things that did NOT help (ruled out on this board):=0A=
- replacing drivers/usb/host/xhci* with the 6.18.64 sources (same failure)=
=0A=
- external power for the disk / using a low-power flash stick=0A=
- removing uas from the boot modules=0A=
=0A=
Fix tested=0A=
----------=0A=
Removing only the audsys entry from scp_domain_data_mt7622[] in=0A=
drivers/pmdomain/mediatek/mtk-scpsys.c (everything else upstream 7.3.7,=0A=
upstream xHCI) fixes it completely. The "Failed to power off domain=0A=
audsys" message is gone, the disk enumerates and mounts, there is no=0A=
xHCI timeout, and boot time is back to normal.=0A=
=0A=
I'm not sure whether the right fix is to give the audio domain its own=0A=
correct bus protection bits (if HIF1 is not actually right for AUDSYS),=0A=
to stop powering it off while it has no consumer, or to revert until the=0A=
DT side is merged. I'm happy to test patches on the E8450.=0A=
=0A=
#regzbot introduced: 6d1fdcfeb026=0A=
=0A=
=0A=
Thanks,=0A=
Imran=
