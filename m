Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301648;
	b=nTDFuSV9v8rMshQeNCRwToTt5gtr0VepCX7B1LCg/9M7cWDP/XOpkuJMYB25eu4592Ck
	 /ZlUHERbneUkBNogyjd9HOfCD4NtueUNwRCbWej3BQ1vk0zBFX0rEotGLcEdRs7pPN+xB
	 R6M7LSIErrGt/rzcq0T7d8xBVfbziHac8xsBOTfQ9xgsSjzKyb9pHYiexRW/Eb4BB73AP
	 nNSfA6t6ULBNt6qGKjD4Mri4J2BHdHcOj6pkg32eKXY+wJ8QNUJPvcC8OVgl1lUOFi0en
	 9EAt+6k2sBRifEHJqMzDwh2jyEoE4UE6SB48qVXLau0l/jk4uDjPAV8w7pVI0htvdUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301648;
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
	bh=5QBavyBb8uuAr1iVzIDn2EKbZGxcGL8jhSIi7zmxiAs=;
	b=1lOoPB73DO9u1YwfVIzDDjnMTKHHF3IoXi8X7g8G6OQscRnEkZqhA+ehEH1+LIJobYPq
	 xmZytE8BKPoFg0MBAyvhd/XuMcRTsbK4OwaA53A/H31mmDFAGz+dPPm13lwdZPN/n2ZRV
	 rkiKW91wMObBLBo/M1VLvWfz0ZCMNt0poKiJ4s8nu4yvIxR1CmJEZYY3TNwtQTUGaoaT/
	 sci6yxUwWEfxB3MAbbnau/C+b85SbdYkalAHiETlXRj18mClRUfWsyk5ks0ukxELI/yT1
	 SXTIxFiGbqzmiXC6SLosbAXuKxaI83KtYXxrpPJbIs0zaDxsbejMVjhaaIaPtwPq32g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=rbAGxLiU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.119
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023119.outbound.protection.outlook.com [40.107.44.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F9E606A690;
	Tue, 15 Dec 2026 02:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F9E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=rbAGxLiU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ff3tSOkFIgIWmtCz379WiA05FriTo1pJAARe4Z1Te903ErNG2kxqzBfPOPWYUwKU1Z423VHDUQ7vV0vvcVPigi5tNowDgrQWZ+ymTAgK5i+hBd9TJpTu35vZt+Ug4+qYEp6zoXjrQOcPBo3jDUUqzdzX2jssIZ87bwmU4EYJbLYxH4QS3UzfwGuKLPOd2ji3t8+eygLNA7iJcBpYun2FZ/MEF95aBNYj99AykSQyylbV7vKmdJADB8p1PtAvfdes74UjIMQfPawzGOpmXR27s2ULT8w/O1hy3Kx7N2PrRFzmadfF+eKYCMEgG6YT/Y0tsBgq/vMMoPenT7/4bqA2Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5QBavyBb8uuAr1iVzIDn2EKbZGxcGL8jhSIi7zmxiAs=;
 b=qEcKZHVhwrOjfEljd8aORVgZCJA7MMU0iy314dE5lG4+4mwlmnJb3S1/kdvGU4qXmJxPERxHcaSKgej6060WiRkKdmu17T4vQgcuJOVQ2rL1ELKmvw+7r1MnIJjnFR9xn/Nn+qbxHbpUl2HgmZHygDMrY7N5YDr3mt9g3raYGBrDNbwqk95OEcATvpUr70L8sChq8FKLWCRKWghX24RvwTW/TNWQTkwXjE5aPEWVwG7VR8l+9w2RzaC5DSUCVc6om8KWEvyuh31ye+uiyrALiMigVWQvY3yI+D9EkCbAy6a3UrTYUszok8D7pm49udhdPuW3145sg7HXf5uDaWr1Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5QBavyBb8uuAr1iVzIDn2EKbZGxcGL8jhSIi7zmxiAs=;
 b=rbAGxLiUXBatrcbziwZjxSwoyZBy05xDN9WLJEL6IOOeI2yieXcmEk1hRbxhDX4dacyJL0WCpZoW2DKdTpa9/CG1REZhR2gkvsMkwWmjx7jKorf7ewbaaMz2l+/0fcU9motDaSoO8tE7BQ+B8DitTYrNdGL8DLJuoifp4pytVcuAnn7hFgt0d51p+8krshjsqQ7rBG3NPtCchG+AxynqJi8zqo2x1WzC3VmYEH//UYXtncLuOffVUAa8WA23KAuyRXQ+Tl/KscpEsckX8qSjWgBxKTEs7gobTwORVo8bZYHlNSfdtK42KojqH7EE9NfswyaEgdVn0ihvAClJ8urKfQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SEZPR03MB8124.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 02:27:19 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:27:19 +0000
Message-ID: <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
Date: Tue, 15 Dec 2026 10:27:14 +0800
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
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
 <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0017.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::11) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SEZPR03MB8124:EE_
X-MS-PublicTrafficType: Email
client-request-id: beaf8147-bd20-45d4-81b3-26251b4fbcda
request-id: 5fa0e971-fd30-4581-3844-08df5a52f101
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261102130727099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ss6HMHt7tS8HMG0VJVI0KUYjOZCW1LkfjPzKP6rgJeZZlMFJdZvqLBIUdVL7vBAq6HtbwpZ8eqFaUqosYDH1UXK/x53SshdHT1fT8ebiMvVCmMJ9Vd939n4soJologyb+Z5n4tuT2OPPo1vwe57wkWcIjXauL2mb+X8vz7lDkhzETdIaDZ8p/A5eOnSryXEBBNRe71mCe8YmpnYdJw4lYeP5aF8gilOaXEcAPg2+wtmmSb+6+qNjJDXWfVXFv/cffXDtEx64JRtfl2JUik/ay7ZoncBSVFbot5DXK9yWRCFpv/SNsoMR6PfUPAzPQy+Znj+d/lvqZQsRvbe0bGEpnB0JlK/wYXIyl7xSZo9o0YkEaEr6YU7RlANIbuZhsYkMyiaLxDiLTymp3YtPLfXWqoONRXB6U2oUjk1y5ZRsPqpkn/y7Ny8e3uPhzAxnW0h5PrY6N41CqiCJJc6TQiV8xgJd2SrAznRS5CpgJEduT+YUQAouuutGt7I01zK0LcedOgqWcqTATGUH30Z3dUH4Sd/xE84ExEWmQmTWYFmmBMT7cCN+x7wWDeIWSXoJjTtpSuXcmpaxQCsYgWr2vUeamdKLWBfX4983qx1W7pemFz0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261102130727099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDQyTEJudlByT1VONWpjcGZySU5EOFFraGhPRHdXUkc4VmtVdzN0TVVuRFVX?=
 =?utf-8?B?dnhBT1QzSWVZUk1WS1hYcnFBeGNaanVHZHl0UUdEMmR1Wm1zbVBHeDBvZnFi?=
 =?utf-8?B?eDF3YkpGNUExZkpBdTE0SUJqeUxvQXNDZ0xNQTBXRXhJM0ZwV0RnOGRZMWlB?=
 =?utf-8?B?dUFXTHRFeXdSWEVqMm1YUWxXVW9jcDVaTGdzaTZYUFR0TDZSZWxvOUZmbEgr?=
 =?utf-8?B?NCtUb0UxMEo4TW1jc01qWFQ3eE9kZDlmSGtLRUZkMkYzRS90NmxVdkM5VnRS?=
 =?utf-8?B?VGR3M0NOT3NPRjNWWXVnK2hUdXY0MEorNzZuSDhObzB1aWhJdDAyZ01XcW52?=
 =?utf-8?B?WTJsemEzU0U5Z3dEbUlYWkRObkpTRDFDa0hNRlF0N3NKUHVpaEdqNGtweENV?=
 =?utf-8?B?VnF3TUN3MnlIb05kRktCa1dOQ3VwRHNUd0RlOFdzejJtaUtDNDVYK0tTeDh4?=
 =?utf-8?B?SWhuU3NzbTk5WGdVdjQ1eHFrTW56RjFDbTZrMGZDN0VFNDVSSDN2OVRpOUl0?=
 =?utf-8?B?bjdMSHZvejd3aVBiSzU0a1F5NU5HTEpkc2hOV1gwd05lRXdRUmNucjBaS2pZ?=
 =?utf-8?B?RDg0ZFNqdUthWkpPNUFQZTcvZXorcm0yMDAxWC8yazNtV1dLVlZrUW5pNlV6?=
 =?utf-8?B?TWY3ZkRoM2Rqc2Fzejd2ekt1VzZFQ1BtZWtCbmN4NWI5Y1k1SGtZMFpQcEln?=
 =?utf-8?B?TkYrTXlHdXozZS85djhONWhHU1NsMENiV3kxU1JMQStGZWk2alpzNTRuYkJT?=
 =?utf-8?B?bTlmNklQSFpxZWdSVFpJV1hva0taZUlIMnBvUFd4N010bWhYWmxrdVlRRWVk?=
 =?utf-8?B?OVVlNldmYWVKOHdlb3F2cGRVaEsvOE5oekpaUTZSSFlmTEV0blQ5ZHB4dER3?=
 =?utf-8?B?eld6UHB5NXpNaGxzMFJsSnRpQXZQcngxdU45TUk5RTEzbW9CS1FSTm9nTVZS?=
 =?utf-8?B?NFQxbUVjY1laVDZjMlV6WFV1OTNGMGxSSnc5R2RJcHZ0TEJjUVFyYkhia3Ro?=
 =?utf-8?B?bGhENlU1RjVpcDRQd3pOVEcvbkxnVy90QXZsOGE5UjZNcFNRRXlvUjJDdll4?=
 =?utf-8?B?WC9LUndJVUg1K0Fidk9WUlR2MmJ6Wjl0ZTErQU5NaWgrS0V5US9rdnVYV0lU?=
 =?utf-8?B?K2pCdmwzWVA2aHRnSDlZbUlNQ0gwVjVLV3dEckNZNmJvbFdQY1hoSFlEN0M0?=
 =?utf-8?B?THB1NncydlBSRGt2SlQxQmVyenIwOURmWUZ3RW5RUWZEOG1QOUw5WisxSkFs?=
 =?utf-8?B?cUdJQmpTQW5wV1Y3bUhSQ3FMN0JjeUNTRjBqL0FvRmpiRzhtcFY1VWdQUkZM?=
 =?utf-8?B?M01VdWxWMnBoS085OC9Ld2RPd2pwajhIeWNiUUhlZ2NJT1VIdy8rT3ExZ2hN?=
 =?utf-8?B?cm5TVytXbDRJSXZleTgxMnA4bzBGcUVrS2lwOENUZGlKSHV3YWY2bzNqWUNt?=
 =?utf-8?B?RG1SYmg2TEtOK1pSbjZVK0lNM2F0SG8vQzdwRmFrQkVscDgzaWN0U28xRU9U?=
 =?utf-8?B?K0YyRW1tTm1kc0dVQ1FyN1BVQ2d2R29SZGVUTm84MXMrNno4bGRVNGJBeTBM?=
 =?utf-8?B?NXFjSHJrM1FRa3VNdXJEQ0piOUZZODRRZVhhNzZVMGk3VTJUSFRkM04vcjRN?=
 =?utf-8?B?UytwZmI5RDBOWXRpRDlROHRvVUZwZysrdUNmeDVzVFRoUTJUMTVnK0lkdGNC?=
 =?utf-8?B?S2xXMzBFM1NRVE9jckdwcFlndHpDQlk1aDlsLzk3Z2hrbkRyMW9YaDBJVXJx?=
 =?utf-8?B?NTZPM1VMMDViZmJ2emZYNCszNSs0Yk0zdW9zYTd5TW1nR0lid3lhc1orUzh2?=
 =?utf-8?B?MFcvOGlyaWltbHpHSi9qTXhLc1hpMUE1L1luMGVIVHlYNURmYUcrS3d0MEt5?=
 =?utf-8?B?RWlLckp4WXF4WmJpanZPZ1VYdHZERlU2eW1kVjFQSUV0WFpBUmQ5cW9Ma2Nr?=
 =?utf-8?B?UW80bGhiWldqRDBvY2ppZWF2WStpaGc5MFZESEthMlNQejhuWTZjbUhva2po?=
 =?utf-8?B?RkRVbTZHVEFJWURpNldDYUh5cWxEWXEwM2ZoSnpxRTlwRWlKRWRSVXQwRXc4?=
 =?utf-8?B?Q1F5YVpCSlNzVUxZUzlqWFpFZXhKaHZTb3R2NzRLMWE1a2F3RDBEZ0ZjRC9F?=
 =?utf-8?B?aWRkNEMxY1AvcDVjL3pSbjRiekpZc2NsbGt6Y0haYm56cVZQQ2t5RHhRSlV0?=
 =?utf-8?B?b0piYjI4eWxXOGlSUTVMZHhteTJabDh3cUpQdlRVbGZOaDIrY0xCV0FnZDA0?=
 =?utf-8?B?RmdCMjFsSEFOQUU1bU1xVVF1ejdPc0NUSytOZGNhTlRkWGV4bm9MK0I0UlBi?=
 =?utf-8?B?QUpHeDIxSzZ3NFNaVCtxSFlzWDY2OHdUaU5CRHBBc2NaY3dTY3hTZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fa0e971-fd30-4581-3844-08df5a52f101
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:27:19.2293
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X5CRA/i1/yvn3LN7CrEBIiLqlN3kbjA8FMSzbKt7CcuFBY3MSjo2LrSYtW4HexQsHxa4aXKyIYZzO7wFZIx3gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8124

Hi Zhongqiu,

Thanks for the review.

On 12/14/2026 9:01 PM, Zhongqiu Han wrote:
> [ EXTERNAL EMAIL ]
> 
> On 12/11/2026 5:16 PM, Chuan Liu wrote:
>> Hi Zhongqiu,
>>
>> On 12/11/2026 4:48 PM, Zhongqiu Han wrote:
>>> [ EXTERNAL EMAIL ]
>>>
>>> On 12/11/2026 4:27 PM, Chuan Liu wrote:
>>>> Hi Zhongqiu,
>>>>
>>>> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>>>>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问
>>>>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很
>>>>> 重要]
>>>>>
>>>>> [ EXTERNAL EMAIL ]
>>>>>
>>>>> Hi Chuan,
>>>>>
>>>>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>>>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>>>>
>>>>>> The OPP core supports configuring multiple clocks through the
>>>>>> config_clks callback. However, frequency-based OPP lookup and
>>>>>> initial current OPP detection still assume a single clock in
>>>>>> some paths.
>>>>>>
>>>>>> For multi-clock OPP tables, use the first clock as the primary
>>>>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>>>>> helpers unchanged, and use indexed lookup for initial current OPP
>>>>>> detection.
>>>>>>
>>>>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>>>>> This is needed by users such as CPUFreq table initialization
>>>>>> and Energy Model registration, which use this API without an
>>>>>> explicit clock index.
>>>>>>
>>>>>> The primary clock is used only to identify the target OPP.
>>>>>> The OPP configuration callback remains responsible for applying
>>>>>> all clocks associated with the selected OPP.
>>>>>>
>>>>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>>>>> ---
>>>>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>>>>   drivers/opp/opp.h  |  3 ++-
>>>>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>>>>
>>>>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>>>>> index 4ccce7b6afcb..69a872522da4 100644
>>>>>> --- a/drivers/opp/core.c
>>>>>> +++ b/drivers/opp/core.c
>>>>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp
>>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>>                                       assert_single_clk);
>>>>>>   }
>>>>>>
>>>>>> +static noinline struct dev_pm_opp *
>>>>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long
>>>>>> *freq,
>>>>>> +                     u32 index)
>>>>>> +{
>>>>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true,
>>>>>> _read_freq,
>>>>>> +                                     assert_clk_index);
>>>>>> +}
>>>>>> +
>>>>>>   /**
>>>>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>>>>    * @dev:    device for which we do this operation
>>>>>>    * @freq:   Start frequency
>>>>>>    *
>>>>>>    * Search for the matching ceil *available* OPP from a starting 
>>>>>> freq
>>>>>> - * for a device.
>>>>>> + * for a device. For multi-clock OPP tables, the primary clock is
>>>>>> used
>>>>>> + * for frequency-based lookup.
>>>>>>    *
>>>>>>    * Return: matching *opp and refreshes *freq accordingly, else
>>>>>> returns
>>>>>>    * ERR_PTR in case of error and should be handled using IS_ERR.
>>>>>> Error return
>>>>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp
>>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>>>>                                            unsigned long *freq)
>>>>>>   {
>>>>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>>> assert_single_clk);
>>>>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>>> assert_clk_index);
>>>>>
>>>>> With only this patch applied, a platform that sets up a multi-clock 
>>>>> CPU
>>>>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>>>>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>>>>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>>>>> set_target() to dev_pm_opp_set_opp() for such tables.
>>>>
>>>> Are you suggesting that replacing assert_single_clk() with
>>>> assert_clk_index() could trigger the oops related to clk_round_rate()?
>>>
>>> Yes, but only if this patch is applied first, alone. Probe would
>>> succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
>>> would then oops until patch 3/3 is applied, right?
>>
>> Not exactly. The oops is not caused by replacing assert_single_clk()
>> with assert_clk_index().
>>
>> Even without this patch, calling set_target() -> dev_pm_opp_set_rate()
>> for a multi-clock OPP table would hit the same issue. The root cause is
>> that opp_table->clk is not initialized for multi-clock tables; their
>> clock handles are stored in opp_table->clks instead. However,
>> dev_pm_opp_set_rate() still relies on opp_table->clk and eventually
>> passes the error pointer to clk_round_rate().
>>
> 
> Agreed, the root cause is in dev_pm_opp_set_rate(): it passes
> opp_table->clk to clk_round_rate() before its own assert_single_clk()
> check in _find_freq_ceil().
> 
> But without this patch that path can't be reached, because cpufreq-dt
> fails cleanly in probe (dev_pm_opp_init_cpufreq_table() ->
> dev_pm_opp_find_freq_ceil() -> assert_single_clk()), right?

Yes, right.

> 
> So how about reordering the series so that this patch comes last,
> i.e. the current 2/3 becomes 1/3, 3/3 becomes 2/3, and this patch
> becomes 3/3?

OK, makes sense. I'll follow this order for the next version.

> 
> 
>>>
>>>>
>>>> I don't think these two are related. In fact, the oops you mentioned is
>>>> one of the issues I am trying to address with this series. When 
>>>> cpufreq-
>>>> dt is extended to support multi-clock OPP tables, registering the 
>>>> Energy
>>>> Model can hit the existing single-clock restriction in this lookup 
>>>> path.
>>>> This change allows the lookup to use clock index 0, which is the 
>>>> primary
>>>> clock, and avoids that failure.
>>>>
>>>> Viresh also reviewed this change earlier and considered the risk
>>>> relatively low [1] (PS: If my understanding is correct).
> 
> OK, makes sense. Just FYI, floor() and exact() still WARN on multi-clock
> tables, while ceil() now works. Not sure if they should be converted
> too.

Viresh previously pointed out that dev_pm_opp_find_freq_exact() is 
intended for single-clock OPP tables, and changing it to use 
assert_clk_index() would implicitly allow multi-clock tables to be 
accessed using clock index 0, changing the existing API semantics [1].

So it's probably safer to keep floor() and exact() for now? or what does 
Viresh have to say about this case?

[1] https://lore.kernel.org/all/20241129090457.4ibsyulffydnc3ns@vireshk-i7/

> 
>>>>
>>>> As mentioned in the cover-letter, I was not particularly keen on
>>>> modifying this part of the OPP core either. However, without this
>>>> change, cpufreq cannot register the Energy Model for multi-clock OPP
>>>> tables. I therefore decided to make this targeted change rather than 
>>>> let
>>>> the issue spread into more places in the OPP core.
>>>>
>>>> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
>>>>
>>>>>
>>>>> Documentation/process/submitting-patches.rst asks that "the kernel
>>>>> builds and runs properly after each patch in the series".
>>>>
>>>> Thanks for the reminder.
>>>>
>>>>>
>>>>>
>>>>>>   }
>>>>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>>>>
>>>>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device
>>>>>> *dev, struct opp_table *opp_table)
>>>>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>>>>       unsigned long freq;
>>>>>>
>>>>>> -     if (!IS_ERR(opp_table->clk)) {
>>>>>> +     if (opp_table->clk_count > 1) {
>>>>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>>>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>>>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>>>>               freq = clk_get_rate(opp_table->clk);
>>>>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>>>>       }
> 
> Without the _find_current_opp() change, the initial OPP of a
> multi-clock table is always taken as the lowest one, so the first
> switch down is treated as scaling up and the voltage is lowered
> before the clocks. The device then briefly runs at a high frequency
> with a low voltage, which may cause random crashes or data
> corruption.
> 
> Maybe it should be a separate patch.

Agree. I'll move this change into a separate patch in the next version.

> 
>>>>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>>>>> index 9eba63e01a9e..59f6df40e2de 100644
>>>>>> --- a/drivers/opp/opp.h
>>>>>> +++ b/drivers/opp/opp.h
>>>>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>>>>    * @prop_name: A name to postfix to many DT properties, while
>>>>>> parsing them.
>>>>>>    * @config_clks: Platform specific config_clks() callback.
>>>>>> - * @clks: Device's clock handles, for multiple clocks.
>>>>>> + * @clks: Device's clock handles, for multiple clocks. The first
>>>>>> clock is
>>>>>> + *        used as the primary clock for frequency-based OPP lookup
> 
> Nit: maybe explain "primary clock" as "the first clock (index 0)",
> since it isn't defined in the OPP core. Also a missing period here.

Thanks for pointing out, I'll fix it.

-- 
Best regards,
Chuan

