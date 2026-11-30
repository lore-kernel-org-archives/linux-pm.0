Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053235;
	b=KmRWwUsCqB51xWCCY+/qzkY98lvfV3jrBK075h+naRSWPhvYcVMKiSSSXZiJvcL4vUSk
	 Dy4EPziYebbnvLQM6j5xqO/hvZD9o4ZBDoXZ9adqr2bfWZNn9rSQumDwy8KpO1bPC/HVy
	 eEzQOLImEwLd93EJNp07rC1QUKxTqKPGcOyqQE3X4o9BLzXbts7xnhM3UKLVSdX07pt/E
	 sSLuw8LH9E78aHDawzrYCs5sLg2fFfIC7caYnIRR/HMc3A9JPbDm2P/A9mWhKJJLDUcCS
	 cZ494oLfdkeQ2O/vRVr4Ielisn3l0xz77SH1UXVcWFo9aEHG4Imk+CDTOpVaHFvSeAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053235;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Nlzj8V5coK53MfqFxv7geuTBfTl5C8Pvn1vSIb6FDD4=;
	b=g/HUwxB4GSYNWBiF/pFNIKeYh6efGWIR0FJDJF7VhkWeBhhIOd4Yj1JOv4i3t0ypuUrC
	 bmllnxNAs+ISVuLw1fKwAh2VcdhQDOTZseUL21s40z6eM091RHD3mJj9YpNtKDQLBEYnA
	 ILz77JBTPmG7hhZCqHdh+cMX5bRXcyN7P+I4jkRwQ3AwNOghWTdTTc0K7tJP1VEnPZopH
	 62liJ35TsX14iiX0728JXYs3W8u0w4DwdiE39mfQw5bGMmnvtKRpdgViNkAokKZC6EWqI
	 1AOlOnZCULkj6bZkWR8L3FROOrWuhlGNx/0P7kfzTr5JgO1AJT1JjzLAVSNvr4mTQUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zKXNA2us;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.38
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012038.outbound.protection.outlook.com [52.101.53.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50912606A31C;
	Mon, 30 Nov 2026 15:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50912606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zKXNA2us
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHcH4W5sxD92rCALJ1eEScYCjff9WpHaqHjMxHxkVU0OtbG5rkPoJH1ecQZK9F/2CpLXblJTFsKPblkl+QUou4QSoUS6HDH/jRFVzMmGFGgVOXhTpPgXBbV4GM2L2sP7tQWzVmQP9UZrEpI97PRS7jplCwZ8+rgJ2ZoDKJD4BR5+c+LI7ipsucNPXAg6QXvQqAHrastUZ+SRiytZ6CJoHDwYr1FLYGl6SVqMNcYvWyaZKXBTgq74zYLD5ecMEIU5f9DmI07Pmy/ckeaGv9QhpkypjEZfU6pGC2qf44pwyCoojwCqjAzy4dqrtn74AO+WNyX4saAI+KpPorqOoGBMZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nlzj8V5coK53MfqFxv7geuTBfTl5C8Pvn1vSIb6FDD4=;
 b=w107akzEyPbxmiXuMWueIj1XeGHMPOv1A1UHPkqtRlZQNwnxlagRdvB0oS7DkoJnFYHuI1HaKwdY2JB6YpRPu4Na2aYEXxyVLixho9WL/Ru5Euv4W+RznziKaOaDqg3yhCANMcoAUC9UqDcvz3s7f6QmCc9v0thDa2d2QB+3rdjGVl0EkaLDVf35xoBmCmiDWfST571bRi+kTadqePTfwgx4LJ5hm+s7LkttkIun3Ga+j7Rrx56rL3vBMM3MAxMYIdwP2nn4e9GEQ7ah6PbW0fBMKWSZ7cTydl/XpppEPrLmdOLiyxBR73d4xVjkC1wPL7Q/SEG7yY4I9g0Czq8acA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nlzj8V5coK53MfqFxv7geuTBfTl5C8Pvn1vSIb6FDD4=;
 b=zKXNA2usBewBu354yol1njSa7GjruPHvi2Af3IihNTJP2ZxsxE6NYVijSoy09I9AA1ErCOxSiQx6sPMHANJC5Ix4Fxf5UuASt3xNGty6OnHzCc6/zjt++FVJGNTCWJk2ElFeh7AO210KF69jRwEtocXka6mv/FakGlwmLZ3b+qs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SA3PR12MB9197.namprd12.prod.outlook.com (2603:10b6:806:39e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:40:30 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:40:30 +0000
Message-ID: <79d7dbcf-8bad-4977-aa99-4a05d094f8fe@amd.com>
Date: Mon, 30 Nov 2026 09:40:25 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] cpufreq: amd-pstate: Set asymmetric CPU capacity
 on hybrid platforms
Content-Language: en-US
To: K Prateek Nayak <kprateek.nayak@amd.com>,
 Vishal Badole <Vishal.Badole@amd.com>, ray.huang@amd.com, rafael@kernel.org,
 viresh.kumar@linaro.org, perry.yuan@amd.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125172031.741740-1-Vishal.Badole@amd.com>
 <20261125172031.741740-3-Vishal.Badole@amd.com>
 <7fb17998-e523-4264-91af-0af3c25b0143@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <7fb17998-e523-4264-91af-0af3c25b0143@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BLAP220CA0003.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:32c::8) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SA3PR12MB9197:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d5dcc53-4b79-40b8-1368-08df4ef84339
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|921020|56012099006|10067099003|261102130727099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	BZWUEuxjPogWvyIMhVFc9bv9khiI3lstNC4R27haX0QiL8i+mvjkkW+frgfBsxrkxKkBPjKmLWyJmCHicTnNngIZjnjNGDgt2Q05XE8Il9EsIo6Nn6ZIXOMvUF9yxBJU6OBkJY+hliGo3pQxvqbrjdBegIzCdpoI/K7e09+1vLoi7iYRqgQQWsJb31stpOdMrzgv87UUvrlZ3gW/DEbjRmUHTPKvDSnYo3xc4SBnP8en3sUWDjS7qVMpHIqJ7miJgxpdtJ36Xl099oq39zQxo9dnbGFmIUAm1NV+nhhD1hDEMbr46p7IbitPXXxlFHikDv5MXJvHfvEidd0ZZsoYVaa3LPafUCMlQJSxZdp1mYvJ4WlE/NU3MyXCxKQLM6QkLarY0wt05V4WHgno8LbheeFYJ5xrgKT483xUPhrUsmU7dQ4uNowoYCVV6Sy+5FNucxP+WaW5qY4ehz5/9vQguUeETrON36eY6J+q3OiBWjySmSjZR0I6SvorWk4ZLNCHiyAHpC68GbeT7gY6AyF2LgxQdAgYyke/JO/1RwHo0CYDS3DIO3nmwhv9yRO5WEKn13Yt/Wzdo0OgQmwx7wkiki5ojwKPO10ozYZr2BtAqrLWzCuE2VNEYfU9tMvkZ75b9EXOUV7bp+Q/l4ljzbTTdpP+HfYukJJHFYIbi8AA8cRE2Ed+AKJv4IuwqWZWTbCkuu/JXkoYuq9qUQl7cAkazQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261102130727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SG80aWFjd2pWWkovdU9vOXNYVG9MWXIvSmZuSXZXSEl0SlVoR2F5Mm0wbVRt?=
 =?utf-8?B?VDIvTmgxaUpaL2cvODc5SVNxbEtXa3ZVMzJCT1RkNU80ZWdQUElURzFabXhz?=
 =?utf-8?B?SlN6UkU4YnRMSkUyV1BQM01PLzBleFozamFzenRXY3YweFp6QmsvMnl3RkJi?=
 =?utf-8?B?Q0p0dmJZTXZBTWlGbUhCMXdYazFJYW5MZkdyUXpucDZiMzBOcDFOaE9Oc1lX?=
 =?utf-8?B?aVE0SkQxTUdndlNlanJIWE5oL1hINGxXRk9BVXlJYk90dldON0NPRURYOTdM?=
 =?utf-8?B?TmdtcXRDZ3VUaWUwVzNTYlVFUTVhUVlBRHpXK1pnbm80cDJSNHFrSVpnQUlo?=
 =?utf-8?B?WVVBc1JGUk16VW5kM21ZaXV4OENaNCtCZGw5NlV2ZmxZNDJEZkVKWTVwSWZS?=
 =?utf-8?B?bk92NDRmNjdQOEpmeTU0VmVGamNZcFdRbHZhbDR0MEQzUjIrbTYwUjZjQTYx?=
 =?utf-8?B?YVRpWVFlM1doVkkvaFhVdEtVbFkxNnp5KzBTRmdod1M1R3RXd09lZ29RNXha?=
 =?utf-8?B?T3pQQW41eUZ1UGJyekhQdGc5NkZyZXJoYjByOGhBaGw3QUVTZlNjb2xGTGtH?=
 =?utf-8?B?LzV0bVJLUE93MDZEOHpJQ1ZEMDNwczF1WU5PM3o5eElDWDM5THhkSkVsSDgr?=
 =?utf-8?B?QldjNDg0dldKbkR6S2FsMzZ4T1p5UTRGV1pZT2p2WUdZdmhpeVBWU2VFcGZB?=
 =?utf-8?B?c1VqM2lVQy9iU0JFdm9LblFpREtlVWN1YzlPSThldkhlV1Jja3BLQ2hnVkJy?=
 =?utf-8?B?YURRWGUyNmEwOXp6TW5QUTNwdnQraUlEWlVjUzFqZEQ0SFZGUUw4eXI4Y1V5?=
 =?utf-8?B?eEZPajhTZHIzSktSYnJhd2x4QkhOM3N5R3F2ckNWSlcvTDdkME42MkJrbXRx?=
 =?utf-8?B?bTRIYUM0MmYwTFFQUUliYVl4d2VjTi9pYmw0UEpqcDdMeGtnU3FMSm1RbGZW?=
 =?utf-8?B?K1hKazRINXB1VXpXNFFLdjJXMk0rS3JVM2RvazU4MXpRSERLMkxXNzBzMjdL?=
 =?utf-8?B?bkpqS1crUDArRFpVc20wWk5TOVlmTGVDQThkVTM5K1Bsck1mL0dZbE1RcDlW?=
 =?utf-8?B?MG1FN0wxUkMrOW9WcTZHQlduSElHWHNZWnkvdllTQnZYTkJIekFuVE0zNTRq?=
 =?utf-8?B?SHV2Z0RjcWRBR2FUSzRWbEhQZmNEemRhcVZvcFhxQnNud1ZBUzFPL0pvQTlP?=
 =?utf-8?B?QkN0MFp3Y3UxdVhhb1hLaVU2WC84YUUram5OU2djNmRrUFlVV2R1WkY0TkRL?=
 =?utf-8?B?UnRLZDJHdzJ3MURjT3laZ0ZQVTVPTmJ6WnJ5VEJMeWpOT3ZXSXhHaCtUVHp4?=
 =?utf-8?B?TXpkUk5GSEM2MXBlU0J6SjVhejdaeFo3REpjbHFmM3FrUFhGNGd0dUJVTjdz?=
 =?utf-8?B?MERjK0lFTlJSYVpuWExZemIzaE5BeXZXZFNvTGNhVE5Na2xubFRNa1gwNFRX?=
 =?utf-8?B?b3hPMERpM2lSdW1oY3E5bG1qQW9kbERhZytqWml0SmJFV2VGQVBNZytLQmR2?=
 =?utf-8?B?NjVsNVp1U0lmemJUelY3bENGZDR2cnNlNnJPVWorM1ZmWnAwS1JpNzNBdlZX?=
 =?utf-8?B?UXVNeHhmMmlSS0lQaXYwMjNMYkVpc1piZ0hNZk1OQXVBNDVtQjlyR1FFV09p?=
 =?utf-8?B?OGtFYjhuTFN1eDZJb3pkcVVvdnBWWEUrWitvWFIvWEw1V2syOHFRVC9ZQk5y?=
 =?utf-8?B?WE1XUTlmbjA1WWNkbzcrNlk3V09KQXRvK0lPWjR3aml5bUtaRWl4SUMyVTlC?=
 =?utf-8?B?M01lMzAxWlhDVjVpUFZUOUVqS3lOVDA1dFRXR2RiaXV1Q1NYRC91VGV1TzVa?=
 =?utf-8?B?RXJVWUVQQ2RxVmVRUTJ1eXpPV0E5UzNFZjBPWW5nNjVuRUJxdkg5K252M0gr?=
 =?utf-8?B?TGtRM0pqUHN1ZVc1Y2ZNTDluZk9hSE4rMnBaQzBRRVhreVRCTDBVT3MyM2c1?=
 =?utf-8?B?RWtuYTBscXkvaThuSTZGWmdESm9zZ01NNXVtK1krcnc2VzJsZjJlRW9iYllZ?=
 =?utf-8?B?M0kyclQ0U2Zjam5GVUJCUzE0VjU1YXpEVmYvMHR0UHhXTjNLUHhRRGwvRVV6?=
 =?utf-8?B?ZmNDb2xCUnhTNW5XZEl5TnBRWTAya3RRNnpObDZ5OURaQ2pvSEc3VVFCa3d4?=
 =?utf-8?B?Q2RlYWlQSjhMc0cyRUIxTGM0d0VQaExCVHVXeDBwZnpUZnl1OFoxMTNuV2sx?=
 =?utf-8?B?MElxNzJaRHV2bThVOENMaVZxdDIySmRSUEJVWWlTNzE2ZHc5YXpkWkU3a3BE?=
 =?utf-8?B?ckMwVkR6MW1LVy81cnR3cXdhWWpXYWpUL3JuMFM5ZVFQTEx5UnViSmZuZ3Vo?=
 =?utf-8?B?aHcwdkxxL1hsY0Y1YmpvOXg4T1NVZ1B1MjJPRW5qNkcxRGtTMUJZQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d5dcc53-4b79-40b8-1368-08df4ef84339
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:40:29.8914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T3jrkxW5YtX9Elk36X1W0Cy7FqPQzpU5fTcSGAPsdjgao9CamdEVZmg/LbEzdDocJh9HORJe/c7X1fMlsEvv7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9197



On 11/30/26 02:24, K Prateek Nayak wrote:
> Hello Vishal,
> 
> On 11/25/2026 10:50 PM, Vishal Badole wrote:
>> +bool amd_pstate_cas_active(void)
>> +{
>> +	return READ_ONCE(amd_pstate_cas_initialized);
>> +}
>> +EXPORT_SYMBOL_GPL(amd_pstate_cas_active);
>> +
>> +static void __init amd_pstate_init_cas(void)
>> +{
>> +	int ref_highest_perf = 0, ref_max_freq = 0;
>> +	int cpu, highest_perf, max_freq;
>> +
>> +	if (!amd_pstate_cas)
>> +		return;
>> +
>> +	amd_pstate_cas = false;
>> +	if (!cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>> +		return;
>> +
>> +	for_each_online_cpu(cpu) {
>> +		highest_perf = amd_get_effective_highest_perf(cpu);
>> +		if (highest_perf <= 0) {
>> +			pr_warn("Invalid highest performance (%d) on CPU%d\n",
>> +				highest_perf, cpu);
>> +			return;
>> +		}
>> +
>> +		max_freq = amd_get_max_frequency(cpu);
>> +		if (max_freq < 0 || (u32)max_freq > U32_MAX / 1000) {
>> +			pr_warn("Invalid maximum frequency (%d) on CPU%d\n",
>> +				max_freq, cpu);
>> +			return;
>> +		}
>> +
>> +		if (highest_perf < ref_highest_perf ||
>> +		    (highest_perf == ref_highest_perf && max_freq <= ref_max_freq))
> 
> So I don't get the second part of this condition. There can be CPUs with
> same highest_perf bit different max_freq?
> 
> Say you have:
> 
>    Performance Core	: max_perf = 196; max_freq = 3000000KHz
>    Efficiency Core	: max_perf = 196; max_freq = 2000000KHz
> 
>    (Hypothetical numbers)
> 
> In this case, you'll have:
> 
> amd_pstate_ref_highest_perf = 196
> amd_pstate_ref_freq_khz = 30000000KHz
> 
> Continued below ...

I don't think this combination is real.

> 
>> +			continue;
>> +
>> +		ref_highest_perf = highest_perf;
>> +		ref_max_freq = max_freq;
>> +	}
>> +
>> +	if (!ref_highest_perf) {
>> +		pr_warn("No reference CPU available for capacity scaling\n");
>> +		return;
>> +	}
>> +
>> +	amd_pstate_ref_highest_perf = ref_highest_perf;
>> +	amd_pstate_ref_freq_khz = ref_max_freq * 1000U;
>> +
>> +	amd_pstate_cas = arch_enable_hybrid_capacity_scale();
>> +}
>> +
>> +static void amd_pstate_update_cpu_capacity(struct amd_cpudata *data,
>> +					   bool highest_freq_available)
>> +{
>> +	unsigned long capacity, max_capacity, capacity_freq, base_freq;
>> +	int cpu = data->cpu;
>> +
>> +	lockdep_assert_held(&sched_domains_mutex);
>> +
>> +	if (highest_freq_available && amd_pstate_ref_freq_khz) {
>> +		capacity = data->max_freq;
>> +		max_capacity = amd_pstate_ref_freq_khz;
>> +		capacity_freq = capacity;
>> +		base_freq = max_capacity;
>> +	} else {
>> +		union perf_cached perf = READ_ONCE(data->perf);
>> +
>> +		capacity = perf.highest_perf;
>> +		max_capacity = amd_pstate_ref_highest_perf;
>> +		capacity_freq = perf_to_freq(perf, data->nominal_freq, perf.highest_perf);
> 
>                  So this is literally "data->max_freq"
> 
>> +		base_freq = perf_to_freq(perf, data->nominal_freq, max_capacity);
> 
>                  And this would likely be equal to "amd_pstate_ref_freq_khz"
> 
>> +	}
> 
>          Making both those branch pretty much the same. Why isn't just the
>          frequency reference enough?
> 
>> +
>> +	arch_set_cpu_capacity(cpu, capacity, max_capacity, capacity_freq, base_freq);
> 
> ...
> 
> And that means they'll have same capacity, but different frequency scale.
> That reads a bit wrong to me. Different frequency scale will help cap the
> PELT tracking but the CPUs themself will appear as same capacity which
> would do the wrong thing.
> 
> What do these highest_perf numbers look like on real hardware btw?
> 
>> +	topology_set_cpu_scale(cpu, arch_scale_cpu_capacity(cpu));
>> +}
>> +
>> +static void amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata,
>> +					bool highest_freq_available)
>> +{
>> +	union perf_cached perf = READ_ONCE(cpudata->perf);
>> +	int cpu;
>> +
>> +	lockdep_assert_cpus_held();
>> +
>> +	guard(mutex)(&sched_domains_mutex);
>> +
>> +	if (perf.highest_perf > amd_pstate_ref_highest_perf) {
> 
> Btw there is other side to this where all CPUs of the highest
> capacity are offlined and you'll need to recaliberate the
> reference again if you have efficiency and low-power cores.
> 
>> +		amd_pstate_ref_highest_perf = perf.highest_perf;
>> +		amd_pstate_ref_freq_khz = highest_freq_available ? cpudata->max_freq : 0;
>> +
>> +		for_each_possible_cpu(cpu) {
>> +			struct cpufreq_policy *policy;
>> +
>> +			if (cpu == cpudata->cpu)
>> +				continue;
>> +
>> +			policy = cpufreq_cpu_policy(cpu);
>> +			if (policy && policy->driver_data)
>> +				amd_pstate_update_cpu_capacity(policy->driver_data,
>> +							       amd_pstate_ref_freq_khz &&
>> +							       amd_get_max_frequency(cpu) > 0);
> 
>                           This is the most convoluted condition  ^^^^
> 
> If this CPU has "highest_freq_available", doesn't that mean all the CPUs
> in this system have "highest_freq_available"?
> 
>> +		}
>> +	}
>> +
>> +	amd_pstate_update_cpu_capacity(cpudata, highest_freq_available);
>> +	x86_topology_update = true;
> 
> I think this really calls for an arch side helper rather seting it
> openly here. That should get rid of that CONFIG_SMP checks everywhere.
> 
>> +	WRITE_ONCE(amd_pstate_cas_initialized, true);
>> +}
>> +
>>   static void amd_pstate_update_limits(struct cpufreq_policy *policy)
>>   {
>>   	struct amd_cpudata *cpudata;
> 

