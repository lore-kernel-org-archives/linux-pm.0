Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796330287;
	b=VSzJXmly0glwFB6Ge4Q2F9MUoL4IuMB115BXuT+KweTg6x4iIjKVllnDK9rcfG+Vb+qF
	 nOVxQE1v5pKnFP9DHXePIHepok8aFYcHCKyaAcPL8rCvwjZyHRx5YY7mBGYKG1XmzDgP/
	 yITTDLcf8JWRz0x+qm7wYHDJEjoCF12CAcq5tLuJWx/LUbTerpu/4lQQtj2vpTnbxJkJ1
	 1kx0mbx4FMk64wQy4saCIf3zu3ofRfNeYP6JxYR8HbqRlm07qhJ0vGkycoCcRL63taC2C
	 rVN0mAawIiabBKg1eY1stOghkJl3hduSSL6UsYpeWdXF/8cxQG/CQwgqYZffv96tMTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330287;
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
	bh=00L+Ag3a2hef/JYGmPalJVL5zZ6ssDF6QHQkBVaCSQY=;
	b=aSUevDXX58v+WMGDVOq9TsLH1ZqFkCZIZEN+SAMD64JxNbJAgfH4772SFrT044CDXShz
	 Yqjvmo72cAu40DAH/ijoKWfvey99GeQoTdXIq7133FeAOKnqBIntj5dHOM029XpuaGP9x
	 cDV1gD1P8/z7WJO8z0X3jwe6SJSede4yEzJwdDq6CFF5hs/vaNCYZdMxWjCmIzUGfC5GF
	 l4D8ReVd9iT8fKoOI/PPCMmU4JYNrYyyv+vWy76CwVRMDv37QkoCN6hb2YdFqxtTt9sku
	 9uP2Lym6Uxw47Smk0tVlvThT6UXGZi4VDO+Jt1usUV1HzGyIHy6Y87Pd9zGPfXDe9bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="kwulOB/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.18
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012018.outbound.protection.outlook.com [52.101.48.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487AD606A32F;
	Thu,  3 Dec 2026 20:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kwulOB/X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HKjeUNGq1wPAiqD29Brw5G1VdQON0xhxQJUAQyaZ/GRS2o1Xp9kUMdX7gp+dxpV8CSLfZ7/SGBJw7WQmL6v5pFiL0KBkl4Ycx6KBRha4sCYZIOpwcmE6fVMqgq7OASUyuD+3oFgsp36aRN1bo2pzMDd9myGb4hUDCIzbvFkYHHnVMzu+0avJ4su3AVy7rOhkujv+1u9RBlYZgz9wuMXjS1fJtizyh1biy79DW03eIgUyMGzP8O2CFAnEPBSh7yVjJilCzMVz2BKd9imzn5FtWpLIVhk6ZwJzokxDeTC3pN/gBoPqJ0XohfPSvdEcoDPuL5x8ncY3Y8e46Ic8gKTlpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00L+Ag3a2hef/JYGmPalJVL5zZ6ssDF6QHQkBVaCSQY=;
 b=Ajo6Q1p5CRLAUTb0mW4SV6enT7VQZDVILW037YBrXoPf/QVigiEwQ2FurNC3pnPPuwsxNW3fZDo51B2SgMFPGEqf/vq7+8J/kzA67pZ3rzO3dnvEK9jsNuQLEY0lTkzN+uOMMhGyZMChLE3OwUEk4jwY5SQDfmyO12PXHfDs3bFitYfE1guVDhBSPaB7u3xPf9YDRwLAiJ8ZX0wikRrqKBrZPWybK/bPKsAEkTfQYRCynDP1zatoruhIaE9Deu/U3VwrF66+Oij/5T3fC2dJImKZyfbhMPDrDWhVLfZ41jUi6j83qIFxICaG7pwf6c0arC0l6ZF6kxdd76k+fiz/YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00L+Ag3a2hef/JYGmPalJVL5zZ6ssDF6QHQkBVaCSQY=;
 b=kwulOB/X1mXAOKDIDr1vRp4OuKEN3/57lDbblNH71Z0tzfyrDEOlmFWEsuQQORBwDFzJuFb5dcOn4rSGgNs9QYEuTsS2OT26mdOdkBN0UFAVZHl7hl70Mf41WLgwUHDMaBf6D8vbAe0HAD2n5NbD9iLZ9yAkZoLTGLmltXol18Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SJ0PR12MB6880.namprd12.prod.outlook.com (2603:10b6:a03:485::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.5; Thu, 3 Dec 2026
 20:38:04 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:38:03 +0000
Message-ID: <1fbd5718-11db-42f0-89e2-6255afc3c5f4@amd.com>
Date: Thu, 3 Dec 2026 14:38:00 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq/amd-pstate: Do not cache bios_min_perf from
 populated CPPC_REQ
Content-Language: en-US
To: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>,
 Huang Rui <ray.huang@amd.com>, "Rafael J . Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>, K Prateek Nayak
 <kprateek.nayak@amd.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0P220CA0028.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:ef::7) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SJ0PR12MB6880:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dda7d72-f59f-438a-7204-08df517d5431
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|261021123027099003|11063799006|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|10067099003|261026140227099003|261028144727099003|261009223027099003|22082099003|18002099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	hXWCwf8BXgoYjCyIX4j75W4RTYf5Ubp0A9k/GIgRkKX2Fr6MCTK9UNggKyKrpDV3IQUSUoZ8roYKoYd8uzhNwfeJJZoBkcbMdu/mFvejAgUjRvs/hYm1PVYjXer/DVJfAwrPlPOAgK03UspeFSZAoTC3g7nwJWQcmkeEPIm53wiigcpzdrH6Ew2VsFCRKsl1LhIxAOF8dpzzZQY92R1fkf/gARwXB3HElq8vYyJPJkGjNGsFlnADa2IG+tqRKTGpPCWVMGWr0OEbDrR/0zwGYO6s1uAcXbtu2IiMsxTSB0iyQ2I3LyZiUOYlhqYQ+EG4RwNHFLO9AxRRHIwTktU2oGVaw3mZo/9/J/8OWOdWfMhRBRu+Spur1w/42mkqKGus+OtyW/AbVBH1B/nSAWHbv5eOCDnwEEBF62mOTghmHyfmnU27vIr+vbPT9tL6zAHGUl21W/aadTuoSJZJEwpXw+Lium6nqP5sQx+gU13WB/XHBj7WLsLgQcl3UhrHSfVaQluy1zD0wlkS+/5qltHGhEGvFJKu5sLmPXkb8lrhrDI5VlM39lXpt0upkKiCF3nQrfzv0fecLUTdr384XJt20EE1nnkXZzclp/v/7oT78Pg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(261021123027099003)(11063799006)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEN3K2lFL29kemErdEdWTGJ3VTRDQUtQUGRJSEY5bm1DRnVWSVgzTE5jWCtE?=
 =?utf-8?B?Qm03RnAxakNlL1JCS2RVSnp4WTNFR3R0VXRudWlDQkdpT05SR1ZBM1JWalh1?=
 =?utf-8?B?RjhWMlhZZFRnMldwcXEwQjFOYmJlendreW9GdVM5c2FQNWMvZmI0WGxYU29X?=
 =?utf-8?B?QlYwQ084ZW40eC9aMkJ2cDduMHJpYkxkdE9KUlFGQnNPZ3pMV3lFeFgyemJk?=
 =?utf-8?B?dWMxcVhXYkJQODNRcHBZVVkwN1hINEZPRVFPNllnYmo5N1lEYkhIdzRPWUt5?=
 =?utf-8?B?TTZwdkZSNGtjZE1qakFXMjNEUHhITTZqeDBRZVBGbDA3NWNlRExBZUZqOU9y?=
 =?utf-8?B?V00zRjhkYkVkUFV6VFRTMFhPd2dCVnpKNGZIaGVKbmNVWHlMUXdYemRiMEZV?=
 =?utf-8?B?ZjZhbzdYVXFxbkFiU0VTUk10K2RzbTRyMEJiZS9EMXFPeHFaTU12bkVFMm92?=
 =?utf-8?B?RjZYVGdhRm1ZQXV0UTl6ZTYwajE2SmNCcjdpK0VXL1NlZ1hGZExHdFlCcENS?=
 =?utf-8?B?MUZjbkNhcjVhRlZ4eWpkajl4TjliczZ2SmxnSHJ3bGt4NCtRNjZxamRJbkJG?=
 =?utf-8?B?cExHK0IyOStqR2Q5U2JEdUViSVBvTVpuNXBjUEo0VThnK0ZrTnN0aG1uY0ln?=
 =?utf-8?B?OG1Vend6dEJudjFIMDE1YnhNbnVqL25lWWlvMHE1M0tlWitvZWJFWnhGTWww?=
 =?utf-8?B?djdmSFE2S3dhUUhCTFc2QkM4ekFVWHNWR0l0THVwbVlZc2daMjJVUWtFQWlk?=
 =?utf-8?B?V0ZqcmlJQ3hyVm9RUGVzQlFhZ3Rvamt1RHVkMjBITjlQcVQ1WENQOHNweUxt?=
 =?utf-8?B?WVhBSyt4NVZOV3ZQMit2SzN2andhWkxjV0V0YlJnVEpDTFRtcUtyaDJYeUR3?=
 =?utf-8?B?eDNna2Zpam9ldGlyaGZJdjc5MGFuQWRoY21GU2FkNHJyT2Q3YytDdUhBeEU5?=
 =?utf-8?B?Yjd5a24ydG5pWFR3UUJydGEwdG9sUFpBRDhlN1ZLZGlVaEpBZ1VsV1lkN0Fw?=
 =?utf-8?B?dDZLNmFSVW1GOEMybVY4elM4OUFubGJUZ0NYTmFqa3U2NE53RHNiVVdSbmlZ?=
 =?utf-8?B?Sk42NXhMY29aZWpROVFlRVM0SFFNTGxUbjJTSUlWSjNQK3dOQWsyUWc4Wjdl?=
 =?utf-8?B?d2JQUVA5dzF3T3BQV1BMaGkwYTAvQU1UcjV6NWVFVS9ad0QzdzRqM0NnZCtD?=
 =?utf-8?B?VFVwVzg3dmtXRW5sZzIxNEJYMi8rWEFPR2xNVGVDTkdIbEd5dHMyT0ZxZXV0?=
 =?utf-8?B?WlViM1l3bGlPVlhJdGJwY2Vzc1Jtdk13VC9ERk1taEhITzQ3VUt1eVd3bGJF?=
 =?utf-8?B?YUFHSU9UZ0lSUzVLQ2JXNi91MVZhYmJrUUk2K3pQTUpOVGJuNWJTVkZMKytB?=
 =?utf-8?B?WVB0U0YxenUxWDFhKy9MWDRqR2xlK2pUZ1NFay9iOUJtMG53cTNZK2g5OWtp?=
 =?utf-8?B?UGcvd2NicmxpVDJXdCtiUXl5R091bEJpSkphOWRDNnNicXM0VlZ0Mi9YQmJU?=
 =?utf-8?B?YzVHb3BFelR0TUVuM3FTUlZCSnVDam9sZS9oN0hVR0pUYzFZN2JjME5lbGRD?=
 =?utf-8?B?bCtvZjJCcFE1VmttakJHRUxZc092ODRwVVozRm94dFlielNsS1pMRzNwYzY4?=
 =?utf-8?B?RUZLWXhzS2U3cmViWEQ2bUZNdmZERVdxQyt2V1hWS0RqTXdrSVQ4UG5mcGw5?=
 =?utf-8?B?cEZGMlVuWXZPL3g3MFV1VXdBcUQzQnV3THloVUFqd1ZxbkEyMnVxOG1ZbS9G?=
 =?utf-8?B?U0VYMTAzUVg0YlRrbk5DM1NYc3YxSS9JeHVQRU5oUXBNYXZvQWZVUkZ2OGJS?=
 =?utf-8?B?T0M2cUdzS21CeGtmdWtsUHhZQWZBR2YvZ3VFb1JEMUkvVnhzd1pIM0c4Umtt?=
 =?utf-8?B?RE5PeHdyNzA5UVZFQ3dCNmRCV0dLWTdyOFY1QU01L3d3TEJndFhVUHlZeWJQ?=
 =?utf-8?B?eDhOUEFRWWc2UmFwRlk0Z0E3T2JaVGpiZmxWcFJWUVU5SWpRR3F3QzJQZTRu?=
 =?utf-8?B?VndjMWxFTU12bDhDdjhaY2s2YnRxaE44RTNmQ3N5RlBGZC9uZWkwVTY4Y2lM?=
 =?utf-8?B?NWFkMWRXK2pqdUNkMnZwYUVRdFFUY2U3ME9mV1I3STVkQmEwdGVCRTgrLy9l?=
 =?utf-8?B?cDI2bDhFY1NaQ0JsUG44YUp1b1dvelVOQWhUajNISWRFM09DV09FZ1BVS3JZ?=
 =?utf-8?B?SzZ2eGtIWmhCQU1nL3cya082ODRLUnloY2hsOEpQVDhRQTZ3SGw2bDVaTTF5?=
 =?utf-8?B?TTdZeGhQVVhzdHV2V3lPUTE1M1phaGh2elJ1ZnFjQVh5dFVuN294OWE0ZG94?=
 =?utf-8?Q?x7dWgNZizbbAsbJOBt?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dda7d72-f59f-438a-7204-08df517d5431
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:38:03.7567
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jQB/nlkcjP7wiMeAJRnRveHyZXtOS9jvWVLkJDEdlTk4jSGHv8Eo+EIMoqyf00L53aCJ1mWtw1qTZq/49sXoOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6880



On 12/3/26 07:07, Farrukh Seyer Hasan wrote:
> Since commit 0e850278016e ("cpufreq/amd-pstate: Remove the defensive
> check for bios_min_perf"), msr_init_perf() unconditionally reads
> MIN_PERF from MSR_AMD_CPPC_REQ into perf.bios_min_perf.
> 
> That assumes MSR_AMD_CPPC_REQ only holds a BIOS-configured minimum on
> boot, which breaks on warm reboots or crashes because amd-pstate does
> not reset the MSR on reboot. On a Ryzen 7 4800H, warm rebooting after
> running performance policy leaves MAX_PERF and MIN_PERF at nominal_perf
> in MSR_AMD_CPPC_REQ, so msr_init_perf() treats the stale MIN_PERF as a
> BIOS minimum and amd_pstate_verify() sets policy->min to nominal_freq
> (2901000 kHz) instead of lowest_nonlinear_freq.
> 
> Only cache perf.bios_min_perf when MAX_PERF and DES_PERF are both zero
> in MSR_AMD_CPPC_REQ. Checking only those fields instead of the whole
> register rejects stale limits from previous boots while still accepting
> firmware that sets a default EPP alongside the BIOS min option.
> 
> Fixes: 0e850278016e ("cpufreq/amd-pstate: Remove the defensive check for bios_min_perf")
> Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
> ---
>   drivers/cpufreq/amd-pstate.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index 4bedfbfc18b6..69bfeb923a53 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -533,7 +533,8 @@ static int msr_init_perf(struct amd_cpudata *cpudata)
>   	perf.nominal_perf = FIELD_GET(AMD_CPPC_NOMINAL_PERF_MASK, cap1);
>   	perf.lowest_nonlinear_perf = FIELD_GET(AMD_CPPC_LOWNONLIN_PERF_MASK, cap1);
>   	perf.lowest_perf = FIELD_GET(AMD_CPPC_LOWEST_PERF_MASK, cap1);
> -	perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
> +	if (!(cppc_req & (AMD_CPPC_MAX_PERF_MASK | AMD_CPPC_DES_PERF_MASK)))
> +		perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
>   	WRITE_ONCE(cpudata->perf, perf);
>   	WRITE_ONCE(cpudata->prefcore_ranking, FIELD_GET(AMD_CPPC_HIGHEST_PERF_MASK, cap1));
>   	WRITE_ONCE(cpudata->floor_perf_cnt, FIELD_GET(AMD_CPPC_FLOOR_PERF_CNT_MASK, cap1));

Can you tell me more about the actual issue that reproduced this?  Did 
you really see a problem with warm reboots?  Or are you having a system 
crash?  Can you give me some reproduce steps?

My knee jerk reaction was this doesn't make sense for kexec and the 
shutdown sequence both are expecting this flow.  Sashiko seems to agree.

https://sashiko.dev/#/patchset/20261203130758.38506-1-farrukh13hasan31%40gmail.com
