Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798166432;
	b=dgY1sUiX3gEuIxMlVkxxHG/rXq6ZBNbb/5/uTrY3Gn3rWXOMddXshUT/W5pcsNnG48CY
	 T2g/oQuiA+CqgmbFJMSd6tdrl06E0v2fiSkaPNiskVpaODZhYrL32WYYyxpr1G6+Tvr4Y
	 w3Vg0IE7t0sUuu+tbWzCNnnpSmWS+RZRQ54YnpP2eBVXujNyZSEJUOKB0iRVMMGh4DogQ
	 lFVUWws0X9+2wwYaHHBSgsrfS86MuTKHoD1glQOOFbPanxXaPdOVvK3KaBkzxCoCPmF+K
	 t8nWOc/MIPQrTn2pYOOOVM6nNvtTpmKx1uI0tlq2vZGEJKmY3K8eOiJtD2kBQ+ur+Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166432;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XCHc0LmuyYTvDdr4OXTBC5MS5j2SwOSggfAZ/dCBQ9E=;
	b=avDZYDFUmvKOqXHoom4qwZnjeLvzSr5BjeHyvIFtXlvCCU/3Us/F3XYnDD1uR76mkYUV
	 qUXwJnTgcJDCvbeUDxXPgGJuBaVVm+bBKWkRRoVb42QHSSjyHeNynxY3jpyLWrSyoXyX7
	 wPplrVqmOmQXV/fVK8Nq5O6OUG4Mk9EulxI26blTMdrjT0VRbLBzw1woR6VgDxny5aAyS
	 +ljGXPwNK7jja7aA+Zw8oKxEimHAVquQXStHiz94RST0Qdgl6JFE6f3/JdEixSBkiPJzv
	 BRuDkISpwSDJ/zPi4SEn6WrMC1WFg5HHGWlPiBHqcaI7bP6QhWzZsX0MPsdJad6oPBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d2v3QemM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013023.outbound.protection.outlook.com [52.101.83.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A50F606A31A
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 02:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A50F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d2v3QemM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f203dn+TXNxVsjTWa9ovnTDANf8tHmMZkjalMT6c7rOdx6Q8gbOv70GqTMH3C1GFwXoGc7Hi6ifhOh8gwk80yPHTeHd6uGHiL3kO3byl9niKFnRQUnAiKlNMk5veVyUDXepykR4CC8RzWRyU/PgVOj0tPrHzygXl/QUThaoavJeVJp4TmY/xyGeIeWNn2EjUOrlBS3F+ahr2i/btevnvipojRur9SKiLHUit7htulaxT25wvpBAAnTI81VZT6Gav8PA7fUTLsbbNI/JX+p//iJYmljtcIT0k4Kh+VpGYxchBhQBEr5p+Rzit/iM0vTbBvN5icDp2z0pdQX+84/Opdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XCHc0LmuyYTvDdr4OXTBC5MS5j2SwOSggfAZ/dCBQ9E=;
 b=miYey5x3Szg94q1uf4+9FqtLCIRDGipCmYFUVGfMEh7g8kV1IQSAPzRq5RP0RA/wixxuOEFEdyioDZczWtHvMV1PWPoeN0oy10AiEVm2DxRLx82XTwkMZ7mPJRWB+ekB/U/1zgNu+gJFtffy6i+Ofhor5vMp5PQJZxvFnU0jixMpknhMMSzQ3PyYQGcHmszvAyPp5+qTPasamlKj2gtygM+ZIZxs7Kc/K8gHqGHucUFE+XrYN+pvciqJPjyTTTfXCw98HYmROKjnrRRb4tqoyBFrruaG4BRysE5/FSke8q0cJ4Ny4I58GbTnNdoRPenBcGwS2MunKAsnQTZH2QWEBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XCHc0LmuyYTvDdr4OXTBC5MS5j2SwOSggfAZ/dCBQ9E=;
 b=d2v3QemMDdyYBRuV4SH39rrOL9BraDAUbybpHDlf8B9g4x13ucFjAeXK+b91nqY3XTvK1LPGr6lp1Od9+b7rPAf2VzwKHZs7+JKgjodqyp8y0bDwfyQJ08sZER8bUUv0FDrMxfShHqxgkIAjJv4fQf7IT416KJs3a1Mej4Bo/1/Y6VsizWSwJ6RB4zJRqjvzobYg2MsnIQPKDrl/ixchl29oMyagET0X0NL7Xr1Wx4bA4HSMkhv5PjhpVNapt8+RKeyt0xUZW0y/RiSI49MDMUYAcRDw3Ab3gSIXh15YDEjQr4oqyfyl7EYM6YutTXiD+oTeV4iNtal7jGRVDOl/GQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by DB9PR04MB12450.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 02:40:27 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 02:40:27 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Fri, 25 Dec 2026 10:43:14 +0800
Subject: [PATCH] PM: runtime: Disable stale wake IRQs after system resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-pm_runtime_wake-v1-1-01f9c6351e7f@nxp.com>
X-B4-Tracking: v=1; b=H4sIAEHYLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3YLc+KLSvJLM3NT48sTsVN0kS1PLFFMjSwPjpDQloK6CotS0zAq
 widGxtbUAdZHm/GEAAAA=
X-Change-ID: 20261225-pm_runtime_wake-b959d52903bf
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Alan Stern <stern@rowland.harvard.edu>, Bjorn Helgaas <bhelgaas@google.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 linux-pm@vger.kernel.org, driver-core@lists.linux.dev, imx@lists.linux.dev, 
 Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798166602; l=3379;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=asvisCmOpFACHSt/P/YGdbS8gxQbKblPtu1UIkOKsbY=;
 b=nUXAUqGFbWvzs+t0mJTOfyp8cxzBGMPI5qeYVZBVzvc5lMlt/VJLV1GkA7DCOyteR+uCUXXa+
 wXPln1cgSzyDwFi6IVDknRWqtS++kMWGY8iOzrZqKLeidwaiDX+iSal
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0013.APCP153.PROD.OUTLOOK.COM (2603:1096::23) To
 VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|DB9PR04MB12450:EE_
X-MS-PublicTrafficType: Email
client-request-id: 634d2ab1-9e95-48e6-b337-c3d3dcc3c18c
request-id: d1defbbc-4427-4929-735f-08df62306f13
X-MS-Office365-Filtering-Correlation-Id: d1defbbc-4427-4929-735f-08df62306f13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|7416014|23010399003|376014|19092799006|1800799024|56012099006|11063799006|6133799003|18002099003|261021123027099003|261021121427099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YfbCr76Cz0b2iIEJcLTT5+9kk7m9wYYmWxswAiNpzneAiFhV9Z6zqEhMC6gd3a7LmoBRvI8gd/7GO2QrcXlLyueZmzFEuHhcHXuWURq2jSg9qAsfvmSru5FXPbHePjP6Y/3TRndpAJjuJArMx1goZQE4oic33D/DXV8gPjtVVDZ+PoaCrubQ2+QX48h4qK9gByQwhKHCsVg0n97KgAAsYe2i+L3mmUsCQ8Pu9aix4VgBswdfmAk8Ci01x7/B9oE+/E2ulcKaxE5dw19W8YBS+lEdhyiO+mHYo0XcobNQeI31R7ULzR+mKOKnEdFkCtlvITrDmR8FFI6/kXk6cgOgBsDF24baasLA8s5p3dm/GCqxKSP1kUvLDRmcjFSDMH/hsLuq7KbWdNTbVWwD4EQFPDsAkLWNx50l+jZ70rz+eSvJCtjwTgVOb+mnP+yZe5AsX1hop7JErgKpTiJW4br0nhYacT+UQqG65x7Qj5qbPV/EL44CJGUdg6drs1GAvOWGL78IKa/fIr6U7vHmCohB1sILRYNpWlsuqZM9iRX7EONW5/oyzW4wwBwfSJBA2AddwXVmEwo+FU+sxE+7LROU00tDV53K9SaGbzLKGYpVQ+kJ3pxvT3qrCmqE4SWqRgHoPO1MzVhxMP5edAL96hyQa/3XBzOUU+gpMGv1LTd4cP8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(7416014)(23010399003)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(261021123027099003)(261021121427099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wmt3OG4zbmU1bDJ1dTRYTnZUK1Q2WEZMWEZmbVBPSUNJZnhKMUFKck1KNUk5?=
 =?utf-8?B?Y3NydFQ4UW1KODN1U3JNdHo3Z3BFVnRqQm53N2NVYnUxbkRqR09IemMza2h0?=
 =?utf-8?B?ajA5NGRZcGh3NUp3YXN1UjIyaDArcDBxeUZoY1hvNjVYajZNNHc4c3hoVTAw?=
 =?utf-8?B?cU5Tbm9VR1pWR1ZhUkNJelh4Um9uUXdhSnpPVGRMd1B4Und6STZnd0l2cTVp?=
 =?utf-8?B?bzB6Nk9jZEduS0l1cnE5T3kzUU01SFVHcncyU2xXQ0YvZmFzaWlHRkk1clc4?=
 =?utf-8?B?OFQ4SkNKY0VJc2FKbXJUZVNGcFN6YkIzS3hZMnE1eG1nSFFCT1p2VzBlVEQx?=
 =?utf-8?B?clgvU0RKaHBuckhYdjdkeXB4cWJjQ0V3c2NhSUpVQllEMVpRNm11cDA1YXhs?=
 =?utf-8?B?VDFEZnYzKzREa2tRaXJFQXVZK3pDakdYcWNUZ3lGMURBMXh2OUFFVVZWbU5K?=
 =?utf-8?B?SXF3NFRIRENaWTdJUGtNenVXRlBsK1YrQkVhTzNrY2ZDZDd5cWMwRnRlclhr?=
 =?utf-8?B?eWtVSGpTWnphVG9kUDR2SDlKV0dlSHBFUHlJMzlvQnBEVWlOU3pHaWYxeGZl?=
 =?utf-8?B?cHpTcVZmRW1SMjFCZVNSQ2pkc0FtR1BUSkVlSXozZjd3a3pLb0daYVpVa3F1?=
 =?utf-8?B?RzhxMUY2RjB5QnZHQmxVTHJ6V3RTMHlPZ214N0k1NkJFK2l1ODczVytRY0Er?=
 =?utf-8?B?Mnd2aUlYRXVDaEswMTJETmdnNis3d0E5eVJOSXd5NjFWSjJHanNrcmJPRHJM?=
 =?utf-8?B?Mk9FcW1KajBrTmxRTy94eWV5V2IyN0FVMkVLYjVCOHN1VEJnWDcyTzFiV1ha?=
 =?utf-8?B?TlROL1plMFV1QS9RSHZ1TDcwSjAwaVhQUUxTL0JucU9Zc3E1dHJUeGhnRU5Z?=
 =?utf-8?B?bnVCVkJnci9lYS9XajMzR291bWozU2RGbTFoMzh2V21pWHVNaUlGNDNVeVcz?=
 =?utf-8?B?bzAwemowdkp2NmVvV0xuSGFNeUhQYXJYS3dsUndCTFltK2RXSGpTVkxWQldG?=
 =?utf-8?B?R3crV2MraElEN2ZzbzBKRjVDS21Hc2JmSnRDZHBjT01YMXlpZUR3WXIvT042?=
 =?utf-8?B?cHhnQ1VyY1JxNmhxdGQ5L01DMDB2ZUdvZnViaHc3YlJSQzJYV1F4dHNCWUdY?=
 =?utf-8?B?b2pqeGF5ajJFcW4zMHdZRVZKa0RCL0lSV1FzUmpMMW43bi9SSFdBU0txeXB6?=
 =?utf-8?B?d1B0L1VtT0dpTThtazhJenRZbExyc0lTUU9PdWJKeE03MTl1aFFxSEpFQm0z?=
 =?utf-8?B?M3IzbXoxNXlIRThYS1hRTHJPZ3JZUDBwYmlpUFgvMU1ZYTBRQlF3NWtDRUNy?=
 =?utf-8?B?Q0UvOE1qdG1RWTdtZ2dtQ0FYenVIcW02Z0dCa3plb2thNzdWcmllalBCMndn?=
 =?utf-8?B?Vk1DQUw4dWp0ZmVUSVlJQkRZclF2TE5iazRUVDJXNy9MMWtZU3VCaVdsSUEw?=
 =?utf-8?B?U2FDZmRIeUhSWlNhSDZtZlhyOStaYWpValFRaXEveEVTUFJqbkd5T0VaclpF?=
 =?utf-8?B?QmJUVHA0Z3BwbittZWIvOGZBN1RxMXNDcnZPa29wanNoa01BcFZ2cGxGSk9C?=
 =?utf-8?B?WHQ5T2RicU8vMXc3ZGoyZy9UVXUralgybG1JWExDNlhiR1JsOTVlQTJ2OGxu?=
 =?utf-8?B?S09SRzBPMHVWTEdIY2tCRzN3dUZjYUNOcWJMNFhLMnBWRVBGTTBBRmdrSGJh?=
 =?utf-8?B?S2dGWGtDQVozcUtWY04rMFRMY0kxN2RsckJjWlloclZCZFlqVklLMlpHZmZp?=
 =?utf-8?B?ZU85bkVzc0I1ZnFsdFpWdEo5U2JIcVVpcTNKdXhnLzZTMXNRWkJXYnkrSXky?=
 =?utf-8?B?Q0laRWs1ck4rb1IxekFRZkpMSHFxNFJOSGFobHFzU2l1WTh5c0R4N1pvcDVs?=
 =?utf-8?B?ajVZS1g3WXcwbGNCV3pGbW5nUmZtOVduNTMySlNBNUFXelE0RFBZQ1I1MzVw?=
 =?utf-8?B?WWY1TWxEcmFML1J4Q28yeTZnOVY5N2dzYUZpSWxNSkRRNmJVYkk2VVZUYW9Q?=
 =?utf-8?B?L1Zjck9WeTdiTFpwU2ZqYTNVMENGK1lnYTE4N1pXeVNiSW9VTVROTUc2L0Rx?=
 =?utf-8?B?THZ4bGVYYUtCb0s2RnhKYkVtRlJGM243clVQNFMwamV3NElxTk1BdGt4V2tG?=
 =?utf-8?B?MG1sUEs3cVJvUlJ4V0hTQk9kbUlIVHpYYjdSL25wdi9oV2U3Mlg5UjJkVnd5?=
 =?utf-8?B?VUJIeERTMEJ6SkhaNEM4QVQ4VW5JZ25JKzFUSGpFQUo4Mkg5enJIRmNIbHRS?=
 =?utf-8?B?VDFjSUswQ2t3cE5uQUZKS3ljWjlrQnFGT25jVCsyQ0pUWlh6YUhFZmZocEZo?=
 =?utf-8?B?WEluRkVaMDNvc3VSb1E2VlJpMGhsUVgzdXd3dWRKeGZtUGgrYjJqUyt4N3Nu?=
 =?utf-8?Q?9ewv6REis0+yydGNJ7u6RJpSUm/KYuV7rs9YH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1defbbc-4427-4929-735f-08df62306f13
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 02:40:27.3837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4XYQSqsFh/qKkB91h8WFCss17tMm8KVVu7sDkv6ZZ1LoUpNeFUAUM6mKf4ETw5rXY7YrErUjjuqRKzzTCEkTuVtMspbXQrgQ90OxDJ1cOqa3hNo+42OaL1q8B6L34Ebt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB12450

From: Sherry Sun <sherry.sun@nxp.com>

When a device with a dedicated wake IRQ runtime suspends, rpm_suspend()
enables the IRQ. Smart suspend can leave the device runtime-suspended
on entry to system sleep. If the device is resumed on exit, the noirq
resume path can set its runtime PM status to RPM_ACTIVE through
pm_runtime_set_active() without calling rpm_resume(), which would
normally disable the IRQ.

System wake IRQ disarm does not undo an enable done by runtime PM. It
is skipped entirely if system wakeup is disabled. In either case, the
IRQ stays enabled and the next rpm_suspend() can call enable_irq()
again, triggering an "Unbalanced enable for IRQ" warning. This was
observed on an i.MX8MQ EVK with an empty M.2 slot and a dedicated WAKE#
IRQ on the PCIe Root Port.

When re-enabling runtime PM, disable the dedicated wake IRQ if the
device went from RPM_SUSPENDED to RPM_ACTIVE while runtime PM was
disabled. In the disable helper, check WAKE_IRQ_DEDICATED_ENABLED
instead of WAKE_IRQ_DEDICATED_MANAGED so the IRQ is only disabled if
the runtime PM enable is still outstanding.

Fixes: 6e176bf8d461 ("PM: sleep: core: Do not skip callbacks in the resume phase")
Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 drivers/base/power/runtime.c | 9 +++++++++
 drivers/base/power/wakeirq.c | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 344e0c437280..a4cb1b4145e6 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -1651,6 +1651,15 @@ void pm_runtime_enable(struct device *dev)
 		dev_warn(dev, "Attempt to enable runtime PM when it is blocked\n");
 		dump_stack();
 	}
+
+	/*
+	 * A status change while runtime PM was disabled may have bypassed
+	 * the wake IRQ disable in rpm_resume().
+	 */
+	if (dev->power.last_status == RPM_SUSPENDED &&
+	    dev->power.runtime_status == RPM_ACTIVE)
+		dev_pm_disable_wake_irq_check(dev, false);
+
 	dev->power.last_status = RPM_INVALID;
 	dev->power.accounting_timestamp = ktime_get_mono_fast_ns();
 
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index 2bda9b6f71de..17c9ade62e95 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -327,8 +327,8 @@ void dev_pm_enable_wake_irq_check(struct device *dev,
  * @dev: Device
  * @cond_disable: if set, also check WAKE_IRQ_DEDICATED_REVERSE
  *
- * Disables wake-up interrupt conditionally based on status.
- * Should be called from rpm_suspend(), rpm_resume(),
+ * Disables the wake-up interrupt if runtime PM enabled it.
+ * Should be called from rpm_suspend(), rpm_resume(), pm_runtime_enable(),
  * pm_runtime_force_suspend() or pm_runtime_force_resume().
  */
 void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable)
@@ -341,7 +341,7 @@ void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable)
 	if (cond_disable && (wirq->status & WAKE_IRQ_DEDICATED_REVERSE))
 		return;
 
-	if (wirq->status & WAKE_IRQ_DEDICATED_MANAGED) {
+	if (wirq->status & WAKE_IRQ_DEDICATED_ENABLED) {
 		wirq->status &= ~WAKE_IRQ_DEDICATED_ENABLED;
 		disable_irq_nosync(wirq->irq);
 	}

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-pm_runtime_wake-b959d52903bf

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

