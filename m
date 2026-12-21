Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835080;
	b=m2S6q7cYLMDoLrHWwMwxBkVae+a//WBebyApxn2Su53A9E54QhcyCIp1EgIyhPjHSgHV
	 athSvjdo43vf5dgIY1X2nbGclxJWDxqi9QdPgfa5ABDGRAaWM7oqLt7QBsG6NxuVFv2I9
	 d+ga0JfjTEO8fgv/vkFBtvqIWBiKwwr77r8RPgSDXgMNOscDs+qbkHiN75T1OQfbCO2On
	 GgEov8QqFooFaOLdJTtLiaXyuUWVv+qyU45q+NvCszSFGb7Qw8+De1cBSxNTaZakZaZB2
	 9CPbqua7SyAIJmJb55FfU+islhYmVlMDV5lv3lKnoaoMc84eaWTiuC/fObAQvALHqyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835080;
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
	bh=k8EbHEYC2crPnWT/imDfdeeRUfKhnlMgjZP1EU7d0HY=;
	b=qlZ/nP+E+HU/HilaiMLqqnYkzxyHH5TzgmXrM+9wq4cDm2OvTgFUwMN9l0gm7vLtwxJD
	 4PUQmIOva0tmlJxR44PRDmVGe3Oo3L9HghXKN4yHZN13F64oXoXZu+7YafGPz4bnxL8Cz
	 Syd+uGih+5E8XTi68zifPq0ZYi8DHkj1mIQ9v8Y8WQrhKcEpOHlCaYHntm0bB0bstv09Y
	 xl8tuLodd2nVAWJUaV7MZtUO2mNkeFmoXU1TNsN07rOiGsgfh3Jx6QQS+ahUKQNI2dRpu
	 2wcJALokmCxo37L0MPSLLbRlzL342/Mleea94n7nfAwaVF9mJ+zEd862b0fyl3LD3Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b="e0r83/Zj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.103
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023103.outbound.protection.outlook.com [40.107.44.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C721D606A333;
	Mon, 21 Dec 2026 06:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C721D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=e0r83/Zj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BDhbU3OP9SObKfWTIZHGuS/Xyfi975PYl03FSS656+1JkksTd+4WeQUFjiSJIVKItXu5InY3bPhZSSG0XM+c3rCpE+fSo0jaB8M0awdQFas2mO6HIayUMS7K1LakjLM3fs2lPsFKcy5iN3hioF+l40n9oPq1f9zraSFMXSLbwRVeW9oLZyD7xTapU7fG9G3Pn4s5QKtCrc0pKNGbGSBKjmcXraUGhqnDmgXXSdoxISkhJeKBC6feyQW8d2xlDsS22eVaqSmh6OB5wiJgMIYFaAiyRNKY4BhinCzdGxBUWvVl2ZraCDigVHgloBk7HNsmwIKjkCVjYwG/N5py9oASDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k8EbHEYC2crPnWT/imDfdeeRUfKhnlMgjZP1EU7d0HY=;
 b=sDaOws0cfibWg3FvX8M2Fv8qZraXM/UFi9ede5fn20XcjofzAnLF8rG0oDhO8E0EuFiJOSTIgtWD48Zm+DwZhofzLWZB3F7HOIaHRnhl4UD9yeDtPc+UXB3oFoVI5CuwMZLYbutk7aPCZoAvxCi77U3jAc1beg6BDWC1N+Dsp4sUFZjQdEe86ZxPZbM4KeVM4rMncKRlOxEZRn+jvyyZBk6DQsq0kXua9MLC3gW8Cx4uQT+bCHrb6rpZzy0Y+i0o2y/U+ZEEVd7mhELXUVoeJusQr5+Na6okDam6e05mDvLIpIRO8fRrych84YQXNRs+F/0+x62M15/B3JDOgYktwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k8EbHEYC2crPnWT/imDfdeeRUfKhnlMgjZP1EU7d0HY=;
 b=e0r83/ZjgPUD8evlut8mJaFeBO9lGbfAPufTdWcAhd+mNgjUB9pdKD98h5evQCFQvZn2JMq12mhmb5tf7xuScOwLhV4fLHgoIHE4tkp6k5OFKtoqeNQktPnOEAPM3grB2DXZtxaQaUnoHs/FqVutUgV6xWlM6y5uCCTxero+mSzFuk7k3VktClSLiqURfAhfFzTqwhvwCrqKPjc8NEBMO9WCieUnwR+KKQnxCuTjx+JpbNCC4kR6KJiJjAJF8Fd6uilb4NeXQHOgQ9OI2j94OVH5a4MyhmuPxcRDRL4vYxkkPLRNuKLxttghexO8FQvOhpc20TegtkxUAbYzNkD7tQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SE1PPF994939445.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 06:37:54 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:37:54 +0000
Message-ID: <b612c527-3835-4f62-9b84-3054aae0e96f@amlogic.com>
Date: Mon, 21 Dec 2026 14:37:49 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] cpufreq: dt: Support multi-clock OPP tables
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
 <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>
 <ayizfY-Mv3vCUgQg@vireshk-B250M-D3H>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <ayizfY-Mv3vCUgQg@vireshk-B250M-D3H>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0058.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::9)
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SE1PPF994939445:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1acf6acf-bde2-4712-ab6c-a8323df28c2e
request-id: 60459509-7162-4a08-36a1-08df5f2cf122
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|4143699003|5023799004|11063799006|56012099006|261009221227099003|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261022113327099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7OACcr8Y2vy4D6agdoIWxow/4aoZqGHaCpBZ3+uQHZG6PaXkn92Hl1CUczwe/9gYhXqXEjDBeESMkeGNUq3MI/QqnhY9VobQy6jz2kN91ET2P9FXFze2kum3zdOzl4Geb+REvHJcyBsPzcfDE2EUqZsWpojEqp1v4oGgAn4e4Fep5bOBwLBzmlHKqoga8zMtG74pRml3iev6UW5BSYNsTZCxgcKYPWY98W8jJDkSPSoeHBVrWUmY2KSzUc+on8XjmG6vLvnGDDDlu2V/eZ12Gs7WJNAAmp7GHJF050Cy/XiKZ25MSDmU1yswfOF1CzU7LmPF4/LBcXkhhSdUGvVMiBP4Wg+y6ReVpAmnAjnQMpdhLE1+uX3GG5bJMBIcLI2KAggKWSrznE6R78lSkFM8LMqGO3NwDsfWuMxSnBpcjQhTjfzb9CUH5lKWdOGmssLtlQrbCyi/HTtpA6ztml5p4p/qCQj7aZuGhxhyoluuH9kDDyuOtQN5cX+77j5X4ilP9qChcgzPGDPb2Xp5vossD5U5xWr+jmLGVlDIyftAvIE//Z6lX/KxkTEqUk8ZRBb83dD1cCz64xpm1R5sK3bb86P8SfP2qXDGGgHEVTYAX1/JRB7bS9j3KK6d1EZktEv/zFxscJBkgAThBnW/MBfv4YlizudHoVWq4YV2pZkRX0k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022113327099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFJMS1p4anRqenpFVThoa2dlbTFZUkg2T0RaVUp0WG5iNmlaSUZiUy9QZzAx?=
 =?utf-8?B?VHIxb1kzZ1hxVXp5VndxQkN1anFqTG5XSzR3TzJrN2dJK004UWNKQzhTSktK?=
 =?utf-8?B?RmlOZ01LcjJBZ3RTT1JvcGtycUJDUWh2ZWpVZThIcUlwQjVraExkcndNbWtK?=
 =?utf-8?B?N3V6OUp6aXViKyt0VWk2enpJWkptL2VQVGxzMzBFdktZcXQrR1dHc0tOSlhD?=
 =?utf-8?B?SHdkenpwNG9ZNW01WnBwWTgrUXpmeHZ1eFZveDA5QjVJNWJlU1puNnJtTm9s?=
 =?utf-8?B?bEhpVkJzbTFNVGtVZEJVbko4U2g3MWhLYnNLSVZlS2tHaWtEdkpWcE9nY0NY?=
 =?utf-8?B?Mk5aVTEvRkFtZTRTS3VXLzRtU0tqZVE2Nkw2ajlESVQ5dFlGN2gyWTJoT1hR?=
 =?utf-8?B?UytQK3A4ME1RenU4L1NDdXlPNXp6aDhWQ0lWVVNsTk5JQUF2RGxIWmpFa3A4?=
 =?utf-8?B?MkhreCttbHRxZFhmR3d6MlFwZE9jNUZoQVBqb0ZWcGtSVmJ6LzR4OWFLYllV?=
 =?utf-8?B?dUdKSGdIWTQwWWg1UExjYjhRaHZmWk1EV2dFZzdLVXROUzdPMWh0dXU2Vm5x?=
 =?utf-8?B?NlF2VVA3cnVwU0w2RzJiWnE4NDYyRG91ejhjZVExVjJScDBYUnVGcWMzQms2?=
 =?utf-8?B?R0pJb2pTMXRCUXl6T0FPUitlQ3UrSTBrcG1ndWJaZjZhWW1WdFRVQXhEM1hC?=
 =?utf-8?B?T0FqWS9RRGU3M0JGSmR1Mkl3SFUxZXIwU0tGS2NVcWhaOXE4NElZU2x5alU4?=
 =?utf-8?B?K1V2cy9IOVNlcVQ0WTRnbGxJRkx6RlhiemFCMzFZU29ZOXV0QnRVTE4zanBq?=
 =?utf-8?B?YnF4UFgrTjB4LzZuY2JsYmRidFdEWlZ5dWJXNVZZMDUzQ3hYMVd1aHovcmY0?=
 =?utf-8?B?b1dibERFRmhuaERBYUZoa1BOVkdrMWN1VmNya0lZZlBncWJQdjdDVmdML3Q0?=
 =?utf-8?B?TldlejFuMHdrbUwzNXE3cHhLdFJCV216WE9mNGFXZUVmaHZlbGhYalNxbnQ1?=
 =?utf-8?B?a2pXaGZ5T25Ta2JrNWRBakNBSDZWakQ1MmFtVFgvRS9qcXIzOC9CMFZKTVJ1?=
 =?utf-8?B?ZEtrNEVtVU9BMGlCSnpPT09ueHZ3eW5DSHQ2cjNXVkxUbXprYWsxdXE2UEFO?=
 =?utf-8?B?dStHd3VrMGJHU0c0Z0V6QlY2NjYrVC8rQUtiUEJ0b2d2c1JGblc2ZDdnTGN2?=
 =?utf-8?B?Tm9Ua2RWbGNGd0oybGEwWU5qdVBLdmxrVjNkZ2c0emh1RnR4N1VISXdndDJl?=
 =?utf-8?B?YlJ0a2wzNklzNjI3UDluSXZ4Z0dUK1ZFYXhmcXB6MGdpaVVYUzl1d2pIYWw4?=
 =?utf-8?B?U3RhazNTQm9UY2psTEYwZkRybnJrWUhVWWdheGNEa2VBUnluNFhpUHhjNEta?=
 =?utf-8?B?U1JBZ2I1WTIyc3YrWWV6aC9sMjN3K0NmcHAxT0l2dDl4QUFkSktpOGdMbHFp?=
 =?utf-8?B?MnBRU0d6c052MWZyWGF4Ty9nelJqZFc4c2R4Q0F3REZ0bGRDVmJUZjZ5L1Bz?=
 =?utf-8?B?cjgzQXhsTWdlM2tLbGtPNmpHVUtIZ0hKWHdmUER3RTNDOEFwYUVJR0dnSzA1?=
 =?utf-8?B?b2tYcFRiTTdnbXh3MGVwY1cvRUFaZnVoMlpnSm9WWEptNmduMXpOL2k4Qy9v?=
 =?utf-8?B?UUt5aWc2MmhVMDZpZmJQcGRGQVE4Y1JrelZ6RkNWYmszSUxnTkZWblZpTkt2?=
 =?utf-8?B?RTgyRC8ycGxib05EQWJQTzBvMTFsZ29kSUp6Q1pPKy94Y2xvMlBqTWttb3Ns?=
 =?utf-8?B?bmdzcitReURnWTJNdndyNWJvODJ1REVuQTZDQXp0RGZZRHpmcnZlUTA1UVdV?=
 =?utf-8?B?Y3U5aVRKa05kejhPVVlWM1Yvc3h3QTN0azZRWkhLN3ZuN2FIWGplQU1SQzh6?=
 =?utf-8?B?dmlsL095dy8vZTgxbGR2dkdXVXdESFljbHJYRGE1RFpueDVDMDhwOVBoK2JL?=
 =?utf-8?B?UFZCWUlCdGJPU3BRQ2JHM0lUZDQ3RmhhS0dSSXRJWUIyTUhYRmdjd09kUkRI?=
 =?utf-8?B?NlpCVEpSSXZleDRrSWx4cmxkSkhrUHNWd1FqeVdEUzk2WDFFRWxoc1o4NEZo?=
 =?utf-8?B?UVA3NEt5Z3lqcDVYQUpPbVZxR04xMXZBRTl0ZjMrc3VaWE80T3pFb0p1ZFAv?=
 =?utf-8?B?eVBZY3piZ2k3M1RkL0IwaDF2YjlMdFlhT2RDZm9kS1dQVENteVFwWDBmeFgw?=
 =?utf-8?B?L2NKWUlTY04reHNzc2YwUGtaNTBaWFd3elU0Uy9hTzNJU0MvL1RHenlERnpo?=
 =?utf-8?B?YythQlRVNkVMbHFxOWo1MmpLVFNtSnBLaFZ1eFJkSzRDZ2NrYTNLVFgzQ2xM?=
 =?utf-8?B?K1NEMjUxb0JYaFlWWS80aW5HQU96Qi80QjFmVDBwUk5mSGMyd0x3dz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60459509-7162-4a08-36a1-08df5f2cf122
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:37:53.9802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3QiN4IEGbgPbW0RZ5ZTAbH5cS6Q7cxo1ffQLA5WKiMYxfSX8zEBJ8WoxlCH2Jd/ioZi0TXj5YI1T/5rfnuNbDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE1PPF994939445

Hi Viresh,

Thanks for the suggestion.

On 12/21/2026 1:05 PM, Viresh Kumar wrote:
> [ EXTERNAL EMAIL ]
> 
> On 18-12-26, 17:12, Chuan Liu via B4 Relay wrote:
>> From: Chuan Liu <chuan.liu@amlogic.com>
>>
>> The cpufreq-dt driver currently changes frequency through
>> dev_pm_opp_set_rate(), which is intended for single-clock OPP tables.
>>
>> For multi-clock OPP tables, use the first clock as the primary
>> frequency key to find the target OPP, and pass the complete OPP to
>> dev_pm_opp_set_opp(). This lets the OPP core configure all clocks
>> through the OPP table's config_clks callback.
>>
>> Keep the existing dev_pm_opp_set_rate() path for single-clock OPP
>> tables. Use dev_pm_opp_get_clk_count() to select between the two
>> paths.
>>
>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>> ---
>>   drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
>>   1 file changed, 25 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
>> index 7d5079fd1688..10189b66c310 100644
>> --- a/drivers/cpufreq/cpufreq-dt.c
>> +++ b/drivers/cpufreq/cpufreq-dt.c
>> @@ -31,6 +31,7 @@ struct private_data {
>>        struct device *cpu_dev;
>>        struct cpufreq_frequency_table *freq_table;
>>        bool have_static_opps;
>> +     bool have_multi_clks;
>>        int opp_token;
>>   };
>>
>> @@ -51,9 +52,23 @@ static struct private_data *cpufreq_dt_find_data(int cpu)
>>   static int set_target(struct cpufreq_policy *policy, unsigned int index)
>>   {
>>        struct private_data *priv = policy->driver_data;
>> -     unsigned long freq = policy->freq_table[index].frequency;
>> +     struct dev_pm_opp *opp __free(put_opp) = NULL;
>> +     unsigned long freq = policy->freq_table[index].frequency * 1000UL;
>>
>> -     return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
>> +     if (!priv->have_multi_clks)
>> +             return dev_pm_opp_set_rate(priv->cpu_dev, freq);
>> +
>> +     /*
>> +      * The cpufreq freq table is built from the OPP key, which is the
>> +      * rate of the first clock. Look up the target OPP using the first
>> +      * clock's rate, then let dev_pm_opp_set_opp() program all clocks
>> +      * of the OPP via the OPP table's config_clks callback.
>> +      */
>> +     opp = dev_pm_opp_find_freq_ceil_indexed(priv->cpu_dev, &freq, 0);
>> +     if (IS_ERR(opp))
>> +             return PTR_ERR(opp);
>> +
>> +     return dev_pm_opp_set_opp(priv->cpu_dev, opp);
> 
> Why can't we have the same path for both single/multi clk case here ?
> What about using find_freq_ceil followed by set opp for all cases ?

I tried using dev_pm_opp_find_freq_ceil_indexed() and 
dev_pm_opp_set_opp() unconditionally in cpufreq-dt, and the changes have 
passed testing on both single-clock and multi-clock platforms.

With this approach, we no longer need dev_pm_opp_get_clk_count() or the 
have_multi_clks flag in cpufreq-dt. I'll drop the corresponding patch 
and simplify the set_target() implementation accordingly.

> 
> --
> viresh

-- 
Best regards,
Chuan

