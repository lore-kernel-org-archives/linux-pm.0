Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797441766;
	b=hILo/jNq0VuXkp1asVkLqGfbBYIP2pCwuUP8xWtpI1wZxNR+njaYARePZAj5Rw+4mvzs
	 IBTbwcpKGYDyEv995WNf4Y0CPBg2O5lQ820deTuVvnIlqHSWCcHiIaJ3vpqTaRjCaFhk2
	 HGEmpPS0mGv6o+2POz6NE8XTd3OuyVX4fxVSjrCsQ5P3vW/OtLydDPtMpPp8yvPqflNUv
	 YqwzlOSXQDvfTLKSke4pmZJj9Osac8f3womSTugzMb6/QSaPns3K2IU1z5/rIkTHnXzEL
	 JcsDDOXoAZrqugR5TYab0d4YbY62JnTB+7XmFFwbt0C9R2WuXYVvUdd95MsXAnng77w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441766;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=de6W1IMP5mGTFmyVoXjTH7FO1/IchwTQdDDMFG82rqU=;
	b=U14sx+m73YAbE5mJxJbMk65Z0ZXypeOBzI2Kthn9vwKO+yWjfpgIt5rrG82TXAqHx8QH
	 0MFbSpP9TClAAgm0Exz+2Glj6T8CvuIkVoeoz/LlUSo80rtOPaMnzczGwHRkLI/8o/LSB
	 TFJ4z/EZiHACD15nG+LMR9iV+B09l3Q/sHe7+uF14RavZ5CAjxm6JDQdmbvETwYhoqlF8
	 FbfMDScvWcZbQiILl4POrzvz/OhJ+cg+bIIIksAOvqR3o4Dps3Egpimabl2A/NqAU9Qyz
	 GVGUCr0/V0l9sN6McQuc5feSAe3rP6oobixZyIOpJKA1XX++60ltB4DZCeRTPJLKeIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MafiGA9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011034.outbound.protection.outlook.com [40.107.208.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCD1606A320;
	Wed, 16 Dec 2026 17:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCD1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MafiGA9W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPtgJW4GKtjm1G3K+lZ16maUjulo/MBHFdDPevXj7vuR69Y+xKCKvwEUymplIGAbdg94svfvMHNs+3MBNh/LXDPFPjAkNGNv3bZv7qDp7B/VMFXb1hzgnPU0wUjcxzAtqW6K1WZuN4ZepHRrbM6GuGx9g3gAlo4Tg3MH+rOhwKGTBCEFbEXFSp1abVfowcDTP8NO9WpBF3s0bS9STUzc6bpxGjxUIqZFGYBI0NuB4eQLENH04Nq3PC+E6yE6Ng/tdLvUFtIPPEG3uYMy8+zqrVoCCQQhTvYkau77hyz355LL8LcUP4fHOo50hDZRcxr4owF7ngN28RPT/9jl6+aIVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=de6W1IMP5mGTFmyVoXjTH7FO1/IchwTQdDDMFG82rqU=;
 b=RPdU2Y0xixowt79FRcCsoub2m3VCdb0k2iqPfFICYTA0CRwHYjXgU9jzv+QV0B+vMYSwfDEowqvn3yWTRZ/MK+50ukfFRwb7La7zox/cndX7Y1j0J31Lk7J8dO41vdGqmJnv1ufGVAdJCzzir6lBgcqm7XjgmNp0fA45J7as//+Lk89C/8hUbii6s7gbwTZ4waog2XCQCQ82hTGLKm9lDURNRx7Hk/AzTf5rxTf3AU+W5KXb/kYKKplCzgeImyBQ5mNbItv24ukzIVkgmgrbeLV6p4aEeyuj+unByGA8Q3zE2RhOi1kaFbDZOV3NMbYV6t+1CcVAPokVzOfLUyVdKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=de6W1IMP5mGTFmyVoXjTH7FO1/IchwTQdDDMFG82rqU=;
 b=MafiGA9WCBvoMyDZUbKnnz88CX/DATk4k7ySHuvLjF4tk9aIXIVRTiMU2w2Da3Syc+SvuxpVU4i9+pOqPgYwEpQC37JOHnfqd6x8RlEW4NP1RJ1dt2CHL/JwvMbEM5dVcXX1CHyIJeNl0jyNcLBAZjlp74jpXqkyhP8lJsYSPVI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DS2PR12MB880722.namprd12.prod.outlook.com (2603:10b6:8:404::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 17:22:43 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 17:22:43 +0000
Message-ID: <1769e0b7-fda9-4d73-ba0a-a99131aa41ac@amd.com>
Date: Wed, 16 Dec 2026 11:22:40 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted
 s2idle entry
Content-Language: en-US
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: =?UTF-8?B?VG9tYXN6IErDs8W6d2lr?= <tj@tjozwik.eu>,
 Hans de Goede <hansg@kernel.org>, Shyam Sundar S K
 <Shyam-sundar.S-k@amd.com>, Daniel Gibson <daniel@gibson.sh>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261206230214.67295-1-tj@tjozwik.eu>
 <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info>
 <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
 <3396a2d0-13a8-4405-bb0d-4e4ed1b29b5c@leemhuis.info>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <3396a2d0-13a8-4405-bb0d-4e4ed1b29b5c@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH5PR05CA0015.namprd05.prod.outlook.com
 (2603:10b6:610:1f0::20) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DS2PR12MB880722:EE_
X-MS-Office365-Filtering-Correlation-Id: 81b0fb73-e9d2-4777-e005-08df5b993175
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|7416014|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	i/Fip7917qWSjWPDzZGthG17XjKtVxKK+9oYiA3bXx04itOG+i063ZUYID464UX7BrLWiPiAJ8lcYZ/0lp55NhRNcUAqqa52ZEpl2LOzw9n3cVD2P/yWtIJ5ewxcogFSWvLRIAdE2abP540Ps0hqzkYtx2QSkp6yMCIeiynzx9nKs2RottanhbR8ibqjhZdb3MTvpW4M24ZUENSjIoFWnubIn3+tCylfnt8es3wo7gaxge4yv7A/vogcT7ob20nSuWOC1oi012rJegRsY2aGoApltd7AdKnx8Xirap/sb4g61Oybg+fyMdvZIxfRKM0q/Ucvydsvx2VFf8YURYFjZN1C9u+QDVEKPKs3FKBoI9OLqhSWV1ppIFL0iCCSw6PrRewQxatM9KulP3VDno+wHTSE3vBMxyx9Sf+bFyS3way+mb+nlNvhsajyxFhXg9jLnDihMLf3gVPmUSvA0cJKTPCL4PV4W04esBAovkhxk6jKFAIWMKfaZxz9i+ZhZbQjm2lIj9nE5ZJNkhepsQNcArHaYha0KPSJuMmKyN/JkIYw5KZZ/i6KbjYrhDotVBQR/XOCUcxdo/PCLxlVv0JtqNblGBxXc0sLP/6BfDpmW4DTHe7T0oQIm7D525REFwJraBAkL81+tb9cTMftfUJM5UQ4btyEUu4Ig1dCxoDksdU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZDRTcENpK3RleS9uZDhndUxMWGZwcGpQWmtJaVlacWVMelE4NHV1ZWQ5Zzlw?=
 =?utf-8?B?Qm5aN3J4bjdZK2VZSG8wT3dnNXl6SWJCc1lMTjhjOHhXaTBhYS9Ca3NidFVi?=
 =?utf-8?B?N1pyY2JHNDJ5ckpGa21VTktsQmMvYUZJWXJ0UTJqblY5VzVXSkFjcC9MQUR6?=
 =?utf-8?B?ZTBWMGEzVTltV2pqQzQwRFQ5REN2bnhOeGltTmFSME9jVDJPZEs0MkgzL2VV?=
 =?utf-8?B?d0N4eEFTS1h4ZWZqYlViYkZIaGRIRG5CNkdJYlQzTCtpQWxILzZ3a2k5ZXU3?=
 =?utf-8?B?NEYrdmNJbnNDRmY4TDh4UTQyZnNFVGpvVEE5ckpLcDA0SVNneUhWZHdSbnpU?=
 =?utf-8?B?UlREV2JXT3M5VnJNNWNzNDNlNVB0akRHVVZvemZ6MUN0cStmRkZVUGJYUm9U?=
 =?utf-8?B?bGNVeHVWNElRN29HRi9GUDl6bnZjSm1vbVRFS0NLQjg4MHV2bmpJZ2J4eDB4?=
 =?utf-8?B?TkZRK0RvWHhmeFF0UzBhOWRKZTMxeU9rWlRnRmwzL1RMNVhEckhEWCt2ZE4z?=
 =?utf-8?B?dE9CRXNyaTBIcnFLQWFMcjhUb2NiSHFnRUpwejJkSXJxS0RJVlN0RTZaekFX?=
 =?utf-8?B?K1QzM1FSTGV2V2FSYUJBM3hGY0V5SExra1Q3eTczcmhsK3dpZkpFTWZzT04z?=
 =?utf-8?B?UkNrL2xuTm1KR0hnVWFDNG1lc2RXZUxSWTZoSktaeTJHUEVnRGZSb1p3MDdt?=
 =?utf-8?B?YWVlWm80UUpmMDdGYkxzcVRiZllMYk00M2ZXc2RLT1hiSEp4RkFPNVRwdEJZ?=
 =?utf-8?B?bXlvMTEyNzVkNmtXVmkzcDF3V21pS1hqQ0Fiakh0OHhIaHk3OVQ5MjdFVVMy?=
 =?utf-8?B?VkkwL3p3cmJGNXhuQW5EdlB3RDhoQ2swOG1pWi90K2czOGEzN3RkOGZWaUdq?=
 =?utf-8?B?bmdnK3VuTTdILzR3bFhyc3MzNmJlTWJTRDJYQXp2RmJXSnZHYXF5bGwwTGFi?=
 =?utf-8?B?N1Q0NWY2WU80endNdjZZZmttUm5MYldxM3YweG5OWXJ0d2IzL3VxbzJ5SHN4?=
 =?utf-8?B?T0RXUUdFd3hyWHBoVWZEWGVWSjF4SlorRTdINlRML1ByMjAwU1drNVU0azEx?=
 =?utf-8?B?K3pCMmlPUk56OTI0dGJpR0x0YStUZ014MFM4QkxxRVRLSU1BcEdVcXp0Tm04?=
 =?utf-8?B?WGhwVlo0OTd4amIxaGxPQUlkVHR0RERRR2o5T3BQeTZHRXEwcW8xVlJNQ3Zq?=
 =?utf-8?B?TW5MS3h2T3JhSmxBc2wreWZXMGtIbjBUYmNacjE5ODk0Vm1qVmlwUlJJRlhk?=
 =?utf-8?B?aUZHWGtrZmU0OG9GNksxVUpXMjUxSDVzNm5GTjRscjUvY2llOWhGRVhiWWVP?=
 =?utf-8?B?eHdKbjZiUWQ4eHJBMGhRai9hSTdLUkdoTU9lM25WWDBTQjNMbGFPaFo1dVJ1?=
 =?utf-8?B?QXNqZC9IbFgvK0h5Y0pzc1F1dFY1eXQ0Mi91S3R0bXpmRW1mYnBZd2JqUXN5?=
 =?utf-8?B?ODAzYlNnZ1lhVkpYK0dVQU05K1ltb3plNW9hWnJKeDJuQ0pmcTRiOHczbmo3?=
 =?utf-8?B?TlFMdWZtSjdaWGRLNHRHY08yd3RCZTl2UmorQm5lZVlOU2tpOTlzcXpQQ1J0?=
 =?utf-8?B?cjFPUEFmTTBkSTdTWFBrUk83SnpnaTVEemcrRTB3OHFpTlBNajg5YjRVL0dk?=
 =?utf-8?B?dWtXNVI5UjFnbS9DMUk1N2VBcWYrMVB3aGtVbWxmNDFQNTJVSy9zWDVkTktq?=
 =?utf-8?B?VzFYQVptTm5aYlRpYzdtc3ZrTE1uY21tZnNodW5vZHdTb1BKOHM3K0hHV1ls?=
 =?utf-8?B?UHI4ZDlobnZCRDJjVVNQUy9xOWptYkt3QWNMU3M0ME1WYnU1NzFDaEtGZ2g1?=
 =?utf-8?B?VmxLb3hRSkFPOXJWYTMxOGR6eS95d05Fb29hc1FwV0tMRS9RT3VlSjBZZGt5?=
 =?utf-8?B?MXEwWkU3aTBTODU5d1pnTDdlUFc4a281RVE0UW1qUkFKZnUxMnlHekZtaXRD?=
 =?utf-8?B?UjhOejhhNHRaaGF1aEtyWG1yOW1VeFQzNUY2dytzandGelZrQkpsakVES1E5?=
 =?utf-8?B?ZGZDcEpkdUFxUkl5OWpMdzJsNEpMYyt6NWZZQTFTTE5memk5VWE1VHQycTR3?=
 =?utf-8?B?OEpUZWxmaDRDTjA2N0kzMURkZ3lLb1FkRU5FbUhGb1RwdDRJdkxnbFBkM2tX?=
 =?utf-8?B?NGk1MXFCWUd0eXhFcTdhQzNzamU2WWpLZy9ydEtvY2VtWTJmQ09EU3ZkLzl6?=
 =?utf-8?B?dGVrdGEwektNYXhCczhlZjFaelErSU8xb2pzb0srNkNRNEZKTEVqc0RrMDIz?=
 =?utf-8?B?S09ZSDNOYldiUGlkTzhrSEg5NDdBVEtheXQ2RW4xMVdvMG9ONDVLN0cxUmJ2?=
 =?utf-8?Q?PYoAT89l9r7QhZlXPg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81b0fb73-e9d2-4777-e005-08df5b993175
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:22:42.9346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9khE5VjGaXQJavKYZUNkErQzXhqiz6ci/EZN/HTZYv8nX5VemPdtvqjputiQaUbcB9rYAaQamYg5/euTZ20J+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB880722



On 12/16/26 06:15, Thorsten Leemhuis wrote:
> On 16.12.26 12:44, Ilpo Järvinen wrote:
>> On Wed, 16 Dec 2026, Thorsten Leemhuis wrote:
>>> On 07.12.26 00:00, Tomasz Jóźwik wrote:
>>>> Since commit 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate
>>>> cycles with metrics table"), amd_pmc_s2idle_check() sleeps for 2.5s on
>>>> every intermediate wakeup.
>>>>
>>>> A wakeup event that arrives during that delay, such as an EC SCI, makes
>>>> s2idle_enter() bail out without entering a HW sleep cycle. After the EC
>>>> event has been handled, s2idle_loop() calls amd_pmc_s2idle_check() again,
>>>> which delays again. If the EC raises SCIs more often than every 2.5s
>>>> while the system is awake, this repeats until the next real wakeup, and
>>>> the system never gets back into HW sleep.
>>>>
>>>> This happens on an Acer Aspire A14-61M (Krackan), whose EC keeps sending
>>>> UCSI notifications about every 0.6s. Since the above commit, suspend
>>>> there no longer reaches HW sleep after the first intermediate wakeup,
>>>> the fans keep spinning, and amd_pmc reports "Last suspend didn't reach
>>>> deepest state" on resume.
>>>>
>>>> No HW sleep cycle happens between a check that returns with a wakeup
>>>> already pending and the next check, so the time since the last HW sleep
>>>> cycle has already been covered by the previous check. Record whether a
>>>> wakeup is pending at the end of amd_pmc_s2idle_check() and skip the
>>>> delay in the next check in that case. Every intermediate wakeup that can
>>>> follow a HW sleep cycle is still delayed.
>>>>
>>>> Fixes: 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate cycles with metrics table")
>>>
>>> Wondering if this fix for a 7.4-rc1 regression feel through the cracks.
>>> Merging it now might be too dangerous for the problem it solves, but I
>>> guess it would likely be good to ensure it gets in for 7.5-rc1.
>>>
>>> Or were there reasons why nobody looked into this? Is this maybe fixed
>>> already in mainline and/or next?
>>
>> Not fixed.
>>
>> I've waited for some comment on this (mainly from Mario who did take part
>> in the earlier change discussions) because this area has been tweaked
>> again and again so I don't want to act hastily to add to that pile with
>> something we have to change in the next turn again.
> 
> Understood, that' how it is sometimes. Thx for replying! And with a bit
> of luck this will get things rolling now, too. :-D
> 
> Ciao, THorsten

Yeah thanks for the ping, this got lost in mailing list mail for me.

I tend to agree with Ilpo I don't want to change this without 
understanding all the players and the why.

We're basically talking about variations of reasons and complexity when 
to add an msleep() to avoid an issue.

Off the top of my mind there are basically 3 reasons I know about for 
why this msleep() exists.  Let me recall them for this discussion.

1. x86 CCX racing with internal microcontrollers on older SoC.  This was 
CZN/BRC vintage.  If you entered s0i3 too quickly some registers got out
of sync.
2. Racing with the voltage regulator by entering and exiting s0i3 too 
quickly.  This can trigger over voltage protection.
3. Racing with the EC on it's low power entry states, which controls 
power rails for some designs.

I don't like an msleep() any more than anyone else.
All in all - those are all variations of races with black boxes.

Windows doesn't encounter ANY of these issues because it has a period of 
time it waits for deviecs to quiece until you switch from SW DRIPS to HW 
DRIPS.  That period of time is not typically measured in the order of 
milliseconds or even seconds.

All those other cases have been characterized and justified so far.

So before we go starting to change this, we need to understand as much 
as we can about these outside forces.

IE why is the EC sending UCSI notifications every 0.6s?  It sounds like 
you would NEVER get into hardware sleep.  Do we need to be changing the 
Linux EC behavior or UCSI behavior instead to send a message earlier in 
the suspend sequence?
