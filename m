Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798616900;
	b=qz9ocsMUyDNeUYNJ3uYV8y8OGAldky5ijYnFmSZQjSI67S3+Y5Uvnb524RTKUDDJsP3L
	 Mltq/ZeXruF6O6ofwkChDf5N1o+hfFxZN2vYJV44rtwb+1flmtiCb5M1srNw1AuJ9I6bV
	 ystq68ge3Dnk+mK0ehyodAPGX9lHI7fbCdva0hYHyFJHtA4Ef3GM3gbu5Eh+FuyLaSHH7
	 orsC/RJBpXZOnijF8VLP/sN80dzzSy1WtAWztrG8cThZQn8DomAdqfLbC+vv5Z8zPVdvD
	 OGX6L0AWe1LnaLVM+0pfzZfomdaLM2Fb7cAt49FpRgK3/e50iQez19oil2216IGzH5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616900;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=7YyP4LHEBCv7+uHxE23Mg58rP88e3PBGOBs9y36JuZM=;
	b=aKD6F6j2vqTwUG3wjG6b10T98l4m4L7y6avfUxNm6hYEIBVD4WvA2dJ1EaUROnDSAmFj
	 LTMxRRdyRtwPFBtBt3uZHYDrNgyEE1k6OYSYKBg5AcK21IfDv0J13scaA8RHZ+UCInvHj
	 o9GpFxDKYuV30qF91hfYF7p1od7qRQir6JYKKhlXeDhB7k6cyW9wffSCiefeN6IOQ13nS
	 YbqREXxoysHNyIAuRU3s9+RBau0+HSKoKhm/w+F1lMSb7tUWgeh0rsAAJpbaxMQNmHgfb
	 3SmFczVDDYqLyhEYl+5Gupz41iw0yh+g07RRf4VTgQ3WF3tCV2kCDpHAKh+eKjW+eTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.94
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023094.outbound.protection.outlook.com [52.101.72.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED29B606A695;
	Wed, 30 Dec 2026 07:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED29B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TP3SATeogHcJc4hUl8XNa52E4sPhUE9ldWqiA6yHxyZcUUCtMQL9epRGzzqN7VdrELbltTn7HcmjhIUs1uN4C7hJhRmN6cPX0ya20JEGItfTZJdBh2ZH2PyXTp6WfHGDUpjG3LVtMvtQ95XJ5RbIXJMhVdWQ0Ejgc/5DZ6pkFTPP9UCWVi/XQh3BmR3VcpOwe+McRkObl+vybeoc8t1RH4xaCHwca4OF7Tx34yScveAX1bZBPImhBNi4ZQSzSj9AgJyfVkYWzS/Fh36K297Onc2KQ6+1B/olu8yATHd5D/yum1QWZny6nmkFccD7W1hAoliTCklF8Y9rsbe8jxTajA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7YyP4LHEBCv7+uHxE23Mg58rP88e3PBGOBs9y36JuZM=;
 b=tPNcSXKQEp4SSN+xYSR4lHHMTyawktLjAXHVsxggeEynCghpu55KuK4v12ay2Jv8fqaYOoYeemnJc4agSxnB9CY/G1rCwmWOkQ4d3Z6sE5UAN2zxAEIRtEmTqKBGxKlO0+aNjs9x/8IFprG0//mMb8J7K+5iM1RvP0gppYGq++NODKm0JJDkV+yTJzq3cUdsQyf+HVwa/A4fhtc2Ag9E+t/vn5fq9sXsUI26PqmU/QQxtFDwzzgKr/uPaNwfrD6zWy4gBvdGEZL3g77ZS7GzdcRdUNn5NXxa5qTCHSLOLiarZy0MhNH6voedYUTNRtZlFwO9ULhjvd1tOOyZ5q5ISw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by AS5PR06MB8985.eurprd06.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 07:48:14 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 07:48:14 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
CC: Georgi Djakov <djakov@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Konrad Dybcio <konradybcio@kernel.org>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: RE: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
Thread-Topic: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
Thread-Index: AQHdl4MJPId/s8I23EOTX5UZwMpS2bd0XcmAgADWnR8=
Date: Wed, 30 Dec 2026 07:48:14 +0000
Message-ID:
 <VE1PR06MB7086CF3C0FF2CF671C4F620A8520A@VE1PR06MB7086.eurprd06.prod.outlook.com>
References:
 <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
 <xnm4gcmd4lzutslfpabkf34ah2owzbs722r4fponjmzutsnj6n@lz5xkhvtsicn>
In-Reply-To: <xnm4gcmd4lzutslfpabkf34ah2owzbs722r4fponjmzutsnj6n@lz5xkhvtsicn>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|AS5PR06MB8985:EE_
x-ms-publictraffictype: Email
client-request-id: b0556987-eedd-4dce-bbef-faf46faad534
request-id: 0adb1eba-d273-4c43-f618-08df6649427d
x-ms-office365-filtering-correlation-id: 0adb1eba-d273-4c43-f618-08df6649427d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|10070799003|56012099006|4143699003|38070700021|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 SIamHstCFHzxgVCN6GDl5gcz37uQ8tWSLyy0iQLbXq3BEHerAugG5jkL4pRHlSkAE02TXabxjtpa2h7zarHEDHAYFE9/R1YdtoppeWVoSthTTfx57AoNzsLUYGtHm9kqJVekcVl1NWfBF55lHYJ1tJVc5ohQdIBAZ0kkfdC0IEYTHYnOzEXEV6z33OD6bS+7yXlV4UD9klH47+POYjj0mbYRaYIo3k/ihW+QRjklk3Fa25+OaSaVZR/sr6UBnt89P3Pgok130PLELV5c/dVXtwi6vCP6WZZ8OzuqOXG2SBFDgsAfAJAx66OsNqRDCxuhXrm3uxQu2fUqmEq3f/1sGL64Ma2C0gP0q0TEHfPBss0revyjJOS7eUFbzI+CWSh3gOBmKLxhf3PPfS9Dw0zLlkKw4JMS5KfHNmaXTmA2xwUsq/LJFrcdG6IGGGCnr6iPfen9ckue/MzciYfisCfAKZgCGXTENHTUy1EXHOezGxCXjLOpr4fx0UMHDSUU0doSToG8nvpsvzj5tHWM94BkSui3J83o9HpMvjIlg7BF75XIV1x1DSwjl/PiAoNC2KkucHX37u0QahN7eXnkd0YEZXT4ajKQzHyVG85aVsPqZj/NtH2vvHmdM3zOmpfhOqWpj+LZS3LyYoJO9a8nc89m/uFYp6o8kC4DoMBQHaZHQSx2VsNFVdJPshvhK69pUQnJwtxiv3EGEjxci0zStmUbnly+ywwCLE97FSh3tqrao0U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(10070799003)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Gbn85pAvR5TJQ0O2qJ7evJ1YAGp9DDvvzIgihGeVJK4HFZm5FJJ0N6SSSH?=
 =?iso-8859-1?Q?OOB6CWFoJyyxYZ4kxfl21DM5eP3kvBO0QFUInU76TqHsV+c7nehfOTqr3P?=
 =?iso-8859-1?Q?ywzq2s7FMNKjJB+kgtjMPCwCu8loc68vvwVxPT9Ip3iyxYA6RCcwHNcGn0?=
 =?iso-8859-1?Q?Ha+vU6fL7/0+XVjjXYKWuEcertjkzdnW8up12jsZ6Zp2Kv5P3srsZNdj9u?=
 =?iso-8859-1?Q?dCQDlBzR0rHOho3jBRifdQfqwWfAoR72xWzTDbUuRjQrD83aMkDq/FT24X?=
 =?iso-8859-1?Q?2rNvlQH9rN62BVwOb2u1oMv2w2n6f85akDx12t8ucc70c1fmVpAUBBYUeH?=
 =?iso-8859-1?Q?VKIn5wr6NY542s8vW+0iMrpIyJOLuiDv3ZHVhmaLxlWXdPDuFvlVbV1GNX?=
 =?iso-8859-1?Q?Y9EEvuH41Wpzplxs38CiupLu1nmTlB3+kAB4ynpXA4WEfpMIhyqe3ltzSK?=
 =?iso-8859-1?Q?6HJKE0hJ5HDC4eXfWTIGrDoX8wD1ohn6kJEcWF4NG6pbKm/GPzkFYkpmPU?=
 =?iso-8859-1?Q?LV1eweNtiG+CIKqe9l1bCOOKRE6cwx3hISml68Jzc/43E865uLSyzvTmcp?=
 =?iso-8859-1?Q?deX1gBfCh1mnhmChb+VCrHkbRfXppOl1VzzP5idSzn/c8gr5NglBVIDat2?=
 =?iso-8859-1?Q?R8pxtRvAW4C8SbscPjA1Eyn9mmK99pFnrJ6dTlpzTProLjy1pvOzcX4R23?=
 =?iso-8859-1?Q?U4wXKw1FshvIzNReT7aOyciByuX9gJDq2J2UTHt98IovhcmmFF+MTLwzSV?=
 =?iso-8859-1?Q?mDBgbY9NOV9dCoLkklj5XX18X7KYkREya2fN8NlxEKIki3j8CPlLOnCioH?=
 =?iso-8859-1?Q?R0KKG5rOw9pJFi4EfvxngYnTWRn3yqoxqksc2a3ZdwCdXlJNC6iqgV9yOy?=
 =?iso-8859-1?Q?xMVWDn6WUfsRbiykSjzGzuT+Oz40iySspBl6vVj2PAW60m8NQivLdS8hud?=
 =?iso-8859-1?Q?9lHrAtxKVnUA5aKgXDwJtj2TUMUIZ0OYcxW3Ylw+ik1+W5nr93eXi52Ssa?=
 =?iso-8859-1?Q?EA4Im+MeY6TQxYUuA+vFSNv8UjfS/lTvNaQ3ulnKKIJ6QgLe3Mv0JCBiB8?=
 =?iso-8859-1?Q?ZZzq43+c4TCIQ2L30K5ltuXUmNGrSj3J1pw98crxZxBdaqv7u8PF8WLt3J?=
 =?iso-8859-1?Q?45j+Vms+efwW16Mci42sCD+JfxcznE9pO4FATK+zTI/3BAsCQI6019oTGz?=
 =?iso-8859-1?Q?hBDen4g7JYAjIjayEYjguh5urQSRmIKWA1IyPDkHAb5CPFub5umfaCtNOu?=
 =?iso-8859-1?Q?44TPjfNE+4NNB+rllxY2Ww4rrLtdAE7jh4Ekns08AdGo+cWp7IjXpCPKMt?=
 =?iso-8859-1?Q?jMpno75wc3eFfk+Rpo3NNU/UYq+/OLb0pE36WSGXlKRV9gUSw6gNXWCaZs?=
 =?iso-8859-1?Q?AGeo5ryo92iRgbUleavHVUlMAGhZEP+8pVpG9Xu82CmnXChHDfKaXX15r+?=
 =?iso-8859-1?Q?sU2ILbL2qkoxceiFMK9i64K/dS/RA+L48zmZbxfWqEra8oSEw1195El6or?=
 =?iso-8859-1?Q?/VzeqTz2q0H28KSpRnEbVzaoq6w3uKLCQMbenv/HL/Etq67WDuUrite/wV?=
 =?iso-8859-1?Q?sFPTROjsvsbaMUJ7370GPtJm0qA60LyBD7BDZRDUTqPkPdad5qdhb5lF4M?=
 =?iso-8859-1?Q?ma1GqX5YbSsCLkEnHKiwoKFUxI2iDxICAApZN1om0YpLiXnQ6L+3v7sB8W?=
 =?iso-8859-1?Q?gXoXZgWzUu9LEr28M16MFloUaV2bJEoOMIeBJrVLesK/EUGc33X+gW0JRG?=
 =?iso-8859-1?Q?XtoJ72lkA/iSD+qYZYmiE5KDTeEc8ceztRJqbjhZrjyldQeS1Qn6LesigN?=
 =?iso-8859-1?Q?Rr0kWNlg07vDkrCvfw0PSwDCpkmT8orHVgCCBprEmfgPuR8CzgfvF4Kcgr?=
 =?iso-8859-1?Q?YK?=
x-ms-exchange-antispam-messagedata-1:
 DDcmUrvEeGtDGL1/vllsNg0BGPO6RfjyLN+HRhUe3cBb983lny25VtPp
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
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0adb1eba-d273-4c43-f618-08df6649427d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:48:14.3968
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A9gk2PILUguxGBClcwZa0VCX61ba6qxQjwYqwFIn+tb/M3W7VTVEaa4qPhas9x+taX85UOYAEU70K30ozjFk/nQ/VgJPojREPSVxXO23eVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR06MB8985

> I'll send QoS later on.=0A=
=0A=
Thanks for the review. If it helps, Cc me on the QoS patches and I'll=0A=
test them on the Fairphone 2.=0A=
=0A=
Alexandre=
