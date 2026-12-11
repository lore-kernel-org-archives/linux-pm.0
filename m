Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980614;
	b=E28g9jRlSHimMkNLmlFmovcCQL/6MPuTreMJjxJQubTFYwu43+G9Ix5GPayDE00LTDoa
	 j/G/sm58T60u+Yi7F9THaKAEfsuPUq5D8NxHpyTPQMK35nAPyWBxvmCwMjQBQWitC/rub
	 IQU+F5rznFOkNMwXUqHcWtNA5M7lBmsWkBL+bH7fSs7nUxo0cAdWt6Ro0mBizpLRbimPD
	 H5AuH61GY4DtKeTXb8y5Rkt8PVod5wOjSujBNGhP1a63DZ3+C4VReGwIFSPEIsfesCVDF
	 V+DDxRjmTIQrKqNhLs3cGH9IOBjNq4Cd6wlYAhXVdFo2nPjx4LYLaQQlHGD/Z4PeV9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980614;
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
	bh=qBRQdtemLk3s3FY8fHD6e/StpfY0Pfu2wlzXHjYsHgw=;
	b=ChoXbRIAdTenrL9pBu1n2mdwNX1Z8M659ZG31K0V904QUMEud8I7rb6g9cc2mdQ68t6e
	 0XBThjqoMWTQBiaLDbSbipeqkHV+/4bl5F+h04xzgU1kCwJV8P6sVzoap4JukuW+tYk/0
	 2dyQeUKv/zWw3jL7LvfrUCIAVCOoEQyacNXJlMfFyJbsd7pffJ9IUeS1PmZToUByOH5dK
	 uNnvTMc2z64YaUoMFBoq7r0AYCcwrKkpM3YWOWjqEXseMRU7swP47IjRFGzwTqVYhtZ83
	 3t12yltL+TxHsSBkTVgOGxmnBtyACRMM1GUCwpqkmyZ2i4tn5rvqjazZEUzGmCCRZTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=XecfKTtc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.92
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023092.outbound.protection.outlook.com [52.101.127.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2104606A334;
	Fri, 11 Dec 2026 09:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2104606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=XecfKTtc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/77gBWWuLuXIOHDU3WUTT53m0pyCOva+toZh3j/DpZuEMVTgnHngEiTvUFrLaYffZKvY6QQ+T7MoDI1pQZXgLXrJXtXEBSxLLbyNT/kuY+5xEDMuqsvFUoZNmHnTFFeBPF/0b8+WC5tn4skZvDPlv0kUvqH8aFDOc3bRCAsF96MqOm0QCfYbzaaldaCM54AdxympssDjjjLkSMlFpPFFTpP0Wbw4cXvvAn3FqNn2oNSakG5/xoZsexZigKEhSv9l/9np3JBkO1yXOoUFxgX57+0c442Sogkn+ddEatwI+5Cv6rloJUzBGqRGQy/bUG61u+lzG+kE6q5DVanzjMU2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qBRQdtemLk3s3FY8fHD6e/StpfY0Pfu2wlzXHjYsHgw=;
 b=fOua4BiVbSju8hRe9mWg140zjBj52rHFVyRlyojFAAXAxgd/WxULna3ufORGVarAwYEt+0MQRFm372XsuIklv8dyDV036mS6Qzh3EY51p4Vjk+SosIdWUHln2uAjVKTA8Je4EEgLb2Y7sKlffS2+JEFRYlzkcebFJmTdDWQqjKfrRtP3lNeEZFpBoqexRoa6e4wztueoLLuVRBzOoGaJw+zBVo/++5KAdRapgKzm4WsVpD9yWYkp3jrQLKCoVMdSqxMgE8/NfsUJ/lxJo35RnTu+HvFAV6dM8I01DW1yFcFez/8S0ShjeGi2jan8sdvchFdjP1ZUBwTtgnIvkgXKng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qBRQdtemLk3s3FY8fHD6e/StpfY0Pfu2wlzXHjYsHgw=;
 b=XecfKTtcP8Hk+62UPeuqG8mE6jxBWHycU12Q4elex2/LpUeLok6JssyJtHg68hrU84gXTqSi+hLHFMcQtn9fmcVlWIFhg60+HV2hyc2sa6JBWsU1hSDG010oKKmypWKME1bSfDl5ghGLmde6LkoGargiqtsjfbajX0TWUE4DnUU0RElqWanLSeiMUPlrTqmCMn6lk/bv/Sz83gExwr4ukjKHlOzfUmoxDxJjWZjPc4GFS2Nph31gk6b870Xuc1Uua46FG37W2t2oEcy3YZL2k7IgadWpWn2dSx7a5LIYCAau3byio3sWWsFRtyZda+Bzdd87wrWoBJZeJFCwS4U5rg==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SEZPR03MB8663.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:16:50 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 09:16:50 +0000
Message-ID: <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
Date: Fri, 11 Dec 2026 17:16:33 +0800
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
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR02CA0045.apcprd02.prod.outlook.com
 (2603:1096:4:196::21) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SEZPR03MB8663:EE_
X-MS-PublicTrafficType: Email
client-request-id: 126be48c-3b49-44ca-a766-e1a8b6042d80
request-id: 3f340853-c0cd-4182-5d0e-08df57677a94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261022075727099003|10067099003|261021121427099003|261028144727099003|261102130727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	6SVfT9TjD7O0YEk5X0OS+39Rl7SapSjSMxLMD38+GXGDZY5+APnnvuDiGYDpklJ5n9A2SY/vcR32H6LeEaInFvoURcJHJhG7BKJugk8vFsH9DeKdktT2xs5phnxeIJTslhGTGVZM7Iroj7c7Cn/vtpm030JmTkOp1MWyWIQFKVIqs4XQNB8BLjWhnzu2KYI36E0TsOq/eIiL0UQt53nGpPsA5bO+fw1A1J8FGa5QsVyzmSunnNpo6wzBqIWpdDjmwVlW3LvtoYPwwEVIMw+JQWMBZ4kKYN5bWZT3Eb64e/GARVDZTl1Mt+D8H4eom418hZMGtyEzixUVl79hpDCfPcLkY3lFs3a9XEaUAs+X7kthXtvhnRkRPs3twrRLCBFrokin4Vr5GFJdCgZlq875cmmDtif9yzATL60ae8plkfyJFbED8U/tocByN0uc1rPlEtAu9AnsyQVqi3G+I/LjfguZxyslR3FMN6qLh/tYFVmQ1PUTQxRTgDa6gtsWWo2zDcUFi+w9uLb6/yBAU8f0OvwDGQb6dm/e2LUhHmRDLCPfAc2Tgi7hwi66m84VuKmBtDTfo1WtkT29WnL33JZxZq5mpcEje6YO6KfWUx9vd+NCokrB/C/ttqgJqKOCOOg4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261021121427099003)(261028144727099003)(261102130727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFBrcURaWmw0MldxMlYwWnNqT0UwSFJrVmZQeW5oVUt6WjBoeHBjcHM1OVFK?=
 =?utf-8?B?T204VXIxV2dHYmNMd3l0ZFJSdGVDVlJHelJKMHIvQVRUMjN0WXRpNU5VYzVM?=
 =?utf-8?B?aENPZXFaNUxmdjhjWVJuZU9FTlBmUktxbVhLM0NyR2trYnZrd2RTWGdNRWF5?=
 =?utf-8?B?TmQ3cmxyUnNKSDhCOUNPNjJOam1xZnZQWVA2SFdkSm9zR0E2d0JPd291ZXpU?=
 =?utf-8?B?Yi9KNFJpVHhmRzJVMEpaemxCNjZhZjVYVmNNSjhUdHJNNzZsK1FjdkFLN2s3?=
 =?utf-8?B?ZlJXdVlMa01UVk5LUndmbnV1QzJqSW1haEs5d2ZlNm5vSW45VXVZb2ZVR3dS?=
 =?utf-8?B?Yk1FYW9VbG13emNIaGZjWC9zRGJheFRvak9LcmUxSks3eVJFQyswRWpEbDdi?=
 =?utf-8?B?cVZrQzRaRkpJRTU4SWc5MVFXdkIxZlhZUGhiRFl6VTN1azdoRnViTGhvQlpN?=
 =?utf-8?B?eGJQRm42WmlHQkdqWU9BSUhhdTdMTmlEZXJPQldKTCtxdGRsWlE3b1Y1QXFv?=
 =?utf-8?B?emdiT0k1bjZ4TE1CQ0hUb0Z6eWlmenNKYlp0ZC9mRTZONVBiNk4zSUFNUDFi?=
 =?utf-8?B?Ym5OMlJNcm9INzdMc2crSzZpaWtNSVpqdzFPT2VjNXdHTnovclBCaG0rQ0N1?=
 =?utf-8?B?Q2JzNHRaRWxxQUhrMWtvbEpvTW9OUlRmdW1lajJTbzNzNGhQZGNXYVJwcE81?=
 =?utf-8?B?L2QvZzRwbjJhRzEvNzVxNjBRd0F1QXlNVEg5T2NaalEycm5ZbTAxTEt3N1pz?=
 =?utf-8?B?Qlk4ZllyYVZrSGtNQ1NHeER4bS9nODRiWUlSVFBjeTVYbW4ydG1BRStsdTRX?=
 =?utf-8?B?SzdQT1E4dG13bGs0RjB1ZkNlbU1PNTRnTFhzQXNxWUV4Njg4eVl2S1NWZ0gw?=
 =?utf-8?B?RVdTdWdzTmZoaVVIVlRLNnJCcUhlTGtiQ0xTV3FpZjlCbWtTZU9SV1MzK1Ux?=
 =?utf-8?B?RUFzb0dMeUU3QlJEMlpSR3lqUFFZSDV5Vkh0T0FyclEzZVRyb3ZIK1ZSb1E4?=
 =?utf-8?B?TlNaaUV3bXY3Z3IzYzZ5eVFsSmVYcWR6V2ZuOXJMYmtFWnBkK2YxeEhySCtW?=
 =?utf-8?B?UVRONEU0TzNYMEpncUpmS2kvWnhxUlQyMTRpb3p3WFpTZWVxbCt4bWlHY1B4?=
 =?utf-8?B?SmdkdWFDamlEUmFyN2o0L0Y3VjJpY3dQc3lkc0dJR3NFdmdpTDdHT2VVd210?=
 =?utf-8?B?QngzbDdybUtMWGZmOUlra1JsRDNaaGxvcU8zYWoySmNqUG42Z2NIbWVwbWJU?=
 =?utf-8?B?RXpFWmFWM3dqcFdpRDdSdjNkbDVFaUlnYWxvL0g1Q0V2MXBrZHdMbk1DNDdG?=
 =?utf-8?B?Z1JMNDRZLzQ1aC9tcDEvSkJRVUxQYldlclFpa1BOdFpjSG5CUUpEcWcyTy9o?=
 =?utf-8?B?cG5iK3ZTemxKWnFLd3dwQjAwYU45QmM4cHloZ3RRWUFIVWtaN1ZWQUtLdElj?=
 =?utf-8?B?R2R2VC9EcVNhWklGVk9QbktNWlBTWVB3SlpDSHBoQ0lVVEF2QVdOWXNVWDhh?=
 =?utf-8?B?R3gyQitVRTB5VlBqM0VFSzhPdUM1RCsyU3MwNFgvNTd1VW9Fb3FROUhPRUF2?=
 =?utf-8?B?V2J1VnMrcjFqNllaWkRsOUFoS3FhV1hkU0UzTUNtaHFBYkZjSllVMEE5Z2R6?=
 =?utf-8?B?S3V4ODhQMUFCTmNTN3c2cFIxL0xsRHBHNjJqbGVDSzBZejhsZ3F2RHpFQlh4?=
 =?utf-8?B?NGR5bERoanRLMTk1WmpRQjJ2aVVMZkNqWkFmaXZwSGZ3ajRXenpIT2FjaUxn?=
 =?utf-8?B?cFpqdHdCb0NQVXNDMGVJditIVVhsTE1GbGE0YXZvemZtRzVBaFRqVGlLL1lT?=
 =?utf-8?B?alBqUjNHYUZDWXFmdlMyMndvaXNnKy9SWTUvMUpicFNUb3pFNFhjUk9LNXpu?=
 =?utf-8?B?VVBMeTdkcjNxakJwdlpjSHdtYk1ZTTBqbnNMcm5FT2pFSWZCVGJweFNpMHlq?=
 =?utf-8?B?SlVKdnBvRzJkSi9kOU9kcVlLc05sZE5VbGVDNXFqRWZaM1JVdUZ4b3IvTzNL?=
 =?utf-8?B?NEdWVU1BdVh4TnQxN2IyUGNQbjBUdTVob3RWTzZFN3luZzQ5SDc3TEpxWVZ2?=
 =?utf-8?B?M1ZXa2V1TmpMRDE3WGtITTlWZGljODdBNEhjaEp4cWF1SjVPUm1iV0JsNXlj?=
 =?utf-8?B?TndlMlVHU3VBa2RlR3pSUUNRbU43dm5RZGpwQm8zT21pMDZaSGNnUnBsUUJa?=
 =?utf-8?B?akd0U2VULzNIdW5LamJkdVdSblpFckRCMHBOUndCMUFMMWFmemtTSm1ua3hx?=
 =?utf-8?B?KzIxamEwQVhyRUV6bHBIS1NDVVFDOEE0MTk3Mm5aL29KbmFSb3dtQlg1MjBr?=
 =?utf-8?B?YVo4VnMyZjdTS2hIUUpHUVU4UWJtajR6WXU4NmRtdmk0WkNsWU8wZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f340853-c0cd-4182-5d0e-08df57677a94
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:16:49.9660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /gV1TKW5aT3Yirzl5PL/yT2JOPgjQELVlTBYFeJS9obdy4TU2vAkMJ15MZPNNZdfgCUmO+vvexDuWmKGzFgtVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8663

Hi Zhongqiu,

On 12/11/2026 4:48 PM, Zhongqiu Han wrote:
> [ EXTERNAL EMAIL ]
> 
> On 12/11/2026 4:27 PM, Chuan Liu wrote:
>> Hi Zhongqiu,
>>
>> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问
>>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很重要]
>>>
>>> [ EXTERNAL EMAIL ]
>>>
>>> Hi Chuan,
>>>
>>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>>
>>>> The OPP core supports configuring multiple clocks through the
>>>> config_clks callback. However, frequency-based OPP lookup and
>>>> initial current OPP detection still assume a single clock in
>>>> some paths.
>>>>
>>>> For multi-clock OPP tables, use the first clock as the primary
>>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>>> helpers unchanged, and use indexed lookup for initial current OPP
>>>> detection.
>>>>
>>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>>> This is needed by users such as CPUFreq table initialization
>>>> and Energy Model registration, which use this API without an
>>>> explicit clock index.
>>>>
>>>> The primary clock is used only to identify the target OPP.
>>>> The OPP configuration callback remains responsible for applying
>>>> all clocks associated with the selected OPP.
>>>>
>>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>>> ---
>>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>>   drivers/opp/opp.h  |  3 ++-
>>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>>> index 4ccce7b6afcb..69a872522da4 100644
>>>> --- a/drivers/opp/core.c
>>>> +++ b/drivers/opp/core.c
>>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp
>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>                                       assert_single_clk);
>>>>   }
>>>>
>>>> +static noinline struct dev_pm_opp *
>>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long
>>>> *freq,
>>>> +                     u32 index)
>>>> +{
>>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true,
>>>> _read_freq,
>>>> +                                     assert_clk_index);
>>>> +}
>>>> +
>>>>   /**
>>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>>    * @dev:    device for which we do this operation
>>>>    * @freq:   Start frequency
>>>>    *
>>>>    * Search for the matching ceil *available* OPP from a starting freq
>>>> - * for a device.
>>>> + * for a device. For multi-clock OPP tables, the primary clock is used
>>>> + * for frequency-based lookup.
>>>>    *
>>>>    * Return: matching *opp and refreshes *freq accordingly, else 
>>>> returns
>>>>    * ERR_PTR in case of error and should be handled using IS_ERR.
>>>> Error return
>>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp
>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>>                                            unsigned long *freq)
>>>>   {
>>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>> assert_single_clk);
>>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>> assert_clk_index);
>>>
>>> With only this patch applied, a platform that sets up a multi-clock CPU
>>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>>> set_target() to dev_pm_opp_set_opp() for such tables.
>>
>> Are you suggesting that replacing assert_single_clk() with
>> assert_clk_index() could trigger the oops related to clk_round_rate()?
> 
> Yes, but only if this patch is applied first, alone. Probe would
> succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
> would then oops until patch 3/3 is applied, right?

Not exactly. The oops is not caused by replacing assert_single_clk() 
with assert_clk_index().

Even without this patch, calling set_target() -> dev_pm_opp_set_rate() 
for a multi-clock OPP table would hit the same issue. The root cause is 
that opp_table->clk is not initialized for multi-clock tables; their 
clock handles are stored in opp_table->clks instead. However, 
dev_pm_opp_set_rate() still relies on opp_table->clk and eventually 
passes the error pointer to clk_round_rate().

> 
>>
>> I don't think these two are related. In fact, the oops you mentioned is
>> one of the issues I am trying to address with this series. When cpufreq-
>> dt is extended to support multi-clock OPP tables, registering the Energy
>> Model can hit the existing single-clock restriction in this lookup path.
>> This change allows the lookup to use clock index 0, which is the primary
>> clock, and avoids that failure.
>>
>> Viresh also reviewed this change earlier and considered the risk
>> relatively low [1] (PS: If my understanding is correct).
>>
>> As mentioned in the cover-letter, I was not particularly keen on
>> modifying this part of the OPP core either. However, without this
>> change, cpufreq cannot register the Energy Model for multi-clock OPP
>> tables. I therefore decided to make this targeted change rather than let
>> the issue spread into more places in the OPP core.
>>
>> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
>>
>>>
>>> Documentation/process/submitting-patches.rst asks that "the kernel
>>> builds and runs properly after each patch in the series".
>>
>> Thanks for the reminder.
>>
>>>
>>>
>>>>   }
>>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>>
>>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device
>>>> *dev, struct opp_table *opp_table)
>>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>>       unsigned long freq;
>>>>
>>>> -     if (!IS_ERR(opp_table->clk)) {
>>>> +     if (opp_table->clk_count > 1) {
>>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>>               freq = clk_get_rate(opp_table->clk);
>>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>>       }
>>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>>> index 9eba63e01a9e..59f6df40e2de 100644
>>>> --- a/drivers/opp/opp.h
>>>> +++ b/drivers/opp/opp.h
>>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>>    * @prop_name: A name to postfix to many DT properties, while
>>>> parsing them.
>>>>    * @config_clks: Platform specific config_clks() callback.
>>>> - * @clks: Device's clock handles, for multiple clocks.
>>>> + * @clks: Device's clock handles, for multiple clocks. The first
>>>> clock is
>>>> + *        used as the primary clock for frequency-based OPP lookup
>>>>    * @clk: Device's clock handle, for single clock.
>>>>    * @clk_count: Number of clocks.
>>>>    * @config_regulators: Platform specific config_regulators() 
>>>> callback.
>>>>
>>>
>>>
>>> -- 
>>> Thx and BRs,
>>> Zhongqiu Han
>>
> 
> 
> -- 
> Thx and BRs,
> Zhongqiu Han

-- 
Best regards,
Chuan

