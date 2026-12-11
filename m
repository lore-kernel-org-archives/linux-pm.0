Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960273;
	b=15DWePevrphW1oW9twlTohWFZvDpYRxPK8j4VcFw7HlvF1ut50NX3hXZJZ3237hfLWqG
	 egIoegNy2n8NVkfPeRBMsBdMtx8qWRUyvigqcpFt++5K9uhbdcreaAw/iYoSPLOs3L/l/
	 GMhZIjGizumFLq1W4yhVvKmxwxIsaVGLmt4IDfBPWpXOivNEEZcm+bh//UgeuZHr6/pSz
	 00wHDfQ7rtwTNHF5cIO+5Ae4HEuvbUvApt0y9eqmIb2PWFiOxRU9+fT1qhRNf0jRXKi4U
	 coQwcRTVee2DQM9gLjtcvHSnWOI5heFsK9lGz1I9GXeUNLbQfKFvmXBQPNCbxnHeL5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960273;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=yUBIjiMVktuMGCX7WgWdp2KqNstiEwW2jjBueGm2lkY=;
	b=W0EQsmGas+vki72Kj+hwcovPcJs0vMF5N/EAXPE/xccL+OeZGECXsz51A1/V52+Mnnoq
	 czD/psNBUjEQusKl2AprZbRy4zGQ8WcMfVgTJnhMCCNOhWqEDAFYWUXoWqcZU6Pn3EZh7
	 3wpALBduaCuaSUxC5VYOs75WEg5VlGV6QuXSI/kUzZWz4erhHPTHHkna6TFhKNW2nVlMr
	 RW5nFn6EqNNfCk8hGiUXq3a2XNdetHvttbHaxy6beC9DG9dJdS9ET+Lwn34oIJr7bkblN
	 zebnHZJQJ0aVcVdBO2HYAWF4WSFUfrTsdAiF2eH61VryGNYqsvMLuT47CAfDBEKYGJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=kDy2vKma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.100
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022100.outbound.protection.outlook.com [40.107.75.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F96606A31A;
	Fri, 11 Dec 2026 03:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=kDy2vKma
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vTvRFmOLJ7uxSvMrNhl8vQdgOxwLcex118xcRur90ysgYe0/MExgVClktEP0eGXvOegOvas9oSWEWoeN65SdQpbSCWV4HRcWI1qkke6XqDAGPCVXLCc9t5hSt+Keex+jQ9jlaR3v1Tu/Jq32d5Tvw4DIf0prMp9FjBJ2nMKzL9mEH63uNsZuvI+V1R5gIWtLB7ykkhyRdT70z716TITYaoGqh65MucXdvsRISoZ+nwlCXDSSoeakzf179KwDtA4UtEErX5Ijr5UrEGJ0FnTUnh2tB7woUFXuteJO/z3DRyKZJzDJ9lqMQosvPcBQo5z4YzqwwQ5V4OEY3DEfzuT+PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yUBIjiMVktuMGCX7WgWdp2KqNstiEwW2jjBueGm2lkY=;
 b=m+N0DPYmu0y88QlFBoJx7qNQiFbLoyaDEZ76SasOH0x79r9EieQMHj4JA1tREkStYX+jguxqslBpVlUyu8CYLlR7LrTDRCu1p1wt+7sKtorVgEP8R0k7nyywaOmklDWKZU3b/ZpRVO+cmQfgbQQDX2R6+FKpHldhI/dR7EL7eyWKbzaw3KOz7xUzvQY39PPHapP/TzR5DT9sOMs4gZ9aaD+4Iz1mOW6G8TqZ3Wu+7ITT3sLXu5+uV2X99ABwhyfSpPeL49kNbwmd187xoTRaahAzIWYsKEk/kyh4e5OgFF9L8EYFYnwyvWaGyzosEwVh8g4CzPt9Mz9XnZUUleGJrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yUBIjiMVktuMGCX7WgWdp2KqNstiEwW2jjBueGm2lkY=;
 b=kDy2vKmaM255gVOIk5bM0wm0MMQN8FzC13YM0OIEJznguv1FYXU1IVxNj+/39PJHgq2BVzNC8QT9htb/ouOKWVX0v5kgX3KgLHWxxWvBePkM2cjI9VwslcPeaBsONpFjMtgasQWmS8vGt2ZMjOg/Q8m/q8R4eOGz1pjzouf6FcrLk9XJk3JdMNVbI2abKXxaQ/uATv3pyBzmTJQTYARYFTEdBuXeLMGnk4XFZ6+/Af7IRMJT+6pqX2ZOt/FdqIjpcpLGozo8oM0kKpuKwv7OrS35WVAsFmOEk2/X1/Ge5AUottUQ5PEsVouyLsjS/gDPwTe/ZmAv0GhSipGV6qudvw==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by TYSPR03MB7644.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 03:37:49 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:37:48 +0000
Message-ID: <2dae9610-0b8b-402d-b7d5-bba9598ed906@amlogic.com>
Date: Fri, 11 Dec 2026 11:37:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Content-Language: en-US
To: Conor Dooley <conor@kernel.org>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Liming Xue <liming.xue@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
 <20261210-transpose-preachy-279a708743c6@spud>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <20261210-transpose-preachy-279a708743c6@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SL2P216CA0226.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:18::13) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|TYSPR03MB7644:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4a8651c2-dae9-4a29-b969-0c5eeb7c2163
request-id: abba6587-49ba-44c3-3a09-08df57382098
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|18002099003|22082099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|10067099003|261028144727099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	qmY7wpqohIb2yQZjQr2IN+NN6JvPLWIlCH4zpHZgBTQtt3K+02/+TKpzBN0K5CNHKQk6yeBlucZS2a5ywxKuTwaJkvoO2jEmyyT+zaBiT9EspxkfcF96RA0/O50wGIpKvNspdqWPTyXAhiQlLAl85sq0m89/RGEzx/FUMUxEzGvRnplmx7AX9774VVDHYcaC0b3WFe7O+fubRUk3O7vzgCcCJ8uFx7Gc9g/oa7yVOWmSQowiCpkm8uOvjtiM/FLPZWPW1LL+JwmCSeA6PISCKbbUM6YyKVFTu24z/mfvW7EDivnWpzSkLJa2kN+oUGS3nvkAoiZ0I3fE4AwF05BjtWR6J6eFBDnNFhyV6aiEqKiWJT3LHuCHtDt/Q1P381aqea+9TJiqsSAbZ8fTqK53YPB+dt0me8icQrr6eO87t/HZCzXUAzKHjA38ZPxVU0gP/SXjOqgp3HW6prZ+4TrupoB2HxcvyqjliLiuwemzkaG37t2u66TDuvt/Wq9mwThoLJOOZ3EwraEU+eA11sO1hbJfGelGvtFwLfpg6U4fhn76fTCAsqQxlEQJXwJqFQLEYMtH0P8B7lYePFt+4wpfYND1BGsFzdjfy5bDDomkGveIqg9Fy290nnvjKwaK6SNnC61fV7A5M8tK3JBkFMPK2nMJeMgZEhnK1pPkMPZ+ikw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(10067099003)(261028144727099003)(4143699003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHh1L0loYXZqT2Izcld0dE13YS91aDhyck10SnBHakFTZU1zSmNRcXFzV01Y?=
 =?utf-8?B?Z0t0bStwVDBxb0U0eGdlMWlyb1dabHgyd3JnMmVLUWRGMHpZTWw5M3p1WWV2?=
 =?utf-8?B?cnZOenhRNDhrQ0hjaUowYkxBMkQ2RFJMT2hrc2I1TGlrM05OUjZPRi9UZXRD?=
 =?utf-8?B?SHBlNFRLVkthYkRhR3R0V0cyKy9FSVhxTFNKTVNjUkxFVmw2R2hsemlPbzFN?=
 =?utf-8?B?UHhVR05RUHhCemdSdjZmTlhpWk5RS2lzRmIxam83bCttSktpOStjSFVKWUsw?=
 =?utf-8?B?dVl6T0ZYOE9idm8xZjkwcmM4VzcxTlRKdi9ZU2xSbVFKbHJkVEdaNDlEYnNn?=
 =?utf-8?B?UnpDUXlPUFlSekNGZG9vb2dqTjQycnlsd0R2SS9HSklLSTk2c1E3dGsxOXZh?=
 =?utf-8?B?OWFRaWFIYkM1TzRZSXJNMXlqcFpJM3ErVnpzMHFDbUxHOEZ1TTV5NzhTaXlY?=
 =?utf-8?B?d3BmcnRob21rd1FNQStBZlUwbzArS1dMdnhMOUxsVnlNdWlud0VhbENKMU95?=
 =?utf-8?B?VU5iWmkyU2M0eXRkRThzL3NWZnhhVXRtWm1JY3RuZVh2Q2txYTdUcGxjWGVC?=
 =?utf-8?B?S3JIWkRQWHBCd0xYbDk1UmFOamlmQXBIeGN5RzZFL1Y4VnJoM2lmc2Vxa0Rp?=
 =?utf-8?B?cUtENzQ3MnE1MTY0L0V1QXBHZy8xSTloQWJPV0Jvbmw2cmpoaHk3VFd4V1FV?=
 =?utf-8?B?eit0QWdTTHY3dVNISFY4aDh3VTBDVUtVYktoTnk1d2NLcDZrbDZuZGVJaVRO?=
 =?utf-8?B?ek4wU1NobW5ueGJzZ3MwMXhjY3B0Z3IwYUN4QWNsQ2RvLzVKYmZMM2FLSlRG?=
 =?utf-8?B?WTh0UzhxUXYyNkYrb2VpZEs4eVpxanI5OWswMU1vaE9ocFhibmFLclk0bXBx?=
 =?utf-8?B?QzdGaUhCV0IzSjdERFNBNWduNkl2VE1LS3BMOThxNGVFSkJpSFlKTTBSTmk2?=
 =?utf-8?B?ZXBaUkFWUFBzSzFHNVFGcEhDYUVQWWRvK3dzNEpsWkRIL21hUXlkM0V4TllJ?=
 =?utf-8?B?aWpsQkdaTVFSVm5Xd203WnlWVlA3amNnUVo0SEkxYWdqS0J4dTluVGJoSFdl?=
 =?utf-8?B?SXkybDhWYkZaYk5IUFdnellXZWNUdWVnS0I5dGM3L05RTGE2SVNidEFvS2ZN?=
 =?utf-8?B?UVdMbjFOREV5dnhlV3ZZOW1hSUUzNmRrRzlVT1pZV1pERTVNbnVZU3JyMlhH?=
 =?utf-8?B?Ymx1TDVwQk8xeWdIakVyT2JRYXo0SFg0WFlkL0Z6amw2M01GaWVIWVl5dFJJ?=
 =?utf-8?B?alVGUmRjUkxSTVFNd3B6bWsxMTYxTEhlS2dkYms1NTJnTWRMQlVLTFJzRUE5?=
 =?utf-8?B?U05jQzk5NE9vSVVzR2xiSTJRdlN0emZCN0JzSXNMY1hTMEo0dE00LzJBdkty?=
 =?utf-8?B?aW44WTRnTEtFK1VZUmZ3cktvY3dFVWg4Qnk3eW15bEwza3VBMCs2aHI3Q3g4?=
 =?utf-8?B?WlJETUF3UkUwdzg1eCs4bDZYZVliV3I0enJxNEFyVjRJbEx6S2htanZqdUQx?=
 =?utf-8?B?S3pvRnl4eGxIZjdsT3dwdlU1WlFEckNyNm44Mk9XRklIVVg5RmJpT1RjU0NT?=
 =?utf-8?B?MW5jcTVLQ2ZZUjNmQnF1MitwMEMxUWRmWHBHWlZ2dEU2cGZxSElhU0M1V0dM?=
 =?utf-8?B?WThjaGVJQUxYK28xWDhJS2d1QkorcmRlVkpHWmI1L1JGTUlFSW9yaDdndjNN?=
 =?utf-8?B?YmI0aTljY2h1Mjl6SnZlNmlNRzdVYzgvakVlQlExRDlaTjZlOUJUbFNIRVVT?=
 =?utf-8?B?QkVjakpjMXZGY2lqUTl5NGN6ZXdQVUU2K3dDaDEzYUU4VmtCNU5qMVNRWE1m?=
 =?utf-8?B?RG9TekVNV1hHMnUwL3IrbVNMVXZBb2lvMHZYME4rNnBNK25KcEk3MDVDeHhm?=
 =?utf-8?B?K3k1ZTA2VERnYXE0N2dZRWJYYis1Wk9XTzkyRjNCKy9pUnBRejFtYTFnTFdt?=
 =?utf-8?B?Ui9QdEZiYVhWeWpxSWJsL2xRNmRjVjNpWXJhekJnbCswZ2VJTE92TzhYV2FE?=
 =?utf-8?B?SVN1MFQzN3J4dGQ2cnFTUHZRZldleDZQdVBoanQ3WWNWUDEyRkh2cjAzaHZu?=
 =?utf-8?B?ZHRWSm1rV1Y3YVdIV3p5OTd5eVlPdXFTS0ZLZUF0bmVaMkNmWjAxVmpkTFdN?=
 =?utf-8?B?cTFpaGRuUGQ4c3dsVFVZdlFEVjZxRk1PUzVZV0xDeUpzUW9NTURyeWNobnk4?=
 =?utf-8?B?T3ZzeEFEZDJDeFVJUkpJNEV5WUxYUzFVMGtIUzV6SGNZYk1zSmJkdGVGV3lI?=
 =?utf-8?B?SmZJb0RpZjFWTkVTM2NSaVh4UFpNY2FmSm5pbEhaMFdpRjZiWU9OOFpUZExa?=
 =?utf-8?B?UFNQWURkdzhsMDF2WFM0elQxYTYvYVZ5anZra1FsNFFrWTl5YU1EQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abba6587-49ba-44c3-3a09-08df57382098
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:37:48.8357
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: COl8nx2Z3fhtjODslueJFR7xVigsO0GBZHu+RcGSYvTA2eh/36aD8hSXBKzr9HsQdEFF2NDa3Hap/58HDqyjBUJSRNrYcyL/OxCVaUQ2+ow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR03MB7644

Hi Conor,
    Thanks for your review.

On 2026/12/11 02:57, Conor Dooley wrote:
> Subject:
> Re: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal 
> compatible
> From:
> Conor Dooley <conor@kernel.org>
> Date:
> 2026/12/11 02:57
> 
> To:
> xianwei.zhao@amlogic.com
> CC:
> Guillaume La Roque <glaroque@baylibre.com>, "Rafael J. Wysocki" 
> <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba 
> <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, Krzysztof 
> Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Neil 
> Armstrong <neil.armstrong@linaro.org>, Kevin Hilman 
> <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin 
> Blumenstingl <martin.blumenstingl@googlemail.com>, Daniel Lezcano 
> <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org, 
> linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
> linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
> Liming Xue <liming.xue@amlogic.com>
> 
> 
> On Thu, Dec 10, 2026 at 05:59:49AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
>> thermal binding.
>>
>> C3 follows the same thermal data access method as T7, allowing it to reuse
>> the existing driver implementation without additional driver changes.
>>
>> Signed-off-by: Liming Xue<liming.xue@amlogic.com>
> What did Liming Xue do? You're submitter and author, are you missing a
> co-developed-by?
> 

Will add co-developed-by.

>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>> ---
>>   Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
>> index e72cb39ac635..d125e92742a0 100644
>> --- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
>> +++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
>> @@ -21,6 +21,10 @@ properties:
>>                 - amlogic,g12a-cpu-thermal
>>                 - amlogic,g12a-ddr-thermal
>>             - const: amlogic,g12a-thermal
>> +      - items:
>> +          - enum:
>> +              - amlogic,c3-cpu-thermal
>> +          - const: amlogic,t7-thermal
>>         - enum:
>>             - amlogic,a1-cpu-thermal
>>             - amlogic,t7-thermal
> The a1 falls back to t7 too, so please combine the entries.
> 

A1 cannot obtain the temperature value via SMC. A1 is an earlier chip, 
and BL31 does not implement this functionality, so the temperature value 
can only be obtained via registers. Therefore, it cannot fall back to T7 
here and must remain as is.

> pw-bot: changes-requested
