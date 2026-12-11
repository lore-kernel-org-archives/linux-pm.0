Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977658;
	b=i+T1HshV+3mv9TnhcgzomKSqktks0P/xU/HMyRmeeGPPRA634wGxrO5oyX9b6spF3XCt
	 REN08dWorX7F7WpUZXspChFJui0pHI8aUBrSBb4u1ka+h5IiAtzWNpBrc8ne9mH/h/FIB
	 vHU4R2UpyEp4eBMrf+KIenPIsm3Jsm9gwuVlA6M4KA2wncpnhePT5EFhlTzhvRcLVobFd
	 Okt84uD40DuGkEGP1cJUboYhktCYQGQkSrn9tiZuo6uAPSWeqDfCPkSY0kdneMiaJw4rm
	 5a+KQqgCxhJFcUblSxAzVtsBd27e6mDhmXKDebcW7ZtJtOwdU24Myd7O5TQR0uBGI8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977658;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BBqFMp6Sc9cViZLtzqBdVV/BaVfvL8P/L5VtLLr/UgI=;
	b=Cpo38MbP4lLPGSLgWuOJRYpo7z4PXjxwWaOhW8MVYMzhg1DPaCr3uWJAjJDHaJOA8jxj
	 8Gl93td1MAoINVgUxB7vaiqM7hAejOLXawRVP5UlXIZMj7JB2wt2S0bG2/zXSiAgo4Lqx
	 KqG4kzmleXQ7eWi4U4tszF4ZZoc/qy21HCmaTBU1NpVS6Vig77q8ZMSY565irEwG/QEQr
	 qxtu/tCvOqkwxea678ozSIjk+0yg+zUK5SlSMAs10d7bNnapUNmiauiCO1HHxOVyrAoqq
	 0iBvDQllDC3Onp+QwRUAF38UCO4Q7AJud4/ccoOpswXWmvvQU5bi3BzDpA9mo3PVDTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=RLyUyhvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.102
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022102.outbound.protection.outlook.com [40.107.75.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2F7606A331;
	Fri, 11 Dec 2026 08:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2F7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=RLyUyhvD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T9J6mYw+eOcMQ2GMlYrHgnNk1+w43zRjuy6VJRsX1jT8sVRE9L4/KSN5Nk4tJbevIV8VnOfGZMtnHjfwJT1jrk8R5KdBE9MxYodyqE7XsEmSYnpqcen/nE32mR5GRQvaqAMyxH6+LoeVabgepJxf9w/cEvov7OxH7QGzO17fR0+tbo6pxkDWRBor8PV/l1kpXxi84bNkebJlBXLG58QCI8yHzk4XibCjCVh9WC2KU//wjaRzgjAxrrJg0vI21ZTMcuGSu3aYNr+wQHBw8SH5P75Ee03v6uKFAisOLpiWAjzk85nVlMsvn32mbuN76Nz6G5inemxOtoUX6QIXQYHnpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BBqFMp6Sc9cViZLtzqBdVV/BaVfvL8P/L5VtLLr/UgI=;
 b=xeSouAzemRR1vMOue0hWVBG5N/hoVYv9GBEB9OfZWoZaKx3hK/kUdBzrt/vWgKYvSvyv7lcWDwJ2zdm/c/91IgdKlWkVR2TSkSc/p++syBMT620Kcj5S6PTKgZ9Bbj+m6WzaknScNt++25Hs2/LvNNJTXefNmEkEqxCUMyge919LLodxlTK2MCY5/WwNRRKgegk8+UcBbJ2avONN8EN5JpTK+yzATkpEhXqxJZFXg3MbpbDq9Qpig3Mnr5CkYqKYDgTId0+B/ACIiKTu83Mlv+/M9IR4anLU2LqtikAZqWVF819d+JIQZS+cF5zVDBhRi63u6vpuguw8QWnr6X9TKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BBqFMp6Sc9cViZLtzqBdVV/BaVfvL8P/L5VtLLr/UgI=;
 b=RLyUyhvDXhnQ+iTn3F1otlA7g/Fkoethpx2NzCZyOrWvOAOSBPniLBHIGGclJGMmXX6Buwm8ZEk+lJimcZVel8Xc3Bs8dd1i5m2xRISZN0zCo1Rj0loUdnFZE0hsTDpUFdxYBMh2RrDxUrOKjE6j9VKmyxIc8NUqlfGjHpHmL/oAea5VerlZ0yCrskT6wu8WeJjUBhzywetObzYsHm7Ez0s1ZHwkMrRhVV9wpXKz4XALvrLDXL8h722kAUornczFHePUPDiz6FUc9nqWZZw64fIZ4YTcIVKhXU+/libnu2CzaFL5aL+YzPOvSdNRXmf+IlDq6m2tDwNzUvfJtlh6QQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUZPR03MB9566.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 08:27:30 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:27:30 +0000
Message-ID: <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
Date: Fri, 11 Dec 2026 16:27:27 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0001.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::13) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUZPR03MB9566:EE_
X-MS-PublicTrafficType: Email
client-request-id: d8fc2b36-f8f4-46f3-93e3-ad2cde78d229
request-id: ea497e0a-0d76-41b1-aa04-08df57609898
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|261026140227099003|10067099003|261021123027099003|261009223027099003|261022075727099003|261102123227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102130727099003|22082099003|18002099003|56012099006|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	J5nW4cQbKDCgQNCZDckWYXeMXDft0Uks39eAWuwH9gPAIUIzaCbeb7l8+aozJU3SbVccyN7FFcYav1VMo3G5rAxZbCi+9zI6rQ7IDyCaYQUaTEh5RzZNA13GJfV7AqxSGJZBLiMdXxxtdS9dE4BJG37MVLXtmsFFpTdKn2KgM6BooOUjc6ViO5k9w5CoZVPMpFcPBYJyhcj/X5KNONbZ0KPpEogimd55U3EUOqSsibD4Vw3i0aG2+3NTJnnQJgnpwVY4zUbAda9sQUxqktxM+hsrLIKHAdeqJRGNEoX5dtEx89Bq9SEcNXne9BOx8dEKBufomscbNrVXdHVqJ+ayUGcMqj15VZRzePxwD6SiWQfrQ/bNL7rEdw1OfzwOvWO3i79R29Le+0Ouj5m4LV72EiSbrQuxyWrLxrWNrpGhwCPruRb8kGTOQ5LaL9nKQyXfC6kT1/cqlTi4OpbbVerSGoRoXlwDD5wqQ3QsClNP0a7RW5lo6QKHT9hwxWDNX3gED+/e253pOiVWxH+NsMJeNnEBKjwiT0BFbNeOXrGFbjRNLn0LLEbJ/ecy1/9KGTuT8X81vJ7ZUKJDo/OxhGdgJaCWsq9CpJVc4cFlm4uN5LLoPO4Erm9RJhAMJiwgfP7y
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(261026140227099003)(10067099003)(261021123027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102130727099003)(22082099003)(18002099003)(56012099006)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VnZmT3ZqK1NnLzFpSURzU3JxQWtIZDRGMFg1bXR4VXVlMWtxQWRmMkthNzFK?=
 =?utf-8?B?VG93S3FxTVhQWlMrcENQOU1CZDd2aXlWM05qcEwvU3NRRjc1UkxJNmlyTmh2?=
 =?utf-8?B?ZkFVbnd6N1FMU1EyMDlvcU9WRnNoeWtFWTBPQ25rNThFMGtNNEFrL2haMTR0?=
 =?utf-8?B?d2NSbE1pU3dxbzJSeHYwOXNRMW9IZWFoS0Z1LzBMZDZQRnFVSDBUeDVnUklh?=
 =?utf-8?B?SUhvUWM2bTdFYmhpc25GWE1vb1ZoZkRQOW9uTnF5eWhyWStOUm4yL1BBM1Fq?=
 =?utf-8?B?Tm1GaHpmRlVkNll2K2FKbXZHV2tGUHhsUzVJL3BSbFIrOWQwNkV1QUZsanA5?=
 =?utf-8?B?YjdWUTE0emVmOVE2eTcvMi9DcmoyWjRuZGZzdytVbUEwcDJKUk5aL1M5MzFU?=
 =?utf-8?B?aFhrWkhxM21xdnBaeE9PRVQ5bGExK2Z2cEs0K3RoVzR2YTJnMnlGcFQwUUJ3?=
 =?utf-8?B?cVVwc3d0cG8yd1R4WnZ2NUlZazVFeWxzanltUVE3SzRSU1dBUTRxWDFVa2NI?=
 =?utf-8?B?UFd0SXZ0aXZ6Ulc5LzA2NWkyZllKUGVKVlFFclVaSWh5WHBWaUhwdU5HaGRm?=
 =?utf-8?B?RHdVcUZKZno2aU02MDlVYlV2UnFEUVorclp2akxNeGVvYjliVjhYZnRnQktt?=
 =?utf-8?B?VUkyME94TkpZRHhjTmpkRmJhL1kzdjBNSkxZTDRpWXFkVzlGQU55ZjF3U1M5?=
 =?utf-8?B?aldjN1dWcmxscWwzRllFWllpekQ5Vi8rL2k0M0g2bjhFZ0JVTS91Rk50azlO?=
 =?utf-8?B?NURrUS9QMnF1WDFUNTM1MC9mdXlJZkl5VjV4K3E5ZStKaHRqRlhtMDdkVkJu?=
 =?utf-8?B?MjVjcEsyTmR2MGNBREl5SW5VVTkzK1BuNjd2RVZrZVptOU9xRTBNUWl2aEhm?=
 =?utf-8?B?akdKc0FoR09wSFg1bnlTVk04TVAyMVlYTGZaTlR5QStNdUZpRWZtMGdjNzdV?=
 =?utf-8?B?SnpCSTNtVjE0T3UzMEkyZkt4enlpUU91dXB4ZjQrZDZscGJJdVNLcG9neisr?=
 =?utf-8?B?TkZWeHdEeDdjUEVFSGJ5SVBFRlIzRjNmb29RYk1RdVV2L0ZpdWQweGpoVGkx?=
 =?utf-8?B?eWN4S0o5MUJRRmR5MHZqT0V3UXRFQXMrdWM2SWpNTm9PTVB6VnVqWjFlWGg1?=
 =?utf-8?B?TkFBUktLc2tIVDB6UHhJRVdSS0FaNGNOaXEzRlo5RUtYczZzS3ZVQnc3Ri9U?=
 =?utf-8?B?UnpWSkxFVUQ0c1l5MnlNV3Q4eVFUOG9NR0xDMHdjenB4VkV0djI4L1NGQjR2?=
 =?utf-8?B?LzZab1MvTkRIQStiNHpHMG1aMnNQVm1kMEZCQXZxcmcvRTVZQTVmRWJZTVlV?=
 =?utf-8?B?QkdIQ3RVV25YQUpoSG8xRkdtZk4ydlBIcGhEWDRtSVF3c2E0WmZWT0pDSWhR?=
 =?utf-8?B?RVQ1cVZ1aFpCcG5kUDFIeEgvNjcybEYzaE9Rbi80Mmsxdkt0SnlBSzA4N2Iv?=
 =?utf-8?B?UDhPN1g0bUFRcWFESHZMeFJ6dEZLSGJvN2YrWG9iY1JsK1lNRnJya2l3Mi9Z?=
 =?utf-8?B?UVpqYVVjQmE1ZFBOazJ6bWk5empzZGlRL3Yza2VYTld5OWE2NHJ5STRvL3Za?=
 =?utf-8?B?YWdkTmdVdWdNZEJMaFVpSGVaN2daVHV0eTZlSHhaZFh1dTVLQllia3pTRW9v?=
 =?utf-8?B?ay9TSzdkZmZUWEdjYzhpdmtZLzYzSGpGYnBZOUdtRWtmZGxvK0FzK0oxZ0sx?=
 =?utf-8?B?c0JBNjR0S0J3MGFWRXFqSE56WE1rRG1XOXNrYURaQWJIQWtPRFBhQTJ2SVc4?=
 =?utf-8?B?TWJBWnl0ak1iSE1GandVbHNQWnhkOFBSSW11NHNWczdxSklMWUZGajBWMFJq?=
 =?utf-8?B?YXRPdkJmOVFRdDI3dFZpUEg2dkU2WEdXZEUxNUFZTW53TCtKWjJZZWNId3No?=
 =?utf-8?B?YTZLa3R4QUcxWG45U3RSS1Q1WFBSMllWeXlPSjRNcE1TOTRmek9aWXFBZkIv?=
 =?utf-8?B?NVFzeDlpbTBYSnJ1ZDNPSkQyMHVpY01nZm81eWpQQnZJdnZ3RFVyYXY0Skdu?=
 =?utf-8?B?RStDcTFPV1hJVUJ4R0YrL2JjRkFpRTY0dnVQZEJBQXFWcU9SL3ZGTDN6emkx?=
 =?utf-8?B?dHpRS1BZRFkzTVJUWVZVT3JPa0NoNEFiU3ZlTlVQdkluNWlPQnRTTm1GVEYv?=
 =?utf-8?B?S0JhZHVNaFhoTVNYblN4cmt5alJRTjlEQldzYTlVRG93ckQ0aFdZeHNMNjdm?=
 =?utf-8?B?R0xIYzBmc2lHSkRtenVFNzRlRFJxbWJnbEtETmdpd2xHNXhSbklOcFdldjhU?=
 =?utf-8?B?dmx5Z3R4bmg5SkkwZDJKaVJjK2Y4VlFjQmZ5VFEwYkV1ZkY1RmlNRmZGdUxj?=
 =?utf-8?B?ZDVxRmhSZUNyTWRWT3E1N0JyR0FhbjRBTERyTm1XRXpXejB4a3ZZZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea497e0a-0d76-41b1-aa04-08df57609898
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:27:29.9989
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rVbLu+vm+X3fYqSO0HJFI50Gjx0Zl1jJUqt2Lv6qjPWSqHOfoMObZi6X5u8Khhzz3oWL7oFeYCf86cCENLBJ2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9566

Hi Zhongqiu,

On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问 
> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很重要]
> 
> [ EXTERNAL EMAIL ]
> 
> Hi Chuan,
> 
> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>> From: Chuan Liu <chuan.liu@amlogic.com>
>>
>> The OPP core supports configuring multiple clocks through the
>> config_clks callback. However, frequency-based OPP lookup and
>> initial current OPP detection still assume a single clock in
>> some paths.
>>
>> For multi-clock OPP tables, use the first clock as the primary
>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>> helpers unchanged, and use indexed lookup for initial current OPP
>> detection.
>>
>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>> This is needed by users such as CPUFreq table initialization
>> and Energy Model registration, which use this API without an
>> explicit clock index.
>>
>> The primary clock is used only to identify the target OPP.
>> The OPP configuration callback remains responsible for applying
>> all clocks associated with the selected OPP.
>>
>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>> ---
>>   drivers/opp/core.c | 18 +++++++++++++++---
>>   drivers/opp/opp.h  |  3 ++-
>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>> index 4ccce7b6afcb..69a872522da4 100644
>> --- a/drivers/opp/core.c
>> +++ b/drivers/opp/core.c
>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp 
>> *_find_freq_ceil(struct opp_table *opp_table,
>>                                       assert_single_clk);
>>   }
>>
>> +static noinline struct dev_pm_opp *
>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long 
>> *freq,
>> +                     u32 index)
>> +{
>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true, 
>> _read_freq,
>> +                                     assert_clk_index);
>> +}
>> +
>>   /**
>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>    * @dev:    device for which we do this operation
>>    * @freq:   Start frequency
>>    *
>>    * Search for the matching ceil *available* OPP from a starting freq
>> - * for a device.
>> + * for a device. For multi-clock OPP tables, the primary clock is used
>> + * for frequency-based lookup.
>>    *
>>    * Return: matching *opp and refreshes *freq accordingly, else returns
>>    * ERR_PTR in case of error and should be handled using IS_ERR. 
>> Error return
>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp 
>> *_find_freq_ceil(struct opp_table *opp_table,
>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>                                            unsigned long *freq)
>>   {
>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>> assert_single_clk);
>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>> assert_clk_index);
> 
> With only this patch applied, a platform that sets up a multi-clock CPU
> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
> set_target() to dev_pm_opp_set_opp() for such tables.

Are you suggesting that replacing assert_single_clk() with 
assert_clk_index() could trigger the oops related to clk_round_rate()?

I don't think these two are related. In fact, the oops you mentioned is 
one of the issues I am trying to address with this series. When 
cpufreq-dt is extended to support multi-clock OPP tables, registering 
the Energy Model can hit the existing single-clock restriction in this 
lookup path. This change allows the lookup to use clock index 0, which 
is the primary clock, and avoids that failure.

Viresh also reviewed this change earlier and considered the risk 
relatively low [1] (PS: If my understanding is correct).

As mentioned in the cover-letter, I was not particularly keen on 
modifying this part of the OPP core either. However, without this 
change, cpufreq cannot register the Energy Model for multi-clock OPP 
tables. I therefore decided to make this targeted change rather than let 
the issue spread into more places in the OPP core.

[1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/

> 
> Documentation/process/submitting-patches.rst asks that "the kernel
> builds and runs properly after each patch in the series".

Thanks for the reminder.

> 
> 
>>   }
>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>
>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device 
>> *dev, struct opp_table *opp_table)
>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>       unsigned long freq;
>>
>> -     if (!IS_ERR(opp_table->clk)) {
>> +     if (opp_table->clk_count > 1) {
>> +             freq = clk_get_rate(opp_table->clks[0]);
>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>> +     } else if (!IS_ERR(opp_table->clk)) {
>>               freq = clk_get_rate(opp_table->clk);
>>               opp = _find_freq_ceil(opp_table, &freq);
>>       }
>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>> index 9eba63e01a9e..59f6df40e2de 100644
>> --- a/drivers/opp/opp.h
>> +++ b/drivers/opp/opp.h
>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>    * @supported_hw_count: Number of elements in supported_hw array.
>>    * @prop_name: A name to postfix to many DT properties, while 
>> parsing them.
>>    * @config_clks: Platform specific config_clks() callback.
>> - * @clks: Device's clock handles, for multiple clocks.
>> + * @clks: Device's clock handles, for multiple clocks. The first 
>> clock is
>> + *        used as the primary clock for frequency-based OPP lookup
>>    * @clk: Device's clock handle, for single clock.
>>    * @clk_count: Number of clocks.
>>    * @config_regulators: Platform specific config_regulators() callback.
>>
> 
> 
> -- 
> Thx and BRs,
> Zhongqiu Han

-- 
Best regards,
Chuan

