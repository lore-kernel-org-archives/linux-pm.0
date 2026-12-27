Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798331088;
	b=wUBn6SumSXXKg35U2VMSPKMyzNQGm5oZErc1gwIs84wpqfmMKMEubpNe2Pz+ioIa+LE+
	 ihkbLKesACz9rnI29rXPib6kPrfQLonoTfqhghJdvVjA4kspsEgKoHeJ+JN/Ye5+g4fhj
	 lhcOHYLhqVJZMF0BUkDAhQ3m4erltfyo3hHf12QPca3l+DSP9+UtCc6cTDE2FcRkeEFS9
	 6BB5TNjG3k2ZUJ13bFT4XLIJmX43kmG99Xz2bwQyUMEEbVnJPTTKyxG06hQ7bj5MsdbP4
	 AlpLYTAszDcxtq21Dx5K2HC9uO9MjdWD0XDVujrsAMFkCk1MY8j+a0AmyDFllDBE4iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331088;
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
	bh=MFkVutWOLxp51caiLx+61gB7f8dxmATkydWG2SGIEXo=;
	b=FffbJ7nGne/kedCoXPs/dkejVWrp01Nt9BjgH6RxoBNhhATlMZloxlrpIWt4b5T9OuKT
	 bC7oUxir+TWGGS3uSqTgGo5IH0lf8ORuETG08XWMA9UdIQYg2Qe5HuylKBWSyQKCMAcWx
	 q0KKGI25WOX3ESmSC5EksDKBW1Z+HahLqEw2AKXoASCnF0Qxvo1y/S3urQeVw8HK2YL2x
	 J/xurT43xh7lXgarsg8HbA7fVMkUkMUWc+/Di0prT53ofJiqqUTNMtNSLz+vqaLsrEUyi
	 8usWQyNTUg5sJ9JB15nZAV32z3YN+aWmb8SzHpo+VNdEBwpX322ORgQ58VUuw6tjt4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=ijEU1Xi0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.99
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020099.outbound.protection.outlook.com [40.93.198.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495C5606A31A;
	Sun, 27 Dec 2026 00:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=ijEU1Xi0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M8KSwUNS2Np9kmED8i2i8rCM1+JYOIVwi8G1KF1ix7IsHssleb3VMT1V+Vsg5nJwEPTx4BAZLLbyiFf8oqoqZpX/APbLicOR+WINgX62hRf3EcONbTfEscv2BioxvD3jiuXmJlttFx7DPIlbjpEyga3PKmgcfKdePxZ6M5CEiXGH72sATDKR2JzB47IiHWSdihLwvF5HilG0f2EDSsRYdhD2zdTs5nYFKX8ZcMvAGbbPM5YlzsMFibKZHJ3ZnRsYb1yzchk3SEWeXJrm4NUoGuCvn13DTBSeISav7p9auRnEpFvkfP7i2kzDp8uLP6VOcZSAyh5CtsnRAvsOqGm8gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=MFkVutWOLxp51caiLx+61gB7f8dxmATkydWG2SGIEXo=;
 b=w2VcaJWCTq3qsH+wuyTPugi4kvI/VzKKpeqcfpiEPlbLlcQZxr24q/cCCV3/E8HknDVRU+xiJx1RYfPoAzv4/6Ne06kvXtQTjTIL6+3W0vshEHhlR+BzmZFXjNqBH/kUMJkh/sqqT4YAjs2DWH5y1H7M18mQ34O27ShYp7QmPidAhOctZC+rHg4NbCppmeS/VTTiNfNNVsqqVirHBeOiQan0xqZgs4AXNo7sds3HjEhci7RuA3IplPKHI/FYI9H1WWW361aphIDnfVPqFUeFkKwD6vWiafCEonR+2apI65gX2DuUujs3mmXt7/nsE05m4KEr4QH//L1MBhVY8zKRkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MFkVutWOLxp51caiLx+61gB7f8dxmATkydWG2SGIEXo=;
 b=ijEU1Xi0kKxYexC4Uezi9Hq4McSIUlk5lGkF8qG+8GPEpBtn67G6kiVq4t7084EYFA+LiKuqQhTLX0o7nKjErviYxIy5EKH6WVLGAHfo5/Bzlqo+sggbz4M4XdlJ2iWWQc9Fk4/5t1I9nI1SUCjWT4JFXaC5HvyLNdQy26SORMc=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by MW4PR05MB8667.namprd05.prod.outlook.com (2603:10b6:303:126::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 00:24:43 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%7]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 00:24:43 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, Stephen
 Boyd <sboyd@kernel.org>
CC: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
	<gary@garyguo.net>, =?iso-8859-1?Q?Bj=F6rn_Roy_Baron?=
	<bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, Daniel Almeida
	<daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>, =?iso-8859-1?Q?Onur_=D6zkan?=
	<work@onurozkan.dev>, "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"rust-for-linux@vger.kernel.org" <rust-for-linux@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Zhongqiu Han
	<zhongqiu.han@oss.qualcomm.com>
Subject: Re: [PATCH v2] rust: opp: hold the required device in ConfigToken to
 fix a use-after-free
Thread-Topic: [PATCH v2] rust: opp: hold the required device in ConfigToken to
 fix a use-after-free
Thread-Index: AQHdkg//GewcmAjBP0GaKopcWZDUordwDKQ3
Date: Sun, 27 Dec 2026 00:24:43 +0000
Message-ID:
 <CO1PR05MB838009E343F5A557BC9F3BE6DE23A@CO1PR05MB8380.namprd05.prod.outlook.com>
References: <20261222-opp-required-dev-v2-1-87a7b33583d4@vt.edu>
In-Reply-To: <20261222-opp-required-dev-v2-1-87a7b33583d4@vt.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|MW4PR05MB8667:EE_
x-ms-office365-filtering-correlation-id: c4f0ca78-c1d7-4f6f-b9e1-08df63afcdfe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|261223233116899003|366016|1800799024|10070799003|786006|11063799006|56012099006|38070700021|18002099003|22082099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 BLValgwor8+uWwGD0uEoCtk5qb4vJlBOU2LsfdO7TqyuL84AkGqGrXWTGcIRMXmxQbCNDHSyG+iPhTHALVw2ZDruPKFIsA1V9FDE1CIVFWKKMua9LOpua5InJdhDJpfgMmERXDfsFDp1TU5uvRBXQfAUsgPEICU5ldiJ6XQy8a2+IdGbnvbDaCmBQMtid355yMVa2WR1It3xpTDMf6Phd+rg4k6ILoiFoxl5l5XAmctSIE3Ea2yOO5NbJEqXhrdOorfAOfb8tkUFY2/d0M5TUyKHcvAd9hZ8YbNUiR7/7DC+G2amcV/62YK99KFGGJIu4OcZ0m1DYz40rMsMbAc9V0AOTfmiSjeOCYyD84NJKQe4xNa26t2ftfUfor5TvBuIQIvv0QULqJ7Qz8vQcJPxD9gb21pLUE5yZWP/Mp/kVNfbQiFweMVnvBWX2cPcJOza/quWJICuDOgYdUEMy/duQHVu38lLbXYQwY3wHu7dYwCRfvz5rST8D9AphjQzpq1qMoJjO0s1+u90mSIdXpD+iTxm0RBCJtdk/FfnakmOCIqNz7hMx+KLk7ISsaI7/HPdqSeImZLjA5vKQhOWDOC8vcIpLtBpOtt33C6irPLx5ryU9qdGuFMe7TL0FFbAuGrpGQhzMsLzvMPWGlE3fN3RcrZDehbuNTlgXy6UrTdUDwizkIxLnxgQWRwi6U5w/IOkqbLm5uZ7OP/ov1CM9Yxwl80INwqLE0jt8hO2ZT8zQuM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(261223233116899003)(366016)(1800799024)(10070799003)(786006)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ihDPDTkhj5GPo1Af7TN2KsvNCH5weCDulpwS3KSUClbf63i38AMTMQEyPT?=
 =?iso-8859-1?Q?/UvMz/QRqJLbFNuyK+vjKybYS11KziDCZ379R/+Uhg5SEt8WjJPESU9tyY?=
 =?iso-8859-1?Q?kLcK86nBl2S7Ssdo+PXnjnRXWkojPUC23oGAXMgrK8Q3cS73N4Pn3eu1x7?=
 =?iso-8859-1?Q?h4qfNhz1JB13jajuT9tG6KlEjgji3YNhNtYJLn2rtFG9HAx7rXNWJQC0Wq?=
 =?iso-8859-1?Q?JUEPm5Oj2aihLC1iq2NgmEM7QtdGD1zRclTVXqjZ3743z92dsbygA5lBNM?=
 =?iso-8859-1?Q?TB3dI1G+gy4L8X758ru8Zn3+SiI4eJzW7+DzqseaiErOE3mcTTfnfV2p3x?=
 =?iso-8859-1?Q?VbRWNGJOKgvzVt9WrhJQP/rFOPK8g0fr0i08lIkv1g22s/hK9shuSYoBos?=
 =?iso-8859-1?Q?s3nhO2zC9n/spXuPMtfDkyj3z/Q8H6v3CtNFahVfvWx/Gj1jdoSD51pW5K?=
 =?iso-8859-1?Q?441XFvWwzWLeJBxctkcIw6XBYjSqtvGzCdr/kVPT+V3NsD9tmrrtuzViXr?=
 =?iso-8859-1?Q?wEKrXbWCyoUVuvBSFZ4cYcPAH6nqXRcVH+Z591oLPJwyE+cxzvDCzENvNl?=
 =?iso-8859-1?Q?BMR9D+BjGIdzg6f47JtA1ghJ76S+1TQvOIXor4WDzriNsoiGGGjf44I5En?=
 =?iso-8859-1?Q?fm1qopfiSbhbf+pKxlBEkzp7YV8Y/UVxR5zmGbcfr0jwH96VgPo5iMsnHX?=
 =?iso-8859-1?Q?sPUWPTr/u5zgVQgBemtdcOfDF633rD+tzzlv9YN6zD/hkSZk13DhmXhT19?=
 =?iso-8859-1?Q?RjubbYjbEI/5P+gmLw50da9/zIhh+qpTRjIsbdnm2qk5Nzft0i1CFbEAnK?=
 =?iso-8859-1?Q?7nRggyWoJ1g+i0h5hzj/ry3iSiJv03HtoDqFkaUhcOQl5wB6qTa4SrWePw?=
 =?iso-8859-1?Q?9i95IvUGSYI2p3tBjDpU3b+WQuD0aIKvXgvFLeeC8PP6BhVfq7lkEaTiGy?=
 =?iso-8859-1?Q?wMrKMtCgEjApAujrKIThyW4SY08ZJOqe6f4Ujd83gYM0o3a00w8PY9q0df?=
 =?iso-8859-1?Q?dTcawNPtFpnZObx5Fuhi8DMRK14BdmYq7BcCRkEsRG+Cl+5yRDdxxEoHV2?=
 =?iso-8859-1?Q?JbGhFxbW4J6y4ySDcyAd6Swd282rZTybYr9W08BrulYVq5+GTkUIrnvLxb?=
 =?iso-8859-1?Q?dmXKe3U+jlZpdObubwq6TpCLjVuTFtsuW+2RLkkmZUN4a8fBM0fBhHSIbs?=
 =?iso-8859-1?Q?0om0jkR45BBoEuGeAOxvrfr6NTPpSItJFa+NhxATjwWBmmJq3ptHOALRKi?=
 =?iso-8859-1?Q?bBgLyOQJqrH9WIv62PjuBA9RN8X6XX3r9f1dQesbcSfv73eES7FLiyxYyn?=
 =?iso-8859-1?Q?BP8Vn079fHdQYb+vRJmThveZ4FJk4CLV8XWA/8EJTnU3Ygg88eSVRFk3oc?=
 =?iso-8859-1?Q?xQcdFU3jqTlpDbqgI833E1Mr60k8EmlmSTndzlCXgW5bQHU+rRPMXEthN/?=
 =?iso-8859-1?Q?95O4GKuO07RTo4t6KVhu035WqTJdff3PNd2hJ7VapiRU02FStHnvOpfz+z?=
 =?iso-8859-1?Q?6lPT3uu9a3RdwPPPihHb5oE+3JMaVIbcbRpppN3QYEHT59oqyixP6ytZ19?=
 =?iso-8859-1?Q?+s5d3dapLGbN8jhKfAKavrYJzOGBZyG6EmZ7FoKTVIgdxLbLHZvP7TTfX8?=
 =?iso-8859-1?Q?s0v/T9kfi6wBUUpg5ITo5bnBKdzrk9zvK6bhzN5SMTLwYWNAWWz+da1Lqr?=
 =?iso-8859-1?Q?/nAkd9NtL8J5KUOn4OBZ8uOdbNjb0UIIuX2r/+WGBe8fKvzaxPBR9Qgopa?=
 =?iso-8859-1?Q?mYllq6E9O2WiOqR6hHJhiwPre/jHU15oGsoQKSRWJc/Ue4?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c4f0ca78-c1d7-4f6f-b9e1-08df63afcdfe
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 00:24:43.5905
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zKgknpF7Q7YW0ssKaKgz7UJ737Y5Ut4piBWOGpheYl/IvpX/yb5csNgNviuPcnNs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR05MB8667

Hi,=0A=
=0A=
This patch does not say that an LLM was used. Claude Opus 5.5 was used=0A=
to write the fix, the commit message and the notes. The KASAN runs in=0A=
the notes confirmed the bug and the fix.=0A=
=0A=
I can add this to the commit message if you want a new version.=0A=
=0A=
Thanks,=0A=
Juha=
