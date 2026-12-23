Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798021937;
	b=PJN0wUr0zJskTjo4aD3+uAcgjdHv+xSN5pBZLI+m/23XxmZaFjXemZzdAOqPzKJFaYNd
	 ddjZctPkQrpSuw3JUXKTzlAYANWbzExsD6eVMCVhIggyrpfcAddllMG65+MeTMjOU5cJS
	 Li4IRHHApEXTFj49XWlxnUKxjhE2wtzliT3OfgeT9swUln2uqe4bj0yVHo6ghH5BqE8Sg
	 LD7oG3mY3uhPJo5Y6vmxpo7ee9r6PsRrieKIUQmqZ4kp9t5jl6kUX3NZo41NDeUNAKb90
	 dmeKPDxCqHLCUDeS4XlqPWW1PIeIxCI3GuYgkTod/uMZWwwNNbZeEboQSAsuNUD9WAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021937;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=9bHR8rwylaD4USRIFQpCmGDEy4Xkjf6ejHN9Ks569Zc=;
	b=cn7eRWRjLpsGyaulwBgL/OCrQ94jdM7tOul2MjqFIsip5te0f7crY4c0/HkNb29MziGm
	 wFdr2Gs1Npe1cxo4qdCW8oDUfLuXO6RroS31a7d5N6pUEAbQz7hIX1abuScC3IYRDLYGg
	 OQawwSyGUPr9I1RabtHCriN7+IvXLiD2pobxXDly1OSRO650dsCztx5nG3xHm5+I/UN9c
	 9R9IkgPsyEyoJpEsHmubz0Rlicl342XwMTm/b3J6PYq50+cwihf4bNXdq5yrdXnw09EuI
	 f7EHPbICYosL5o04cUMWp12MnyKsH39zZnBlfX/xzxnFwqyjzREUI+75jAgXTR/v4rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JsXCsyvf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.15
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010015.outbound.protection.outlook.com [52.101.69.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7A7606A31A;
	Wed, 23 Dec 2026 10:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JsXCsyvf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jd6nEJxXthhUPiIqgMJqVg896uoTCqF3S1RL+yew+2w7p+XmGQGl2YyP7Nwq9uwdCnqUzfdNtuLxJcXGy8qCp4Q3OAePtP/fy38rnCZAi8huaWcNyhqmr3KOsCJiUlLCXH5ZCE5lcJ+MSnd7CkSXPKAR3ILqXfco2HZ6b+1S4AVTi3UDSvTQMj0PRLFoi3Z3yK+YT4nYeIbPVas+wrR5d80xO/f8afnuOlsZjXqEGl6WMI87KiupiZMLLt7bQiW75P2Qwzwn0NIjQU76oOsldycchuUyZV7ASuXORpLH6SGdtDl331y0uuldXE0kNpczbX/7Q4rkA9c1yuWZP70rjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9bHR8rwylaD4USRIFQpCmGDEy4Xkjf6ejHN9Ks569Zc=;
 b=nPk2OjudyaoE5AWRvxLvxsUVyqw5lWYH+pEen9meCTrSzKr/igSjj/XUc06aEUBpNcDBP/VFFhGqXRCJB08sBEs/qp1RnjGlvpX03z+eFf5GH1vNWyjq6UXFC876H4hFzeCRp7QAqNaC4g1lOVrytneFffVSUXKfuYZ7jBZf0fmXdHNWOQYCYu7pU+1/mD+W6sjFgoJHsEOyBaztJH0DzT84jHWTEKVUscdh0/kDT58nb8GT//SZY9Gs/UvOElfepKiCVYuWHs4opsOf8JhhsYPCNHNseJiazWxbZZe5Qe2BhSYWQBOfuDopvKGbtRrVc4yuShI2MLf6HItiLOr44w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9bHR8rwylaD4USRIFQpCmGDEy4Xkjf6ejHN9Ks569Zc=;
 b=JsXCsyvfM1cPHD3nHyVdru7fcP8T6dF3btK5V5lgVZBYJY9UAvvqppf6JXcB0l0mPhvs87RDV9A7FCwuHKNWLuy/AcFOykm3QIpad+VtIqXCHyMeQzqKGCMRFdAerOlZtitHMuoEzB/PZW2ThnT4/8EoEuCIeI6QWmb+9cW5tyS4pQjyWnCXfzYxq+icrrS8Y1/Rq5E36SEwFznWE/ed7VfjRYpwMjP1yB5RrAvvyImV3JPExmyScIb7X8AumwCQkLJIWJTzuJVnTKYOeZm+GpJoxEPQ73PIJhQfonfxa1joXZAaMJyZsrvz2eWqvceAPg3jglsA62doOs6jjUJOAQ==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by AS4PR04MB9314.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 10:32:13 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 10:32:13 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Priyank Rathod <rathodpriyank@google.com>, "Sherry Sun (OSS)"
	<sherry.sun@oss.nxp.com>, Bjorn Helgaas <bhelgaas@google.com>, Manivannan
 Sadhasivam <mani@kernel.org>, Bartosz Golaszewski
	<bartosz.golaszewski@oss.qualcomm.com>, "rafael@kernel.org"
	<rafael@kernel.org>, "pavel@kernel.org" <pavel@kernel.org>
CC: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus
 Walleij <linusw@kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	Frank Li <frank.li@nxp.com>, Hongxing Zhu <hongxing.zhu@nxp.com>
Subject: RE: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
Thread-Topic: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
Thread-Index: AQHdkcTMWXYJ5m4Yvk2TMd7u9bLCxrdpi36AgADWLEA=
Date: Wed, 23 Dec 2026 10:32:13 +0000
Message-ID:
 <AMBPR04MB4847520D7284CD6C7C6EB462A89227A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
 <20261222210047.533027-1-rathodpriyank@google.com>
In-Reply-To: <20261222210047.533027-1-rathodpriyank@google.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|AS4PR04MB9314:EE_
x-ms-publictraffictype: Email
client-request-id: c30db20e-3b21-449e-b195-9d281f057fc6
request-id: a2c5fa21-84c0-4e21-2e70-08df60e00257
x-ms-office365-filtering-correlation-id: a2c5fa21-84c0-4e21-2e70-08df60e00257
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|19092799006|7416014|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|6133799003|10067099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003;
x-microsoft-antispam-message-info:
 QExtAIn8DecByfR6xP0jqKJDnKVq09sT/ZqfhIpc4V3ipf4HBkgEvRNLbexjR34oHf8ySSpeALGA2wHM0ijak4iXsjum9kifIyzTx2MVFo7CUcGIcb1rJYXYsFEkqQkMDKrYAP2o21Bh2lykpDwZCuDUWr7E0+llVgShIczHf8OwRvCLFaoJMKRxUMEgrTgRiJaDUAHItRPDNyjtAqJF6KrKRJ4jRvtO57DZUf3VI6YIbUPQR0/NLedyAY16VcurpQn01OLADedtKnkJYOA8ObSOguwY2kMqp8cEVFnbOHyr2U9FjCcwwUKXURhSZLf8wJbWOzbBFjZxEz7Oj0b6+fbcbLZpehId+K9mMek2sGVb53OKJyZt73gsJqdgOChsL5EQAZDI9Y/Qom94i1XIemBbx6rp3igd1oWmHxX18Hz5NL8GCGct14EYdTYj93ieqmlvxxuS4ETkCeIGoYuyJd7GQpZKXHo77NzydRijHO7Udb1PpKFRSoOh+OM8f+17BYYcO5HTTYlOxP8oylbYqjeHYHtER42P7s9nfYUUn6RzAN29FybmqI0HgI7TWXURXYEErQi3SD534ojMy8iD169qzgu3nYwdetbmpj1yn/8K3ZOwnvVexbzhD/EmMZt0qDO9mynR1Drd387x+4ltkWINlg6k9tXca/PymOihP2Vrj3fSdIPysulpQXFtp+mhU46TLaS2R4Pch00JPIOlZFL0hy3ae+zwEI4WGJ6khvA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(19092799006)(7416014)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NkpmUXlOTGRGKzJJcmJLZXl0UGlYMk8vN1NZNDg5b2tLVmdyeWg5U2VCMFlI?=
 =?utf-8?B?ektCQ25ManVRN1VHU3ZjM0VuY2R6cUNOZG9iV2FKQXpRWWErbUNCYzQ5YWFN?=
 =?utf-8?B?dWU4TENSdGkrNW5QaWQ0b0pMSzBUQmZVemxCNlhWOU93Nm85T0F0RHdoRjJK?=
 =?utf-8?B?eUVZeWpOQ2xrcHlSRE03Z0o0UWVINXVySUx4b3krT25jNnBKYk4zUEhPSEpV?=
 =?utf-8?B?MS9MMXJydm5JbkhNdVNBYmxHa3hGbjRQcytZcXg1QklyaysvUlZ5bmV6Rlkw?=
 =?utf-8?B?ODNvb3V6a1FwUFN6Vzdzcys2VTFlSFZKM0V3NnVVN3N2M3QwaWtUT3VoWGVQ?=
 =?utf-8?B?ZXA0T2QvOUJnUkwvSGVnRHpqZ2dVb0czd3llMDJMblJxRThTcXFkRWRJSGxR?=
 =?utf-8?B?cUozWlJPTTRldll0bTBEdFQxVEpxZFp0L1RRamwvRmlBeFZVaU5sa3I0U21v?=
 =?utf-8?B?OHAvUlU0cEhDMHl1dHNEZVY1ajRZVWxmRTVXMlc5ZzlkKzVKNGROekdWZlE1?=
 =?utf-8?B?TXJ3aXp1ZDJhQWx5dFpwYVBZaEc0WnRBK1owSE1MdTNVcmk4d1R6dmNiTHpo?=
 =?utf-8?B?dDR5aVR5V0tReTlXSGRadG42Z0svVTFpMHArWHdsUEpBcE9IUkF1UXljK3NS?=
 =?utf-8?B?WU5QTzVkdklFcXlJMU00Q3ZNWEtnQjZyOWxoUzFXK3J6clA3VmkvYUNLVlc5?=
 =?utf-8?B?eloydmJ5WnNNTThEZ01ERGl6dDF1RGExSVpKc3I5cWNPQW04aS9sRU9Jeit0?=
 =?utf-8?B?RzF1MUZ3ZG1CQzdMeVlGcm43bzRIWjJSYWpxSWZFcnhnNVhxSXRmMjRKOVRG?=
 =?utf-8?B?NE80VkxMRFJTVnNjVE1kL1FaZlIrVFhvdW4zTE5tSTNOMTFrSkdQcWR3OXJq?=
 =?utf-8?B?MlpVVmhkOU8zK2pvUW1ZaVN0WmhkM1FJZUZNcWZYUDEvQ2oxa2F6UEhoUC9L?=
 =?utf-8?B?bit4UzIzRmpqTnJhTms1aG5NSGdoZjY4Qk9wOW1xazVuUnlXSXNGNU5CQkZW?=
 =?utf-8?B?ckR1aDJHYi9hWU1TSnc2MHNxNklnaVVhODBDU08xNVk4WjhUTjFLd2Z3R0Iz?=
 =?utf-8?B?anMzcUUzS25NR3h2U3FLZzVDU2E2QUp0eERyZVIyakRCZGFPaWI5VHFwbG13?=
 =?utf-8?B?ZENVZXBQcVloQ09URXRibGdBSnRQUVpGZXdLdXZ1b3Zjc2tmUjF1UVovVG91?=
 =?utf-8?B?TVJLVVg3Vm1UQUdXRkVVYVZtT0wyMnNDRTg2MXJOWDNjUUgxTFdOUTZaK0ZF?=
 =?utf-8?B?UFQ5cGR0UUxGUmxkZzlmMG1mNy9aT2hPSUZKMDFmVU1vQ2lvL2UwUjBRN3Z6?=
 =?utf-8?B?YjIwMXphck1TVTZldUI2YlRyNWlsSW9GREtmczBqalNHKzdVaHVYNVFqTUw4?=
 =?utf-8?B?R3NFV2NQZC9ZWHd1Qy9uVHpqNE82aDZMdE42eUJFZDR4dzg4RFg1NUdZVnRO?=
 =?utf-8?B?ZEl3Z04yUEpRM3dQQzBQMnBHUE1GNlFKL05MR3hsWEplOXFwbFIwNFNkTHRJ?=
 =?utf-8?B?SmkwOVhKUVh2NllsejA1bjBKS1RNWjhucnk3bHlXbndjcmEvaFVtays4YmJJ?=
 =?utf-8?B?TCt2RkFmN3NtM0NIQjVMZWZpakROQ0hqWGQzWGVlMnVGMU1GQTdOTUptRC9x?=
 =?utf-8?B?aWZPZFdnb0Naek12T2FKeFEyZXA4VlRUcXZpRFo0aSsycnhyRnR3UmFhNEVE?=
 =?utf-8?B?bGlpUXVLelpVV3F5SHIxQ3VxaDRhaE4wWWI1alVyVzlTNnZGSHpUMDYwWHAy?=
 =?utf-8?B?eUxOZm9KYTlDM2F2L3p1aVF0SlE2Y1grUTM1Z2d5VE80ampGWnREUTNKZzcx?=
 =?utf-8?B?NUFzQ2RGbUVXSElFMkhJTTN0R0MyVXNVZjhxcE15TnB2R0dhZGxZSXZlZE5O?=
 =?utf-8?B?NU9POFkrOVZnYktGNTNxaUpycXhWcEVFaGc3SERGa3d1L0N1L2pvZ3MxcTBr?=
 =?utf-8?B?bEFsWU85YkJxSTN5Ly9nU0FQbTlRaXdVTFZzaENWeUdIeVdOQWpodnhjaWo0?=
 =?utf-8?B?ejdrZnRGV0lEMzV4YlVTMHJheGdPSmJlcGNrMGw4bXNmNDBLeTRhd0lyQk9j?=
 =?utf-8?B?VWxJYjRQUXBtOGpnTCtid2lNYVAxUU1oRnFwTjlTemE4SHlBQ210YzhBQklp?=
 =?utf-8?B?aVNsMXJ6YS9vME9BWitrMGZ6bk1hSjF4TjhtTWIwUUpzR3ByclNFRjNqVWVI?=
 =?utf-8?B?WThwWGt3TVg2eFZtY2lab1A2bFpmTDQ2TWxkVi9sRDNoVWNmdFNxMUxJVGU0?=
 =?utf-8?B?aExhUFpKcnRUTEJTTFlQaHdyQ3R5WFpLL05YMHRMNzh5b3llQzFEcXBzMXJI?=
 =?utf-8?Q?tT6OAttpq/kqAb2P12?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB484752.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2c5fa21-84c0-4e21-2e70-08df60e00257
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:32:13.8097
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fs+1xVcnqtRmE/dXoRWHD+Ro+wulmKK7ONdZy7hZJm+pQzvlDdbXWDKof/ma0OkNTTqXmppL9f4SzOz9cTAwLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9314

PiBTdWJqZWN0OiBSZTogW1BBVENIIDAvMl0gUENJOiBGaXggZGVkaWNhdGVkIFdBS0UjIElSUSBo
YW5kbGluZw0KPiANCj4gSGV5IFNoZXJyeSwNCj4gDQo+IE9uIHBhdGNoIDEsIHBjaV9zdG9wX2Rl
digpIGNhbGxzIG9mX3BjaV9yZW1vdmVfbm9kZSgpIGJlZm9yZQ0KPiBwY2lfZGVzdHJveV9kZXYo
KSBjYWxscyBwY2lfcmVtb3ZlX29mX3dha2VfZ3BpbygpLCBzbyBnYXRpbmcgY2xlYW51cCBvbiBp
Zg0KPiAoIWRuKSBsZWFrcyBkZXYtPndha2UgYW5kIHRoZSB3YWtlIElSUSBmb3IgZHluYW1pYyBP
RiBub2RlczsgZ2F0aW5nIG9uIGRldi0NCj4gPndha2UgaW5zdGVhZCBhbHNvIGF2b2lkcyBjbGVh
cmluZyB3YWtldXAgd2hlbiBzZXR1cCBmYWlsZWQuDQo+IA0KDQpIaSBQcml5YW5rLCBnb29kIGNh
dGNoLCB3aWxsIGZpeCB0aGlzLg0KDQo+ICsxIG9uIFNhc2hpa28ncyBmaW5kaW5ncyBmb3IgcGF0
Y2ggMiAtLSBub3RlIGl0IGFsc28gZm9yY2VzIEQzY29sZA0KPiBwb3J0cyB0aHJvdWdoIHBjaV9w
bV9icmlkZ2VfcG93ZXJfdXBfYWN0aW9ucygpIC0+DQo+IHBjaV9icmlkZ2Vfd2FpdF9mb3Jfc2Vj
b25kYXJ5X2J1cygpIChhbmQgc3VwcHJlc3NlcyBkaXJlY3RfY29tcGxldGUgdXANCj4gdGhlIGhp
ZXJhcmNoeSksIHdoaWxlIG9taXR0aW5nIFBDSV9FWFBfVFlQRV9SQ19FQy4NCg0KQWRkIFBNIGNv
cmUgbWFpbCBsaXN0Lg0KDQpUaGFua3MgZm9yIHBvaW50aW5nIG91dCB0aGUgRDNjb2xkIGNhc2Uu
IEdpdmVuIFNhc2hpa28ncyBmaW5kaW5ncywgSSdtDQpyZWNvbnNpZGVyaW5nIHdoZXRoZXIgdGhp
cyBzaG91bGQgYmUgZml4ZWQgaW4gdGhlIFBNIGNvcmUgb3IgaW4gUENJLg0KDQpJIGxvb2tlZCBm
b3IgdXNlcnMgb2YgZGVkaWNhdGVkIHdha2UgSVJRcyB0aGF0IGFsc28gdXNlDQpEUE1fRkxBR19T
TUFSVF9TVVNQRU5EIGFuZCBmb3VuZCB2ZXJ5IGZldyBjYW5kaWRhdGVzIG91dHNpZGUgUENJZS4N
ClNvIGZhciwgSSBoYXZlbid0IGlkZW50aWZpZWQgYW4gYWZmZWN0ZWQgbm9uLVBDSSBkZXZpY2Uu
IFRoYXQncyB3aHkgSSBjaG9zZSBhDQpQQ0ktc2NvcGVkIGZpeCwgZXZlbiB0aG91Z2ggdGhlIHVu
ZGVybHlpbmcgd2FrZSBJUlEgaW1iYWxhbmNlIGlzIG5vdA0KaW5oZXJlbnRseSBQQ0ktc3BlY2lm
aWMuDQoNCkFzIHlvdSBub3RlZCwgdGhlIGxpbWl0YXRpb24gb2YgdGhpcyBmaXggaXMgdGhhdCBp
dCBjYW4gdHJpZ2dlciBhbiBleGlzdGluZyBEM2hvdA0Kb3IgRDNjb2xkIHJlc3VtZSBiZWZvcmUg
c3lzdGVtIHN1c3BlbmQsIGV2ZW4gd2hlbiB0aGUgcG9ydCBjb3VsZA0Kb3RoZXJ3aXNlIHN0YXkg
cnVudGltZS1zdXNwZW5kZWQuIFRoZSBwb3J0IG1heSB0aGVuIHJldHVybiB0byBhIGxvdy1wb3dl
cg0Kc3RhdGUgYXMgcGFydCBvZiBzeXN0ZW0gc3VzcGVuZC4gVGhlIHBhdGNoIGRvZXNuJ3QgY2hh
bmdlIGhvdyB0aG9zZQ0KcG93ZXItc3RhdGUgdHJhbnNpdGlvbnMgd29yazsgaXQgYWRkcyBhbm90
aGVyIG9jY2FzaW9uIGZvciB0aGVtIHRvIG9jY3VyLg0KDQpJJ2QgYXBwcmVjaWF0ZSBpbnB1dCBv
biB3aGV0aGVyIHRoaXMgdHJhZGUtb2ZmIGlzIGFjY2VwdGFibGUgZm9yIGEgUENJLXNjb3BlZCBm
aXgsDQpvciB3aGV0aGVyIHRoZSB3YWtlIElSUSBpbWJhbGFuY2Ugc2hvdWxkIGJlIGhhbmRsZWQg
aW4gdGhlIFBNIGNvcmUgd2l0aG91dA0KZm9yY2luZyBhbiBlYXJseSBydW50aW1lIHJlc3VtZS4N
Cg0KQmVzdCBSZWdhcmRzDQpTaGVycnkNCg0K
