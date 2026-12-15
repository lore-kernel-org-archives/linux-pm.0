Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301849;
	b=NEc9qA4+j/l5fGJJBIjFnhrool5fu0anIEt4ANKCFjnwL8BHqHz8x11n9n0a8a3WHy6Q
	 I5TR5sis1zA91OTnmZTv8SZmjksbELL8ZrBYabofrKNrcdg3O9cODB0978wvvhbKNmpfc
	 KyJD3Ev3YTs6g7DbmNTvLIW/illm8KVw/UHMlMrJVfjRYMcjlHQf9aHvDk8dnNkqBK/pL
	 WdsyZafN98qky+i0qLSLNXkeGhyjZDhD5VBegkJRiRf2ZfdwwUu48iMb3b7o2maJdC1gH
	 VrB0LORQw+kiUhqJZLN7+7xTP9kVwuVNNVGOxLr86JB7BNz/QfcsyuoCPymF1haASFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301849;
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
	bh=jZ7C019BuE6tRIy20baSq23oH26zMRm8CyqeOVBGZGI=;
	b=WI/15U5JSeq1vWwrSDmd2luvH9p96M4Jug13CV8DiC3rlDgM3OuEGnZobUJv1QCP/QY3
	 f9Unarc3JAs+gETv+60idICVyqAAi351neQDu+tXchsPfeY+pz2pfMlb/fQIhmybQNge9
	 FrN13cEd3ZpJDmnIJ5QdgHwBg6jm1Au4TyEvJTRfDaWMb8cUHVU1+/VbdgKNE3S5HKhee
	 cKjUprPUCFNn98NgkRHVtjkfnkD91x3rdQFZI4mQTfkLR2yTJFBWm7mRthq+nuS7j2NIu
	 oqxpIA+h/ullChPqJx0kjl15PeszgJxNI+T6VRsBGsENsNxeZocUP9N3nX8LH54IACg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=qC2vSzPG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.95
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023095.outbound.protection.outlook.com [40.107.44.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA5F606A31D;
	Tue, 15 Dec 2026 02:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=qC2vSzPG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eeL36itjH56td/GOA9TPcQRh9qKNMgc0hAkPdFJ3pxES6Wr5cUVnCKtWykatJnkc7PC88e4qBoSxrU2oODkXwZlh1vxzPWt+I9HjjFbGdGpB7hVS0vs9sIkMffGWSiObr3Uf1RESUQsDiZBD0PgN1ZEdyjZFGyfc5jXMVuNsxskVc+a894KJ20yjShoG3ALYsrbICoLorCFSNyd70+oVu3HoEtaFlcttxkUqUrpDF45/STuOxPUE6jmN5Gqwxu3sJTtbVbRiyyz5vcGcT7XLz7J4NTeOxU05QDeiKusQO+7rVeLtWuAGN8TV2JG/3Dp8OEh4qK8eDJLmsNjXTUueWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jZ7C019BuE6tRIy20baSq23oH26zMRm8CyqeOVBGZGI=;
 b=e0VM9hcl1hxdrgIjk+glGLeKdfCgwe0FIDAP7ENKD8vp6AaOhMjkX9N7DGEOCczxUiktqTl62YplWLvHTxRR3OTgVHDhu5Y6Lf0G2+y5+80JlWXyGMdeLOW+shbARYs/KNaOrkMUpI5E7iDxag0kIMwyPtyCd6TvNR4w+j/OkAun3ijGxmoDJ9FnWoVDnUbhjF8NjXOLQ0lQJrnqMOj5gIEtZf8KSNIe6WIqf27JRdiFsJZha9KKqcGVfUR5WLLjIxHRcVz5J7G3ADakgAOJcEUJCPWIZhC2voVYuzOqCw6SfbjfQacATA5QZu5fmKGi+hU892HrDvxU4jMfjlQZKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jZ7C019BuE6tRIy20baSq23oH26zMRm8CyqeOVBGZGI=;
 b=qC2vSzPGXVjFIs/Wu5S8UIfWAewcXAzAi72/wVp2dTJnoOl7/0Q0HdY6RtbW4lvnS7vlkpDLu+yZ3v12ET0L5otVRd12MTZjECkTyCnKpeh+3h95EWNNS3DunjysYBj7KFg0+XoRfpDOeo+aHSrxNjuKz0VZC8w/7rWYxEwB9iH8wA+VLAycfqVf1exMx341zPIyWGf1+GByGPWGLCVJxAxyasviUEOc5NPtjC0sxouaHY8pp7zby7cy02tue4L0NL8QDoquHwMSsVkdY7hTZSBIz+VKRd7QclbiSt14d85aXgxOTc7eZWZpIBTmbvjTMQCybFrsavum2y4nVs3KZg==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by TYZPR03MB8249.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 02:30:44 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:30:44 +0000
Message-ID: <cf5c4438-29b3-4c65-9382-ca442f8b704b@amlogic.com>
Date: Tue, 15 Dec 2026 10:30:40 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] opp: Add multi-clock support for cpufreq-dt
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <700860be-6dea-4339-b6a1-7e1e55ceeb26@oss.qualcomm.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <700860be-6dea-4339-b6a1-7e1e55ceeb26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0023.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::19) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|TYZPR03MB8249:EE_
X-MS-PublicTrafficType: Email
client-request-id: baf1823f-2e6b-4c80-887a-80e86ffb9ebe
request-id: e70894ca-2f9a-458d-6615-08df5a536b98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261022115727099003|261021121427099003|261022105027099003|261026140227099003|261021135927099003|261022113327099003|261021130227099003|261021123027099003|261026130827099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	DY3rw5tOb5gcVwcq5OvldJ0kVvpoh7jIvUISpwXt3PC166L/5zztId/9PQBy8ePRCdEfWoboAxpDz2OgnmxaxtbCi9jkZROPVqPlzGl5k1tw7hNVM2Q2WZm2+hI9iOlwNO5LEjN+Gt85tfUff0PMi24aoyhfdZbf1//B64b4/ocyioAFJHbeIARI6Mu8NfSOhd+4YC4qhZyNthQDV915qiwElKeYkEAK5hAJ8yQforbhNFNyhhu3S5HlboVWKZ4DLx1O2WoZG7QIplwa0vvg0VwAuXzwE7KPL9XUVD3OfCPUaK7HrQ0gQOx9ZCvR8Ie+dc4f+agUNL05g7GTxlFC4Ue1KCJv6khTzqxCHsWcRNlFBh2R3Ry+CscR9syTB/eHm67qGcfxzUP+bKMrncGVN9etKJu6yJNldYcHrzUrm6cVwqf3hu/xuFgyQobg6ggYtB7dhAKu98R9Phd/CIbMtS/WfufFjmROoNgE8lQbjL1uq41MREbiXQ3DCHwHfJpe+cSQOyQm4UycNzp4GTasqITJy+o/3uBRbbOP9xtvYNcI6OirxmRTMMzmLoRntQt5qL/P9WnTKVZIP+tEWBfvYM3klD/k2SSP2izIT9C7NybBQglWCtEo3GKdyqtRAL0v5xohhYex9fsIp14wFTRTZP71iiJYdOiRUk+ka5ImVh4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022115727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021135927099003)(261022113327099003)(261021130227099003)(261021123027099003)(261026130827099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NHBpcWY1WWJSNDJOeTVONi8xek1CQ0ZnTDBkS1dRcWFYQjhValdhM3JGNEky?=
 =?utf-8?B?dHFOMVJhSUI2UXU0emtFdGg5Y1FvN2JBdEZSRS9vWHpKcExhTVY1Uk1ndHN4?=
 =?utf-8?B?dG1nbGg1RmI5OXNmcFJDN1hBM1BzNEI0NjFBRG5KQ2pTa2dkeU54Zktkek9o?=
 =?utf-8?B?Lzc5cWh4L1QrY3U2T2FGR2lmOW9vTjQyWlF4SXo5RDVPdGR6dG1lVFBmS1pL?=
 =?utf-8?B?ckk2QThOUEJ6T1NyMTR6VkJlaHZxcFhuUzF3QlNBV1hoZCtrRFpEdzQzQmkz?=
 =?utf-8?B?QXFHUXZJbGo0Y2FpaXNOMm1oMStyY2ZaaW1JSGd5Y3lrL2VmVkg2VGd1czNa?=
 =?utf-8?B?RlhGR1g5NDVxaHR2M1FyTkYyWWdxTTJrTnFka1ZPc0dyWnIzdUxtNGwvTjE2?=
 =?utf-8?B?b0Y4RG1BR1lkVEk1YXhERkJrdExoWmFMSzIraE9nNDJodTZLdVUrZUZDM3Yv?=
 =?utf-8?B?anQ4UnladVFDamY0WVlsSi9IVlk5dWZnNnQzR3VoZ2NVVVZMd1IxaHBRNlNk?=
 =?utf-8?B?aXpzQktwNjVVYVp1UUpEK0RXVXk1RnNMYlBhcTJoSlJmV1lnZ1dvZHU0RzZN?=
 =?utf-8?B?enFLcnJyU2JqMERoN3puYXE0SGt2UXVRVVI2c0JYQXlnSnRjREUrNm91TnJG?=
 =?utf-8?B?cFZTVEowblNCVXYyZDYxU0lQbDlxQkU3UjBOdmxJOG5rcDhFTXM4NEdSSCtP?=
 =?utf-8?B?Q2FFOGI0VllkaENKdlpsMXBXRGFTS1VxWXQwUkRFNzVEYVZURDVTYTRIMW1E?=
 =?utf-8?B?cmZOajJaZm1BQVg0UWFZVUtCWlFZMjVwZnpRQmhiUWZjK3llMXJoeWRZVkRx?=
 =?utf-8?B?dDgvU1FCNDhHWDlZa0laUVk1WmhxV2RtcElTUVpuS0dNWG1OaEhJUmVBS3BD?=
 =?utf-8?B?MjJNdTJ0YXc2RzBMZGhScldMZ0F6ZzY1bmRyd0RkMStxM2NtY0oreGtaRW5G?=
 =?utf-8?B?dTlQNGtoWEYraElDcEJ3Vm9nQzJYMnVQNXNJekdSQzNSd29GY1hQNVVkcDcz?=
 =?utf-8?B?UzAzMTB4d01nT1d1dUo3QlIrQThEUXJhMEM5V3l0aTd2akpqQ25OQmVFZDQ5?=
 =?utf-8?B?bkQ2dlZVWjJuVDRKWVY5TVpBL0JUaHU4RHFVTXBnRjVzSkxVWUxtMEJ4ZE5h?=
 =?utf-8?B?NnNCS0VSV2t3bkx1VEJLZzgxLytXWWpzdlNWK29JQXR1Sm1UQkk2REY3elNF?=
 =?utf-8?B?dWdyYmVpU2NiVlBoOHQzcHhDMGQyOE1Yd0Rrc0JkU2N1dVdMbDc1U1FTckti?=
 =?utf-8?B?dXpSVTdOWEFWRXhBOUtxcHFmQy9TZkNHNE1lNnNjakdmR0VEY0kwRFJFV01J?=
 =?utf-8?B?VVBwcDVOTVBTWmpIbjhHN0FIS3p0MFV1cFpHNDN6bDdsamVCeUFDRnNpcE1o?=
 =?utf-8?B?RlBoMlVaeHBMM0tNZFlsc2RTdTVwaDNwdm1KM1FUeFlqcHlzOGpkNE83eWM1?=
 =?utf-8?B?emkwQ1VoYWxOVGtHeFVLNzg1UGM5TmZ1U0w5K25MTGo3bEZGeUxSRHRVaGxT?=
 =?utf-8?B?RFIvbnpaTnQxcmorSFFKdzZscUlQajVZdHRRaTlFUCs5SXJKNEkwSXJUZFB3?=
 =?utf-8?B?dzFIUkhhWGJXVmpQSkNObE5MVHFreWZDancwWDZJMTIvLzhRSHRYRGlsaEZP?=
 =?utf-8?B?dUN1TTk0OGxURFZmWEFmM09nNTFrZ2RJZ3ZPMUZZZFIzY0VZMjk2U0x0dER6?=
 =?utf-8?B?dUJOamZyU0tWUHJ0MFZrMUpVK0xuaWNVbzlSRElPSW8zNkVtSW9TSGxLbWpK?=
 =?utf-8?B?VkJYQU51UjVPWWtTNTRBNDdZSmpsR0pDN3JacHNPWDRIM3dOaFhnclhkRzhK?=
 =?utf-8?B?L0Ura0pMRjFjd2dUOWNxeU8zNkJkemJJb3E1eSs2b3BvWHVnYllCYUpLSmRC?=
 =?utf-8?B?OHQ2eWtwa1VsYVNKQ3RySi94TUl2eFZ1Y2padjFQMXliT1N3MXZtLzVHR2tJ?=
 =?utf-8?B?VlFQK21hRzZUeDhjNjJGR2dlTGJWVUFtWGVFc3Fkc1ZiWkFwRmhLQjJxOGxm?=
 =?utf-8?B?NUJ2c2ZCWENMb3ArTlBZMFluM2ZDakZkMzhQY0wzOXp5MG5KV2JqYi9nRVJq?=
 =?utf-8?B?Vkp4Q2ZmMW9PTHZ1NW82eUFXMFlwSTVuTHdyalZZQ0YwZ0xOcURQR2hpNmwx?=
 =?utf-8?B?VVQzUDRZZFVjWFg0bzM4bU9TR0Q4azdXaWhoaU1pcVR3ODQwSGR0TU1xZ29o?=
 =?utf-8?B?dnhZVG53NkUxQmQyTkEyMDFzeHIvclh5WVl2dDdBOVJEeXYvMWZ2QVZ5UUJL?=
 =?utf-8?B?QlZIallaQTlnR1kzK0N2MldSVVpVbmg1TFQ1ZFBTUVVqM0p2amlKME5LME81?=
 =?utf-8?B?MXdlaGRUZjJWcjVTb0tzSUNaRm5Ga3FBc0NYaEMySlMzZGZsTjJOZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e70894ca-2f9a-458d-6615-08df5a536b98
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:30:44.6059
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 36BH6SYXK6qGNIO9MPCJ1uRFLgqCKts0P/VXviq8DCWyW6ZL1xEd8cT/3Uva2PArullNXLQiYzS8GR9nPqso0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8249

Hi Zhongqiu,

On 12/14/2026 9:15 PM, Zhongqiu Han wrote:
> [ EXTERNAL EMAIL ]
> 
> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>> This series adds multi-clock OPP support to cpufreq-dt by using the
>> first clock in the OPP table as the primary clock for frequency-based
>> OPP lookup.
>>
>> Although the OPP core already provides indexed lookup APIs for
>> multi-clock tables, the existing cpufreq-dt Energy Model registration
>> path still calls dev_pm_opp_find_freq_ceil(), which rejects multi-clock
>> tables through assert_single_clk(). This series replaces that assertion
>> with assert_clk_index() so that this lookup can use the primary clock as
>> well. Without this change, multi-clock OPP tables would still fail
>> during Energy Model registration:
>>
>> cpufreq_register_em_with_opp()
>>    -> dev_pm_opp_of_register_em()
>>      -> dev_pm_opp_calc_power()
>>        -> dev_pm_opp_find_freq_ceil()
>>          -> assert_single_clk()
>>
>> The changes are intentionally kept narrow, leaving other single-clock
>> restrictions unchanged.
>>
>> The single-clock and multi-clock tests pass based on cpufreq-dt:
>>    - Amlogic C3 (1 cluster, 1 clock)
>>    - Amlogic A9 (2 clusters, 2 clocks)
>>
>> The corresponding test patches are available here [1].
>>
>> [1] https://github.com/chuan-aml/linux/ 
>> commit/61a0f014f33ca73ec77737c13891f5f451b870ba
> 
> Is the Amlogic platform code that sets up the multi-clock table going
> to be posted as well? Otherwise this path seems to have no in-tree
> user yet.

Yes, it seems that no other vendor has adapted multi-clock based on 
cpufreq-dt at present. This patch is planned to be split and submitted 
to upstream after cpufreq-dt supports multi-clock.

-- 
Best regards,
Chuan

