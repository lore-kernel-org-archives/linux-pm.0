Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047451;
	b=J53/4B1WjumtZmMM3OxIiKly7gjv869Iv7876XrB4lix5S7XbaOr3CKuJSEhqRXiTN6f
	 h/EsX+mqaxcxUSLHSQReA/yYZl6/snGuGJSb1UVrHC2xsoIZWQ5oeoRq4SiIlqOSgUYPY
	 58Zb+QohR/OPSw24QD48lZwwWzOprfJSJbROZ6OyIFwEtzLdQVQ4dfeFT0FLkj2rU24OC
	 YU65n4yPezSDgrU+iTreLu0bOnnrACQmuruFWBFr4Fe9uIBvBqzk2s+aMlNl2wEzScKAC
	 2Tmk+oW/R2m3WPCWNhFs+E9Bb7EK8lyKPN9Ky+MA42Pg0o2tUDnnCmra961bTnofcMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047451;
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
	bh=KKpWZqLjoslgbdlCCPP03MB2rv6BnXyj6Anyz5q0Rco=;
	b=TVUIUqvnQXuty8jEPG4hhWqSlzopMxEBjpGXAeM0OGDBFl98Ck3R2AqAMclXdHOrw1/J
	 0zjhxloRVQ5c8mXCfhRCnx/hhsdhD9sqURBiedUUTiVcZ0oWVCBmH9v6KrmReyQ8qnyJP
	 feDHtQHOP4rKZ6qXy2KjM4L5xgm+PiaWDwUuFLhjn2nAq1ZN6z2azYrnNQKQ2mCkHyYHW
	 f30WjaPOS7VUYhhv9z0N9Vr4R3as1ALRFbQ1UCsp/4CvstElVD0vVyba5v+UANPF2DxRv
	 vfjgWprltciL7/oMldHKFVixiQspXW1O+eJYGvXY/tJBYJCuIJVJLv+I85Q+BLo8d0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sTOiGmTL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.23
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013023.outbound.protection.outlook.com [40.93.196.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03891606A32A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 14:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03891606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sTOiGmTL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lu7xH677gNUlAmTHNmmvRCcleyM1F3uWXqgy9jbtfXNUae1IKQYYOGBFj6yDaT2ctVpGgUI02kDs6Ihw9r3hx4+5ljyD+S/wPKipc4XyTmCIyFVdDB+ABT2vwKwA5G7jnSnIfmaVtW6f/gTiPK6LNh3q5i/BAy6XHniUx5vXNENZ8446li4MO8nc8mL386RZAAaXTMM2AUHtLiR6OW8QpOvK8a8rvo8nQk6o/fMg/49YLBvE5qZx3++zkMOOtBsx1lKzwbxf/X9m2Jp0Bz60SwfgRbs/Yd5TZpV1Er7Iq2BCyE82VH5KJFk/9+qA+kDfkcepc4+CPjQ1fCJLXJu7xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKpWZqLjoslgbdlCCPP03MB2rv6BnXyj6Anyz5q0Rco=;
 b=cdeXEg1fXtZehmfYKrnpuPsI+VezpBZpA5p9R+alIENHCg0TYIScQzAZBJdpf7ZUwlw7M+dnNqdktPxaY/1T3bLm3QdQgr6+uMVLflsoBpqTk8sY5X3MlzPS/jppBM++qiv9kxHseB8oalE6BaSt8XN5pqcw4FeHJx7ePPGWyPVR8/lJwRCQkD82+TkOGGMy1rB6V9vFtsnCck1cgYNMNOR4s3rMZys1tgY/crgNH1Sk6gLnXFoqvxm3yxNdFFLAyz0yuMDpyBsiYCRLxfv0HbaHOsW921HxSrR5oOKInVP3V0UGYq6JNN6Bos/yXfjjDD9oiKvOBf7MVzfD7NXP9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKpWZqLjoslgbdlCCPP03MB2rv6BnXyj6Anyz5q0Rco=;
 b=sTOiGmTLhOpmbzvfe8vTRh4Fv4A1+y1/f4mj3lE7Yfug14pujV8cBXf/6Tta5hKxHil4ZmZx7vPQQNxjTXozMyyQlYEo0jbnaf9TyPpzLAc/wGRpjfjKQONO2jTiZ3E+jv4gmxNx6akXaB/MAGraEVrpF5/OVojBtrkgxNnQxV8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SA3PR12MB8810.namprd12.prod.outlook.com (2603:10b6:806:31f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:04:05 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:04:05 +0000
Message-ID: <5a703370-051c-4b71-b07a-b743200daf37@amd.com>
Date: Mon, 30 Nov 2026 08:04:01 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] cpufreq: amd-pstate: Fix a batch of correctness
 bugs
Content-Language: en-US
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: linux-pm@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>
References: <20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc3af08fa7-v2-0-2a0048f563c7@amd.com>
 <53994074-3593-40c8-8db7-aa89b84900e1@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <53994074-3593-40c8-8db7-aa89b84900e1@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA1PR04CA0006.namprd04.prod.outlook.com
 (2603:10b6:806:2ce::6) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SA3PR12MB8810:EE_
X-MS-Office365-Filtering-Correlation-Id: d63626c0-f768-46e4-e744-08df4eeacb51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261022075727099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	7yg3NJcUVAuhU41tNLrRzZoL2ofiw1cu45aKZO+T7QckqjVHD51zQXY4eqlEh8v+MEhLccEMeXrP9fYg8t6EBnED9DVJJh5OD0BcWqRNd/2iJr3qj26wubp/kAmdoqZJ/EP8l361DtuR0PFfFLoFiMm+GHOxQeSuSi5PO7oP9mEkymrs9DQ8rNP7bGZZd5XIJbOqwVHofpi/KTwSeP7vbhwcRfMIsiPGHGhsvPf8vZJVzir9jh+r+0rC3V2q6kgGVigOuAruv38sqYHdUU9S/rXF2HqszZmxIB4CBdN/rFPmuMSQPTgL9S4X6UjM1LNwe1yLG+gcnypywzFd82+oIMXQuS+boI0cKsTRRiWH6ntic3Juh4IctSmOmjmp+RwbUbtOvMERt5nDAV7yaZlOyIIZm91/X9V/Dnl5oQsR806uq1ro5UHWxIS5hvr9qVhm1H6l+mii5gSIp2NWpFJQln9LCFxzAlE7I9rKwahwYMWJDVR2EaXUz06qli+A9j80TIm4VNz1GloQRns1n2Pw1HryHysd4+AD3NgGY30oZA83wfrPOjeR/mwaWURULhPoP3XthgTyFSZCl2y8o4a6xaVzc2KofI4tyOumZ55ZW2ANkSeoiuKRJ6QgZe1y78qqmg9kUADTSfW7AqMRSipyiwnBReiz8KOHnkSF923K0Ec=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aklseTNrVzMzUWo0ZTYySFNibnZzYjViZW1MME1acHkxTlljQTZ4VkVsazdR?=
 =?utf-8?B?TVJUKzdRRDhWeTlueGhFRkFvamswL0RzOVhlQ2NpVm1CeG9TQWRxaTZFdUd4?=
 =?utf-8?B?UXNUSjhmWWJmNFdPSWhDWk9OUzFhTFJRRzZsZTRtL0NoNGJlN0ExWEtBL1R6?=
 =?utf-8?B?dU96a2txc2N2U2ZiNEFXL2RxM216cGVCVVgxL0k3MWZMM24vZ2RJMmlmdC80?=
 =?utf-8?B?dVZuL2dtUFF0MmsvcW1QRWNQMTVLYTFhZDRkQjN1em01M2E0SmY3UkRCS285?=
 =?utf-8?B?RTI3bW5KT2pIZnlIcFRhU2pxK0p6ZUY1aFpXVFI1ODh3anpPTFZuNitOMnlD?=
 =?utf-8?B?clRHV2Q3aVUzNWR4d2lCWWtHWDduUTc1Uk83UC8wb3dqR2wycTB5L1ZiMUJw?=
 =?utf-8?B?c2Z0cjc0YnJRalRaWFRacmhWeDNhNWlUUW9PZTgyMCtjK04rR3psVWFhczlh?=
 =?utf-8?B?RHliTW5halIzV1NkbXpGUUwrTitLQnV6UTl2OFlhV1ZsZjJ4akVRckROb2d1?=
 =?utf-8?B?OUhEMHNLdWtBMjNabjBuWFRXalNZa0tjdVE1bzZUQWVXTWZScEwzWmo3K3Y0?=
 =?utf-8?B?cng3ZGhXcFBSQzhaM3ROSnpKNkdXZFJHTDI0YzhuU04zR1RFUzZldXJLald3?=
 =?utf-8?B?NnNCOFoyYmk3NTV3UktiNmhoalduclRJeUlieWNQU0pvSE9SSTFoQ1pwNVox?=
 =?utf-8?B?aHRWRUQvMmFCaFFBcVE3TlhDL2ZlTWw1MTlVOWdsMnJxMC8xZ1lTRm5lQjFi?=
 =?utf-8?B?dGhCZjRKR01PcDlpd0ttR2lnZWpxTnZFTUZocFF2R1NXeTFOWjVUVEg4TmtO?=
 =?utf-8?B?a2gwOGtvL0VibkVhcFo4bGdmQmU3RnhhSDROWlZyS2RLMUlidU1jYUt4RDM3?=
 =?utf-8?B?VGZ6NlNUU0tyQjE5bHNUSDlTV0lVYkx5aU1VbW5sRFkvNE5GcjNpeHlvRk5O?=
 =?utf-8?B?SHBWTkdPY2FxcEFEd0krUFhUcFRxbU9wUkQ3S0FoS1A3T0JIcHBWamRBT3Rw?=
 =?utf-8?B?WHQzcElwbURmMFhobFpDTWhXdmtFdVBSbnB0TmpSckdhbHZZMkVMWTgxOGIy?=
 =?utf-8?B?TVh3MXRrc1FOa3VWdUJGcDA4NWJLSUhjZ2Q4NmhBNGsxa2xnMUZEMmEzaC82?=
 =?utf-8?B?YXF4K21pSEtiLzV6K3N2NCtoV0JyZmE5YWNCaFNub1VCUXZtSEgzVStUK2pp?=
 =?utf-8?B?aVJ3UmYxRFhyN2luUURnV0NSR2RZVklhNDE4TVhJdnRoVXJpWEFQbllxMGRR?=
 =?utf-8?B?YWsyendzR1h1RlNnREFGS0NQZDZCaERzWnFFSUZDcE4vTzM2MWN4ZnM2MWsy?=
 =?utf-8?B?OFRzNnI2Y29sTmFYTjV6SFFhd25kSndoWllXWVhOaUNyaGZQRmxacXY0S3Ar?=
 =?utf-8?B?Y1RXaVk3VjNaTmNjcXQwb2h4VDdrcTc1WE5YamhqR3lKMkQyMHpsMEVXRURw?=
 =?utf-8?B?dG90c2ZMczR0VjhjNVFFOHpXbHNTQVFBWWs0RmxXNmlHRE5Wb1RibW15bm13?=
 =?utf-8?B?bUJBd3ZLZk1tZSsrK1hLWFdkOHlYSkN3K202ZnhYQVNsYzMvSG55RWkzK0JI?=
 =?utf-8?B?SktmaEU5REdwTzk4Z0hHLzMyMTE2ODRMMHljM1ViYWZVQWUyVi9UTnh4R1pi?=
 =?utf-8?B?NktlbWNDUVNUbUVVYVdaUzNLaDNYQWVQUS8yenRqWHQ1RTdCUU9OcG5leVJM?=
 =?utf-8?B?b1NmTWlPVEZmd1RRQnExcEthNzJrSVRNN0xXaDc4MjI4Yk5rUUJaSEhTeFRt?=
 =?utf-8?B?UXVQeTVQdU9kNTg4L2w5dDJWNFhXSy9OMjVjenFmYWs5ekVqb3E0aG1yak5M?=
 =?utf-8?B?ai9QZ3JZN2RORnhFczk0TXF5NktjZEdmbHFzK3JEUmJNR2lPanRPK0FpNVJr?=
 =?utf-8?B?MGhFSTM0cWRrZFBiZm5mS2xKOWhEU1FqUFFCOFRrdTE2a2NXc0FzNnJOeVls?=
 =?utf-8?B?OEpHL0o4b0ZXTW9ZU29lYXI0UWN2YkM4MTdDcW1KZnVxSzhvNUNQVm1nODRD?=
 =?utf-8?B?K0Y4NTlZL1pwS1lGZHgzbnU5Y0lyRVpBYUsxMGg5WlZ3bDVVR3hXMldSeFRk?=
 =?utf-8?B?b0VHaTBUZnl4UE9ONS8rVERCYlNxSERWMzQ4Q3FwWldmc0M5Ly9VRlc2WVM2?=
 =?utf-8?B?SndWWXA1VWdydWRBVS85bDlaODFPb20veW0xcXcrdzNadTc4bFZnYjBHeUo2?=
 =?utf-8?B?NkJtYmQyZGRBT0dVcEMyNm5mSnVaQVZuY0wyaWNEYjBEa0t5VlVpSlBQYllI?=
 =?utf-8?B?Z04yakc3c2dlZ3Znd1JLZ0pIRFBBdDJyZ2FsR2syTVFHK05iRlpCM2M1emdm?=
 =?utf-8?B?b2RpN2lraThubkdDMmJYZHArVFpPU2dwWjFXcTJzT0w5Z2dTU21zZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d63626c0-f768-46e4-e744-08df4eeacb51
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:04:05.2310
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2qvo6d1UNms2/Oo/9zT9gBT3ljtcDOjK+CdV6muQSvGsNwgtCvlDCT0mUlHYsin/BavbzVHX+uRuDdediKssKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8810



On 11/29/26 22:21, K Prateek Nayak wrote:
> Hello Mario,
> 
> On 11/18/2026 8:57 AM, Mario Limonciello wrote:
>> This series fixes six independent bugs in the amd-pstate cpufreq driver
>> and its unit test module. They were reported by automated code review
>> and each is fixed in its own patch:
>>
>>   - amd_prefcore_param() dereferenced a NULL string when "amd_prefcore"
>>     was passed on the kernel command line without a value, panicking
>>     early in boot.
>>   - shmem_get_epp() applied the bits 31:24 mask to the unshifted 8-bit
>>     value returned by cppc_get_epp_perf(), so it always returned 0 on
>>     shared-memory CPPC systems and the firmware default EPP was lost.
>>   - amd_pstate_init_freq() passed the quirk lowest_freq (MHz) to
>>     freq_to_perf() together with a nominal_freq in kHz, which produced a
>>     bogus lowest_perf.
>>   - get_mode_idx_from_str() matched any prefix of a mode name, so writing
>>     e.g. "undefi" to the status sysfs file was silently accepted instead
>>     of returning -EINVAL.
>>   - amd_pstate_ut_epp() leaked a platform profile device and left the
>>     EPP state modified when dynamic EPP was originally disabled.
>>   - amd_pstate_update_min_max_limit() read policy->min/max multiple times
>>     without holding policy->rwsem, so the programmed perf limits could
>>     disagree with the cached limit frequencies.
>>
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> 
> I gave this a spin when it came out but forgot to update! Feel free to
> include:
> 
> Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
> Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
> 
Appreciated, thanks.
