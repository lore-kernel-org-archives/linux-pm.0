Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368658;
	b=IdmUP42crUD0K0hp/VsgAmLH30gQNa8qzxxDFmYhn5vw9pnqDMrYkKxITS+RI/40TiqE
	 WPftAJ29fJ0oqtwthE4NyoroCb76a4qjpDDP63Q1XdetS+qABu8VcBoxawNjb0OI4QU+9
	 dCgIkk1Kqdu8bgjq6IcvRhKef0devW8BCvvLq1qb+/VSvWJ+2OuXeRkrsKIHIPPcTLnRq
	 Zvet7h0YHhj6bmIvVla1TPUveVLIkggG5MeUpm3m8oQeEgp2arR6jB4rT2QHc3N2/si07
	 guTtlhVwihEdP+F4w/B7swlBziwLyhY6RCEVR1LUXAzOzVjzryctYwB4oqrTtdx3Shw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368658;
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
	bh=JqBdnPfEafr/GmGY6IWNcO/duuOgmdUUrqJ4YfyE6N8=;
	b=iZ7CvAXmnKqlZdIIDfHZ2VZb1ocKUSALvMnWlpqclOtV4bIt9JyxAW7UZ4dTagZs0tNw
	 zR0HsY6Dm9RVLFztncQisObGB6IAHpV4lT+SJBH1tE3nNctR346+PcOKJBLYFhb/EGKn0
	 A0ey03YUTVT8hrqC4KNpEZCCP7zedVMdy5H+cjDvSmP4Z+iXRWbEfDnhNK83V4rHz3ySc
	 dlhqUF2wADurxe88Yf7fsGJQ81A0hXcSntOt3bK8ae3rHfydbZ2qtjY+GVtYJRiKrKLF+
	 RiDDIshlxbyLKSchuZNypfXa9+PkenjJMf7N5mlL/CGpjCu4383KHshpRQT/7V0+aFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=yWxM1eJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.123
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023123.outbound.protection.outlook.com [52.101.127.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEC1606A322;
	Fri,  4 Dec 2026 07:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=yWxM1eJx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQIYYFDfQO2NbDuH+onvgs+NHTTJ9QwlGU+F6eH7J8LAYDlPKxLHRB/wgqqWt9JgDxeUd7MCoQo887tC0c91nPJpQ6j68//L3KHH9HmXr+rBogBNuullWkGdOdHqVh7gB3U5SriqZ56AGKFMBW6QTY0GrsZF/yLj+u/0zqFc/rKqHxK1m+pQ8lRzmg/bJSP0dC7L/SeDmi/nKeigzsMY6rDuFQa2Eb2q3EcZnib8jxrIQxeoZzyzNmjuGxmm95F8AQvFhw0tiTgZw4wdZJZCzS9jOaeGcPhiFvaFh34xmisLEpjmEahtZUvBWCX5LbH27g9u/o2+hzkuW5JoCYEr1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JqBdnPfEafr/GmGY6IWNcO/duuOgmdUUrqJ4YfyE6N8=;
 b=j2ioVTYzYkCk9fZn9oM5gSXoNelc3x2q8e4D2lBQagrvKbFkXJ+KmWPd6OWMcm113DAjluDbgwNEDcsyJOYAxXjQKIhsLNNyv6mbQR8kMhuhQbAJ1p2+6ac9QmCMnI6yaCXgqU+yeR1esi+WprmjdQuSVD27BW1Z78ELRmcRr2M4oBAERCtBaxxOcXJhnCREUWCg0dgfa+HpMGl2gm7f4iDvdVhr2jY8lEpCVHGIPOdC9jNZ39CbYraf7D/cxagJFGb9tzwMNFcIV1wS3fhq8ma3AUyHhnPdbKe82aQo48IC3ArALI57b07l+GWwC4u6aldc9A9bFprVVGbxOU4qgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JqBdnPfEafr/GmGY6IWNcO/duuOgmdUUrqJ4YfyE6N8=;
 b=yWxM1eJx2jDptG5T+u0UaN7lmoAfxvT9eBRkbSFshpsHpcG2d8pcwVTyaBlB+oHfsv0LwBcU92OjZ1ExtzwqJlGFLNGtmdZmgQcHPthefi8GIt2b6iQ/je8w2wY4tLbMchT2R91EzTcNQ38Jp1f6adLqpIwtrCSbeSiktXp2wdFZa/GvDYbUuks/xldKwXLDFw9X60E3kXgY4V90W6O/Afh3cOHKfxRZ9QOFypLL85cQSK3RrNFru0cD+gaiChetdI5BCrWfZ6Tv/ob5KQ9KFgMA8qqzJS5I+N0HWUOB4/7rnH/TsCAZOuW1umHMDNHXaURF1M8LI7HrDDELOXOM6g==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by PS1PPF172F628C4.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 4 Dec
 2026 07:17:34 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 07:17:34 +0000
Message-ID: <c8b54344-cf8a-45e2-bb9c-c450ecf20af0@amlogic.com>
Date: Fri, 4 Dec 2026 15:17:28 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
 <0085e298-fe27-4e10-8e8b-0bde027df5e2@oss.qualcomm.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <0085e298-fe27-4e10-8e8b-0bde027df5e2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0014.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::20) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|PS1PPF172F628C4:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b56be06-c080-4f02-a6c9-b2729a25ae99
request-id: 0836eb49-f44a-42a0-71ae-08df51d6ab05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|13003099007|22082099003|18002099003|10067099003|56012099006|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	aif1tvI0nHksyoJHJkV8vbZ4GxuS1zbBJAzhBoi2bCFd8ee6SzDyzdMRTH+iFM2oikBDv1AbrloDTGctSmB58G/aTq6OkXktSZZJU9M3OiR6l+BIAqRwZRPJwoZOxSzP5Vys09YPX3J0Lh2E3zBgmgqOh8toLDuvYMIyAbrWb4YBTYt7RQ445StmbhZak2903TwYSf4B4lIV8F7cVLjIHvHbN6HKTkcoRiCQNaygDBH/ZeduPpgu+ZBrW/x7zUKa2D+TUte2Ga7I+3pz4wqhe+qHMSmcc3hA4No+XtFIzF5OhPkGUNSv2hO5Smzxkd43vCy/V0oOw3KUazZgBh/yFBHn67tnXBZmileKcSZfPjSw74pD15rbgzAaPDGF03y6+w8R04ty2t2YieU2sUWr9WLMqlZPIkfw13PUVOMkbwF/ffW35FAOKFSybx31DUlAGBNfc4HETdQ+YBsrVrxcnuwTJtJlDwKO0daXHN7+u8mIkuR6H0En0jp+cJJAlm5fRzGwDDL5CaMtp5sV2CHb4CtTWvabD0F+23nx13q38LIwcgGRUZVW77Pfq7ZZbzlEIckMiOBgoaGuyvqcMmi3CXEdZQ4hg+NBn2kqT7FPyB4bhXMVqlhMxL6AECkqXOVt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(13003099007)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3Q4TFpSNCtiN0lUYjBab0RxSDV1WUJ6bVIxZCtIT2lDRU9IbXBWZklnRHBz?=
 =?utf-8?B?bjRST1gyTEJUT0U2aFJnOEZBM3VaM0w1K0RSbjVOUnNIZ3pBMWljMVBmZk9q?=
 =?utf-8?B?YVFkakNTRlFUZXBBbEMvWVJNN0Z6aVppMDhtcTlYRVlSMXMwRzdMRExpbVR0?=
 =?utf-8?B?WnNINmJIcGNPTTdZR2NCMHpScGVNSTE1VGVqQ3l5TklFMElqbzZpbm9taGEw?=
 =?utf-8?B?d1RUbXVodTV3STdrSW1jbDFMYjFHL0NURXFkb1JJM3lZVy90ZmtyQ01VY296?=
 =?utf-8?B?TXgyTlZxR0pBWjlCRzI0azRTVU9VVFp4QkxDc2tYTUlvQlhFbXIxbWpMSEVk?=
 =?utf-8?B?VnZoR1pILzdOeER1RGJyUEJJQUtDTk5hbElVdVFvRmNVSmZlOUJJRkdSV25P?=
 =?utf-8?B?THJmTVdpbWtJbEdLZitFbWFMR0lFRXRiMllhd3Q5NUU0akw1cE5Cb00xR0pJ?=
 =?utf-8?B?T1A4Vjd1ZThYNzh1bDFjWUFnTTdYSXRQR1A4QWdBZ3lKRS9FaXVDOGV1S2kx?=
 =?utf-8?B?NitlaHVKakNWbkFyUUZJbXcxNGdHWHdOMWp6cVlXbXgzRU50TTZtajJJcFhV?=
 =?utf-8?B?NjdPT3Y5TUdmeTdJc2RETlBUZHFTSWw2bjZ6YzJTM2Rpa3BqUDg3dUFnbUg1?=
 =?utf-8?B?R1NUZmZxTGp2cDd1MHZWTkN3eUYxdmhHQjAvNnBRbElkNk5JSVdvdlNDa2o3?=
 =?utf-8?B?UGphbEo0VkQzK3U4c1FrWUpWL0tXZXZOQ3ZpTGJaVlVoR05tbE5OT0hPTDJ0?=
 =?utf-8?B?aFdpL3FsZHA5VnVDYnZBRy9jTHdkR2NnV1lNZ3ZZeGlZcm9za3BJUE9VZHRa?=
 =?utf-8?B?R0JnaWV2SUcvczZkMW1kM004N0tmZi91aEZtcUMwMkxuTHlMZFcyaDU2ZHp1?=
 =?utf-8?B?cGhzSEx2cHh6M2dZQURKUmUxM3Y0QlVlUHRwUkduVjBxZ1cxODlnNkxpMWxC?=
 =?utf-8?B?ZGhXZmRINGlEZkZuRHBXNW8xRGl0Y3RBS1E2aXJKNkM4N2pBTzd3TVhDM0gv?=
 =?utf-8?B?a3gxUWswWXpWeVdkbUh6cnM3a0R4MW4wemhVNUZBMlJWWUF6VCsrUjVoYTZo?=
 =?utf-8?B?OExVZjNyUU1ZU1A1M0tpTFN4M3JXWGZOUytUcDIzRGdLZ09veWhkbmw5Y3Ay?=
 =?utf-8?B?ckhtL0l6NVp4NWJ1dnNyOGowamhhRk16V2lLTDZNanIyRmNBcXhROTVvTGUz?=
 =?utf-8?B?WXpYbC9QN0xpZGVCcU9POEJiMVNNOWcvQmcyVDh1ZkRybXdOTDBNU1EzblEz?=
 =?utf-8?B?THlOMlAyTjV2WmZoMVVRVklvV0lDQ015K0p3WHIxZzJ2VGVhTGZDaW50TWhj?=
 =?utf-8?B?cGFSa2ZMTkw3M29rOXdNWVR0bDZ4T3lVWDM1RXVTSDBiaUMwdU8vbGNZbmsv?=
 =?utf-8?B?c3NqbUR0RTYyQXcwT3RpemQzMitlQXVvdjBiNGdWNnNndTJsZTAzbThyOUd4?=
 =?utf-8?B?VkdjbUs3WUlvbjUxeERyRFp6NmJKWUxvZW00MG5VV1laUHJIdzVmWnNLYjI5?=
 =?utf-8?B?bnluV1VsSko1d1FSL2hEQ2kwQzRqQ1dyM2tVOGorbjd3WThhNzhTcXB6cGdm?=
 =?utf-8?B?WEZveFA0MHFiZy8zbDdPZ3JWOGFoVm9Ld2kxeU1rQzNKblcvK2g3SmRRWEJL?=
 =?utf-8?B?Y096UmZ4b1R4UTBjOENWcDcvTlJsaFlTMytSVnAyaE1KRm51VVdUZE9PdSsy?=
 =?utf-8?B?VWQ2UG5zVzNXckJncmora2poSWZSSHh4elU3a3dUZmdJVURab1MxUWNNd1Jo?=
 =?utf-8?B?NWNiQmlsY2xvZkp5eU9PZzFxVmlPQ2J4dE00L3NxeHkxdUw0SkNpS0hFaGhs?=
 =?utf-8?B?cFcySXl6bk1qUjY2QlhXNm5EYWwxcjhRNW5hM2lyUU1zUStOa2NaZDlwaFpC?=
 =?utf-8?B?OWNrQ09xUCt6a3dieWFDRUpSRkNvM0FGenBNODRzVjdrcndQS3N5TkxIS2Zi?=
 =?utf-8?B?ZlA3MjFoV2puOWpIdENoM0NNUWlndncwMUFhK3JMemxzZ29zak91RkhOcFo3?=
 =?utf-8?B?TDI5KzVJcG5mZS9wWXA2ZFh0UnNKWkUxSTVhMXNIYkpVRUc4eFZnSkgybGU2?=
 =?utf-8?B?bU93Q2cwY1FBdHNHYVVGaEJBYmlBcksvL2VXOXB5aUVReTZndmV4d092bXJk?=
 =?utf-8?B?TWRmTzdGQ1ltZjlOOGlVcWgxVHBVUzYram9EM21lVjJhdXBGK0V5MDRtVkFo?=
 =?utf-8?B?REZ5ZDV4cjgvMzcwSWhVTnpJbU5zRXVWZ3lXOUl5K1E4Z1pUSTZFckJFK1JU?=
 =?utf-8?B?aU1XV0FCTjFmWEJ5TmVidjFJYndTT2FscDg0NDJiWnNrbWlhNWZIT0MzL2h2?=
 =?utf-8?B?YWcrSGUvdWxWOThxcUZFbzVrSjExVGFXQmY2N1JYSDBJV2hXTDdBdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0836eb49-f44a-42a0-71ae-08df51d6ab05
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:17:34.5978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jglasHZ72xRbYnHwX3IvnLM5t1SqZ+oO6HZ55Q4RoUN0ebgKM9riTwUzya6dVBF/LeRP9VNszE61czrgpMYXXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF172F628C4

Hi Zhongqiu,

On 12/1/2026 9:50 PM, Zhongqiu Han wrote:
> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问 
> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很重要]
> 
> [ EXTERNAL EMAIL ]
> 
> On 12/1/2026 9:01 PM, Chuan Liu wrote:
>> Hi Viresh,
>>
>> Thanks for your review.
>>
>> On 12/1/2026 6:12 PM, Viresh Kumar wrote:
>>> [ EXTERNAL EMAIL ]
>>>
>>> On 01-12-26, 17:34, Chuan Liu via B4 Relay wrote:
>>>> @@ -2376,24 +2376,24 @@ static int _opp_set_clknames(struct opp_table
>>>> *opp_table, struct device *dev,
>>>>        opp_table->clk_count = count;
>>>>        opp_table->config_clks = config_clks;
>>>>
>>>> +     /*
>>>> +      * We could have just dropped the "clk" field and used "clks"
>>>> +      * everywhere. Instead we kept the "clk" field around for
>>>> +      * following reasons:
>>>> +      *
>>>> +      * - avoiding clks[0] everywhere else.
>>>> +      * - not running single clk helpers for multiple clk usecase by
>>>> +      *   mistake.
>>>> +      *
>>>> +      * Since some OPP helpers still rely on the primary clock, update
>>>> +      * the "clk" pointer to the first clock.
>>>> +      */
>>>> +     opp_table->clk = opp_table->clks[0];
>>>> +
>>>>        /* Set generic single clk set here */
>>>>        if (count == 1) {
>>>>                if (!opp_table->config_clks)
>>>>                        opp_table->config_clks = _opp_config_clk_single;
>>>> -
>>>> -             /*
>>>> -              * We could have just dropped the "clk" field and used
>>>> "clks"
>>>> -              * everywhere. Instead we kept the "clk" field around for
>>>> -              * following reasons:
>>>> -              *
>>>> -              * - avoiding clks[0] everywhere else.
>>>> -              * - not running single clk helpers for multiple clk
>>>> usecase by
>>>> -              *   mistake.
>>>> -              *
>>>> -              * Since this is single-clk case, just update the clk
>>>> pointer
>>>> -              * too.
>>>> -              */
>>>> -             opp_table->clk = opp_table->clks[0];
>>>
>>> Why is this change required ?
>>
>> OPP core uses opp_table->clk as the primary clock in several paths, e.g.:
>>
>>    dev_pm_opp_set_rate()
>>      -> clk_round_rate(opp_table->clk, target_freq) [1]
>>      -> _set_opp()
>>         -> _find_current_opp()
>>            -> IS_ERR(opp_table->clk) / clk_get_rate(opp_table->clk) [2]
>>
>> Without this hunk, ->clk stays at ERR_PTR(-ENODEV) for multi-clk tables.
>>
>> [1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/
>> tree/drivers/opp/core.c?h=v7.4-rc5#n1439
>> [2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/
>> tree/drivers/opp/core.c?h=v7.4-rc5#n1245
>>
> 
> If making ->clk the primary clock for multi-clk tables is acceptable,
> the "not running single clk helpers for multiple clk usecase
> by mistake" bullet in the comment above would be stale, and the @clk
> kerneldoc in opp.h ("for single clock") would need an update too.

Thanks for pointing this out, this approach does seem inappropriate and 
I will discard it.

> 
> 
> 
> -- 
> Thx and BRs,
> Zhongqiu Han

-- 
Best regards,
Chuan

