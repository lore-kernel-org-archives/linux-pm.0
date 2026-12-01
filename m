Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130110;
	b=Z85jBBJ1GPfiFNaKRjh+7TT0ybggADPVUfaq/dYnCgaDAW1RSDMHK6fp35xRMPtAU9B/
	 /Bv92NK0Ck7hJAb5NmLVZvQA9CTxudTeUrfW8Sa9JMnGX/ra/mofSwxcJpRNqnwnD4xf8
	 vTDswakimDhxGD8p3XLuUTbRBXm+f8qm25FFqjjxSRRtgZw12NFHY/k9dl/Zo/6cx0ahh
	 flBywX2BP1eCYdUnWVkryCkg7TMWmcEquqwhCR4xkZatbutZDAcemjOo5jH90ghCXxdXX
	 zyb/+xJP4JL1AnjAnuh9fso9ZUuKiV5XJkBKJPVhoCXismfcTdpNFulFSd/PNfHMf1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130110;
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
	bh=Muyh1KiNH8qH+higevldnDXFEn71gBVUs/hcuP03grA=;
	b=a4nEE7AV3sB1I/l2ENCvEC/g/SogDoGUY5EMIzNwfsK4TVB65UqeGMeE6FhzYtULF+P0
	 KDAFLlSfXmQIsPDs/9qlyF8Clj2m/cl4f1q3w6C/1MnvA8W4r6IRY+8zHlM/ncSIrMtaL
	 fC0pb1WYn8w4sbZR66bgLl/pldw2NaKV7IkyUmVOwUtwtuNJJC0t76bIfdLqTFG+cakx1
	 /BImwGl12jxm0BOXlSV7EYTTejTJHh/V5bXWaQzv5f1c24r0m+lBD2QoLBoIrEavDiN5s
	 ryoI/pKnb8exIIxgAwTVJ1eHGZ9h2mVklDWb7RxdtlUyRT2HRdND38/Q/GL6qNy2JHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=DRzoS6aP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.118
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022118.outbound.protection.outlook.com [52.101.126.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5B5606A31A;
	Tue,  1 Dec 2026 13:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=DRzoS6aP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pD9ETmMA3iIs070LbLsLuHpNeCKYWdGF3RvNXBWXri6dObZwKO79sEAkbNPs4h8GoAXM4R44zi3FkbdQnJ01jAbXXOFRTlXrCoVuAR6q+dUe/GKDo5+XaTaOGVzMqssk694MHxrdvcr6/LlaosLBs2Nb6/2nYENAZI7PHqGXExyAj5hxxVCbEJvlDtKstS491nsOYQHPEgg6mkW6MrSjL4XOpMvjVG6Az4pfbZBt7VYJK89qQDmQrAFapGO1jhKQbtlYXgPjKqwaKNj8rOFsLATUh/TK41XTUVsyYLePwDX0qmcDuPLrdwbCmwo4Jt5Th3cAmbtph2YL8aa30DfWfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Muyh1KiNH8qH+higevldnDXFEn71gBVUs/hcuP03grA=;
 b=S3ZfwwsgjeTRIk+ao0jrwOfL8WUA0Y4vX0gvz+YShNDNFIpZqum1ukV5JE3vVpFkWYK9jHabCeQZ9I6w+OkSQ0USRDNOpV/OVyQH9/eptoUHdwFxJSL049HpQxqy3nMJn/+ix7anoM5lrA36p6v69XtUaTCJZA1ilq/+PNutgrwX9M+OvS5NkT80guAY+XBL1/uBX29npb8AoDBraBJxXTqcKW1kqUT+I5PHhuEzrkMAtO1og+gV6quA9+5JgiOhZqcdt9YLdA2AGAObg61O46j7P/4J83gToUnqHUKNSGTh/EEm9hZ3IzBlU8yYY34mqtKj1EkFPltIj7ItzBkv3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Muyh1KiNH8qH+higevldnDXFEn71gBVUs/hcuP03grA=;
 b=DRzoS6aPx9zP7AlnXDUIH2F4Gh/Umf7FAHoH6khyP70pCoaiiomvZO4wsL4nE21tSEf3IghIDtI6cn5nFfATGW3RW9a43oG1OunlHEe0R5IZN3NQt6i8Cbg9e9Xah01+hx5UEi7JaRtb2QjPAEUGhuVBssvJQjkt4STfLU5nXvnKYQ8QInOK5FEwUhmIneghXf3l6edhv015sK3bGCeds/snk4oxIJaUq7S3x4DD5VBFKjhuqS/4LKiXBu5k9iVQr6T4aZJDSaljfaTyiiTjVxUZyABkWMpzRTwvnZNge0ibRvDZ2LgOinVqhJAbOOAzI28FxlEy5+rpH1JAvaAErw==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SE3PR03MB10015.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 13:01:45 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:01:44 +0000
Message-ID: <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
Date: Tue, 1 Dec 2026 21:01:40 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0045.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:7::6)
 To KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SE3PR03MB10015:EE_
X-MS-PublicTrafficType: Email
client-request-id: 57e416ef-c94e-424e-953e-47d9aa2fdc36
request-id: ad71fd3b-4e6b-430f-1c11-08df4fab404e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	nNdLmUXnxlw9pCJKyykszMRHAFOfn2Xuk3n0gLIalKk+HXA9VjQLtIDbjz5kxL6jKP4DEal6q1Vir/D01wBwCcbsZOqR/CoqtLTb8XcyyGhvHiSTM39KCIqhe1pjOkff1M3a3GlpCHj6UnSuX6Zoszv1qQJSkQdFiZi38wtMfRF7557EcFZWoSh/3H2cva6um/FuPbOmeU8XNPcxeo4JXMsVHEuv2wGaLY4D//HtnjRhOn/qgeF4Tsiy3mGepzTOWR6YDZC77HveBjL3PUUSUFTlXjNmJ/WFz0gY39s24SbfXVHAjAVdM1/DxOJhvwbj2Ym8ZBY6BaRSzCuM6LuXMovHsRLavO5AoeKl6QQB1m3OtKH2D/9nbtHDxC9uhwwevryujPH/UR8p3vXClgLOLUngYxM35xmtUC9DDDuRYZcx1jD5CyBRG05D2YnTpG7RkOyCZUmQXjyJu6dCNodNzjPlhVJaRzO93SpygQWIcs8oRDUoaXHmIJ0YXLzsuheMdfAfkQOOvUS/0yARdkmmbZ1JLYS4kWCRxJMjbE8hx/7/l9E6hq3w+UtMo4LGkv0Ckqzkye+nrj7FN/hqoYC1Sc9hBri/FjdzbE70q8oJNh6pcfPW+oRGVYMV2c3gl8B8
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q1A1Y1IzUGNpcjZFSit1Tk9JN0dEV1ZWUEZmd2Y4OVJreWR0QWVxdEkvU2gx?=
 =?utf-8?B?b0ZmMERkR3ZaVTNCc3Z5elhzRVdybUJuMWxCRnYrQ3NZUEN1WGQva2taQVEz?=
 =?utf-8?B?c2xzMUprZlhxaWpOMURKMEQyVGdmTGpXQ2pDUmhVUmhDNkljeW9LUUpKTStW?=
 =?utf-8?B?NnIrS2FxTHcyZFpyZzZENGpQMkdEY2NpZlI2emZpOXo4NDN6UWt4SnhXSzdn?=
 =?utf-8?B?L2x2SkROMGxURHlLMTRIajErSVFLbWRhbEg3dU9tblRyOTVhc1JuZDBGUDI0?=
 =?utf-8?B?YTRIV2FoakRnMXdNTXc4Q0dHZldHU08vSEI0Y21wRUFDZlNQMzZCeFM4S3hQ?=
 =?utf-8?B?RkdMcjhxMDBQQm9Sc0dMQlZpaXRKNVo3N2F5UkQycllSRk9ibHM1dFZidVNB?=
 =?utf-8?B?aGpyeGFzWTJsVUVhTG16L1JZR0YxQ2dlZ0lYbjRwWFdmbjVtTHNneVZBaFM2?=
 =?utf-8?B?cys1NGhkZ0FPMzJUVDFUR0Zma1V3aGRKQVBGNnFXRGFwMWlNQmpKT0lOMlpa?=
 =?utf-8?B?d1cvMTl6V1JYMnRvMXFWbFpXV3hMbkRHSS9sZEJSdVIrNzBtSm5NVTRNNDF6?=
 =?utf-8?B?SEVESnh6aDlJZDFQVUhmWXNBODlJdmJTZmRZM2ZqelZvM0daNytPbHNZeDFV?=
 =?utf-8?B?M0pmeXJ0QWZpK0RCWmpkR1VjUHlFS2gzelRJWDRtNU9GN2kwdkpSV1dWejdu?=
 =?utf-8?B?dTN2MEF6VUJKai9ZZFdobElybGFoWTBWQS94RW9ReXNtb2JsRVVKK0VYazdU?=
 =?utf-8?B?TlQ5aU5lRzBRRTc5TVFBV1JqeTZBZy9TZGhFaytheGU4eEZoMlJOVVlEdXBr?=
 =?utf-8?B?MDFvYkpQRnBvckUxKzI4UEFyU1J4VVZPem8zbVpETWdIWGtWYitDMGwvUkRZ?=
 =?utf-8?B?OWxsaCttYU83Rk9pSThGd0l1NnB1RmhBNmMvTU83RElVeEpqSG41cXU4YmRJ?=
 =?utf-8?B?VEJpWGJjaDI2MlA0bDRqWmt6QlVaUVFCR1JxVGxvV0FRbVFQaGJHUjZoYlVZ?=
 =?utf-8?B?ZHkzR0cwd1ptdTNjV2xTR1NRZ3JvaUFtU2tJUzA0Z0VTN3habUUwbjRHVHpV?=
 =?utf-8?B?NjNxM2VsRHpZTVVCaXlBSExWR3F6QkljUUg0YStBYUVlcG82ZW9xNEJkVldo?=
 =?utf-8?B?QmliWjNEZkZ6dUFMcU45NnhsdXY0OVZEMjRQSjc4R1YwajZYZ1pRTkpzSXMr?=
 =?utf-8?B?UkpaUzM4MnczZGsrTDZubDMrd2xJK0hMWmtXc0YrTldaZ0lsU3Z6SVg1b0lT?=
 =?utf-8?B?Z0V1ekdNMnloVkxxYzVSdy9PQ3Y1OE5IQnQwcDE0aERqcjgzVXJkbTFiMENp?=
 =?utf-8?B?RjhHdXpsZG9oRGU3TXJ5R0c2SkZ2ZDV6b3llRUJ4M1FZQzVES3BVRDY0bVRw?=
 =?utf-8?B?cUNUVWRHZUUrQUhhV2FUQmVYSGlCOE5HdlFCKyt1TXgwdlV2U3UzRThQaGtr?=
 =?utf-8?B?VExzUTE5ZHVHU0kydDZhMDl6Z1E4clBsRGZobHgxQkRVTkNaZHJGRGkyaGsy?=
 =?utf-8?B?NzVkdnlZcVVIMGJUVzhYbGQ5SkYxcmIzZDdrc01sZ3ZMUElnc2RKNlpDQ3Rs?=
 =?utf-8?B?cW9hZDlWNWYzenlwVVk4S3MvK1ZCbW1WTmVpbTA5S3haaTBIZEVTNVZaQ0xJ?=
 =?utf-8?B?NDlIV2p0VE9idldaeG50ZHRhaEU4MFphbVdMTmVDUU5xVUF0S2hYUUREcHVQ?=
 =?utf-8?B?MzFEeEE3V0J1NHpFMDZEVXYra2o3bDI3MVhEa3UvSnN5MVl3eXVnYkJONG5I?=
 =?utf-8?B?bytLKzE2c25wNmI2RVlDdmZkTVFaOTR5WTJpOEVlY2Ftb3RpNTN0WDFIRVJV?=
 =?utf-8?B?RGhJQWQzTmVLVFhDd3hDbjFpYlNWaGdYTi9BSzF4VHV0b3pERHhUa05MMXhr?=
 =?utf-8?B?MTVyMWxMMjVKRXBteEZYQnZXd1h5VWFyT2dYa3lrRWVWU0NPYVdaWi9MeGw4?=
 =?utf-8?B?V3grYmw4a1A2OEgxWW96eHErUjJ2Mm5CbW03bVgvTWhJbFFUSDZweHcrdTlE?=
 =?utf-8?B?M0F4UmlFS2pIVlFpU3E2bW9QKy9FbkpaRmJPeUNHV1lZK3pjQWtveW1IUWFM?=
 =?utf-8?B?MXhSem5NN1kxeE1vY3pkaFVpVFpVM0k5S0V0WllGbU1RQ2s4N2lmSFRWdE9n?=
 =?utf-8?B?ZFlPYnVCUUtVUVoraklIZzYvNnZEODFtOHhDbEFXR0hQTTFNRDVaZGU4QmIy?=
 =?utf-8?B?aGszT3NJamZ0TTljQnQ0SDRKa1VYQ0xiMFd0ZWRPbHN2L3VmK3dEeTgzWXh0?=
 =?utf-8?B?MktxN3lkaDJxWU03aTJoQWlpblpuMEtJQjh5OG9uclVDRDkxTnpzcEpRNHBw?=
 =?utf-8?B?dGl4ZzN6ODBNQjAzNXE5Mjc5dzY4bW0xYXVEeGxMMkdkQi9iT2VHQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad71fd3b-4e6b-430f-1c11-08df4fab404e
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:01:44.8277
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eo0n5RvyULmOrV34LZAwqjaOm6dRgxonssRllYZJGwe3howl3xT9eseF4cALeH5sUN/E8A9VAU38iX78rsLkhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR03MB10015

Hi Viresh,

Thanks for your review.

On 12/1/2026 6:12 PM, Viresh Kumar wrote:
> [ EXTERNAL EMAIL ]
> 
> On 01-12-26, 17:34, Chuan Liu via B4 Relay wrote:
>> @@ -2376,24 +2376,24 @@ static int _opp_set_clknames(struct opp_table *opp_table, struct device *dev,
>>        opp_table->clk_count = count;
>>        opp_table->config_clks = config_clks;
>>
>> +     /*
>> +      * We could have just dropped the "clk" field and used "clks"
>> +      * everywhere. Instead we kept the "clk" field around for
>> +      * following reasons:
>> +      *
>> +      * - avoiding clks[0] everywhere else.
>> +      * - not running single clk helpers for multiple clk usecase by
>> +      *   mistake.
>> +      *
>> +      * Since some OPP helpers still rely on the primary clock, update
>> +      * the "clk" pointer to the first clock.
>> +      */
>> +     opp_table->clk = opp_table->clks[0];
>> +
>>        /* Set generic single clk set here */
>>        if (count == 1) {
>>                if (!opp_table->config_clks)
>>                        opp_table->config_clks = _opp_config_clk_single;
>> -
>> -             /*
>> -              * We could have just dropped the "clk" field and used "clks"
>> -              * everywhere. Instead we kept the "clk" field around for
>> -              * following reasons:
>> -              *
>> -              * - avoiding clks[0] everywhere else.
>> -              * - not running single clk helpers for multiple clk usecase by
>> -              *   mistake.
>> -              *
>> -              * Since this is single-clk case, just update the clk pointer
>> -              * too.
>> -              */
>> -             opp_table->clk = opp_table->clks[0];
> 
> Why is this change required ?

OPP core uses opp_table->clk as the primary clock in several paths, e.g.:

   dev_pm_opp_set_rate()
     -> clk_round_rate(opp_table->clk, target_freq) [1]
     -> _set_opp()
        -> _find_current_opp()
           -> IS_ERR(opp_table->clk) / clk_get_rate(opp_table->clk) [2]

Without this hunk, ->clk stays at ERR_PTR(-ENODEV) for multi-clk tables.

[1] 
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/opp/core.c?h=v7.4-rc5#n1439
[2] 
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/opp/core.c?h=v7.4-rc5#n1245

> 
> --
> viresh

-- 
Best regards,
Chuan

