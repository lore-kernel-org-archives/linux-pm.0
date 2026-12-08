Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739215;
	b=M4aCqpOQUGDBz6xoQEMc83s2HeKkZxogYKSYA2Ngk9F8QBLCR3+VXbX6k+g7ZGsbhSMi
	 lfrs46R05am1AIVjsLaWLCQMcMT4pipA/X/v9dDPniiiyRQQ3kWu8SHlTSPxzPQwrwxGs
	 +S5xNxJfoXdb17kNBB3SCk1WBy2mkOpNHYylGso+NqI1VyorDtXzO+5bxBMvYRdhbqdCR
	 +ZJfJNl0uSGYzJdpN2DWbdiAe1htNRwYeB1kI+NrikleTgnd0/KmaWAnGsxzcONGQxRnu
	 R5/Z+/GI5Fl3F2A0rb1VKdaA4ItCA072/V4EJh9EmjMdyG0dxl7Qrp1nXVtH6g7Nkkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739215;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=nAsXw2079jbQkgnXBZGIEapdwO8cRy37KxPzRsRuC00=;
	b=bCktcK4Rw8mdK0nqeZFb+xrttCTz7WNO4yWdtFe7wdp1TJT6DkZDdpJpxNvBDE0yqnYr
	 ucDvPPuMt7NMe2+HBw5T85DSFXB4AsYLQ0Q8yZt1Ky5qXU74JbFkmKknHvVDx1kFlmcS8
	 wQj72ra1f4v58g45i/Pq94ALCI99lQn3fVmf2Kgk401nPSpMVsxnKVcg2IuP5MYGb8wqa
	 fCINqsSfztwmeeDXh9zJfblKH0EqeXovcZzdMpKXVvd4w7wMkdU/xl0zZEiwUI9LN01ZM
	 45XJMMfMrgfgELrZQ4aoQpxgh05ybJF6EZZ58B7rEKy3Z3tVQ4kP+/aA3nWi9HxaUnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4TbXA2Ll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE3A606A688;
	Tue,  8 Dec 2026 14:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE3A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4TbXA2Ll
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jC7TzXHZgwR0ipZq4sScd7PRPU0DHqWqLkGnXW7ElbLipm6cXJ+Wvw52MqCu1H657thFzWhMubsS9Q3W42fTUfRSrgSF4wUnFd7s18hQnlN07Iq6cNff9CSeHxSauroNJJpGOc6qkqG7JF2DeduD91Ms144X80w0R3Ntxi/bCRvvaV+ihA6ZPp0NKzAwu+W/e3MQ5uVqi0pmHZ1vU7IMtN67J2lShztZwo4AzjAUxae9XjdA9GZCsuvJYofCSD31Hy2nNKutAB8hGmMVuDqQ1iLQIOLL9veLOaglWHX6PczEitqOUGWDlsDgs9uJRY2p0z0mdF/AE0xfVTnaI1rkzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nAsXw2079jbQkgnXBZGIEapdwO8cRy37KxPzRsRuC00=;
 b=UZnPtjxm4DTZx3Atlxj1B+cbLLZEKwYtYURqf0V9vf8fXgbuTOdJ3Ekz+VhUjgpJJQIPpgcSHHOwp/g6vcI+xPmHgrfNdSY4kQmgI45k1tIsT9sWYMvjUSyIWyTQk5ki+3mKhkHdgSy7PioluA7MWctbOcJGa8bjMLjMhqO/U4aeyjBa2EqeuHn/EJMBzRDDs332WQjTcatwMDCAXJhbullui54qomic62uu3FblkSXibCo1335919qwo6nOnEedy12yqpTxbiRnieTqU30LpyBjJLqkwlyby3ckQQWeTUTavpg97GMwccCHi4oqwHuietM/rNqb9SH48MF/bt3WHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nAsXw2079jbQkgnXBZGIEapdwO8cRy37KxPzRsRuC00=;
 b=4TbXA2LlCnMYMDD/kj+IRfQHIPGEB/BmqhvELAiIPDb+IPYzgQSga3qE6b+xWOD1veyQ27T6A73aVVcxoa00WtUGq7x7ElRg6RanVpYbsoyxKtOwkocxrXKoHGTvc38kb+5+5E0ZvzfZkVr2v/pGKEwWxJxeCfdG1ii8L5cHNzE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21) by IA1PR12MB9064.namprd12.prod.outlook.com
 (2603:10b6:208:3a8::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 14:13:28 +0000
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1]) by IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:13:28 +0000
Message-ID: <cee3bdb2-7784-4bd9-ac97-67f34bbd4ac0@amd.com>
Date: Tue, 8 Dec 2026 19:43:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] cpufreq: amd-pstate: Set asymmetric CPU capacity
 on hybrid platforms
To: K Prateek Nayak <kprateek.nayak@amd.com>, ray.huang@amd.com,
 mario.limonciello@amd.com, rafael@kernel.org, viresh.kumar@linaro.org,
 perry.yuan@amd.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, lenb@kernel.org,
 peterz@infradead.org, ricardo.neri-calderon@linux.intel.com, x86@kernel.org,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org
References: <20261204132715.1668516-1-Vishal.Badole@amd.com>
 <20261204132715.1668516-3-Vishal.Badole@amd.com>
 <84067ad5-9751-4439-8f97-e031396e4267@amd.com>
Content-Language: en-US
From: "Badole, Vishal" <vishal.badole@amd.com>
In-Reply-To: <84067ad5-9751-4439-8f97-e031396e4267@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0150.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d7::7) To IA1PR12MB292992.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB292992:EE_|IA1PR12MB9064:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ea8857b-1388-4b50-20c8-08df55356e3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|921020|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261102130727099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TkRKTjX6fdPBfazB1gh31v3jBO2yof1eGU0YUyvu02E1aJ989CSihWNgA/WJjvH1eQglOI6vxEW3gnSJtM7Omd+jmYXJ6SBfZFLzkdeLZbOlwSlWLDxvg4RA4Ed0bIDv9rhoXTdpug1EmEWGRxL18LqFzL0aNA+jzOl5tNp3eB6CDj3ZrAWQnkAWIjCmRtZ6/plbbZ1MkGnGiwPBDIHfxvKJkG16avNoWlcUsx5E6RnCfr3PwccvA+y83aTAZhntdcwotTn3ReJmglabJR5ceHLNx7XjFJ0pOIJ3wn/+vs2IQQxDt/TP8D+U/pu/cd67P5miH7AO0dqQ2YbtARSsdCwqfLzHa9wCSLUqDEt3Gt7xuYzGPG61Znds/F2Rn91y9sLG1fdp38LV8BM9V1i+QnCZPnqO3zH7eN1IlTgZjtTJXo1tlZcbOnQGJQ3sOwnSwiETBWBhhIAt5leC15aj4qAfR8FNHTjFblFolwn0QVEv6Z9qdu+43dpggGRYHZLLdiA5GUWUUFh1ORGyhNN9DUSB7RWG7e3gbDr5EkbdfoCiF0Cha0GPkBqk4Rsu+dv3i1BwFZ7jGfC0pyRiFZCjOA2xTg+dAWUPisycbN9d+/Er3a7zIye/ylwT5UU/Vm1fWc+i6lbGhy2taSCnDuK4s8iK3GUndHys8I24Yt6eNXo4Zw8CKH0nVcH7uC9cGkWQRprKHtW9ntoOZqnaOc8BGQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB292992.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(921020)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102130727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cU5ickFJdDVkaWs3ZW9qaVNtWGg3Y1NrMDZMQlRqT3R6MWxlOVBGREdKaVBl?=
 =?utf-8?B?VjhEVGs1WFBzTnlzVG00NXlDZkFHT3hGaFlMMFM3Z3IxMVBKaDNSV1U0d28y?=
 =?utf-8?B?T0lRY1pORWM4OTJ1YkFTSlZUcktXaHdDWGUybzJnWHU0bGxTWVlBZFJoZk5F?=
 =?utf-8?B?MCtJQUdQbmFzekVSUEg2eFIxS0VlaHZEMXhwV0NjNVFpM2xadUxnMiswd2ZQ?=
 =?utf-8?B?M0JNQ1BjbkQ2UjYzekxTc1RPSStKb3J4cDArY2JLcWpQRWprR04wTzNMdjJG?=
 =?utf-8?B?SU5WcFpTVjdiWnhFN1d1dGdBNnNFL3lVTkQvNXkrQVYrTTBXbGJBSDlrbWQ1?=
 =?utf-8?B?VFRrSmNabi92MHJSb1BpSnI3UHNxSyt2VU5TVTcwM3lQYjJxbUh4cVBPL3I2?=
 =?utf-8?B?Wm9ubVpBNkY3YkhSOUVGNVF6Q2NTc2dSM1hRM2xmb0hudG1sUnAzaFd4ZkFa?=
 =?utf-8?B?a2RzTys4V2V3VHcvNUxuSlJFS0NoWVdkczhpU1Z5c2g0M1VrR1pjM2VyMmZh?=
 =?utf-8?B?blliZk8xcEJpUXhPS2VYNVZMK2NhM3JiOHkzdHNHSFNvSDgwaTczR1JJZmlm?=
 =?utf-8?B?d1FqM0hzUWhVSjYvMEw4RWE1Mk5RTWlqWG9sV2NrNnlwZ1Q0TXFvMlBrNGlm?=
 =?utf-8?B?QjNlRGJnSlBYUkFQOHpPb1lFeFY3SDJSbVNHaGhKR0oybUNmWWhjY3VUdTIr?=
 =?utf-8?B?V25IL3RPVU5iVnpVVGlUSFc1d2xRV21obTF0Qmhyb0ttb2NMVm92K3dXUThT?=
 =?utf-8?B?bTRjU2tMdEFaTFhUclcrRTRhaFF3ZWZxNCtWcHB2YmVlbVByTWFpSGtjallQ?=
 =?utf-8?B?aURlb0t3eCtlZmNNWUVOL01XY3dwZjNIbERsNWg2bWdiUmJ2RVFEaU1OSVdh?=
 =?utf-8?B?ZVVZUXFQNUZYTU9GMjIrTUovcXJwaUxBMi9sTFAxRHFOZHp0VW1CaEVzSkV0?=
 =?utf-8?B?OCtldUE3QUFJMXkrTmdtbU5SMzNTa2xwVGlsUm4vczMvcG1tY3h0RDR6KzRQ?=
 =?utf-8?B?Y0w2WFNzZkFJRXhWdDlURjlQVGJRNTVudFlMTWh1MGkzZWtqeWJqdm9BYVBo?=
 =?utf-8?B?cnZ3SzhjUTJ5cXNGR0Z6eWJlc2N2QnErZUE5eEgyV3VVaURtaWZlR3hac0li?=
 =?utf-8?B?aW5SZlpPS01tbWY0YmxQeU53dUpqL1F2OGpIS0xuT0h2V25jTTRrVXFUZVA0?=
 =?utf-8?B?VFlPbnVGaFY1RVVINkJuMDlnd2JsUmZVM2hZcUxLL3ptOTFacHZnV0lPRXZ4?=
 =?utf-8?B?Z1EreHFWb2pFSTdic25COXAyeEVUNlVkNFAvRmhTWkNqRk1Rd3Y3Rk40SEdL?=
 =?utf-8?B?S3JVWUIyMGRraEdHOTg4alc0WS9Fd3IxWnNrb2p0UVEvc1d3TGxSMXA2ajly?=
 =?utf-8?B?Wlg1U2JCK0tWN2tyd1lVK1FZY0Rzd2dKbVI3UUFQeHBQdXBicXlZd2llSVd2?=
 =?utf-8?B?WE41VjdxcWI2QVlocXIrdnh1eTd5a3JtWDlMUHlGQnZBMnNTZmIzQ24rNVB5?=
 =?utf-8?B?ZmJXLzV2ZjZxWVprOHMySy9tSWx2R2VGSStUaXRIcWxlOWlsb05vS0xFZXlo?=
 =?utf-8?B?YjhiQmhVVC9yNldpalNwK2VNak5iNys2WUI0aXhuQlZzYmhmT01OVWV6V2Iy?=
 =?utf-8?B?VDg2L0ZkbE5LTUJFcEFZYWtWTVVZcThySkdEWGdWZVlHZGdRTk5rRGNKN2Fj?=
 =?utf-8?B?WGxJeWZUSnJ3b2pNS1FlVk8rb01FZnE5WVloQkY2L0t6QURySWJZeml6eTVx?=
 =?utf-8?B?cHhCdzZ0OEFyRW9TcEJjUWdLYjREMmpVRzNGSU9zUmVuaUZlUzM4YmRPSXlN?=
 =?utf-8?B?UHF1ZmxaT2UzNHRmMWNBVWp3ejNXemkxS3JNZlNkM2VYSzYxQUNCU2l6QTZC?=
 =?utf-8?B?cjdHaUJqZ29qd2FLWWVSU3BPbWhuVEJBQ1hrNmZHTmFocitrNVZDdll2N3dC?=
 =?utf-8?B?c29vWGtiRFl1RTZLSGpnOVNrRlNTRkhYZWNmbUZmNEJ5MXJ5OVU5aG9CWGdX?=
 =?utf-8?B?NUhaWVRWSlVBRmNjK25CU2U1aGtuM2UvNGVTVUhsdWwwdzYweFVlMHVqRjg2?=
 =?utf-8?B?QzZMNkFNSzNlUGdXZTVSWGZyWk9UdnJtR2VPMjZKWGNkblh3QW93WVh6Wk5k?=
 =?utf-8?B?V0g5MEgzdlV1RzBMdXpHbG4xcmR5NlRuRVMzQjRERlJjY1hJV3IyQjR0TGJR?=
 =?utf-8?B?MEZGd2dyOWlhQVhkQktGcWgrMTBZLytCVnFaaTZjWXRRdFNCdmxoLy8waVY4?=
 =?utf-8?B?dHQ5UVU0ZytGbXY2YUhtN2hSSlF4QTBpR0JBZzNwZWtmNWJUZDVZcU41L2lE?=
 =?utf-8?B?a3g5bDFZOWNsNjFWU1RKNlVwWlltOGFLS3IzOFNzaWpXVENVUEkzdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ea8857b-1388-4b50-20c8-08df55356e3d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB292992.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:28.2245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WszpsF6GiP98F2F5ucR/azVV5JI1pQSo4iJWDEEzb49OrMPSFKIsszf8L7WdJMLDOOmMCAeK6nlTvbs/Ox5/jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9064

Hello Prateek,
Thanks for reviewing this patch.

On 12/7/2026 9:09 AM, K Prateek Nayak wrote:
> Hello Vishal,
> 
> On 12/4/2026 6:57 PM, Vishal Badole wrote:
>> diff --git a/arch/x86/include/asm/topology.h b/arch/x86/include/asm/topology.h
>> index 1825691af9410..ddcd550e25846 100644
>> --- a/arch/x86/include/asm/topology.h
>> +++ b/arch/x86/include/asm/topology.h
>> @@ -264,6 +264,12 @@ void x86_pci_root_bus_resources(int bus, struct list_head *resources);
>>   
>>   extern bool x86_topology_update;
>>   
>> +static inline void arch_mark_cpu_topology_changed(void)
> 
> This is only used by x86 so it can be renamed to something like
> sched_set_topology_updated() instead of having an arch_ prefix.
> 
Ack. I'll update this in the next patch revision.

>> +{
>> +	if (IS_ENABLED(CONFIG_SMP))
>> +		x86_topology_update = true;
>> +}
>> +
>>   #ifdef CONFIG_SCHED_MC_PRIO
>>   #include <asm/percpu.h>
>>   #include <linux/cache.h>
>> diff --git a/arch/x86/kernel/acpi/cppc.c b/arch/x86/kernel/acpi/cppc.c
>> index 1c6bf56c3215b..15590e9da2dca 100644
>> --- a/arch/x86/kernel/acpi/cppc.c
>> +++ b/arch/x86/kernel/acpi/cppc.c
>> @@ -248,8 +248,8 @@ int amd_get_effective_highest_perf(unsigned int cpu)
>>   	if (ret < 0)
>>   		return ret;
>>   
>> -	/* without preferred cores, return the highest perf register value */
>> -	if (!prefcore)
>> +	/* Reuse the cached value for homogeneous CPUs without preferred cores. */
>> +	if (!prefcore && !cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>>   		return boost_numerator;
>>   
>>   	/*
>> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
>> index 3e0308f644778..366ba3802f3c8 100644
>> --- a/drivers/cpufreq/amd-pstate.c
>> +++ b/drivers/cpufreq/amd-pstate.c
>> @@ -39,10 +39,12 @@
>>   #include <linux/power_supply.h>
>>   #include <linux/static_call.h>
>>   #include <linux/topology.h>
>> +#include <linux/cpuset.h>
>>   
>>   #include <acpi/processor.h>
>>   #include <acpi/cppc_acpi.h>
>>   
>> +#include <asm/amd/amd-pstate.h>
>>   #include <asm/msr.h>
>>   #include <asm/cpufeature.h>
>>   #include <asm/cpu_device_id.h>
>> @@ -86,6 +88,9 @@ static struct cpufreq_driver amd_pstate_driver;
>>   static struct cpufreq_driver amd_pstate_epp_driver;
>>   static int cppc_state = AMD_PSTATE_UNDEFINED;
>>   static bool amd_pstate_prefcore = true;
>> +static bool amd_pstate_cas = true;
>> +static bool amd_pstate_cas_initialized;
>> +static u32 amd_pstate_ref_freq_khz;
>>   static struct quirk_entry *quirks;
>>   
>>   /*
>> @@ -962,6 +967,142 @@ static void amd_pstate_init_prefcore(struct amd_cpudata *cpudata)
>>   	sched_set_itmt_core_prio((int)READ_ONCE(cpudata->prefcore_ranking), cpudata->cpu);
>>   }
>>   
>> +bool amd_pstate_cas_active(void)
>> +{
>> +	return READ_ONCE(amd_pstate_cas_initialized);
> 
> Why isn't "amd_pstate_cas" enough? I think the driver should just toggle
> that flag disbale instead of having two very similar flag.
> 
Ack. I'll update this in the next patch revision.

>> +}
>> +EXPORT_SYMBOL_GPL(amd_pstate_cas_active);
>> +
>> +static bool amd_pstate_update_ref(int offline_cpu)
>> +{
>> +	u32 ref_max_freq = 0, max_freq, nominal_freq;
>> +	struct cppc_perf_caps perf_caps;
>> +	int cpu, ret, highest_perf;
>> +
>> +	for_each_online_cpu(cpu) {
>> +		if (cpu == offline_cpu)
>> +			continue;
>> +
>> +		ret = amd_get_max_frequency(cpu);
>> +		if (ret < 0) {
>> +			pr_warn("Invalid maximum frequency (%d) on CPU%d\n", ret, cpu);
>> +			return false;
>> +		}
>> +
>> +		max_freq = (u32)ret * 1000;
>> +		if (!max_freq) {
>> +			ret = cppc_get_perf_caps(cpu, &perf_caps);
>> +			if (ret)
>> +				return false;
>> +
>> +			if (!perf_caps.nominal_freq) {
>> +				pr_warn("Missing nominal frequency on CPU%d\n", cpu);
>> +				return false;
>> +			}
>> +
>> +			highest_perf = amd_get_effective_highest_perf(cpu);
>> +			if (highest_perf <= 0) {
>> +				pr_warn("Invalid highest performance (%d) on CPU%d\n",
>> +					highest_perf, cpu);
>> +				return false;
>> +			}
>> +
>> +			nominal_freq = perf_caps.nominal_freq * 1000;
>> +			max_freq = DIV_ROUND_UP_ULL((u64)nominal_freq * highest_perf,
>> +						    perf_caps.nominal_perf);
> 
> Lots of duplication. Last comment has a way to reduce the size
> of this function by getting this to do:
> 
>    for_each_online_cpu()
>      amd_pstate_update_cpu_capacity()
> 
> instead of trying to find the reference frequency before the driver
> registration.
> 
Ack. I'll update this in the next patch revision.

>> +		}
>> +
>> +		if (max_freq <= ref_max_freq)
>> +			continue;
>> +
>> +		ref_max_freq = max_freq;
>> +	}
>> +
>> +	if (!ref_max_freq) {
>> +		pr_warn("No reference CPU available for capacity scaling\n");
>> +		return false;
>> +	}
>> +
>> +	amd_pstate_ref_freq_khz = ref_max_freq;
>> +
>> +	return true;
>> +}
>> +
>> +static void __init amd_pstate_init_cas(void)
>> +{
>> +	if (!amd_pstate_cas)
>> +		return;
>> +
>> +	amd_pstate_cas = false;
>> +	if (!cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>> +		return;
>> +
>> +	if (!amd_pstate_update_ref(nr_cpu_ids))
>> +		return;
>> +
>> +	amd_pstate_cas = arch_enable_hybrid_capacity_scale();
>> +}
>> +
>> +static void amd_pstate_update_cpu_capacity(struct amd_cpudata *data)
>> +{
>> +	unsigned long max_freq = READ_ONCE(data->max_freq);
>> +	int cpu = data->cpu;
>> +
>> +	arch_set_cpu_capacity(cpu, max_freq, amd_pstate_ref_freq_khz,
>> +			      max_freq, amd_pstate_ref_freq_khz);
>> +	topology_set_cpu_scale(cpu, arch_scale_cpu_capacity(cpu));
>> +}
>> +
>> +static void __amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata, bool refresh)
>> +{
>> +	int cpu;
>> +
>> +	lockdep_assert_cpus_held();
>> +	lockdep_assert_held(&sched_domains_mutex);
> 
> I'm still not seeing why you need the sched_domains_mutex.
> 
> partition_sched_domains() should always be called with the hotplug lock
> held as per the comment above it so there should be no cpuset activity
> going on at this point since cpus write lock is held.
> 
Physical CPU hotplug provides the exclusion you describe. However, an 
active-to-passive transition through amd_pstate/status unregisters and 
re-registers the CPUFreq driver at runtime. Both operations hold only 
cpus_read_lock(), which can coexist with cpuset domain rebuilding under 
the same read lock. That is why sched_domains_mutex is used here to 
serialize the capacity updates against that rebuilding.

>> +
>> +	if (cpudata) {
>> +		u32 max_freq = READ_ONCE(cpudata->max_freq);
>> +
>> +		if (max_freq > amd_pstate_ref_freq_khz) {
>> +			amd_pstate_ref_freq_khz = max_freq;
>> +			refresh = true;
>> +		}
>> +	}
>> +
>> +	if (refresh) {
>> +		for_each_online_cpu(cpu) {
>> +			struct cpufreq_policy *policy;
>> +
>> +			if (cpudata && cpu == cpudata->cpu)
>> +				continue;
>> +
>> +			policy = cpufreq_cpu_get_raw(cpu);
>> +			if (policy && policy->driver_data)
>> +				amd_pstate_update_cpu_capacity(policy->driver_data);
>> +		}
>> +	}
>> +
>> +	if (cpudata)
>> +		amd_pstate_update_cpu_capacity(cpudata);
>> +	WRITE_ONCE(amd_pstate_cas_initialized, true);
>> +}
>> +
>> +static void amd_pstate_refresh_cpu_capacity(struct amd_cpudata *cpudata, int offline_cpu)
>> +{
>> +	guard(mutex)(&sched_domains_mutex);
>> +
>> +	if (amd_pstate_update_ref(offline_cpu))
>> +		__amd_pstate_set_cpu_capacity(cpudata, true);
>> +}
>> +
>> +static void amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata)
>> +{
>> +	guard(mutex)(&sched_domains_mutex);
>> +
>> +	__amd_pstate_set_cpu_capacity(cpudata, false);
>> +	arch_mark_cpu_topology_changed();
>> +}
>> +
>>   static void amd_pstate_update_limits(struct cpufreq_policy *policy)
>>   {
>>   	struct amd_cpudata *cpudata;
>> @@ -1093,6 +1234,9 @@ static int amd_pstate_init_freq(struct amd_cpudata *cpudata)
>>   			 bios_min_freq, cpudata->cpu);
>>   	}
>>   
>> +	if (amd_pstate_cas)
>> +		amd_pstate_set_cpu_capacity(cpudata);
>> +
>>   	return 0;
>>   }
>>   
>> @@ -1203,6 +1347,7 @@ static void amd_pstate_cpu_exit(struct cpufreq_policy *policy)
>>   	freq_qos_remove_request(&cpudata->req[0]);
>>   	policy->fast_switch_possible = false;
>>   	kfree(cpudata);
>> +	policy->driver_data = NULL;
>>   }
>>   
>>   static int amd_pstate_get_balanced_epp(struct cpufreq_policy *policy)
>> @@ -1916,12 +2061,20 @@ static ssize_t prefcore_show(struct device *dev,
>>   	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_prefcore));
>>   }
>>   
>> +static ssize_t cas_show(struct device *dev,
>> +			struct device_attribute *attr, char *buf)
>> +{
>> +	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_cas_active()));
>> +}
>> +
>>   static DEVICE_ATTR_RW(status);
>>   static DEVICE_ATTR_RO(prefcore);
>> +static DEVICE_ATTR_RO(cas);
>>   
>>   static struct attribute *pstate_global_attributes[] = {
>>   	&dev_attr_status.attr,
>>   	&dev_attr_prefcore.attr,
>> +	&dev_attr_cas.attr,
>>   	NULL
>>   };
>>   
>> @@ -2142,7 +2295,14 @@ static int amd_pstate_cpu_online(struct cpufreq_policy *policy)
>>   		return ret;
>>   
>>   	cached_floor_perf = freq_to_perf(perf, cpudata->nominal_freq, cpudata->floor_freq);
>> -	return amd_pstate_set_floor_perf(policy, cached_floor_perf);
>> +	ret = amd_pstate_set_floor_perf(policy, cached_floor_perf);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (amd_pstate_cas)
>> +		amd_pstate_refresh_cpu_capacity(cpudata, nr_cpu_ids);
> 
> This is only needed if the frequency of the CPU is greater that the
> reference frequency.
> 
Ack. I'll update this in the next patch revision.
>> +
>> +	return 0;
>>   }
>>   
>>   static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
>> @@ -2151,6 +2311,9 @@ static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
>>   	union perf_cached perf = READ_ONCE(cpudata->perf);
>>   	int ret;
>>   
>> +	if (amd_pstate_cas)
>> +		amd_pstate_refresh_cpu_capacity(NULL, cpudata->cpu);
>> +
> 
> And this is needed only if the CPU with the reference frequency is
> going offline.
> 
>>   	/*
>>   	 * Reset CPPC_REQ MSR to the BIOS value, this will allow us to retain the BIOS specified
>>   	 * min_perf value across kexec reboots. If this CPU is just onlined normally after this, the
>> @@ -2431,8 +2594,10 @@ static int __init amd_pstate_init(void)
>>   			return ret;
>>   	}
>>   
>> -	if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
>> -	    IS_ENABLED(CONFIG_AMD_HFI))
>> +	amd_pstate_init_cas();
> 
> Any reason to do this before register? Since you have to do a
> for_each_online_cpu(), you can allow amd_pstate_register_driver()
> to initialize the cpudata->max_freq and aggregate the reference
> freq there since it is serialized and set the capacities after.
> 
It was kept based on internal review feedback. However, with the recent 
changes, I agree with your points and will update this in the next patch 
revision.

> That way, the logic in amd_pstate_update_ref() is much shorter and
> you don't need to duplicate the "max_freq" logic.
> 
>> +
>> +	if ((cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
>> +	     IS_ENABLED(CONFIG_AMD_HFI)) || amd_pstate_cas)
>>   		amd_pstate_prefcore = false;
>>   
>>   	ret = amd_pstate_register_driver(cppc_state);
>> @@ -2441,6 +2606,10 @@ static int __init amd_pstate_init(void)
>>   		return ret;
>>   	}
>>   
>> +	/* Per-CPU capacities are set during registration; rebuild domains once. */
>> +	if (amd_pstate_cas)
>> +		rebuild_sched_domains();
>> +
>>   	dev_root = bus_get_dev_root(&cpu_subsys);
>>   	if (dev_root) {
>>   		ret = sysfs_create_group(&dev_root->kobj, &amd_pstate_global_attr_group);
>> @@ -2481,8 +2650,17 @@ static int __init amd_prefcore_param(char *str)
>>   	return 0;
>>   }
>>   
>> +static int __init amd_cas_param(char *str)
>> +{
>> +	if (!strcmp(str, "disable"))
>> +		amd_pstate_cas = false;
>> +
>> +	return 0;
>> +}
>> +
>>   early_param("amd_pstate", amd_pstate_param);
>>   early_param("amd_prefcore", amd_prefcore_param);
>> +early_param("amd_cas", amd_cas_param);
>>   
>>   MODULE_AUTHOR("Huang Rui <ray.huang@amd.com>");
>>   MODULE_DESCRIPTION("AMD Processor P-state Frequency Driver");
> 

