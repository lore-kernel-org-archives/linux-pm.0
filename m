Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498221;
	b=zIep8yuYWqXRubEJCqwdxFCZw3UbgQKFL9uli+9q2wdrnLQSyiELPcgOFoNUoMeKdJrk
	 IZfhlGNMoKV8a3AtttEXePYYYk4Yhc/8J3b0yb6ImB6xsfDL4ZKaLlD2Gblom2YMKMMLI
	 Q2gVBB3WzeZHvrJbFVxOkfkFCOiBVsj8JikER+1dTa0uuXdE0plSHhy0D76wA/NnIOA+4
	 iSigzXKc3clLPdP7ebDrpIHrkhUlKVO23uHn29cX2X5CTG/xp/mn1I0vsE1zWnHJ023HT
	 vGvJJDSSmpEZXO5LgtHg6lgCG6wscR5wmcO6G2nMAIuNmWa4+zN0aBgR+hvRA/z07PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498221;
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
	bh=g2wxbnA6zD1VZUxR9T4EvqZSL7evk7FFP+QexUanNV4=;
	b=DScAGe8r0WOxv4Ov9RYIP5H8a6uDmgMGWDVExJyWzptzk55zgrBAueHYSdN14Fp5LgzN
	 f0m6jr4EKFYMRqChSeT05wOdNg21PgGYL53KVSv7LlDR+bpjH7FwsPTFh2435cN0z9wS3
	 cX23W8rJFg5rtUISCR5edKAKjs9Oyf988eWBNr2F/P54n8C+Iieo+klSovzDd5nWj78P6
	 x2UnKxGNkZk/pdxdrErsR85tZ5mL8P6yaG+BU7OUlddV6JKV2VFM9x6njyIN0766fn1xV
	 jBLhhObZlaxRNXm3Szrb97ULkkZy/3L+MzHBviAlSypDnETJvgahSDsMVpiZt7lUl+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=waPObZ0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.129
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022129.outbound.protection.outlook.com [40.107.75.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DA0606A31D;
	Thu, 17 Dec 2026 09:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=waPObZ0r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpenYHgcj1zfYp3aJBLWBRsrvnjrxefkXyFptBcsy6FrS38ikWRarXwEvQnqJeR5dTaUU2BaTLFa/j8gNUI6ZeHBsV/smH2WcVDfU0ZAyY9BFilqXFd3eHHm9DTGQTh952BkmiyxXGCmBvrdBapTjznWup8TmVnBhnhTICICZUEJZzL1VColRpBZ8HLukRtdrkaWR9SQHrJi7p4jT2pWDH5MFxHF3vnpDJa0UWrokvI9wrJR0xAT+k/KvIBCOE7rUgpPRh9pV9K36mJNvxlFGK61lsw3SVjeLa5J6gcXihZ3PTDwKeJ1QO8QfdKsym3wtWk8Ln29G5Jn/zeY529yWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g2wxbnA6zD1VZUxR9T4EvqZSL7evk7FFP+QexUanNV4=;
 b=B9GonDorHFbHwykFHys07QG9TxrejHdMMTSqRUmxFjY9SxoM7gsjGc+6Wh1xc4Bn/TiCGhCjQUHarVYvbjJiZYBb2wqrXg/OH8GyyJMu8Y67XqVVfy+07TaaAnmI1+z723HMxv0XJGdvs5iL0vc5K9N+XltdeWymhSz2deZ0lZpP1pRPr95rZDyZrBy79O7dl/g+yswmkSM/0ngjmCDCJIke7gcbSNSe0JIiDLg2aQ07YtM9dx7lt1dUgRwv8CXezNqI8kxYoZY/6CBl6Z4Xr5ZqEgGiX4AdOt1Tq1TxZa6YHUXclE7tJJE3dibiv5r4ajAGheEFAZqx1EkKvacJpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g2wxbnA6zD1VZUxR9T4EvqZSL7evk7FFP+QexUanNV4=;
 b=waPObZ0r3QWo1gjeRYQszCv2Vz6fXW9oIDeYvrCBX9tmuK7JtY7OM6Q7+G1tSTg42Jdumj91AAJmEBVdLTkaSGgemoHKDKAI83XLDpj1RSDdIE2Bof3An0JqwTsKIYFtnaL3zppWd7z26jdrmJJExBTFIiset9EqC9xerXNetRsc16OeDrzujHlBa0qSzt1LL5RV3X+M6B4iCrSLQ1vZDo7Mox0UGZmioKdarLvM4Fzs3NNvQ+PuRDCpor9mnWw5fnPyNNFXqOI1wVF9hzNAM//v/lvdpvQEgk4ChSZ2dUr4KUI3XH4688wJrG0IbqfWkaPFjSO3nyY6BOgbOqhD6A==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUXPR03MB9763.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 09:03:35 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:03:34 +0000
Message-ID: <7e73d5c6-ec68-4cf8-92b9-3b01d3aa90d9@amlogic.com>
Date: Thu, 17 Dec 2026 17:03:30 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
 <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
 <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
 <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>
 <ayOLPoVclvD2mG6h@vireshk-B250M-D3H>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <ayOLPoVclvD2mG6h@vireshk-B250M-D3H>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SEZPR01CA0011.apcprd01.prod.exchangelabs.com
 (2603:1096:101:10a::20) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUXPR03MB9763:EE_
X-MS-PublicTrafficType: Email
client-request-id: dbf1483f-aff0-4d47-982f-5818d37e8372
request-id: 0e26d037-6666-4329-b321-08df5c1ca170
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|6133799003|18002099003|22082099003|4143699003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Zv+z9NBjSXLCDna8cUoAhKT6MM21717BcXSe96V9MrQ9uLlJwDGRyrFcGzJj7VlAk50SwOPwB1yQ+9/bZ/H/Y0zTtYnW8t0qOPp870wlOg8Zli6CbJwFHCKAgXfYBk7a+L+p6+LGISR5n0YYB5zyLbTYHkNuuj7VnAvKfUJI1VmqHzTI20UWstHGRl3y0SQ/pN0CzNnoBvj9X6PeL37O35LGPTuir9/IClG/CnF/Eo4ENbTouzlPDWDX/C2PejHAFThrgM7grBzIa1PY04ibRoa7mxGQ+dzxJRLQpW3pKecEMpuIWprYQyLl96575OcM8eDkWgmmTlbcEe93EDoD0+xD0YQ21VdCs71K3O/yCZRXyMHHiwYq7sGMlpVV//fWZMMLZmoda0Wyd1u9xVVXKvEYPdUdhybxxSN9XjYJj/VQeRGvBzDIJMx97I1NtJRc9aUdly3TQbrBPNZ8Tx55Ef13mkOk2c0B5sI3oepAN5acCXCHdS7mLLE2Y2wuRgv6VK14hRnIxQ/gd3CD5qdwpONMCDIwWPb6rum3FpmBrlm9OEFt8xTu2vKoPWtxxU2aHUDM6hA1bRREXTdrMBcy/a+iJutr8gUgL7pIPK6b2rWFJWt2YnpSr1GZiF2BzJuxq7cxiHRbUyCFFsJgrUe6HPXmr+IWaedr4NNOEea3QY8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(6133799003)(18002099003)(22082099003)(4143699003)(11063799006)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djlvdjdvV3Z4bmtiNnRLMEk2ZzMwRE9ZM1NIQWZIYSs5K0I4K0JabjliSEw0?=
 =?utf-8?B?VURrdWJLWEJWdmlZZ0dMM3pxQmJUT1pxMGhUWDZQd2xseDFKUUNlOGdhbEpX?=
 =?utf-8?B?aXBROXk3V2hoQ1VIUFVQRmxib1hxVVdvb1FOL2FnU1FTY3ZiY3VxS1ZrdjAy?=
 =?utf-8?B?ZEx5UG9Eb2p1UVJlbXY5VDZrL25TeHp1Zk5XanU3eHhxeDF4S0NwYXN0anlm?=
 =?utf-8?B?ekowWUJIOVdPaFo0SEk4QXdOMUhXN0xZQzBuSTBTbHBPM2dmQkFsdmx1VVov?=
 =?utf-8?B?VGEzbnFyNDd2WHpLMWpTbUZaS2RaT1h5QlYzRkhRd1BvanVOSmNISXJTL0l0?=
 =?utf-8?B?TXN1UmNmOHR6Q3BiTVBTRW1yNmsybzdCYzkxVjROdjhJRFcrUTRCcm1BblJ0?=
 =?utf-8?B?eGpaSU50UkF2aTFuQjk0MmY0T05QQS9mYS9Kci9BTWhtZTRmVVNHSHlRMzFS?=
 =?utf-8?B?bjd5bW9qN01hWnZ1QlpPNlAxVnRTV2VuTllKalRlS1BBYWRFYktuQTJPWC9B?=
 =?utf-8?B?U0lwZElSdk1xckpySm9nUW93bUxBYWxKajRrSzRCd1ozTmlPVzFOZzlRUkN5?=
 =?utf-8?B?NU5hZVlhaFZ5OSt5OWJ0N3laY3JQZ0d4WnJiN2hhb1R0L3NXTldEZHgyTTdE?=
 =?utf-8?B?T2ViTmV2K2JZeklXVi9EdU9RbVpiTDZsbzZCUjRhU09GTUVDSUVUdVE2SnZH?=
 =?utf-8?B?VUdYMjB1bFhJNEE2K3MvWW5VamErUHdaR2xLMnpRejdYbFNUa1g1MTdoM212?=
 =?utf-8?B?R05VTXEwZS9TaW9panppaGk2M3U1S2RCTm1DUWU1TDdrdVZUNEl4STg5OFh2?=
 =?utf-8?B?cE82dnRQNUtuSWpoaTRnNDIrQ2ErdzFIUjA4K3JjaUtjWWhUMWIvVEhsdFFX?=
 =?utf-8?B?YitZRGIzTEY1eDU0bFdsSlRVZDRtRnhHRVVsYlcyczZWMUhhRW9MU2wydVFu?=
 =?utf-8?B?bXlqV2NWc2RUcEFIenRXM3ZBbUljNHQremdoL0ZKSmxXNWpRRDNJYno2OTlX?=
 =?utf-8?B?NXBEaHdUc3Njc0I0Q1BmSUNCeTlKaW5qSUJWTlFNSkFmNlVtMXNMRDlNMEsz?=
 =?utf-8?B?ZCttZEYveXNnL2tldWtXL0gzb01mOUplTWc4WDc2SktsV0ZrajZ5S2ZzbjNE?=
 =?utf-8?B?eHBBZHZXTVNvNEdidGQ1SXpFYWRzd282RDJFS0pKTUI2RDIvb0tNc014amNy?=
 =?utf-8?B?Vzc4eXZHc0dYcWJud1hLbExQQTlMZE96S2M2SWNKajdiTDZWZ2k3ZjEwNG80?=
 =?utf-8?B?b1ZuWWpIYzRDRkVWVjFrdEVzZGcxRkFuWlp4VWZmQ2F0cU9ZOWRKV0lyTTlH?=
 =?utf-8?B?azR2UWVjSHdOQUNkVG9Ma0liNi83Ymx1RzJhbnZpRTRNd0lMSFFvWmR5bThh?=
 =?utf-8?B?Ym5BbXQrcU9Md242Q0VXTEg4cmgyN2RaLzJnYTNMY1Y4ZWRHaDlUMUxqbStD?=
 =?utf-8?B?Q1NVSW1NaWNSNUsyQjBmUXpIY0hlZ0xzK2h5VDhHOE1iUVB1Tm1OYnorTVM4?=
 =?utf-8?B?dEVudlFIYk5FbUVkQy96NkRxMFZPVGtVdFpaL3V5bWY3QUw2ckVnendnVzNC?=
 =?utf-8?B?TmpUckFoRmwySzhvVkNwZEhETVFHSDBQOUJGb254RzNObVBjOHdYM1JrVk96?=
 =?utf-8?B?Wm9rQXZrYmxDT1JEUDU5N2NqTGx5UVF2K21DeVBnTmk5aVRYMm9LWEZIdUZa?=
 =?utf-8?B?cnJveFFBQ2cvc09SbXowUnoyS2tLSUVlVVRQTzNvTFc3bm5DWFBLeEZobEZl?=
 =?utf-8?B?SXVoR3R3SHB0NUc2NGdZdm1Ka1VWQ1dybWtiK0tkRFFWU1lhdEQyVTJmb1dq?=
 =?utf-8?B?K2JWbjBTRjd4ajYvRjJYamRBd2M1bjN5UnFCTlZjRnN6VkpSVGxFemp2TGVr?=
 =?utf-8?B?OTFxL1AyQXg1KzNYWDZXcElHOGNTdFE3WENyNEs2Z1YrUjcwZDJlb2QxMGND?=
 =?utf-8?B?RCtxSndBMkdMTm9jWldlYXdpVVY4UWdJRUhMQVJ1b0pMT0JqcUNyTW5EVmhE?=
 =?utf-8?B?N014cE82eFBkRndxaXBpRjRSVi8walpuSDRTWHVZMGdjd2RKWm5xcEd3eXRz?=
 =?utf-8?B?YkRuNEM0dG1LRGxtbUlxanYvU3h6OXRvVm5IRXFtaWsvUGdyWkx5dFdTcDNH?=
 =?utf-8?B?RW5NdnBjQmhPTmNjOVF1TlEzeW4vbWVMeGsvWXlOT1U0cTM2clV1OEc1Zk55?=
 =?utf-8?B?ZXFsVllwMFp4dU1tdGhmc3FpZHkxSTNjdFpsZlp4Q3JkZzk1eUl5b2lZVzBt?=
 =?utf-8?B?azVmNmlUSmFIZFdwdW9mU2pYWklQOU9YcmkrOTR6Unc0SFBML2tDb0svN0pl?=
 =?utf-8?B?SWUyM0FOdmlsZ2ZvQkM3b0d3cUh4Nk44RmZMZmk5RE1DRHB2YXBxZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e26d037-6666-4329-b321-08df5c1ca170
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:03:34.8567
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l7R45ro6aDFK29GXSI8pJkHqa36Q2oCMJSAGJo/gwaVbW4TvrEBJqfVlVsoLmQ5YizSrAyNpujpLYpihCacSgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9763

Hi Viresh,

On 12/17/2026 3:11 PM, Viresh Kumar wrote:
> [ EXTERNAL EMAIL ]
> 
> On 15-12-26, 18:26, Chuan Liu wrote:
>> To make it easier for everyone to assess the impact of changing
>> assert_single_clk to assert_clk_index in dev_pm_opp_find_freq_ceil(), the
>> following is a modification that does not change dev_pm_opp_find_freq_ceil()
>> but instead directly adapts cpufreq-dt to support multi-clock. The following
>> changes have passed testing in both single-clock and multi-clock cases:
> 
> IIUC, this is an alternative to the current patchset ?

Yes. Although this approach involves more changes, I believe it is less 
risky overall.

> 
>> diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
>> index 0ea69c5c50016..3070c81fbe6ef 100644
>> --- a/drivers/opp/cpu.c
>> +++ b/drivers/opp/cpu.c
>> @@ -57,9 +57,12 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,
>>
>>          for (i = 0, rate = 0; i < max_opps; i++, rate++) {
>>                  /* find next rate */
>> -               struct dev_pm_opp *opp __free(put_opp) =
>> -                       dev_pm_opp_find_freq_ceil(dev, &rate);
>> +               struct dev_pm_opp *opp __free(put_opp);
>>
>> +               if (dev_pm_opp_get_clk_count(dev) > 1)
>> +                       opp = dev_pm_opp_find_freq_ceil_indexed(dev, &rate,
>> 0);
>> +               else
>> +                       opp = dev_pm_opp_find_freq_ceil(dev, &rate);
> 
> I think you can just call the indexed version directly without an
> if/else. That should work for a single clk case too ?

Yes, the if/else is indeed unnecessary.

I have tested both single-clock and multi-clock configurations with 
cpufreq-dt locally, and both work correctly with the indexed API.

> 
> I am more inclined to this now. It simplifies things a lot TBH.

I'll use this approach in the next revision.

> 
> --
> viresh

-- 
Best regards,
Chuan

