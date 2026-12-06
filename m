Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796576626;
	b=aqnFTwYUeh/DAeOpDm0g/XPeLfbtmIjchPe+uQ83c2xFDMoYTQzQkvAXaz8uEhLlGKiY
	 a/R92M7x9qR9YhsmCTIG8WYw0zY35z3fOWV9tZFyiOQ9n4k9cQ6tNvemsy+jZvqooCI/m
	 VrWjbY9f9FDkkPrPhjE+8sIBrcC8Tdoxr1cfKpZrcxOTKfAVChzmfQUCnna9Yqun7Y+1m
	 00czVYoVXBTQGSZ5bv3gdPzmgxhwDhKds9oxFuXrlkpqyRfvu7ONCIa0hzJficipmA3+v
	 m/v64ty3WN1OeaMPODX9sQYYoyDDeI+vgXYJLnmGYer+MFnP88nYKGHulefLNa/zHAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576626;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=Evta49105PUh84R6jxsaTZtvyKbRcBFNX8P2e04W7qU=;
	b=0KqoaiZHSTvZs/vAqFlPnK4OcUo+Ux+eKe88JYaKR20M9g8zF74Mgnz7p3VmhIyW9Fsv
	 P8GzR8r1hD4QrFoNx9iTBziM3Xl5w9HaBv1jK1KhzGwvWZ2jq1FkBEi09UNHq3jErYPUZ
	 xYY0PGS5utnmStk7SJRvUOle8xoKuuxQdEOMLD0pOZhWK2aYcKRoMFC3ETMk+7hcDsPE7
	 myAkDMI8xcC5GspJA6hjMUOByptQH0vHYM9lPFWEARHHviCMhSJb4ysbCzhANktRMrH1W
	 2FvW3dektkiXuA4HCw4NYt9Jd+UQ6Ppg6ASaAejxcDLgOMORQlL2e1AMg7lflvbytEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jptUmkOX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.22
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012022.outbound.protection.outlook.com [52.101.53.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6ED606A31F;
	Sun,  6 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jptUmkOX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=swDnHQTZqe7lwH0ylP0Epao+/55os4AL8DfwbCCMNdHK4ICGxPNt/pnG5+PaNbdi7lih2/HafabKi+fH6WCbQ5dlH/Yph22r/L2N+QKka8g3xpUhqZlS3wUghTA/dLjOzk9IFb727e9/ZRqXvX7XhCmJVR7ks9bQxiwF9rOioBnnwBnx8jKfRjt988B5vJlAs5eZL8uROdAhz3ClVhjMvXUjp5NNEUeXhUXwEvYDky9CveSovNLpNpMZ5IephNOxDg6J4q9/Rcg/gQ1e3bBpLDSR0KELggIh/uoiGWsq0SBDDzs7kZTUOYg6JA7vNqQDLOzCsHcJK3R8dRanUfHe4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Evta49105PUh84R6jxsaTZtvyKbRcBFNX8P2e04W7qU=;
 b=PyvYNYOHW/3Tk3X853D18zyp9TefbQA1lj2CnLZE+lPaBYVCQhkUK3KNKcDawadlsdlQseWb583X5HmjuHJ5gIbkWt1CPOlu1hLpIFHiRmRicCBcxX1Tp69iA06jxw30cA5wnF3ij6qE/l/DfOsqKiW2f2JPjAjgruCpVM7SeM9Tq1ZsadzFLnWuz3qxcoBT1szYOqZJU+12AK+P1m+kR87ClvzlGFZ1rM2OBk9IpbHuO5/0XZdQjWEa0oNqhQpj31X1C/lXaNPwZErbEeIcOhsP4MTQVI+bomWKEVgyP7gGtImLdnsZwpyR7w4h8Ac9/5wVGsPAi6qTPP5uqUNPJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Evta49105PUh84R6jxsaTZtvyKbRcBFNX8P2e04W7qU=;
 b=jptUmkOXbWsVr/y96/3OE5h0RVnPgohL42nLOF4MiVDQgf2yx9pca5AAq6x6qME18VOhQZpTUpwBeguEryJvJ2keJ+/QeEuTKx9K2+/XXFy7BaHI6VHLh4SvyYNE7v/I8p8mAF+KmBD0jkamBzV3et/jLiMIyrzBOAsc1JIrRk0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21) by DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 17:03:41 +0000
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1]) by IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1%6]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 17:03:41 +0000
Message-ID: <9882115b-7312-4a93-973d-7ed6a4cf2660@amd.com>
Date: Sun, 6 Dec 2026 22:33:31 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] cpufreq: amd-pstate: Set asymmetric CPU capacity
 on hybrid platforms
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: ray.huang@amd.com, rafael@kernel.org, viresh.kumar@linaro.org,
 perry.yuan@amd.com, kprateek.nayak@amd.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, lenb@kernel.org,
 peterz@infradead.org, ricardo.neri-calderon@linux.intel.com, x86@kernel.org,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org
References: <20261204132715.1668516-1-Vishal.Badole@amd.com>
 <20261204132715.1668516-3-Vishal.Badole@amd.com>
 <2064094f-e522-4937-836f-6a5ef1311ccf@amd.com>
Content-Language: en-US
From: "Badole, Vishal" <vishal.badole@amd.com>
In-Reply-To: <2064094f-e522-4937-836f-6a5ef1311ccf@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0088.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::9) To IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB292992:EE_|DS0PR12MB6559:EE_
X-MS-Office365-Filtering-Correlation-Id: 1187c6f5-ce0d-463f-eb1d-08df53bae0c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261102130727099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	RRUuWb1f5uHkpyPL99HAyM80AJCvRjMbw3jYSP8DDxFZgH+NzL6frWX0E6/E/ukxYTddBb+nh2qT5KSBghY3TSmRMhA/xvDSBbIWfTmkOLxhSKfMc/QjLcnab7Je5rwCe8I3zj6G+YH1YiDju3DuZS0vkqoPRyqjauEEeaesP7qBX43uCbSjdf/FAe/pnWKzpuFx/pvlDjasxvYEqujFDD5T/9PkNrqqlisdN99/ftdO+zDkFc0ODGSYPwLKgtzcMm0NAi70c3Srg+K7/Yn76ZH0B26vbUCHYPGNrPht2GQo7tePw5qhArUrctzNxb69SUN/HaFCdS/fIv8GBkr7fhioSbRyWiWhgZaZXvACMFQt+p5A6GKxrB1Rm6dX2YN046FLK2LcetrAtZ7VlhijldOY35LGopfqJDsczFkXHQW7UD6jz3uM0Ds+TwycjlFqBGaclqfRm9d1G4RQ0zQKcW4x4HaK6LvDFaisx9gOqBR/Qob/U6lJFEKlIOP4IPwHyzCjRzS1ZtL96i5MqqY29gmQXxYAhZf/FYDAJ83FDDS+miTbbfGoscGXgyTQlFuOLCF1cDx96dqBtlOnGX2vNRgUglY3Cm7eixrzSrsXZXE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB292992.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102130727099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WHBYQWJOeW9TeHF0QUpRZWdtOXVaWTBNN1IxMUMwNUN2ejlwNVU3RjIyeld0?=
 =?utf-8?B?OEN0dkVYQVIrWE5NUlplUG1yVFhKZXRGa2FxY1ZweXQzM2RBbGFHQ0lRZkFT?=
 =?utf-8?B?U290aHY5ZkZiNVNaSk5IUG9TN2dpL1N1MGFDUHRUVEJVZ1hmZWhaS1VQL1dt?=
 =?utf-8?B?dEpBUUs1QjJRS3BORDlRc2NYam1sbDJxbXBISFA3M2VMbTMrSStvNGZycWth?=
 =?utf-8?B?cmhpOEREWDFzL2NiU2ZJcTcrNzlFVDliTmdMVjBmNXNBdld4aEM1UWowWWRF?=
 =?utf-8?B?MFUwQ2dDeEZ3bW5STkJMcFRvaFAvNkxHcm5laTY0WjBoaDg1YUsvR1hiRDYy?=
 =?utf-8?B?ZG95cFZNR1ZVbWdKNUUyMGhuWXkxTWVkc0VuT3FWSGtWeG1jRzZWbEw2cDRi?=
 =?utf-8?B?RS9oRllTcEM3bk5YdmkwS05zdUFpZDVUbGg2eVNDaHg0ZFg5NnJEaWg2MURX?=
 =?utf-8?B?VkhBTHRPNjVTK3MyVE1rSjRrdmI0NjhrUXdWWTNUTGQ3ZHJyU0xCaHVKaCtB?=
 =?utf-8?B?YUVsdTdwOEhMTjRlckNrSU03UTFXemE4ZHhNY2Y5eGRQZ0t5WEdKMkV3NWhn?=
 =?utf-8?B?WmlHbDV1ZFFSTmwrRHF2MHp6cHEvUE40cHEwZmpWblpFREIxSzhUYTczRmZl?=
 =?utf-8?B?ZlhFTHhCUjlRS1hQdDcrN1pHK1d0TjlGM3FaYW9wMFVheHA4QmVVbVJnNWtT?=
 =?utf-8?B?SWVKcG1jWjc4NGFBYXpRWTRSYmxMd0xsOHhPT21PWWxQaU93Z0NLSjdXZFhq?=
 =?utf-8?B?Mng4eXJpenVGUUNhWVA5clJNTjNQSFlIVDduWEg0NXZQWUwxcmc4aE5hSzlo?=
 =?utf-8?B?Q0l1SHhUdEJ0REY4SlRJT3VPQzRzSFY5UFZSS2FXSXdYNUE0YVVDdFZsQ0dh?=
 =?utf-8?B?bUdoZjhNMUxQdGZQUExuOXAvZVpSaXVxczg4YTJnOVNJWTgzWERvYVBjRzRU?=
 =?utf-8?B?dGtQWGRvSWNZMkZEVXFCbGY0TzVyUXQyOVZjV1RuSTFiWXhMYW82S2s4eG12?=
 =?utf-8?B?ampDdGgyTmEzc1hSeXdqSjFqdnlaWnpROFpLM2U3WHZQaEVFb3d0MGRkSW1Y?=
 =?utf-8?B?d1FKdHhLT0xqTkJya0lSWk1aajBtZEltempEcldFRkRQQXd3TFdLWVNSMHFa?=
 =?utf-8?B?eDhJQzgxL3hTZW5LbGZyYW9WeWpBTjFmRlkzTlErNDN3a1NCNllqNTYzN1BQ?=
 =?utf-8?B?cWd3V2x5aWNGZGZiMVE3SGJKRTlxRnpTdXlRVEVISmxBMFJjS3RCRXVaZW1K?=
 =?utf-8?B?b3daZVFSQW1xZGJRQlhXbFpPTFVZQVI5bFdkMDdyUXliVnFrWGdLSEE4YlR3?=
 =?utf-8?B?M2owNFIxOW9xbXQ4VTdLeVoySjlEN2I2Z1NhVVNBRXgzci81cERYaEUzL1pz?=
 =?utf-8?B?YnZOQnVJOVEzV3lRNEo0dC9FWFZLRWFXZ1hERVgra3ZmeC94VUluaFQrY1BU?=
 =?utf-8?B?cXMrTWdWeGh6b2pTM2lFNEt0aThKeFdoUStTalpWUlJ1WFF2OEJHbVlrTzdO?=
 =?utf-8?B?SmFuWUJwRXlhSXBVQURCMVVubHZsV1M0SWZVcjFoOUVTM2YvV2JIbWp6TXN5?=
 =?utf-8?B?Zks5QmltcjVNTC80L3VOZXpLN2IxK0N5MlhFYjl1Q1VpeEpLbm5hZXA2Y2Jk?=
 =?utf-8?B?S0pSb2krYnREUWlVN2xFNGNORm1DMkwxWk1zQUFYR2cyQjNneHJqcnBnK29j?=
 =?utf-8?B?TWgwVTZnUWhNekdzODRla0I2dVY1Wm5vbEowQm96eThjbmNWM21hZitMckN5?=
 =?utf-8?B?OXNZdER1aEpoaDFmMnQxcStGTVBHSk51ME1TRDRkRHdnOUpwQS9VT29NKzVy?=
 =?utf-8?B?TEh2TGVURStGREh6Ynlhb0pzdVc2K0FNdGQ5dCthZCtTQ3BEbUZlcGIxdmts?=
 =?utf-8?B?djloTWZ0TnlkOGY5WmxGeEQ2Um55TzNROEhFcXU3V0ptSXBUWGFRbFBuV0k1?=
 =?utf-8?B?OEh4ayszL3d3RXo0MEJoZkxiUFJSek5rRXlTLytpUVpoS0s2RExibFRGaWJ2?=
 =?utf-8?B?TU16OE9WWUlXRHRPZVpYOWRSdkNvWGhhbEIzMlVtVFVGSEFnK2VUOVpQWTNl?=
 =?utf-8?B?QVRLTEJhMXVyYS8yTnNYUzhMcytwNlFWV2RRSnYyTUJBQ3pRdVVSNXRTa0Ju?=
 =?utf-8?B?WWVIV2JNSkNLV2tvcWd6bHlHczEzQUJIemlUS0JIWHU0ZmJXSDdsQXlyb2t4?=
 =?utf-8?B?ZkV5bGs3SWdONDFESUl4cUptQXhvandMN085WVNxZm52ZWVsN2ZZSVVoa0pM?=
 =?utf-8?B?RHg4M2VBNHlta2VCMERnT2U4cnFYckxaaVZaTVZkOU1aeWR4WUhEVENJWFVw?=
 =?utf-8?Q?B2deHZV9ORv51+/CVO?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1187c6f5-ce0d-463f-eb1d-08df53bae0c9
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB292992.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 17:03:41.3338
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sQOCwYPuWnWedWKtDkXsU7TwE2iyog0g1sxtDwoP648flqwJ+LPHK2fHOjyJgoXoBowUXsRMUrSbYjp2tk9cnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6559



On 12/5/2026 4:07 AM, Mario Limonciello wrote:
> 
> 
> On 12/4/26 07:27, Vishal Badole wrote:
>> AMD heterogeneous processors combine multiple core types (e.g.
>> performance and efficiency cores) whose maximum sustained performance
>> and frequency differ. On such platforms the Linux scheduler relies on
>> per-CPU capacity values to place and balance tasks across cores.
>>
>> Today amd-pstate does not export any per-CPU capacity information. As a
>> result the scheduler sees every CPU as having identical capacity and
>> treats performance and efficiency cores as interchangeable. Tasks are
>> therefore placed and balanced without regard to core strength, which
>> hurts both throughput and energy efficiency on hybrid systems.
>>
>> This happens because the scheduler defaults to a uniform
>> SCHED_CAPACITY_SCALE when no arch- or driver-supplied capacity exists,
>> and amd-pstate never feeds the asymmetry it knows (via CPPC highest
>> frequency or the effective highest performance register) into the arch
>> hybrid capacity scaling interface.
>>
>> Enable capacity aware scheduling by scaling each CPU's capacity relative
>> to a reference CPU. Use the maximum attainable frequencies when available
>> for both CPUs, or their effective highest performance values otherwise.
>> If reference setup fails, keep CAS disabled and continue normal CPUFreq
>> registration.
>>
>> Capacity aware scheduling is enabled by default on supported hardware and
>> can be turned off with the "amd_cas=disable" boot parameter. Its 
>> effective
>> state is exposed through the "cas" sysfs attribute, and also exported via
>> amd_pstate_cas_active() so amd-hfi can stand down when capacity aware
>> scheduling owns the heterogeneous cores.
>>
>> Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
> 
> Can you have a look at the Sashiko feedback?  It's found quite a bit.
> 
> https://sashiko.dev/#/patchset/20261204132715.1668516-1- 
> Vishal.Badole%40amd.com
> 
Sure. I will check all this review comments.
>> ---
>>   MAINTAINERS                           |   1 +
>>   arch/x86/include/asm/amd/amd-pstate.h |  16 +++
>>   arch/x86/include/asm/topology.h       |   6 +
>>   arch/x86/kernel/acpi/cppc.c           |   4 +-
>>   drivers/cpufreq/amd-pstate.c          | 184 +++++++++++++++++++++++++-
>>   5 files changed, 206 insertions(+), 5 deletions(-)
>>   create mode 100644 arch/x86/include/asm/amd/amd-pstate.h
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 44540a1eb2b80..300dce181c1c4 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -1322,6 +1322,7 @@ R:    K Prateek Nayak <kprateek.nayak@amd.com>
>>   L:    linux-pm@vger.kernel.org
>>   S:    Supported
>>   F:    Documentation/admin-guide/pm/amd-pstate.rst
>> +F:    arch/x86/include/asm/amd/amd-pstate.h
>>   F:    drivers/cpufreq/amd-pstate*
>>   F:    tools/power/x86/amd_pstate_tracer/amd_pstate_trace.py
>> diff --git a/arch/x86/include/asm/amd/amd-pstate.h b/arch/x86/include/ 
>> asm/amd/amd-pstate.h
>> new file mode 100644
>> index 0000000000000..1c0eb56c8f867
>> --- /dev/null
>> +++ b/arch/x86/include/asm/amd/amd-pstate.h
>> @@ -0,0 +1,16 @@
>> +/* SPDX-License-Identifier: GPL-2.0-or-later */
>> +/*
>> + * Public interface for the AMD P-state driver.
>> + */
>> +#ifndef _ASM_X86_AMD_PSTATE_H_
>> +#define _ASM_X86_AMD_PSTATE_H_
>> +
>> +#include <linux/types.h>
>> +
>> +#if IS_ENABLED(CONFIG_X86_AMD_PSTATE)
>> +bool amd_pstate_cas_active(void);
>> +#else
>> +static inline bool amd_pstate_cas_active(void) { return false; }
>> +#endif
>> +
>> +#endif /* _ASM_X86_AMD_PSTATE_H_ */
>> diff --git a/arch/x86/include/asm/topology.h b/arch/x86/include/asm/ 
>> topology.h
>> index 1825691af9410..ddcd550e25846 100644
>> --- a/arch/x86/include/asm/topology.h
>> +++ b/arch/x86/include/asm/topology.h
>> @@ -264,6 +264,12 @@ void x86_pci_root_bus_resources(int bus, struct 
>> list_head *resources);
>>   extern bool x86_topology_update;
>> +static inline void arch_mark_cpu_topology_changed(void)
>> +{
>> +    if (IS_ENABLED(CONFIG_SMP))
>> +        x86_topology_update = true;
>> +}
>> +
>>   #ifdef CONFIG_SCHED_MC_PRIO
>>   #include <asm/percpu.h>
>>   #include <linux/cache.h>
>> diff --git a/arch/x86/kernel/acpi/cppc.c b/arch/x86/kernel/acpi/cppc.c
>> index 1c6bf56c3215b..15590e9da2dca 100644
>> --- a/arch/x86/kernel/acpi/cppc.c
>> +++ b/arch/x86/kernel/acpi/cppc.c
>> @@ -248,8 +248,8 @@ int amd_get_effective_highest_perf(unsigned int cpu)
>>       if (ret < 0)
>>           return ret;
>> -    /* without preferred cores, return the highest perf register 
>> value */
>> -    if (!prefcore)
>> +    /* Reuse the cached value for homogeneous CPUs without preferred 
>> cores. */
>> +    if (!prefcore && !cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>>           return boost_numerator;
>>       /*
>> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
>> index 3e0308f644778..366ba3802f3c8 100644
>> --- a/drivers/cpufreq/amd-pstate.c
>> +++ b/drivers/cpufreq/amd-pstate.c
>> @@ -39,10 +39,12 @@
>>   #include <linux/power_supply.h>
>>   #include <linux/static_call.h>
>>   #include <linux/topology.h>
>> +#include <linux/cpuset.h>
>>   #include <acpi/processor.h>
>>   #include <acpi/cppc_acpi.h>
>> +#include <asm/amd/amd-pstate.h>
>>   #include <asm/msr.h>
>>   #include <asm/cpufeature.h>
>>   #include <asm/cpu_device_id.h>
>> @@ -86,6 +88,9 @@ static struct cpufreq_driver amd_pstate_driver;
>>   static struct cpufreq_driver amd_pstate_epp_driver;
>>   static int cppc_state = AMD_PSTATE_UNDEFINED;
>>   static bool amd_pstate_prefcore = true;
>> +static bool amd_pstate_cas = true;
>> +static bool amd_pstate_cas_initialized;
>> +static u32 amd_pstate_ref_freq_khz;
>>   static struct quirk_entry *quirks;
>>   /*
>> @@ -962,6 +967,142 @@ static void amd_pstate_init_prefcore(struct 
>> amd_cpudata *cpudata)
>>       sched_set_itmt_core_prio((int)READ_ONCE(cpudata- 
>> >prefcore_ranking), cpudata->cpu);
>>   }
>> +bool amd_pstate_cas_active(void)
>> +{
>> +    return READ_ONCE(amd_pstate_cas_initialized);
>> +}
>> +EXPORT_SYMBOL_GPL(amd_pstate_cas_active);
>> +
>> +static bool amd_pstate_update_ref(int offline_cpu)
>> +{
>> +    u32 ref_max_freq = 0, max_freq, nominal_freq;
>> +    struct cppc_perf_caps perf_caps;
>> +    int cpu, ret, highest_perf;
>> +
>> +    for_each_online_cpu(cpu) {
>> +        if (cpu == offline_cpu)
>> +            continue;
>> +
>> +        ret = amd_get_max_frequency(cpu);
>> +        if (ret < 0) {
>> +            pr_warn("Invalid maximum frequency (%d) on CPU%d\n", ret, 
>> cpu);
>> +            return false;
>> +        }
>> +
>> +        max_freq = (u32)ret * 1000;
>> +        if (!max_freq) {
>> +            ret = cppc_get_perf_caps(cpu, &perf_caps);
>> +            if (ret)
>> +                return false;
>> +
>> +            if (!perf_caps.nominal_freq) {
>> +                pr_warn("Missing nominal frequency on CPU%d\n", cpu);
>> +                return false;
>> +            }
>> +
>> +            highest_perf = amd_get_effective_highest_perf(cpu);
>> +            if (highest_perf <= 0) {
>> +                pr_warn("Invalid highest performance (%d) on CPU%d\n",
>> +                    highest_perf, cpu);
>> +                return false;
>> +            }
>> +
>> +            nominal_freq = perf_caps.nominal_freq * 1000;
>> +            max_freq = DIV_ROUND_UP_ULL((u64)nominal_freq * 
>> highest_perf,
>> +                            perf_caps.nominal_perf);
>> +        }
>> +
>> +        if (max_freq <= ref_max_freq)
>> +            continue;
>> +
>> +        ref_max_freq = max_freq;
>> +    }
>> +
>> +    if (!ref_max_freq) {
>> +        pr_warn("No reference CPU available for capacity scaling\n");
>> +        return false;
>> +    }
>> +
>> +    amd_pstate_ref_freq_khz = ref_max_freq;
>> +
>> +    return true;
>> +}
>> +
>> +static void __init amd_pstate_init_cas(void)
>> +{
>> +    if (!amd_pstate_cas)
>> +        return;
>> +
>> +    amd_pstate_cas = false;
>> +    if (!cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>> +        return;
>> +
>> +    if (!amd_pstate_update_ref(nr_cpu_ids))
>> +        return;
>> +
>> +    amd_pstate_cas = arch_enable_hybrid_capacity_scale();
>> +}
>> +
>> +static void amd_pstate_update_cpu_capacity(struct amd_cpudata *data)
>> +{
>> +    unsigned long max_freq = READ_ONCE(data->max_freq);
>> +    int cpu = data->cpu;
>> +
>> +    arch_set_cpu_capacity(cpu, max_freq, amd_pstate_ref_freq_khz,
>> +                  max_freq, amd_pstate_ref_freq_khz);
>> +    topology_set_cpu_scale(cpu, arch_scale_cpu_capacity(cpu));
>> +}
>> +
>> +static void __amd_pstate_set_cpu_capacity(struct amd_cpudata 
>> *cpudata, bool refresh)
>> +{
>> +    int cpu;
>> +
>> +    lockdep_assert_cpus_held();
>> +    lockdep_assert_held(&sched_domains_mutex);
>> +
>> +    if (cpudata) {
>> +        u32 max_freq = READ_ONCE(cpudata->max_freq);
>> +
>> +        if (max_freq > amd_pstate_ref_freq_khz) {
>> +            amd_pstate_ref_freq_khz = max_freq;
>> +            refresh = true;
>> +        }
>> +    }
>> +
>> +    if (refresh) {
>> +        for_each_online_cpu(cpu) {
>> +            struct cpufreq_policy *policy;
>> +
>> +            if (cpudata && cpu == cpudata->cpu)
>> +                continue;
>> +
>> +            policy = cpufreq_cpu_get_raw(cpu);
>> +            if (policy && policy->driver_data)
>> +                amd_pstate_update_cpu_capacity(policy->driver_data);
>> +        }
>> +    }
>> +
>> +    if (cpudata)
>> +        amd_pstate_update_cpu_capacity(cpudata);
>> +    WRITE_ONCE(amd_pstate_cas_initialized, true);
>> +}
>> +
>> +static void amd_pstate_refresh_cpu_capacity(struct amd_cpudata 
>> *cpudata, int offline_cpu)
>> +{
>> +    guard(mutex)(&sched_domains_mutex);
>> +
>> +    if (amd_pstate_update_ref(offline_cpu))
>> +        __amd_pstate_set_cpu_capacity(cpudata, true);
>> +}
>> +
>> +static void amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata)
>> +{
>> +    guard(mutex)(&sched_domains_mutex);
>> +
>> +    __amd_pstate_set_cpu_capacity(cpudata, false);
>> +    arch_mark_cpu_topology_changed();
>> +}
>> +
>>   static void amd_pstate_update_limits(struct cpufreq_policy *policy)
>>   {
>>       struct amd_cpudata *cpudata;
>> @@ -1093,6 +1234,9 @@ static int amd_pstate_init_freq(struct 
>> amd_cpudata *cpudata)
>>                bios_min_freq, cpudata->cpu);
>>       }
>> +    if (amd_pstate_cas)
>> +        amd_pstate_set_cpu_capacity(cpudata);
>> +
>>       return 0;
>>   }
>> @@ -1203,6 +1347,7 @@ static void amd_pstate_cpu_exit(struct 
>> cpufreq_policy *policy)
>>       freq_qos_remove_request(&cpudata->req[0]);
>>       policy->fast_switch_possible = false;
>>       kfree(cpudata);
>> +    policy->driver_data = NULL;
>>   }
>>   static int amd_pstate_get_balanced_epp(struct cpufreq_policy *policy)
>> @@ -1916,12 +2061,20 @@ static ssize_t prefcore_show(struct device *dev,
>>       return sysfs_emit(buf, "%s\n", 
>> str_enabled_disabled(amd_pstate_prefcore));
>>   }
>> +static ssize_t cas_show(struct device *dev,
>> +            struct device_attribute *attr, char *buf)
>> +{
>> +    return sysfs_emit(buf, "%s\n", 
>> str_enabled_disabled(amd_pstate_cas_active()));
>> +}
>> +
>>   static DEVICE_ATTR_RW(status);
>>   static DEVICE_ATTR_RO(prefcore);
>> +static DEVICE_ATTR_RO(cas);
>>   static struct attribute *pstate_global_attributes[] = {
>>       &dev_attr_status.attr,
>>       &dev_attr_prefcore.attr,
>> +    &dev_attr_cas.attr,
>>       NULL
>>   };
>> @@ -2142,7 +2295,14 @@ static int amd_pstate_cpu_online(struct 
>> cpufreq_policy *policy)
>>           return ret;
>>       cached_floor_perf = freq_to_perf(perf, cpudata->nominal_freq, 
>> cpudata->floor_freq);
>> -    return amd_pstate_set_floor_perf(policy, cached_floor_perf);
>> +    ret = amd_pstate_set_floor_perf(policy, cached_floor_perf);
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (amd_pstate_cas)
>> +        amd_pstate_refresh_cpu_capacity(cpudata, nr_cpu_ids);
>> +
>> +    return 0;
>>   }
>>   static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
>> @@ -2151,6 +2311,9 @@ static int amd_pstate_cpu_offline(struct 
>> cpufreq_policy *policy)
>>       union perf_cached perf = READ_ONCE(cpudata->perf);
>>       int ret;
>> +    if (amd_pstate_cas)
>> +        amd_pstate_refresh_cpu_capacity(NULL, cpudata->cpu);
>> +
>>       /*
>>        * Reset CPPC_REQ MSR to the BIOS value, this will allow us to 
>> retain the BIOS specified
>>        * min_perf value across kexec reboots. If this CPU is just 
>> onlined normally after this, the
>> @@ -2431,8 +2594,10 @@ static int __init amd_pstate_init(void)
>>               return ret;
>>       }
>> -    if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
>> -        IS_ENABLED(CONFIG_AMD_HFI))
>> +    amd_pstate_init_cas();
>> +
>> +    if ((cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
>> +         IS_ENABLED(CONFIG_AMD_HFI)) || amd_pstate_cas)
>>           amd_pstate_prefcore = false;
>>       ret = amd_pstate_register_driver(cppc_state);
>> @@ -2441,6 +2606,10 @@ static int __init amd_pstate_init(void)
>>           return ret;
>>       }
>> +    /* Per-CPU capacities are set during registration; rebuild 
>> domains once. */
>> +    if (amd_pstate_cas)
>> +        rebuild_sched_domains();
>> +
>>       dev_root = bus_get_dev_root(&cpu_subsys);
>>       if (dev_root) {
>>           ret = sysfs_create_group(&dev_root->kobj, 
>> &amd_pstate_global_attr_group);
>> @@ -2481,8 +2650,17 @@ static int __init amd_prefcore_param(char *str)
>>       return 0;
>>   }
>> +static int __init amd_cas_param(char *str)
>> +{
>> +    if (!strcmp(str, "disable"))
>> +        amd_pstate_cas = false;
>> +
>> +    return 0;
>> +}
>> +
>>   early_param("amd_pstate", amd_pstate_param);
>>   early_param("amd_prefcore", amd_prefcore_param);
>> +early_param("amd_cas", amd_cas_param);
>>   MODULE_AUTHOR("Huang Rui <ray.huang@amd.com>");
>>   MODULE_DESCRIPTION("AMD Processor P-state Frequency Driver");
> 

