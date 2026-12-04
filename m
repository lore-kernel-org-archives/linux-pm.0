Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423124;
	b=eqZ2VNdN4FUhYvf9grlxl4BNXCiZEYNqXhSn1oaLNiLt129LDie4SVl63wj6lj/5XFPb
	 YkVTdI2bLGFgCNVZ1ZQ9I4L6Z4eN/+/C1aM9dre98yx8mjd9d3yEPvBuznkh3ECcgUera
	 JCxBsU4SS0TRuBpxvb61nDfWxLAWtUGx2HycU4ZlPqWPTVyr5hi4ZArdwCFahJBYe33lj
	 i/Fhoiuytg6xtnkWeANrQnhMKdNFEaigaYIawpMYoktG+bvPf/OsplOM2Rd63pKN4wVk5
	 n5TcRcuGwkM7sk5pUC8UTCJyYVVtY/KVyT0/M5J9QDw97y3OQ6kmp4PattaxqrdY5Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423124;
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
	bh=vIF8xHY6sdxjXaOu5nF+LXXkF7Lp9lHU4jQVxJ9Z8/c=;
	b=pbG/iYKR19ExurlqSSDrwbP/rHdCiv3arSD7+KZakydYbdBZPprdGq9+CJZCdMJOhQaa
	 x5e2B0v+xnoBI773VV6/ESVc3/os0w0q5Y1sk8o8IY9J98CYf07R9K8WnUmVctQgUUmKK
	 MXixGJWVv5DqUTww+LjaSN4EGw7dd976eMPqktrn0/jinkKnVPZkKlwAhCYkAZfXkAP7L
	 ZZLNNqPjeQdgG6RCKPY7W3rB3Lzr3OQYSJnOwY2xs0dljyiA2V2eHHkV6m84cgSecU1Ie
	 8aFO7Sl7xTOQ01dh2H6ZS2ZzKWFPqdm46PfDVPyMjg7LsRSzZ9/5CTVpMZm6AzrmvCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V01ULoh2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.52
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010052.outbound.protection.outlook.com [52.101.46.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B31606A32C;
	Fri,  4 Dec 2026 22:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V01ULoh2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLOQ19bRzZYNywGajxOIoXMeQtVDuHiu66ecQTAG5P+kP1KRicn/OYb54qTqs0uH9xegmrdajFXWqVASRcLH7FeZLPTlr8BxygUYc/FtMPOnsyG6L09bT1FtB8sgeP3mYZ91VIXbZizkVi957vbKptkMrXQxbeGti6/4vTA94IbWGFIx1ZegaFesD3WKw3gO9tsnw1Q/9YRcJZ/bpviVwvKNpQQanKUqTH8tmi1rPGuczmmTBB16nymgsupofct0efNJvnnIMiOHLAJeRYTQ95LCDxut9h6q8evybpNODUzWC6vKFpw931jMn3tQag+7gJMRnpp9MoDm/0vIrD9hYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vIF8xHY6sdxjXaOu5nF+LXXkF7Lp9lHU4jQVxJ9Z8/c=;
 b=M+NFtY5JgT016lYWuP83qMCUYGwN7p7TPbi0vOi1VlzU5j7of2wZ3VA4lTZNTgDYHjiDJiyP+qINks870BTmBYJkJYLmPH0OsuCcVX1XH0GQq6SWR07ATtTeZ9phdJhFoONeWximLMuK1s0jhvDliOk0JRYbfW7sF2o1hZr1lSz7APqdnQzrbzIIJKYz39LrTLeCao/ZfIgMOiXlhwMXXJWnPsYkP4/VW8Jq85LlHmPU5f7ElRobzmhCHzwxShn3o1Oqz0vwpnnhr2TAs8scRl/kIcaR3SsnbXqiJxnQSF1c115moXniVjVCJ16rhRp/4GVPtMR5FPRfycQbyzoMfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vIF8xHY6sdxjXaOu5nF+LXXkF7Lp9lHU4jQVxJ9Z8/c=;
 b=V01ULoh257zRJgFHRysYDzuVTONA1KgrJCaIGRSkeNP4D1fpiDUg7J5YXtuMRUn9Roaaq8EDaGzOWUFeWCg4RK9xncdqKbJX7KGE94QkgDbCDJVtpLq4TcNY35CPqeqe5CdGP+Uy3ysRFccfT/rftMcuLsaQL3v5YxHcWy0+i5E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by DS0PR12MB7606.namprd12.prod.outlook.com (2603:10b6:8:13c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:25:20 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:25:20 +0000
Message-ID: <9328b473-4de9-442f-883b-ed4673245684@amd.com>
Date: Fri, 4 Dec 2026 16:25:17 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq/amd-pstate: Do not cache bios_min_perf from
 populated CPPC_REQ
Content-Language: en-US
To: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Cc: Huang Rui <ray.huang@amd.com>, "Rafael J . Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>, Perry Yuan <perry.yuan@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
 <1fbd5718-11db-42f0-89e2-6255afc3c5f4@amd.com>
 <20261204071530.21240-1-farrukh13hasan31@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261204071530.21240-1-farrukh13hasan31@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0P223CA0001.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:610:116::32) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|DS0PR12MB7606:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e7c7937-3978-4a6a-ee5c-08df52557ada
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	GstiVGqDFu7ifeDRQoMKWAsr35zZVdP+qDLYK2gQYFTjzx1rrN3AcjCK91aflAOXghtVRzA0OQ3NEA25VcRx1Fjho98S2ncHdp28xT1t0e7G9Nodmi2eGYF2yG9/f+pfZj3IGUX8Ob6nrlDVFhskAVfyann6ujjOELCinV+R5Jd4+2gEIYtioAlEoNbg+/i2jRFap0/zQKp32Mh0F+bcJWx/06FDK2uDolSUHQRYeo9bcAY/YfC6wo9xAtgtWsLB91ECpo2onwguC4NUDUc79fRafoWGOQNMOuJNl9Luf3LSNo6SvFq28BCIIH03gSe0zy4pi7Ei8iMuH5mh1qr9jxJhqtXCe2tlp4x8u3mvQC1XKuHYDMdLK3JrZKtut3GP9TH04FQhi8You7WX7GRe/VlTuHZmNYLFs60XcyjEi88O0bRteUGANfYywwVnz05gECnxFaBEX+XqL/Lnzr1R2bRGzmlZiCk7vEuvkzWzsBtDsfdlkwe+v6z3SIYIuEtWzx1QZOQJsg+VaTJ5BDPCbZxYamHI6tK+WKekkd7HhbYKROBnLRAmF6F9FgGY8gocppXOCA2KnCXJvulQAZ9X7Eum7tTBL+UxxkbkuZFTSiA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUttdGFJZ1RCclB6blZCY2xYaTF6enhlWm9uL3RBZmJ1VWhaMVdEcjNoRHQr?=
 =?utf-8?B?L240UTBNYlBDd0U0a2laMTAxb01ZWHB0YVRsTElZa2grdGJjOC9hamdEdFBz?=
 =?utf-8?B?TUpMOU8wZlIzR1lMSlBhSGZwR2w3L3JtQWVaR0dzTGpPYVVpaVp2aWdwMEdQ?=
 =?utf-8?B?L1JsSE44V3ZMcXdBRHNaRTFtRW9kM2NRZGUvT0I3c3NQQnVQMS96WG1TVmsy?=
 =?utf-8?B?eWFGN0ZBVFRMeW50RHBvZ1RBQndEakx2NTFTR0h4bTZDK3ZFTnpld1krYWMz?=
 =?utf-8?B?Y1ZNTlJpaUtXNnNSR21ZbnhSbmlNcEludzJmSGkwLzl0N0ZmVjlnd2xOT1Bt?=
 =?utf-8?B?bGg5TFZxc3hXNUlqYmFFTi9laGJodU9lR1pqeW94dFpQQ1FqbTIrM0pMWkdm?=
 =?utf-8?B?WGJXL1dlN1ZKQ1NCZ1JDMVFibE8wWE1XNlVEb3RudXhtWTBzdmVTMm03cnAv?=
 =?utf-8?B?N2l4cXRYS0pscGVLQTZnSGNYNFh0RXVGbURnY2JodmhwRTR1U3BxeVZTSlhy?=
 =?utf-8?B?aGlseUF6MVQ1YTJpMmI1VEU5RWh4VW05YU9KVU5SNG5TUXdsZTR5YWZZVmN3?=
 =?utf-8?B?VWpRR1k1VnFFejZ6blJwbW5HaW5NWWpVSGo5RlFMaCsza0hPbEJ5b3NGbUVx?=
 =?utf-8?B?RWNuQmE1UWRVMmpFcGpxckM1UEtqS2RvbUsrNXlnUEwxKzdmQkp6RUtaK21r?=
 =?utf-8?B?UUhXakVGWVlhYWhuZDVDZmdSaWF1U2lZVXd3eTJVbXZEZ0J6RHQ2blV0MlBR?=
 =?utf-8?B?UTJwakVkbllvaE05WkQ5TEZTczVrSk1xYlpVNVhBbUY1Y2dqMUhQekVTSVRP?=
 =?utf-8?B?VWh2VHNaaGZDNHpRblJmbC9Yc1E2VnlwK3dGNStmUkNKVnBVWXUrYkdLb2JX?=
 =?utf-8?B?OVM4eUQ1YTlIQTAzOStiMG9USUhpQUl1QXpLV3dvazZEM0N2eHJqYmtkR0xm?=
 =?utf-8?B?M0wvSGc1MlNINGpaa1NXdFFqZWxKQTlaT2hmWjZiK1AyN0tUY3JCS0xhQ0VY?=
 =?utf-8?B?RElMREJnays2aWJzM3kxb2RwTGJtTWxrSk5FS3VnOXg2NzFEbFRidEhyYmtF?=
 =?utf-8?B?b3pRclc3ZFRncDBxamxjNmhXZThoR2s0RVlaK1Z0emlpcXpQN3prNWNHWGht?=
 =?utf-8?B?dW5FZkVUb2NqbHVseHBPSDEwcDNvR1lCMmpIRE9vdDBhS0RJdVhhbElEV3Bp?=
 =?utf-8?B?SU5KRjRBcWk0bGNyWllrcEtVdE01QlBWM2FBRWExK1pCYWJmUDlxdWFSTEVm?=
 =?utf-8?B?cG81dlhFL0ljeit3UHIwZDM5K0g3a0JZZUtlcE10ODRaWkR2ZUR2VGpEcmVG?=
 =?utf-8?B?NlBPbEVDRlBIQXVLa3psclFDdVVqVnp6NVp1c1FydTBUUm03RmpUd1ZQWEtt?=
 =?utf-8?B?cW1zeTRrTEcvNHcrVEtPcno5ZWFYZVFTVDBmelNYMGZQOENpcXRHZEdDL1Zj?=
 =?utf-8?B?dVpCaDV6L0RRc3pjSlQwaStqdllsNmtTV0tNMDJ0dzNvM3VONUg1TTJqNDI3?=
 =?utf-8?B?Rnk5Tnl5RHF6WU5ySVpOcDNVR3FhanRwWXVVVG5UQ1lQclQ4UXQzdTYyTDdJ?=
 =?utf-8?B?d3g3UmZaWjVjVTdMTlJyKzRaNkkxOTFwT2JrNkd6L2JQMTl3Rlo4R2ZTQkRJ?=
 =?utf-8?B?T3BKeFVXWUlNUjVuMHlPWG5vZVhrOHRyWWoxTTZmYk1JU0xIUkZYYmhaZ2JB?=
 =?utf-8?B?QkxWZ3BOSXFEaXdMNlE3aTV1VjBxS1hPUmszZEN4d3lDVUE0NjJhOG5RYnVa?=
 =?utf-8?B?SWhKeElDS1ZhV0V6Z3FRYXNyV1ZnTEN0UDhMdS9hMUkvL2I3Z040L1J5b09r?=
 =?utf-8?B?UGpsNGE3ajZMNDhQcDRUZFFoY0lMeDFHVTc2SlRLc1hMdHUrUTFBQzBNYTEv?=
 =?utf-8?B?Vk4zN2ZPb05KMTNmV04yYUhOeU1Gc0JkTnhxOGFnTDgyV1pKMWlncno4UjR6?=
 =?utf-8?B?b3VubWpFRlJUaHNpTU4wbEt2VXhPekxHOHhreUZZVFhzMWRrY0JTZUtUcUhQ?=
 =?utf-8?B?dE5VeStxM1NidkdxSE1XaTRwK01lZDNjVkRaWEZjRjBZRlVYOTJmZGRmYU4y?=
 =?utf-8?B?Ynd3V3p2MG5ESGk5WVY5K1kzaXhUYjhkeFRFMXpMVW91OGJDY1o0cUxRbjZP?=
 =?utf-8?B?aWtwNjNheG9oUURXSjJtYTY5Nmp3TjdRNEFQejdMZ2s3amNBNmJGYzBFY01I?=
 =?utf-8?B?UnBpOXdpRlBqaHpRL0JRVWw3UW1JcFA0WVByVE03ZEN4WVlRYVczYUlXTHF4?=
 =?utf-8?B?TmxzeW8yUVFZdGxmVkVuY01LUnBjYnFZNTZKVjVReXhJSXNXdWprRWRwOERu?=
 =?utf-8?Q?XJaQ3bmTotx+wcqkX4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e7c7937-3978-4a6a-ee5c-08df52557ada
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:25:20.0156
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z8bYHwI7jl09YKc35r1H6HEuDdLr+j+wdq6Q9s0/5wFmSGucgNXjVfQS7HX7nn/RngFM6OQepCDb5en9dgHXDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7606



On 12/4/26 01:15, Farrukh Seyer Hasan wrote:
> (Resending in plain text so this reaches the mailing lists.)
> 
> On 12/3/26 20:38, Mario Limonciello wrote:
>> Can you tell me more about the actual issue that reproduced this?  Did
>> you really see a problem with warm reboots?  Or are you having a system
>> crash?  Can you give me some reproduce steps?
>>
>> My knee jerk reaction was this doesn't make sense for kexec and the
>> shutdown sequence both are expecting this flow.  Sashiko seems to agree.
>>
>> https://sashiko.dev/#/patchset/20261203130758.38506-1-farrukh13hasan31%40gmail.com
> 
> Hi Mario,
> 
> Sorry, you and Sashiko are right about v1. It breaks kexec because
> device_shutdown() -> cpufreq_suspend() -> amd_pstate_suspend() keeps
> MAX_PERF and DES_PERF non-zero, and commit 0e850278016e dropped the
> check for that reason. Please drop v1.
> 
> I had not tested a cold boot before. When I checked a clean cold boot
> (poweroff -> power on) on stock 7.3.6-200.fc44.x86_64 with
> dyndbg="file drivers/cpufreq/amd-pstate.c +p", the issue reproduced
> directly on cold boot:
> 
> Hardware: ASUS TUF Gaming A17 FA706IC (BIOS FA706IC.302, Ryzen 7 4800H)
> There is no "Requested CPU Min frequency" option in BIOS.
> 
> MSR_AMD_CPPC_CAP1 (0xC00102B0): 0xffac4218
>    lowest=24 (404791 KHz), lownonlin=66 (1113175 KHz),
>    nominal=172 (2901000 KHz), highest=255 (4300902 KHz)
> 
> On cold boot, dmesg logs on all 16 CPUs show:
>    amd_pstate: Found Requested CPU Min Frequency of 4300902KHz on CPU0
> 
> Under balanced (powersave governor, balance_performance EPP):
>    scaling_min_freq: 4300902
>    scaling_max_freq: 4300902
>    MSR_AMD_CPPC_REQ (0xC00102B3): 0x8000ffff (max=255 min=255 des=0 epp=0x80)
> 
> Under powersave (power EPP, max capped at nominal):
>    scaling_min_freq: 2901000
>    scaling_max_freq: 2901000
>    MSR_AMD_CPPC_REQ (0xC00102B3): 0xff00acac (max=172 min=172 des=0 epp=0xff)
> 
> Earlier I observed the 2901000 KHz clamped state while powersave was
> active, which made me suspect a leftover value across reboot/crash. On
> cold boot this firmware leaves MSR_AMD_CPPC_REQ at 0xffff (min=max=255),
> so after 0e850278016e, msr_init_perf() latches bios_min_perf = highest_perf.
> 
> For v2, which direction would you prefer so that I can prepare and test
> the patch before sending it?
> 1. Reject min_perf >= perf.highest_perf in msr_init_perf()
>     (seems least invasive to me as it avoids touching suspend/kexec for
>     lower bios_min_perf values).
> 2. Restore the check on other CPPC_REQ fields in msr_init_perf() and
>     clear MAX_PERF/DES_PERF in amd_pstate_suspend()/offline.
> 3. Add a DMI quirk for FA706IC.

Definitely not a DMI quirk.

I think rejecting min_perf >= highest perf is logical, but I do wonder 
if there is another bug on the table, it sounds like you're turning 
boost on and off?
