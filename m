Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330425;
	b=HD7QTDMuuhgl+SV7yEYvfwYsyCqztCUCMmw224St/zSaxXETEBz8fJOfAkB4KpitbRuX
	 NH71aToGQO5k7uCkKX/BrJgv4Le4ZDzq1vL022gm9qR+gstIUPihg9yD8dySu/qj6nXv0
	 SDJEss8Cs0x0JkYQC3ptNfv63zQS5PwXQr70jgNEJ9D4GEvAqXmwgonnQjzjZJABxy3nA
	 jDmu0ezi2BWbar9WO8QZOU0Xm7rck+M+BpaGIySac6U3IKPbs78SFE3FaY2eZX2LxERA3
	 B2d4buCLTBt4PPruJLfhPPvb3ITPvPIPGdjPERrsVmBkYzy10GIngl9CRvxQaFotavQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:In-Reply-To:Content-Type:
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
	bh=VD0MRUIQiQumzP4PXkQR3sqE9lH1mSupbq3jj8WpVbM=;
	b=K34SmdybjcJlL2C5bT4JLICNQQNFwYnp53D4VNkYgv/7PRDa+6yEmSEuS+fJmGdnGErZ
	 0KB51bN65JgSPCftTtcxGtL8xQPTIOa6FSjLS0M5c9fbgacCkt6FhupGd4C2xFTsQMVGo
	 A3FJCIcScDJTqQKipKdeJcF0IHmTA4mmRoLrAWFeI1dUlNPreBBGcE58QzLa26NnIe6xI
	 2njdNtNN5RMKUj8JDbpJ8cZYxFbGZemFaa+tx6ItyNjaTaCyLDuf6Xqx2s4GC4Dyo/drK
	 dbC9hpYlise0plvMnqdVm9lLYMeUCYj3q9eqfR1FJAsMguivuXgiSRTv/5VB0hxDhew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=cVPx2ePS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.114
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023114.outbound.protection.outlook.com [52.101.127.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A09606A31D;
	Tue, 15 Dec 2026 10:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=cVPx2ePS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s2dJzKpx/JZaH0nIQrN2w6WeqCaeJxjtbrF/M04ucf7TJZ9YLqpouLYLCMvbrIBzTwoL2p4hxrlWB89bcCy87p/icmiaEz+sBIBqXNxCbrGIufcid4otdy0T6yzJ1raglD0qF1bSJK9n8z/0vYT2E17Txrw7+rv4GW28PXWgvuwZTFnzuM8Yaya0WGV/evOvvSB9AoyJ96yqgOmkri2y1sL90TzRmxicNIKjIoDZ6ee3NAyqakSqVYVDHFqpAJL57+dVsbyxnnYVlLJd0l37UUgyndogCXY/5Unb06ru/6L0kWDzEq3XC0Rx1pzdul2LtxchoKJXUcir1PdqYe6vZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VD0MRUIQiQumzP4PXkQR3sqE9lH1mSupbq3jj8WpVbM=;
 b=VNZo7pJIm3zeq165b/ZjdXtz6GrPZDlMfECkL87kq7tnHV6cVGDezMopQRjMCq7Ob2wCJXbaX5WItvtX/Cmmkmon0bpmBaBCxie6jsVLmMas1kLigu+g8aJaasb6hUTeOqj3fnwwZSmeLAmM67LTfUAd313nW+AQcD8PZ5gX8kpBF8zjZlyQyW9uPi8IIRAtvkYPDs7RKU4Y3mawW1C0ZfGlS7ueFWhEIepPUJqBBK+g6NaW5THBAt4CezfiCnPyBJB6SxLqGKbBtfvoIDRxfb4807JsnCJtRbi5gJ9PTeErNFgjngrlAunGaNoz02/KMNe/esg8ezVN1daMjvKagg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VD0MRUIQiQumzP4PXkQR3sqE9lH1mSupbq3jj8WpVbM=;
 b=cVPx2ePShzko58Yn7CMWvflbwwX1zkI4PTtl5qjqf6bLGYThH6wjPIBFDo9POK5KCsMTsHPv3DC2FX13FHUTleQLIYGhLLwO5xybI7Qb0H3fctOjvBmgASoNrRV8Q3+nJgSnxfbagYbRdzkvvBFSI8ZEOvsS7uiTBYOUTj6o3LcYyW+q5nacLMw6vgHpjGq7/BWrzcsDYp/iVHT3LdbSlP5xjj3rCriXFW9bvIk7ZgoCxaWTBmdpBy/W/KfUGEjDNMlgUkQgEcx2DMcbaPCL1s4tx6RUq8oDioutiOPbHVnuG0P0ThPwKpQNwyhhsip2zs6KRWwmHXG7zD7jwrsUOQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUZPR03MB9358.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:27:00 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:27:00 +0000
Message-ID: <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>
Date: Tue, 15 Dec 2026 18:26:54 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
From: Chuan Liu <chuan.liu@amlogic.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
 <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
 <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
In-Reply-To: <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY4PR01CA0089.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::16) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUZPR03MB9358:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0277c933-f9df-4bd4-b18d-f37dffc226bd
request-id: c4eb8c92-51e2-436e-9588-08df5a95f3cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|4143699003|56012099006|11063799006|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EkdslbHhD8Fm5pELo3GMJ+y2ziwndomn7umxOwV4/C7ThlZun8uqgMqc6BaZ5DKtVodqUWEvnSguYByJgktOaTW8KVM0aZukjT1IPVVG35lbmzxXPbAKUs9E9b9vfjGIkh5l2D4N70KDsZ+A7Go3Pf+vMcc/1YpzTKjhiPSClEtq7o7zgfFng9tGyjDrNvKAO2VMAuQWR86B/C9EX4vq4jgHvIUTjnIaKEbfqg9x7x0pfJI8+NWP6t1QdHG5TjNuh4FFV/C0NaXGMM9TP7gMRjZPpNVmaAr8nR/EFyf1b4tVAcgWSYPw6wDH2JyLE4SmVbmJLfJ65V9AzAihUZ4O8XPcufuclCr941lLRbX0EDqPSRUcCS4KUNQStPXpDG+InUo5A6JK2MJuZi3kjzOxkq2P/k3WDJ7aE4aTxH1y2d10XULKUIfe+t3kTpf/JH9ZpMM4UMM5DGtZuO2V512Qj10uq0gKC/WYrLDGt7wc6UbIKh+Clu8d256HHM5V7vO+5pCHwJGRks8buMWFSnxUyK5UdRt4reG161Oj0v3ceeIMh5iRT6bdVKHcEtjX+i6E+ZL7rexx2HPCz5wfu7GTOjZEDZ1r53hZrJK7DZ46VU0pDH6mErzUr9X4t2ItdPrl
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L3JWMFNLMmxqMEhMbGptRUYyWEZaWmZIMzNHbDYyOFcwZWJ4K1lZRHRMRWsx?=
 =?utf-8?B?TlcwR3FXdWJNZ29UMDExbzRFK3B0dHEzL0tCaStXZ2tsQ1BXcFJBYm91ak5F?=
 =?utf-8?B?akViMmxjWHdiSWJvSTc0NXFkQktOS21UOGRETkZyc3hadnBaZFFaZVhwQS9F?=
 =?utf-8?B?U3VuOGFDNDJtaFJkZk81Tmx1Mk1VdlZ2SzJIbTlad3N5YlpYSUJvUUxIaVFX?=
 =?utf-8?B?enhnZ0wyWmQ1ZS9GWDdkTlVnaXVjS0tpb1c0aWI2QURLL1BYZXVISVNaa3lO?=
 =?utf-8?B?ZGVNenRjNDFhTEFDOVBySndWOE5RUjhzbnp0MGlmN2w3ZkVhQjFBT3hkWC9m?=
 =?utf-8?B?RjRXK1NEWlozNDZ6NUkwSzJ1UjJKZXJ2bWludnc3dThoVjh0eDg3Sk84V2tI?=
 =?utf-8?B?TFZrLzRrcnJKRDhxUHJVdWtZbS9ydnA2ZitCSHNlV254R0RIbnZ5RDFFMENp?=
 =?utf-8?B?Y1g1dzVsMkc5bXhzWkI4RCtKTER6RjBmRGVwQnozelErQUp0dTd6ZE1nOVFU?=
 =?utf-8?B?V0JLbnk3TVE3d3R5WDNteWhSUnR2aFJRSVc5V0gzMGtxNHpUNkxQaWlmZmQ1?=
 =?utf-8?B?NEFFV2JNYnVMY1dSNEptRWRDakVCWVcyTXFLbUozMnRkTUl3TkRIQkpXdEdM?=
 =?utf-8?B?OWIzb3RtNDZ2aXVnRjlwNWJEVnE3aHZOY1VzTlB4TWxMQ2V2S2FWQ1UxZWRa?=
 =?utf-8?B?bzkzQmJQdHRKSkErdHI0MjVsaEpyU0d2TExJQ3gvZzd1MmliNENvQXc3MjFE?=
 =?utf-8?B?djhwbDM3a2FSK1A1UlhTemIwSWxxVTYzRGRzSGdUMzVaejV0V2h6OVpvcXo1?=
 =?utf-8?B?c3EvMUxzK3l1TzZhRi85Z2JNbnczaVZIQjErY3RXRHZUbVpBRkozZ09qa1lQ?=
 =?utf-8?B?S0xoa0U4Ry9xLzJwWUl0NHJ0eUVkUVAwT3pESjdxODdqZExHczBJc0x4Q0sw?=
 =?utf-8?B?VkF1c0ppYmw1aG1BV1ZaSkdNQVQ1Z0gxVWZnNkRodVlBZVZzRmF0cXBXSUNh?=
 =?utf-8?B?VEFIOEVlck8xYUtEejRYN0ZaNTZxY1NuUndUc0wxczZmNEtvcnpzTWladmlC?=
 =?utf-8?B?dEN6dzZrMXB3bkhsZ3p4aHcvZXdVVEt1NmJlSVVkR0RmTDJ1a0NNZnVmZkZG?=
 =?utf-8?B?emtpVnNVbzdVeFF0Y1JSMjdnbnNJd1BOc2dyYUZudll5eERwL2pIdlZvZTJN?=
 =?utf-8?B?MVZNeU5LdmM1cm5tV0NpVlZRSUJLVkx3eEV3VDZ4K3g5cGJPTmlTUWJMWmZ2?=
 =?utf-8?B?OVJlTHhzaDNTaS9KZEh6U1dIbUZpajRsMVF0ZEFoQTdIdzZVeXNxVEx2RVdG?=
 =?utf-8?B?SlVGWVdMZy9wZEhUOVdKK1p3cXhsMjczRVdRTkpzS3lwUmt1emFYbTVEWGJr?=
 =?utf-8?B?aDVtdi9kSDFaZ2dpTlc5NEhmeERqeUJsTWtpcnNydVgzNWh3bUgrQTJoZjU2?=
 =?utf-8?B?dnhuSlBqVjNqUGlkVnVGeTY1RGJLdEJRT2E3dHBTQ3JOclNqOFZUUDl2Qk9S?=
 =?utf-8?B?d1FCM2VRVFR4Y0lUS2xTOHpNMW02QjB4USt2V2FQaDNIV21Ic2hjYVBOemNW?=
 =?utf-8?B?UTNaeGZHSEV1NnA0UjFPT0tkcEk0NXhHdWdIK04vb01aSW5ubUFLUUNNN2pN?=
 =?utf-8?B?S3FJWnVzdnhvdy9WbnNudFdQS21TVWhJQ2g5STdHRjViUk4xZkFDR1oxL3RU?=
 =?utf-8?B?VmloQm9kYnRnNzVoTy8reDk0VWhJSkNDL0VNc0JjUUFDN0MzUTR5ejVJUmJj?=
 =?utf-8?B?bWVJUmV3a1FNQktxMk9BRXN2VzNoV1A1ZkZKaGUrcGpTdmJKQnFRS1dnYW1H?=
 =?utf-8?B?QktUYkJYSWlvR2FiWUNCZnpnYk4xVERRTFBiUDFsVjhzdWJhN3RLM1NOWVNR?=
 =?utf-8?B?a3JtZ2lBSHN2WlZIdVpjY2dsa1Vsd0E2SlVGQ29TT3Q3WTI4Mzk4OVhZV2dw?=
 =?utf-8?B?UGE3ZXNoNlJiYytGdlRENUpFV0pYOHllQVROdWRkZlBwYy9ES09ENjdkQnM4?=
 =?utf-8?B?dGJURnh3bG96V0xvTWxkZ3dEcG5uMVB3d0Q0R3JhOHBQa0FZMTJRVmcwMURt?=
 =?utf-8?B?NWViNFZMNUVUS2JvN0VtY0V6YXJ3a3RHSXZQcTd3TnNJbUlIbHdRQkJYWTRZ?=
 =?utf-8?B?bmx6MGd0TEk0QmRZb2pySFpjbmxIK2Q4WmRVYU1hejlLclBzWnlyMHJ2Rm5N?=
 =?utf-8?B?Ky9lS0pBYUJpbzRQYjRTYktTZmVyY0p6VDFwYUVHMDlxK0NiZ1UxL3ZxdE1x?=
 =?utf-8?B?ZDN0NkpRWlJVYkZzeHZtYkxnSU1jMjR0RGpmdHRxM1VabUlHREtwT2JkTW16?=
 =?utf-8?B?R3hNRTlNRzIyK2M4clNzeVc2ODJuNm03WEs4Z0huSHFseUhnMFRYQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4eb8c92-51e2-436e-9588-08df5a95f3cc
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:26:59.9997
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kSZ0S6jVuK+rHkRgYXEPoVaMJCVEjueia0tJl9f4HTJgdIKf24AwpOqToZV0nn/kpMo6dp0p1c1TSVaH78rH+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9358

Hi Viresh, Zhongqiu,

>>>>>>>   /**
>>>>>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>>>>>    * @dev:    device for which we do this operation
>>>>>>>    * @freq:   Start frequency
>>>>>>>    *
>>>>>>>    * Search for the matching ceil *available* OPP from a starting 
>>>>>>> freq
>>>>>>> - * for a device.
>>>>>>> + * for a device. For multi-clock OPP tables, the primary clock is
>>>>>>> used
>>>>>>> + * for frequency-based lookup.
>>>>>>>    *
>>>>>>>    * Return: matching *opp and refreshes *freq accordingly, else
>>>>>>> returns
>>>>>>>    * ERR_PTR in case of error and should be handled using IS_ERR.
>>>>>>> Error return
>>>>>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp
>>>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>>>>>                                            unsigned long *freq)
>>>>>>>   {
>>>>>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>>>> assert_single_clk);
>>>>>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>>>> assert_clk_index);

[...]

>>>>> Viresh also reviewed this change earlier and considered the risk
>>>>> relatively low [1] (PS: If my understanding is correct).
>>
>> OK, makes sense. Just FYI, floor() and exact() still WARN on multi-clock
>> tables, while ceil() now works. Not sure if they should be converted
>> too.
> 
> Viresh previously pointed out that dev_pm_opp_find_freq_exact() is 
> intended for single-clock OPP tables, and changing it to use 
> assert_clk_index() would implicitly allow multi-clock tables to be 
> accessed using clock index 0, changing the existing API semantics [1].
> 
> So it's probably safer to keep floor() and exact() for now? or what does 
> Viresh have to say about this case?
> 
> [1] https://lore.kernel.org/all/20241129090457.4ibsyulffydnc3ns@vireshk-i7/

To make it easier for everyone to assess the impact of changing 
assert_single_clk to assert_clk_index in dev_pm_opp_find_freq_ceil(), 
the following is a modification that does not change 
dev_pm_opp_find_freq_ceil() but instead directly adapts cpufreq-dt to 
support multi-clock. The following changes have passed testing in both 
single-clock and multi-clock cases:

diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
index 0ea69c5c50016..3070c81fbe6ef 100644
--- a/drivers/opp/cpu.c
+++ b/drivers/opp/cpu.c
@@ -57,9 +57,12 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,

         for (i = 0, rate = 0; i < max_opps; i++, rate++) {
                 /* find next rate */
-               struct dev_pm_opp *opp __free(put_opp) =
-                       dev_pm_opp_find_freq_ceil(dev, &rate);
+               struct dev_pm_opp *opp __free(put_opp);

+               if (dev_pm_opp_get_clk_count(dev) > 1)
+                       opp = dev_pm_opp_find_freq_ceil_indexed(dev, 
&rate, 0);
+               else
+                       opp = dev_pm_opp_find_freq_ceil(dev, &rate);
                 if (IS_ERR(opp)) {
                         ret = PTR_ERR(opp);
                         goto out;
diff --git a/drivers/opp/of.c b/drivers/opp/of.c
index c02e20632fa64..60571f59b90c0 100644
--- a/drivers/opp/of.c
+++ b/drivers/opp/of.c
@@ -1441,9 +1441,12 @@ _get_dt_power(struct device *dev, unsigned long 
*uW, unsigned long *kHz)
         /* Find the right frequency and related OPP */
         opp_freq = *kHz * 1000;

-       struct dev_pm_opp *opp __free(put_opp) =
-               dev_pm_opp_find_freq_ceil(dev, &opp_freq);
+       struct dev_pm_opp *opp __free(put_opp);

+       if (dev_pm_opp_get_clk_count(dev) > 1)
+               opp = dev_pm_opp_find_freq_ceil_indexed(dev, &opp_freq, 0);
+       else
+               opp = dev_pm_opp_find_freq_ceil(dev, &opp_freq);
         if (IS_ERR(opp))
                 return -EINVAL;

@@ -1494,9 +1497,12 @@ int dev_pm_opp_calc_power(struct device *dev, 
unsigned long *uW,

         Hz = *kHz * 1000;

-       struct dev_pm_opp *opp __free(put_opp) =
-               dev_pm_opp_find_freq_ceil(dev, &Hz);
+       struct dev_pm_opp *opp __free(put_opp);

+       if (dev_pm_opp_get_clk_count(dev) > 1)
+               opp = dev_pm_opp_find_freq_ceil_indexed(dev, &Hz, 0);
+       else
+               opp = dev_pm_opp_find_freq_ceil(dev, &Hz);
         if (IS_ERR(opp))
                 return -EINVAL;

@@ -1520,9 +1526,12 @@ static bool _of_has_opp_microwatt_property(struct 
device *dev)
         unsigned long freq = 0;

         /* Check if at least one OPP has needed property */
-       struct dev_pm_opp *opp __free(put_opp) =
-               dev_pm_opp_find_freq_ceil(dev, &freq);
+       struct dev_pm_opp *opp __free(put_opp);

+       if (dev_pm_opp_get_clk_count(dev) > 1)
+               opp = dev_pm_opp_find_freq_ceil_indexed(dev, &freq, 0);
+       else
+               opp = dev_pm_opp_find_freq_ceil(dev, &freq);
         if (IS_ERR(opp))
                 return false;

-- 
Best regards,
Chuan

