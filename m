Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012486;
	b=1HC0TBpp7R38bKGyjiWi0SUIrHPhavfFEkJFLdJ1yjPblTZii1RKr9d+CV1xf0QWYfat
	 nqrijDkhpJ0EPcN8YxwSyCe5AhDamgdbiShclHfvSgOYnCKhqg4zyJndElergIXyYC9Jc
	 +esdZiVT6unx8hkeicndSNUHDXVQ8JkHoqhRHjDCSAgzd7LRn4EeMTk8R26jD3xA7Q3eE
	 hZu5ogR5i+qqN95XJAtw+KLgIR2BQPSmGe40Cr2zyXqORoGiqCT7ap+Fr1P7nr1ipcRU8
	 Dp1Hv7fWUy4KGWRtQlFmZuP2bvZE/XcNfVNlZ4e51d6NhJ2c7NCJeFIBuxYDZsbVxLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012486;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aEq1X/BrtINGQFX/qFT34Lr29Is4jnykzMnUWdO1lVg=;
	b=Hky0J+96U4AE8Vuy8ERB0vC8vSogLofygvu7+matOIvmTf0vx0r570EnPTl1H/M0CDi2
	 VdrEMtu6ENRLThBz4IqdFpb8V+8whaGMrXiL+d3vpFNUXySv95tlXCp2sMjg72VGytgUT
	 TObrHOfn9A2uy8FCrn1n1MFuW/vCSrZ9BdpIfJ3AspB9zOPLsoI6IK/ZVrVSwM7iUygXP
	 dTbn3y25EASoFE4zXbHPJljjgN5yqUNZDLFXMBAu7iFLAUbCQ/aGDKy1CILlP8A7H9e8t
	 lYQA7yomcU/ktxx+DJR1r1oVnEo9id62tMvnBTwrLjkYZGciCBm/4iJPN8bdNBAvgjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kAB08NGn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.29
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011029.outbound.protection.outlook.com [52.101.57.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF478606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 04:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF478606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kAB08NGn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gFribo4xn6ljfQXp0baYMznr9mtUsQaMhKWEnpNz/f43SHuMPT+a92YYGAK1zuuyoBiWAZp1rE8DpPkQp6j33f58pl7JcCJylw9Pe3hSPEM6nODD6HuUa4xbJ70I5jMSOoaUMkwFWagLI1kcziGozLAd7sGwX4DYxhmR5rsbuoDpsn91vxy+BF3Guv8jXnAP+RJCHbUZDc0Pf4Ye2IeQ0Ysrj7YEzJ7KCXIbYL5pfHz2CSSFIk/Ji+gHmApdcT/MIpZNlQBMtu1IovZFD5khQ+77OHuA/RATtPQZRJm4DHOjviPTtU/RXXWK+HP5OXLl3w1iON/o91svoc0dnuUB2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aEq1X/BrtINGQFX/qFT34Lr29Is4jnykzMnUWdO1lVg=;
 b=V32Ts63N4QjAui93+Y/txWwVMrVBX4Kkh959FrCMCvvDeuB/esWzTu9Jks16WmC/FBclUX3s1HEi7sNJ2JaUAwhzCYq5QNmOt01sPuWAqfGx+9beg2d0qJol++M1FyO8WQEEbhafyfVo1n3Bpcm7sMAr1SRHMta18mZI6DiM5JVAGL5m3Vhv4DeF35jQCM8i3CIGvFiN1A9/NTbDsvKsdOiQNEuINME5kGrx5KbKBscxBTUooTh700Bi//RsEzrGRQ11hWg4HkzHhaC/a3kfbaaCgeNjKwMcXokPY5YLA6XqbFJ7dDWRg+0ROrlNmyr+g0eCEYDilxWBfb9C/L83sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aEq1X/BrtINGQFX/qFT34Lr29Is4jnykzMnUWdO1lVg=;
 b=kAB08NGnALVUyUWz40hDNrKRtUkSXBEv6j2JjUxdj9ov6iBdBdpMRTDdNUebcDqzUnQ0U1KVSW9eMPkin+wViwMi+TWbCXiLiTRDuAaRli26+z0v5gUiEJJWwMNAY1wFYjOtz+pqX0CNULe+qdE6ZyN0cGvDt/wOfsHhqRDgn1o=
Received: from SJ2PR07CA0018.namprd07.prod.outlook.com (2603:10b6:a03:505::22)
 by SJ0PR12MB6686.namprd12.prod.outlook.com (2603:10b6:a03:479::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 04:21:22 +0000
Received: from SJ1PEPF0000231B.namprd03.prod.outlook.com
 (2603:10b6:a03:505:cafe::2c) by SJ2PR07CA0018.outlook.office365.com
 (2603:10b6:a03:505::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 04:21:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF0000231B.mail.protection.outlook.com (10.167.242.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 04:21:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 22:21:21 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 22:21:21 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 22:21:19 -0600
Message-ID: <53994074-3593-40c8-8db7-aa89b84900e1@amd.com>
Date: Mon, 30 Nov 2026 09:51:18 +0530
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] cpufreq: amd-pstate: Fix a batch of correctness
 bugs
To: Mario Limonciello <mario.limonciello@amd.com>
CC: <linux-pm@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>
References: <20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc3af08fa7-v2-0-2a0048f563c7@amd.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc3af08fa7-v2-0-2a0048f563c7@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF0000231B:EE_|SJ0PR12MB6686:EE_
X-MS-Office365-Filtering-Correlation-Id: f2b93d9c-9d94-4d18-bf6c-08df4e9963d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|22082099003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	1VNJWfgoaDJK6Hzn1uH0EZgtR6ZM6q+whwp/EKTZI+syKVQye17/xEIdtzp0Tpikd4w3qSSK9cUVqTRtsx7iRcBjUriZuNMz7G/PaSY6Apjklbs+jeyxuhqSYeW3V2w77xRgU8H1CSdNIxZ74JMIelfvmGbA3SZJ8RmMYpqMcTW4k8hjTKm+AL2nYS7YwxeCcGJTWR4F1AKmb2decmKpOH+P3/WaMYlVdmue+aDNrH+HF5UDeXD8KqZRi4Z9Wo6f9YuDIckudpHs4IhEWd0Mkga60j5zEaGpu/dP1Le+FcHKn0908CTD9t1I8rSf7AkI8nIeg1iyToIAHL8+Cfud0U+1+T+TSebhW7CWLX8XtMY8KaW560KgA153AzmZX7SyzwXgR/28hvN9uSR6Z801UD3HinJQmgv7BnwaTZtJ7iqFVaz44uxw8zSZ1PaVqR5kji94UPpvgr3QO7PaPhqe3kvaEoyHjsB3HrfsC8xYF1CADBQoG0FK3e/rfSFnO5xqFVhYJvKkp0ivr1Pk5pMCNikIwHdmoRY8gPrg6gy79tXsrS7y6tg819BpmfhrzadYdJJk1jG1P7RqM/OJamjGzc3rSPOJ7QyDLv+llkbdckoAvY4mxBfIKo8FjYP95ObeH7+M2lMb2o06/lbgtbNnFawCJwZEsna3urQ1UuCn2j8Mwcco/Iio7rNuar6o/EzO1s6kz6/d9f3XnrSQt99nQg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(22082099003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zIScSz31bfrQ4QLxHAkAigI+DJ5mWJ50hGy2KEG5PS2fQSEIcWgVNjJKLTnSg+iKImxUB5YKQybNFkeE+NOFq2ISFxPzoAGr5X+rc/UxhTqh9dHCTaoiSV14HCnRXPM/mHxMnG0wLGJmKOF3HeijIQuwGjhgld4Oa7kvRbLrWIrqI/EkH74/DymbLVHj+tz9X8VwpzRrV0NoBxbZ378LXRSxpE7t4UcJgMQnq6QYI/0t5NG+Bm2oedTgJsYwBP5Rw7/18Cgs8xik999IhpcDCUBXA+oz0KkjyByTMNGqCKbRVLFJLLHuNAy+w5ClXwKftubD6U9+32e/5HvCgG0OU2xeGSF6X2TYpIguLTwRAXH5qrsF8cka5IK6MIn3YkysbUOp+oUIibomJrestQadmagP/nwqm0Mu5CFyoZnOYPnnRAth1RsMqRPnK6WYKRcg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:21:22.0409
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2b93d9c-9d94-4d18-bf6c-08df4e9963d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF0000231B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6686

Hello Mario,

On 11/18/2026 8:57 AM, Mario Limonciello wrote:
> This series fixes six independent bugs in the amd-pstate cpufreq driver
> and its unit test module. They were reported by automated code review
> and each is fixed in its own patch:
> 
>  - amd_prefcore_param() dereferenced a NULL string when "amd_prefcore"
>    was passed on the kernel command line without a value, panicking
>    early in boot.
>  - shmem_get_epp() applied the bits 31:24 mask to the unshifted 8-bit
>    value returned by cppc_get_epp_perf(), so it always returned 0 on
>    shared-memory CPPC systems and the firmware default EPP was lost.
>  - amd_pstate_init_freq() passed the quirk lowest_freq (MHz) to
>    freq_to_perf() together with a nominal_freq in kHz, which produced a
>    bogus lowest_perf.
>  - get_mode_idx_from_str() matched any prefix of a mode name, so writing
>    e.g. "undefi" to the status sysfs file was silently accepted instead
>    of returning -EINVAL.
>  - amd_pstate_ut_epp() leaked a platform profile device and left the
>    EPP state modified when dynamic EPP was originally disabled.
>  - amd_pstate_update_min_max_limit() read policy->min/max multiple times
>    without holding policy->rwsem, so the programmed perf limits could
>    disagree with the cached limit frequencies.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

I gave this a spin when it came out but forgot to update! Feel free to
include:

Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>

-- 
Thanks and Regards,
Prateek

