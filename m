Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430955;
	b=Am7k7gqJckwolFJbl3dYsrMxcCR8d4/GJfdqoAd4oIykMACGmhbx8pKl+QxJv0pawuIi
	 whMIdlVtcQ5QJPfeI+ef/GEAOR93G9SHDzJ7g/4PCcQ7df1M+/ELn73XusMNU0yq0Zfra
	 HCl1dGmHKt6UdrH/80t0MxEaB024Phnx1R0MQ1CLEz5vft4keGI88mPuMGT/XJrXpZ9iR
	 29DPlWUbklyVt8aNpt0hzb9lwgZ6FiMCowaSQzJ1wWiuhCrpPJ4TkNq7lifXXoX9vZkry
	 NPBtUSEfRJeuVCdCULbd+GLDlj97PHKLVa+wsAvBueYTighaY4AP4iAD7/mwzs2/eTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430955;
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
	bh=D71TuSBGSfZIAXL2xDpahhWHc+ecCg9r9uDtL/8YbMQ=;
	b=W/gvgW/0ytxfHhJf1w+AT4ink6anZh+Y5gTF0vtcSI3ahuNP9jBgIk+1cEOQARt0fPWS
	 RDw6cBHD8RZAC2jb2V9Nm3/cas8Ahx3xYvi7kIKOOf/I5QE7biAsl4gnaVDWMIi5yi3uP
	 70PzAWliPgmZrQXZOXmjzcbzyX/IurDkAgG2ZEo/pknyj6acEIPgHX0eVq9IbNQ8cw6jj
	 pkJpvfdQ1zq9iPJ7bYHl4/GvPucef+IkaY/pbn2sa/333a/7mo+K/7vSPdbparJAaCknd
	 sNMnLS3fr0A8zEJGhxedX8StL2gV0GbT9fK0qnJ9YanA/hW9plQi7qd2nUN16wcBo+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=cWpoAg1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.85
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022085.outbound.protection.outlook.com [52.101.126.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7991606A329
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7991606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=cWpoAg1p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qG94L50KL3fllTvFcsv1GTa0q5EAFZh2erZwBmA1Dg0zp8LWL9YpHutfQI7JQ9qqjRVGChI7M65SbubhTjmzgnjO2cd0jPzjidnyrB/NtuoP9rseW9fgkOBPU+SwZJ26aIrbRyoLRwxnkFgveg8+6hBmjdtPuoSIGYx/wd1EIOtUIX3TWEMWgzGQy371MtdjwTNSYg0U7u2tUdFgafxjqF+8Zy0ZEQ48XyMwfoo0XMM+2oLR4g+EcAp9M/FbgHyFoMRMheO3nN6tue5/M4BKmeM/YQ2FqRZQ3WZ4zaqKLtvYUGC8zy6q6zY8LzXAbkbOyfRwLRHKJQEUVPZ5t9DTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D71TuSBGSfZIAXL2xDpahhWHc+ecCg9r9uDtL/8YbMQ=;
 b=a8t5vFPrNVAaq3+i1q5h0WU4dgswsSMXCIi1C3tMaWLdRG8Z4G1eFi/FBfRv85HFE+Ao29nAfCpJq0zE3vG5gJJUkn2Lzsb0mDp8rX+MM1I2ZIz8KsdV1TS5biwHPqu93WkROLlqR5o1pl45g9NW8smK609ACG1q/FFW3/B/xYtvWJsvsG6Iweyf1O4ZSeFFB+e908vQpkz+tqh1AMqExbNQl5dvl7xxbzZles9o3h9NPkfZwdQQ+oOddmqsN130WVXeZC98NzPjn/CB9W5XqTDXljm++XVv9d86Kzcn0OpIdtAI1VPO2Hl9zfAFo6LYsSHlQHqYKcsBFWlcOMUw5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D71TuSBGSfZIAXL2xDpahhWHc+ecCg9r9uDtL/8YbMQ=;
 b=cWpoAg1pSWVNMN9nucR/xxg1apjy9m0UukHZ1KHob0LqqxhjKjUynq1CUjQfmIEQpOYC/SuTpFVPsRlvKAnLZ4KT2OlAOXiyfc/NVPigGTG2QANo0kr8CvRreJDj3MJ+1LKmUxAMER8yj8zVZ8QSwjNZQnn63MWx17f1Hj2y+ZE0ikiMdCvrn/jADP/NzOUoJSZ4UB0nv3U0yj0u7kbCy5iE8NGAF74kKCtxT8tqA9hEAAknCaB8YXppcGQo5urMFTT2uqccagY1RQN7Jkm18A2fJKoDOlmEmtYllIDH98sjJc2Vr9bMfAYfKHxxcmJIphcUyKtJSVWNSQ7Qk1EiXA==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by JH0PR03MB7807.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 14:22:31 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:22:31 +0000
Message-ID: <3171e457-051e-4d7c-821f-54224ca33a10@amlogic.com>
Date: Wed, 16 Dec 2026 22:22:28 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
To: Shuwei Wu <shuwei.wu@mailbox.org>, Viresh Kumar <vireshk@kernel.org>,
 Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR01CA0189.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::15) To KL1PR03MB5778.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|JH0PR03MB7807:EE_
X-MS-PublicTrafficType: Email
client-request-id: fe4951c4-71e3-4477-8d45-96dbad800163
request-id: e6fa7d11-d2a5-47a0-5328-08df5b800538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|22082099003|18002099003|261022105027099003|10067099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261009221227099003|261009223327099003|261009223027099003|261009220027099003|261009221727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	qfziS12HbN8kTEEYm7zMaOJEQ1gEARS1fUgVw6CiZsB0fqwWYeDQxBR8kyfk9DFcgP1/6rjQhJBB4bNtHQ5EWkPcaJ2W9WKoipXOBdiLMtp072ZFdsXT8B8K3Z51GrYyFurpa6w8OiC6m5RrjDeCNYowHKXa/8u1xa+BXyKkMYUH88bsnIPwsiamI94D9HYV5wwkvxlivhVryFUZsBLf0bZYD/xLlPM/PRWKd/0CACqYNmE+lI0d0pIg/qmPRWpSXZD0rRPRyGVI4r3h1Y9QGEYW9irSLUEL4CxpNxLb3WzidgzlNz/SakHsNEkOFQVwYko4OAIHa/evdlQIgkIeshPHsPGcHTsejL84ksDovR3V5cKIDlaZ8upuHL7jC0dw/y2en7Lr3/9KurvJ/gmEGV728C0QvO8TzTX0YMeJ+kNPfLnCe1Ger9ECkZtzr/FozCF2vtKeJ96obNeNpuFyftWhNRNrJYtHwBP15E5isQ1UjrC23ntp5LGopN46HNJyzWzAaaaiwA0SBqp4rEbtqb7cE2Y8UnVOM1OqZizNn+Ids4JwpAh+WzkdxcJYpYgNgYPW9npLf+TOG1lq6+chXTnwM4xB1/dFg4BE/XNW61QQEiIZdoKYBPsBwqg9lLvaoQf9mwouNgudUXi7Ff+t5IDsUJrkZHDzPPs+NcH4UlI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0Z1RkZ2ZVdXNzN6MGUzSjBJcGt3WWNRdHFQSVZDUlp1QlRjSXJHSWEwS1Fx?=
 =?utf-8?B?aGdlWjI5SmNORE9renF0a3Z0MmxxNjFCVDFYbnBpMHdxdmpqc3gzcnJXNUlm?=
 =?utf-8?B?SjhEWlY2S21GTHRIQk5wN2JEL0pDS1AzNTVsQXZEVnQvc09nOE95RW5FLzR2?=
 =?utf-8?B?Y0MrRnZRb3pudjYxdzZPNk8xamt4UTBpRXBmWkd0UmRPWXdXZXdNdS8rWlNi?=
 =?utf-8?B?dnk4aUFQVUZTRU5QRjIrN29wTEtkVHZIdDhqZ2dzQlU2dWRPV3U3Vy9tSCtZ?=
 =?utf-8?B?MmZYSUVBUGpwU2xjYzhyRmlxbTY0Y1ZrNm5ObHdOV3NNRjR1WllFTHZ5Y25i?=
 =?utf-8?B?M2ZZVFlLUjEzQ0JyZGZBZkswalJmcFdpWnFhVmNibnVBSW85eCtOVFUrbFB4?=
 =?utf-8?B?RzlYUStBVitiUGJkdVNrUmdyWWU4Q29zUEkwak1OT3N3VkFuQ0xXamdKZXFB?=
 =?utf-8?B?eGhzc1F4ay9vVzBJSlNVMWswOEFNZkc0SlFtVGptbHNXTXZCei81ZUs3elR5?=
 =?utf-8?B?R2hYOUJoL0srVXpPNEo5eXN2bUl1dXROOTUvZmU2U3V5cXpiL2ZhWjZKNXFi?=
 =?utf-8?B?dmVyYjJsTTZxdW1IWTV0bjVrZG5neEJ1NDZ2RWdDalVQbkJMMXByemVmcGpG?=
 =?utf-8?B?Vk9Ob09KNmFxS1A0TE5JckRQdHhyV21mV2drZzJScGk5aDZQWUhWeS8wRW9D?=
 =?utf-8?B?VW01L0M2VzVNbU93ZW9rMzBWQ3p6L3Q3amNFU21FakdxVldUK050dVRwNitR?=
 =?utf-8?B?eUhJd2V4N1FVeWZ6Tnlvek1KK0ZnVzFVcVFyOHhpZTNwZHZaSnBwcmJnWjJM?=
 =?utf-8?B?djBpNDluWGUxTnVZRHNzQk5DMlVUdmJYTzJYQ0VCOWhMQzlTQlFJWHJMN2dM?=
 =?utf-8?B?ME4xbTg2ZEJxQWVKNkJHdGVGL2tPN1Rpa3pmcXhJS1kvcm92bDQzbzFIRElH?=
 =?utf-8?B?WTUraGI1bE5hUlZacng4bS9jM2FjWElEWWdwT0Z5bEJEYmExL01Dc1BDTkdM?=
 =?utf-8?B?TUNQNVA4SW9sN0dOeW9nQWFLbkNkbjRwaE1lZG1TM2wrb1BCVllkUzR3Qlpj?=
 =?utf-8?B?a0pFTlRQY0RESksvcjZtcHRSWTNzaXV0Z3JYcTJiOEFmOGxKV3A3VmZRSzJO?=
 =?utf-8?B?T05GS284WUM5WWJjTDR1V01zdWpMdDRKUXpLM1pDYUZBcU1yMVdQanRndm13?=
 =?utf-8?B?eEtOVGNJSXpkeUJaQkNkcVRHWmUvVnQvdzhxN1hlbmFXV29OR2FUVmZuUi9I?=
 =?utf-8?B?alN2NG5KQ0NtYkVIMVNrOFZxRDZJMDR1Q2lrSWVtZEtsOGJ0dDNmRjE1Vytw?=
 =?utf-8?B?TU05OEg2Nm1XUlVBaVJJT1Z0UWpNb1VEZjh2UmkxdHhUemlsU21oTDBabjNR?=
 =?utf-8?B?Um4vQjROL0Z3WjhNajQ4R2dacFNXa0QvZlRBZG1yLytxaHFNUHowSDdJU2RT?=
 =?utf-8?B?RG1ybXdMaitoVER2eWgzNnhZTEdTSU5YR0ZVRDVjVkJjUjQ4Q3NadUpua0Rz?=
 =?utf-8?B?R3hSZ3BPOXFwQXhVMldqbUdVTUl0SHA0Zk51VGZiMmlHL252ZmZBNmdqcWd2?=
 =?utf-8?B?RnREWVBDOXVncEpCWVQ5OGUxckVSTngzY0hGREJaZVhBKzZkMmRpa3lvOHRN?=
 =?utf-8?B?aDVGZVBhcGtRd2Q5ZFdYWXV4ZkI0R1NtU3p5bGRxOERBcHZ5dGcrNE8wVi81?=
 =?utf-8?B?N0VDSWpta2ZEMXZ3Mk1lWEx2bm1QNEtkQUVYK25pMHlpUHZXaHJnV25PbTVW?=
 =?utf-8?B?R1lsbWlmZ1ZKMjhEOERqTmptblVNWWt5QTVMeExQYlByQ2JucXZZOE9JOERD?=
 =?utf-8?B?TUZJSnl0VlI2TDBOWDVNclZWcDVobHNlcGpxVVhVWk9BZTczTHFwUk1DNmxD?=
 =?utf-8?B?SkJ3aThtMk1NbEsxNXF1UjJySlYyWDE0SnFkck91ZXJhTlN4ZkltbVJQbkc3?=
 =?utf-8?B?VlBrSGtuZWN0RXIramRMcmJhZTlvTFh3Q1Z5ekZaWE9HT1hjc1F6RUVyeFpU?=
 =?utf-8?B?T3pCdmdZQ0VJUUFVT1JrdEVzVmdvZ2RnTjhqRnpsWDVkVktkbllkcDdhbStE?=
 =?utf-8?B?NStwQnJGN1dUZVFROHpRWmZqelJOWXRmVkc4U3dYWENzc2c2a2lXVnE1MFA2?=
 =?utf-8?B?N09IaFRWT3ZWL1JxcUtQemlhYWo0aVlYYnFKRmFmRVZKRG9nbWpadEFVNk1q?=
 =?utf-8?B?QzRwb0FONGJsczREWUgyeEpoOW4wazA2WlVsaUdXaThSaXdCMDZPMTZ0VG1h?=
 =?utf-8?B?djRBUDJWSFQwdzVoU3VUNjVTRE9qU2ticmNDeE95eWRWMnF1aUF5b3ZuZFN2?=
 =?utf-8?B?OVkrVFIzdk9QOUZiN09NQmF2TERRbC9PdjgvRHZ3V0pjUnNNKzhXQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6fa7d11-d2a5-47a0-5328-08df5b800538
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:22:31.2536
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k9/KaK2WdfP5v2YLgXwqPWmWpsKB34eo1Sg8icKyLtRsrkwT8YPwtAqVwaUjW5o9/2+00REG5YvlO3LxzMq0Yg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB7807

Hi Shuwei,

On 12/15/2026 8:24 PM, Shuwei Wu wrote:
> Add a sync_initial_opp flag for platforms where multiple policies
> share a regulator. When set, apply each policy's initial OPP before
> calling cpufreq_register_driver().
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>   drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>   drivers/cpufreq/cpufreq-dt.h |  1 +
>   2 files changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index eb15650f99bf..f4a861bc88dd 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>   static int dt_cpufreq_probe(struct platform_device *pdev)
>   {
>   	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
> +	struct private_data *priv;
>   	int ret, cpu;
>   
>   	/* Request resources early so we can return in case of -EPROBE_DEFER */
> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
>   		if (data->have_governor_per_policy)
>   			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>   
> +		if (data->sync_initial_opp) {
> +			list_for_each_entry(priv, &priv_list, node) {
> +				ret = dev_pm_opp_sync(priv->cpu_dev);

I think there is still a potential issue when the clusters have 
different initial OPPs.

For example, suppose two clusters share a regulator, but their initial 
voltage requirements are different:
   - Cluster0 requires 0.9V.
   - Cluster1 requires 1.0V.

If dev_pm_opp_sync() is called for Cluster0 first, the shared regulator 
may be lowered to 0.9V before Cluster1 has registered its voltage 
constraint. Cluster1 is still running at its initial frequency and 
requires 1.0V, so this can still cause an undervoltage condition.

The current implementation synchronizes the initial OPPs sequentially, 
so it does not seem to protect against this case.

I think we need to ensure that the voltage requirements of all clusters 
sharing a regulator are accounted for before applying any individual OPP 
that could lower the shared voltage. This is exactly the problem we are 
currently facing and trying to solve in Amlogic [1].

[1] 
https://github.com/chuan-aml/linux/blob/61a0f014f33ca73ec77737c13891f5f451b870ba/drivers/cpufreq/amlogic-cpufreq.c#L467

> +				if (ret) {
> +					dev_err(priv->cpu_dev,
> +						"failed to sync initial OPP: %d\n",
> +						ret);
> +					goto err;
> +				}
> +			}
> +		}
> +
>   		dt_cpufreq_driver.resume = data->resume;
>   		if (data->suspend)
>   			dt_cpufreq_driver.suspend = data->suspend;
> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
> index fc1889aeb4f1..e926298520fa 100644
> --- a/drivers/cpufreq/cpufreq-dt.h
> +++ b/drivers/cpufreq/cpufreq-dt.h
> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>   
>   struct cpufreq_dt_platform_data {
>   	bool have_governor_per_policy;
> +	bool sync_initial_opp;
>   
>   	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>   					    unsigned int index);
> 

-- 
Best regards,
Chuan

