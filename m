Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798005259;
	b=m4wSntpSIAi4nvynYqNRU3Y/DW/n/El7gGW+KfpEDt7g85QUkwr5LdYNBdYTJdEafTER
	 rWRUK/Hbs/af30DSTVShvSv4UAPR85F65+2hNJW4VL8VrU4Dn2LGoa96TwJWEyZQglJNb
	 /xp+2TM+ZtwStkgUa+W5zw0aFJWUwRKfMuh1qWpqZcadyYKLfyBtfF/Du9QxMMSgj8EtL
	 p7rk5ees/OvwZOKJHnKkLQ0vMj3PFvs1uWgJz23Wb1DYdeqAMivpsNhohLmFaOK22Rey8
	 YC+XY21SVfjT3wztj8eKJ3lPlGTLGVkVZtM7JLSAW1/bn1ucJ8BiWw6E9vu5ouwFfnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005259;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=LV1+BblusBlvRfhNI9eRf5+9XH2hl9mD/Zo0Mx35UuI=;
	b=xMdJ9Dl+vOjezbZFEtPZ2nSd6dYPBw7QIUvPz5WCwZ7FW+IkCfiXtO2+xIxUOFdSBJsG
	 gnOB/PGJLK1dEBnhOC5hlFjolqIp0V94roW7Sf97L5VswAJAqw0O3AfdpkjEdHxT4kaxL
	 UD5Bhmjaf/2Nv7jPokxM5whPVRF57PfJiOG9uI2dxn8L8kEBH7FmcI49wz1QIJCvA9iq0
	 wGrKiBCs+TnmFzfXfF9DOht15yI6OsVGsuTtc/4NlIGHcvZhS0VOvZxfNms5uDMT++SkA
	 V05NyLGIgt7gr816yK3xtvyrYgUkT/RZ+xv0vQhA8m1jNrn36tYDWtQJKLwLf6ByUcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y2FdIfLz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E35F606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 05:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E35F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y2FdIfLz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r62O2yNxbjyLsipKwB65X3lpuR9UGiL065r28KL0BbjlJ4+4eedvLWFhuWcU9OzT+ny2ykqtOel+ZhS188C6b8eea6ACxKkeIGOz0ZaLsKBvMNYvh1nqbNuW1A9fupdjKRMdlo04UPf+4VY+qzWAjnqVTFEOx2oSbhAHyUfySB2a8mdcGF9tshznO6DtPeOPc+wXvBVlYs0nJudLe1f4mHmY3EwG40CKgloxSdkIU75pY+MWDsB7OtEnJJmXFwoNVC4wYKue3zvYZrINPw4SUnHbbU5HYqf4F2aHCC8ZWc43VpYXYDh6sYyYwnxRmNbKR4IjUvC7B4RmUaounuiOTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LV1+BblusBlvRfhNI9eRf5+9XH2hl9mD/Zo0Mx35UuI=;
 b=S6v6gi8jfj1RdYTvsc+l6YwTI6A8AigkGQG2wqx3uI2jDPD6+UIkGyZcVkMo09pBLlPlynGDOMbLXBfiWdgCr50t5XfGsAx6OZw9EVbkIFMAX4Guwe0Do6rdRYoFDdiWg9L2CVc7GPJlnphY/v5fc0mfg1G9Y9IgyVwBM2VdfhqX8b5bF7idvTyRURT1joeSaIUs2QmFw5eQ7IMxS9Uo0qjuo3UTdXk6Px4RvJg688JoEp3pdqo3eec+JPXdzxOtyK1+60ng2+49YCX+dLE6n0+G3VP5nLBPZMJgPG+rVjIit9pUrXaj2aBFEllIMrnuzoXk6/5nR2LY7gm68KyX7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LV1+BblusBlvRfhNI9eRf5+9XH2hl9mD/Zo0Mx35UuI=;
 b=y2FdIfLzzayR3LTQvkVs6dSP3oeFcVsy/4HrVenybIwHlI0ispEYMpKO1sNpEhhMPlgFpjbn7qfaa7wqzAznqh4hG2VTZ7qdVc1lrB4h48/ftvBaESBU3R4pq+VtLFVb01GQ6zoPthI07yicruZWYRmHD5mUkeVKDNgNG3r6kXI=
Received: from CH0PR03CA0440.namprd03.prod.outlook.com (2603:10b6:610:10e::29)
 by BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 05:54:15 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::7f) by CH0PR03CA0440.outlook.office365.com
 (2603:10b6:610:10e::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 05:54:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166BE.mail.protection.outlook.com (10.167.252.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 05:54:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 23:54:14 -0600
Received: from [10.85.37.185] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 23:54:12 -0600
Message-ID: <05d99a43-6dd7-46ac-a2c3-430138170793@amd.com>
Date: Wed, 23 Dec 2026 11:24:11 +0530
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
Subject: Re: [RFC] x86/amd, amd-pstate: early per-CCD CPPC ceilings verified
 on Ryzen 9 9900X
To: Jose Noya <jnptrazo@gmail.com>, <linux-pm@vger.kernel.org>,
	<ray.huang@amd.com>, <mario.limonciello@amd.com>, <perry.yuan@amd.com>
References: <CANKUcVR4BrJt_oc2pE2s1xjx5zUi8SJhPiZLXBY1YpsySE+WbQ@mail.gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CANKUcVR4BrJt_oc2pE2s1xjx5zUi8SJhPiZLXBY1YpsySE+WbQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|BY5PR12MB4243:EE_
X-MS-Office365-Filtering-Correlation-Id: 74dce950-ab5d-41bb-38c7-08df60b92ccb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|22082099003|18002099003|261026140227099003|10067099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261009223027099003|261021135927099003|261026121527099003|261022105027099003|261022075727099003|261022115727099003|261022113327099003|6133799003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	yBOJoKmb4cyP/ZC5tRi3nmaX8USt9/HUwvHGbsPuMugr2YNtpodNYvJFef99uJm+xy4pr34empIavXYiUtnFJZXRog5O/34kvqDu0yp8fGVZjNQrDN5seXOOTFroTEs5oMo2e1DLM8cCZuTSNlVzjWPKVIP8a7ZW1vPbPWEvCUPdujfPQyiKJChxMdaAuR5XjLoTwF71r0bcou0koeZH4VzF/DaTxAhbhBgd40Ide6iwn/1Hl9RWZGgiAVqlSWaeC6CrMpNQU8GH+AzBzBD/gtxhUlTUoE+xv6skzFHNfHrq51+vjqmpnOmnhoGYiBpY+nX9o/cFapesKZRRd0dywbXpjBcW98L1xMcZyGkoh7OnftX6ZQYKrPdvoobiuWxwKOUPoDp/abSPTLIVlZsrn+8d8qGHQlEsHxtU1OeZB6lRrb+b2ExmkeysucesgmvOI0MAnEMC5k5dhMZEdI8qSXiem/04ednGAMDGXQWeatwkKZH8TYVpu6Sa9OxQq73w7ohd2Jt+9/3ZjA5Yk1pYQ2DwCdcnO7Rswhp31Ms2YS7SXCh9vue37zqhDFePS1nQOmMvXrETnlvJoAculz/lJdWwlZmPRS9e0SkJo8viQDAujCnRKimv2/s31jraBWfWDESUxlVpYKR435I6mETlydS7TOaWppohB1IETkxaOdNfSzecoV+vcUNhNjVcqzc3AyDByT2LXU3rH+RHKtfE6w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(22082099003)(18002099003)(261026140227099003)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021135927099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022115727099003)(261022113327099003)(6133799003)(5023799004)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+kSm/mc96RDr+Tr/902wR8JWoAu7wraU3fLkaSfi9SvUnpHxGv7fl9LSep4sEFzOCkeNOBngoLok6mXTlwfJcvchpmO4xbHuM3ydIkKpFJrbpUqfrnQNaHQLbfNorVu3alh3nsK1LpyAbkS0G9ZmEHKIHLRmTq+kgDLlJmQnlYmGGLQfCVCuSr7lwh2/17qxHho38XC431R/Ho0J1WIlEoiihTbpkMYxgStRzS7LroseYhj8HmDHJzqehjqP+LkA5qu4C+ho2/Nw4VHdTdLKZNLpyiP+1mUdIu205lOBia8MwTjePalQ2/WQpN4qU1D+R76BrZcrbd5tdAyjSvCj2eQ2qQcjcSMKdcs6GbxbfkYIDeypO4IE3nAND5aus+raX6EXQAZX1QXk1llwNea0MxpHHTlsLPJpXhvW7yzP+4AND/DBA8Q3oN4bZLpMPUyk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:54:14.6077
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 74dce950-ab5d-41bb-38c7-08df60b92ccb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243

Hello Jose,

On 12/22/2026 7:00 PM, Jose Noya wrote:
> Hello AMD P-State and Linux power management maintainers,
> 
> Following up on my earlier report about the ASUS Per-Core Boost Clock
> Limit settings appearing ineffective under Linux, I have a working
> kernel-side proof of concept to share for review.
> 
> Hardware: Ryzen 9 9900X (Granite Ridge, two six-core CCDs), ASUS ROG
> STRIX X870-F GAMING WIFI, BIOS 2503, AGESA 1.3.0.1d. The firmware
> limits were configured as 5350 MHz on CCD0 and 5300 MHz on CCD1. A
> global FMAX works on this same CPU under Linux at elevated
> asynchronous eCLK, but the per-CCD/per-core BIOS limits are the
> problematic case. My earlier Ryzen 5 9600X on the same board also
> worked with a global boost override.
> 
> The attached experimental patch was developed with AI assistance
> against Debian's linux-source-7.3 version 7.3.9-1. It adds the opt-in
> early parameter:
> 
>     amd_pstate=active amd_cppc_boot_caps=156,155 initramfs_async=0
> 
> The BSP applies its CPPC ceiling during early parameter parsing, the
> APs apply theirs during CPU identification, and the MSR-based
> amd-pstate driver retains those limits in its CPUFreq policies and
> performance requests. The patch preserves preferred-core rankings and
> does not change Curve Optimizer or SMU tuning settings. The values are
> relative CPPC performance levels (not MHz), corresponding to nominal
> CPUFreq maxima of 5320930 and 5286821 kHz on this machine.
> 
> I have now booted the patched kernel repeatedly at 104.1 MHz
> asynchronous eCLK via GRUB, with no custom EFI CPPC programming or
> initramfs wrapper, and am using it normally. The complete kernel and
> 4224 modules built successfully, and checkpatch reported no errors or
> warnings.

So overclocking + undervolting crashes but if you set a specific CPPC
setting early in the boot, it runs fine - did I understand that right?

> Measured results:
> - The kernel log records all 24 CPPC requests before the line 'Trying
> to unpack rootfs image as initramfs...'.
> - CPU MSR readback confirms CCD0: 12 threads at max_perf=156; CCD1: 12
> threads at max_perf=155. CPPC is enabled on all threads and amd-pstate
> remains active.
> - Refined TSC calibration: 4580.365 MHz (104.1 MHz eCLK).
> - stress-ng --cpu 24 --cpu-method matrixprod --timeout 15s
> --metrics-brief --verify: 24 passing workers, 0 failures.
> - CCD0 mean frequency 5527.1 MHz, maximum 5540.0 MHz, maximum
> temperature 55.625 C.
> - CCD1 mean frequency 5472.0 MHz, maximum 5483.7 MHz, maximum
> temperature 50.125 C.
> 
> These are short functional measurements on a single system, rather
> than a general stability certification. Synchronous initramfs
> unpacking is still enabled for comparability with the prior EFI
> experiment.
> 
> The attached RFC is a hardware-specific diagnostic prototype, not a
> proposal to merge the exact implementation unchanged. The early
> topology mapping and panic-on-verification-failure are deliberately
> scoped to the tested platform, and the patch does not recover the
> proprietary BIOS FMAX values. It has not yet been tested on vanilla
> mainline or other processor models. I hope the result can help
> identify an appropriate supported implementation, ideally honoring a
> documented firmware-provided limit or otherwise providing an opt-in
> early ceiling.
> 
> Would you be willing to review the approach and advise whether this
> could be generalized upstream, or whether AMD's firmware exposes a
> suitable interface for reading the BIOS per-core frequency ceilings? I
> can provide the raw UEFI captures, CPPC MSR dumps and kernel logs if
> helpful.

So I'm reading that patch and it just looks like you are limiting the
max_perf on CCD1 which means although you've booted with an overclock,
you are requesting the firmware to not go pedal to the metal on the
second CCD?

I'm having a hard time understanding what is the end goal here? Is it
you want to boot with a specific BIOS setting which otherwise crashes
since the power budget is breached + bad things happen and you are
trying to work around that by only letting a subset of CPUs go to the
overclock limits and keeping others at a slightly lower frequency?

That situation is insanely hard to codify generally in the driver and
I'm pretty sure x86 folks would not like to fiddle around the CPPC
settings like that so early into the boot.

-- 
Thanks and Regards,
Prateek

