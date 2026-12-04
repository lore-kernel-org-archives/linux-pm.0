Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.125
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368457;
	b=GtCvkdxTlANGWHvlTtFp8pgRkk3VYahP487eIunptLS0yTj+Aq2dqdzg3WhKJ/DRMFZS
	 10fRG1RacO3SG9xpbOnd+wb3dypOm3T1KI77ig4xVrq+0eGo70cwWLkpr2quxXchQHxI0
	 F+P9oFXtNNee5ciDjHGM1Zaxi+PgHCsWFRSe/N1dZtW+SLruzRyR4p7rMtPplVoTinc5F
	 CCe/XM2tx8mluEbhCM7KvVRT7PnH6Rh1HJv4U0QEQmyIjxXt9VinUx+2r67Q24y8iuf1/
	 igsOUkKMmP5kCVUEiin7xDuOFxZT4ZX4Ad5vmOjYJu5PeCRX7npCJx7nvTQPdkNPqKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368457;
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
	bh=XW4itwVtRWqDmHBq7vwDCTFiRBKZ9zY9j8eGwP+lVx0=;
	b=aH2iHaFJoGk1O4Fsa5/lCjgkGW9d/7jX5ySjmqoFdtEX29saeIFiy4LJTrSqPW1ROUTc
	 Q1hTyhJxV+TRs+Cat00ky5JqHi3G8Z2sbiDZ5r9FhMjmotJiU1ax9SKHbMyvUUizeYcuh
	 ksvSrB7vjX+z6vk8zqP3XSSbaXpT8ju41hA8GhRll3Jz/dQ1BE71jRcB+GuSr/eZ6U0dF
	 OcYfOeAB99M2IVxOqB/K94suaUURG53so8m7sHvYlNhK2q53Eu2MxpUihhEmrszLSDmD5
	 VYzHPn/EaAiuDNRIPxJ4v+i0AVVfwIQSxzdNan0gHBHZ+FhULb95978egIaRG/eY8kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=jTeLiCYP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.125
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022125.outbound.protection.outlook.com [52.101.126.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19EB606A32D;
	Fri,  4 Dec 2026 07:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=jTeLiCYP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=st8urLdMhUOT5O8zCfn4mvc8LSUiVsefHEhWSxPF6i5qahNQywpOo2iQmiFdJtr9HigLHmylZMX4AU8U06uC+VLF1ogLltCNHMsEeZ1riq5BEt/3iyvtpXFLuR5b8QN/q8rlYdOJgZFB9N29b/qm4IP/l42FSzFOSV4Q0ZWn5biPKoRKz7jWuRY1/hG5YzfGUlBnnve7jIGqcjdNip/lzwDvB913bQXS/pFA7daH63rOmcbVsINOHJNUhylstuO0VQ6hg8ApbFioPmcST9zXMkM6m+bt6Wg9H8aykhQQf0K2jbHGOcpGbZ2B9pQaKY3NZPeIM+mVyQBqxNHz2uCXqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XW4itwVtRWqDmHBq7vwDCTFiRBKZ9zY9j8eGwP+lVx0=;
 b=gYW5GJbYolInMx6cX12Azj/8kqYAEJMh3G+MTLKevT8grBUD2PTfGDc2TCco07AAZKCjNgFKE+2KTItgOIWv0Cz4bu69RKsG6AJImPmWzc6Attvsqk9W9WIjH2TnnKBhmNQmfxgXrH1MBVckEdTQMcInluUEBqcVh4rvQ9YSBbyWz8ioK9Lw0JpchrwKBDgK3Jreq255mmsbmyVt00rX9nbUisDN9EQKf1QRR5sUwHU7+cZQaxNNrp4//cyvJ12MWma+lfMeWN98mWhI6c20wFAWiad8MTAuU94loRcfJg6iRdJtruCcn8yABsb7XwKN1Cu9QNtcNRx+T19xz/yTDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XW4itwVtRWqDmHBq7vwDCTFiRBKZ9zY9j8eGwP+lVx0=;
 b=jTeLiCYPcAwsvE+JJpUaCD++xz4m1mC/Q0vEmHWitlfKlPJrM2mtsyqSWDCOp1+x+pkbNVbq6hZnpIS3JZgud9heXDp1MNlSojr7qKLtwTixRqIR23jcH7n/r1rD0kgimp4bLt9HKsoEPpVYLZUVfwCquV4beStSDTAlOK3BYbeNCkhMxAIxghr2UG1IIn7KQ6B/lojuzgrxtSN39wJKomLU49WDdPqIuHlXR6AdhR+jk+NQJPQqy6lPNHm/ufQ2orezz1Z17YqkDhqbydMyMahuj8yXY06/4sAco/3XDlKSQ9J4aBp5ngoDGRFpZ4Cvb7b7aWG59S4jvzYPL4qEag==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SEZPR03MB8122.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 07:14:14 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 07:14:13 +0000
Message-ID: <d162aba9-9f42-43c5-9eef-72cdde5732b8@amlogic.com>
Date: Fri, 4 Dec 2026 15:14:06 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, kelvin.zhang@amlogic.com,
 Xianwei Zhao <xianwei.zhao@amlogic.com>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
 <axFFEsXCqN0JyPPF@vireshk-B250M-D3H>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <axFFEsXCqN0JyPPF@vireshk-B250M-D3H>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0012.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::17) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SEZPR03MB8122:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37667a0c-9310-4ddb-b5b9-e24438dc756b
request-id: a08adc55-0d83-427a-7ba8-08df51d6335f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|4143699003|11063799006|6133799003|261009220027099003|261009221227099003|261009223027099003|18002099003|22082099003|3023799007|261009221727099003|261009223327099003|261028144727099003|261026140227099003|56012099006|261026130827099003|261022105027099003|261021130227099003|10067099003|261026121527099003|261021135927099003|261022113327099003|261021123027099003|261022115727099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0kSNVQSQjRCj/SpNpGApUijrOBuat37MsSb8WCAEbtd4wgCziA1iXmqyzHieeYEjTYxpC7icOeCUTMgXTLcMkOw7Sbqj7qn2PO4+BImTDPr1MWkN2MF87UgTDdCAlcQH48ebwUR0GBYuABfHWNLCnWVn/gK5HKTEpkzCPRozJlDgnqMyw7w/dZTH4VVVlpff5Bi+Jb0fX/ueNP5s3BxFXkQOdCWPbhvHyET6GTQZn4jvV7et3Z0cgJDs7kIKCmgltVJO9T9nUL6RLA/PtAOqoGijmCILT7EqeAS1DXCWaNSa4tVFS28A0W3oOEWsz08kuzjsOp+RRVYsCbA2GbK3qYY3vjlI0VQRN71/PS+2yxTVxMTWYJyiOZgONlZzFAcgU8s1neL2rRi1RyaC+ONVLEYvJzSMB6EhYk12H8gX7dO6mgg60pGR3nhn78CmiXyzRx6kA6Kc4faKjT+ocgghM2QEs5FPS3KGj6wtaoB6Kb3XvIMaxVr6PO34Zhbpjs1xPEBcJMnGlP/2eeIwr48yDEZAFEbC3w2GI0tEXapiiGJ43Om6vDBBrK/eih/xWna9a6NyYZL+dkWjvKgsS6oKfdDO9cUtXzqe5dc8Wm+SBMny9GvaTHpxrm+EMZYDhOPIs5cuXfACirCX6oUIfuMmMo8Ome3jug6M2PmQ6tBP5BQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(261009220027099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(261009221727099003)(261009223327099003)(261028144727099003)(261026140227099003)(56012099006)(261026130827099003)(261022105027099003)(261021130227099003)(10067099003)(261026121527099003)(261021135927099003)(261022113327099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW5EMXFwekhZNk5XZmh0a1pmSWpPQXRsMytPWTBQS3l1REFOcmEzbUl3MW1O?=
 =?utf-8?B?QTFvZWF0aEVKcTFESjBoNTc3SXBSMlExVkdzNDhTVFlvWDF1K290OWpFdUJr?=
 =?utf-8?B?MVBDL0U3NjR1Nktvc1JObDRHZWlrVDRWVFJTL3htMmZoTVpaZ0dUOFgrOTkx?=
 =?utf-8?B?RWx4czRCUFpuLy9nZFQ1cEtBankxUUROZ1llTXJpMGsvTUw2dmNab1VFcUFz?=
 =?utf-8?B?Vko0RVVFZWZCazZYMzg5QU5vUEEyMWMrMWROcjZyQzdmdHROVFlrQi9zRUpP?=
 =?utf-8?B?d3hMUjBtSkVPWHU1Y1pwU2JQRGlRemQyVjRUMUNOV1dDOHBFeklFNUtyZnhT?=
 =?utf-8?B?Vjl3UTVoQ1NRWnp5UEVWZS9aSVB6VzBXOUNVR25WT1paaUJZTUppUEJJRjdW?=
 =?utf-8?B?MnRxOXE5MXR3bmRKVzNENUt4MStvZHJlSXJ4ODU0aVdIMmlCVjJEYzNUVHVI?=
 =?utf-8?B?WGxFUFVsNVlWRmxhTzBBOGhVZnd1d24xZVRFVUhCT2dON2pPNlo0Mkk5YkNX?=
 =?utf-8?B?VVR4SnRKek4vcTlZak9tUU9jcjdxZTZyZnMxVE4vc0FGekRHV3M4SlhhTUE2?=
 =?utf-8?B?SnBSbVlydWd5UmxoU3FqQS9hd2VTYUNsQWw2MFVha1VZV0wweXR0cmpKdnNn?=
 =?utf-8?B?cjA4TFlrUnpzckpZUHQwWHBZL2hSSlZyNkNiLzM2Z2tHakQzNUdSbkg3dkQ1?=
 =?utf-8?B?MXk1bDBGMlVVa2R6ZTZkNWxQZGM3VEtnZmFqRHlWRWd1NzdMeVQ3bk5FSnc2?=
 =?utf-8?B?OTBRTVRnOUIwdE5MZy9hZW9mOHJRUjZsNHFldVJVT3AxaGYyVWF2T3RIK3Jx?=
 =?utf-8?B?QndxN3QwOFlMMUNoQ3NaOW5sa05kVGZ6RUlCNDBtRzRQSDI3d215YVYwZXJU?=
 =?utf-8?B?dWUyZDVpUXJHNHZ6aFJWMU5LZHloQS9EL1NSYisxQ2JyUUplZExtY3ExOTFF?=
 =?utf-8?B?KytScnh2T3Jlcjh2NUJvUjROdDdRYkF1VnJYVzVnZ05Pd2RQVXo3Vk9majMy?=
 =?utf-8?B?d1FwWHdGTFpZdkQwWFZyUkNkbWpBVEQ4RERsN0FHRjRnUTBpaWxOcWRUVUp0?=
 =?utf-8?B?cjFzazJMUGdZM1d6cnJ5a2JWUUQ4Mzhqdm5FNXNUSndNU3lJRmdBaGZKVTll?=
 =?utf-8?B?TFFFNEROSld6RzFmaDBlNGUrcjV5N2pWZ2VFWjZJMDgvRmpPaXAySmMzeUZu?=
 =?utf-8?B?RmV0UklFUEFsWm1jNFFKUWxYYW9YTUdrNnFHMkhmWnJoZ2ZTeFpXemhNUEZn?=
 =?utf-8?B?clc1SGJQbCtMcGlMRWUrWmozZFl0SjRvSjZEQ1haK3N5b21jclZZWG9xdHFn?=
 =?utf-8?B?T0FCSWI4YW5LQVhRbTY4VjQ4b0J1UnJkMk5vOXZFSmc3YXdNUzVoUGdoQVIz?=
 =?utf-8?B?eHlOK25VVmdDaWNBekpCdXV2dEQ1NEFXWVlsbU9PekpNYTN2WDZpSEk2Zmha?=
 =?utf-8?B?eWcrWVlNYnZWbUhhM1E1dmlZK1JqbGZXMDZvQ3FCQ0dJbDZ0M21lSlFET1Nm?=
 =?utf-8?B?NXg3OFVRWWkrRElEV3Q5SzVQdklYb3Z0d3VUSGFKVUI2cVM4bDB4U0EvWk1M?=
 =?utf-8?B?VlZkbzF6Z3k2QlRpNE0wc3JIQTc5M3lldWRlcDEyajNpOUtXZ2w4ejZSa1Uy?=
 =?utf-8?B?WkVWQ1NFL3RWNWYzNSthUTN4TllYRXF2WFVoeDhpc2RHNnh3QUlwek5Jczk4?=
 =?utf-8?B?bjBFSnIvc21VYytXK3E4OWtGOUpRZHI5a1h4NXRwbVZ5bnRCSi9ZVVg2c1J6?=
 =?utf-8?B?N3UwUzBBSzFaZFkwY1FEUUYwcTQ3S3pubW5BOFlrQm9YWHZadElEN1NvaTh0?=
 =?utf-8?B?T2RZYUhzZjVCYmU1K1p1cGdqbXVucG5oT2FlRTJSYUhvMStuUERVVTY2ZWwy?=
 =?utf-8?B?VWhnekxNTWt3a3EySU9KaGg3UlJKTG44V2tsK3FXMUxpYWtMQitrUGh2YkJy?=
 =?utf-8?B?NDAyV3RZQnV1QnJWazhxaGpoVWw1Tk1ZSkVlRjZteHdzNW5IbWVtTDFJZUpi?=
 =?utf-8?B?MmJpeGx1aWRMdnVqUFlDOVJVaWFIMGw4L2ErMEgyT1RiK2J6OGo0WmRMWFRj?=
 =?utf-8?B?d3htY2hCamFlS2RuRG9mMlVndkk3dW5BMjk5MDFBSVlnS3JXbktCV1NVaFV3?=
 =?utf-8?B?WlZrTGhMaFhuU3JwQ1hUc1NuelBKRXpFSWNXWi9nelBJTllUM0JJajlJWmVm?=
 =?utf-8?B?VFE4MldoQXE1dmg0b3NRSlV2NlVUS3NJdlZlcyswejZhSGRva3l6MDRaUWsz?=
 =?utf-8?B?di9ON2VnaXNBS1JQNkp6YjFVRC9NZFlOWHZoOGNxZEN1WExZa0NZVlJISEV1?=
 =?utf-8?B?Z2dXNUFaR0hBV0U3Y2J6a2dGc2ludHVBZGxLQTZFcVNtN2Y0K0ZCUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a08adc55-0d83-427a-7ba8-08df51d6335f
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:14:13.8171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NF3IzXxQZ++luVLU9jnFp8SGzQQSLZRj8gOrTKTVCRzQpq4kbE2eij6fBnMrTZWQKqy/YnbNroVxcEdyDXjC6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8122

Hi Viresh,

Thanks for the clarification.

On 12/3/2026 6:31 PM, Viresh Kumar wrote:
> [ EXTERNAL EMAIL ]
> 
> On 01-12-26, 21:01, Chuan Liu wrote:
>> OPP core uses opp_table->clk as the primary clock in several paths, e.g.:
>>
>>    dev_pm_opp_set_rate()
> 
> Right and using the simple set-rate routine for a multi-clock device is
> incorrect.

I fully understand that this is not a good approach and this 
modification breaks the previous boundary between single-clk and multi-clk.

> We need a different routine for that. Keeping clk as Error in that
> case is the right thing to do.. We only agreed to change the assert, as
> single-clk assert == clk[0] assert (as index sent is 0 in those cases)..

I think we should keep the existing single-clock OPP APIs unchanged and 
introduce indexed variants, this will also keep the assert_single_clk() 
in the function that supports single-clk, for example:

   - dev_pm_opp_init_cpufreq_table_indexed()
   - dev_pm_opp_set_rate_indexed()

The idea is to let cpufreq-dt specify a primary clock index for OPP 
lookup and frequency selection, while the OPP core's config_clks() 
callback continues to configure all clocks associated with the selected OPP.

One detail is that the OPP core has different clock initialization 
paths. In the default single-clock path, opp_table->clk is populated 
without necessarily having opp_table->clks[] available. Therefore, 
simply making the existing APIs wrappers around the indexed variants 
(using index 0) may not preserve the existing behavior.

To handle this, cpufreq_dt_platform_data could provide a 
*primary_clk_index* and a *have_multi_clk* flag. cpufreq-dt would use 
the existing APIs for single-clock platforms and the indexed variants 
only when multi-clock support is enabled. This would avoid changing the 
existing single-clock API semantics, for example:

@@ -53,7 +53,10 @@ static int set_target(struct cpufreq_policy *policy, 
unsigned int index)
         struct private_data *priv = policy->driver_data;
         unsigned long freq = policy->freq_table[index].frequency;

-       return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
+       if (!data->have_multi_clk)
+               return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
+       else
+               return dev_pm_opp_set_rate_indexed(priv->cpu_dev, freq * 
1000, data->primary_clk_index);

Would you consider this approach acceptable? If not, I'd appreciate your 
suggestion on how best to support this use case without weakening the 
existing single-clock restrictions.

> 
> I thought your code worked fine with just that change.

Sorry, I didn't bring this up for your opinion in the previous thread.

> 
> --
> viresh

More generally, I think supporting multiple clocks in cpufreq-dt is 
becoming increasingly important. It already supports multiple 
regulators, and as SoCs adopt finer-grained clock and voltage control to 
optimize CPU dynamic power, coordinated scaling of multiple clocks will 
become more common. Supporting multiple clocks would therefore be a 
natural extension of cpufreq-dt.

-- 
Best regards,
Chuan

