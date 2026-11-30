Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010996;
	b=45F+VNF5J459eHwJah7l+whEseeFYfUuGWDK4B6jXcHWcK02I0v1rVlTDPmjwTITp8ZD
	 BrVR8MOsN23rk2wmI/UN2RRj3z3wKFyv3DnEptR6rLIw9BWGYYg+IKL8AyWn5MDEocsQt
	 v8Z+PUnXUALKJdRcQDsI9jfCdVeMmXP3vnvcsWE2elaj3Yt/ZwXGI+GdU10ku3Uzv6Pq/
	 GYJVQ5pQ0n4LqaLDZWFYjSUufdmTBygGWTuegT/5h917dd9iD3j2GVfMmvGPExt14fuxv
	 1O91SBF+97wEP3jmlA520vUtJBTjy953No/Fw4tsI4ErHk25QjTQ14/KUqPFgQ0GJZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010996;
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
	b=MUrcJkFhMfI45M+4YZUVggkNykd1rlJ+RHjtZoKJxVBk68/a6J1ATPBN33NZo6liizzo
	 9YWtWFRQaHmfG2/oGXjNMOwdJszLOMAhVibuMzBZDosyFWOenr0WdAm8sYDNK3WYBm4S8
	 c8tiR6RdlpRVyvEfF+RFcRqY9zeUTybxNnblfbofJn+SV1W6F5OkElvE/jhc8HiDuX+Uc
	 kAhu3M50tcPdXxXJ7XJg4JfG6AVrrw8DtYFUxfA1EFwts8ABUm/qgo4uxf/aDQUjTSbm+
	 9bwLpu8LQ2hUDKgRlxdEFpJTVkFoDdYqpVFpnkwQS1+o/jDzI0tnJ/AFkFNMJsCYcqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rMp9C7fe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011017.outbound.protection.outlook.com [40.93.194.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF102606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF102606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rMp9C7fe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/ADObrdyiHN84mlxfnKCEta0PTcfwnj0ni1kU+oqIwL5ZD6/MH4HYXvQzqthb99eBU/TLHTx9KzrFXnQj5yZ2wNiPMllsDrqUSHSjR0XTJHqPLPrL6SlRfmyzzcrDzPcXOT9EGZ51CxZs9BKGym1LaPZlKGW9nhYJVG+phWWT0WCLg8gzB4/c144HtNQv8x8VdD5pGlnJ8dsYTHYKDlB5j0ZAUUQiOXA8j4yb201D/z/BsEfBZak4y0qjzwy93NzOeJQFogPkoF99r/JSx5dSn2LvX68rsu1bVNy+s9VoM2rjn/XMNyjcM72+P+X+kdnAUTw5RT1OCqID01MLas2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aEq1X/BrtINGQFX/qFT34Lr29Is4jnykzMnUWdO1lVg=;
 b=iOq154osHagemOLnNOqYBbse4toIZD5g/QZH8bWzLwvNDqpoJEhX878SA/gHq3RtUdBLy8lSjneuU0+xs3YrikfeseYA1AuI372HM2M3Eb5GBgNw0UPyD3Zs/aNsmH+WseCVZtdz2xepRdtsoFtpui0YXNdKBMCuz9+4DbZj0Y5WrOsTn+gYla+t2sZfCYeBH2Qb6waqPlkdKoNlI3R0AUexTTXGNcOazq2SZavGcoZIEgySUsjIWoobN1uv2oAkDARFXLRO98tvgu8fLkeoIKIZMcVz97YIozrD5bNFXGYUkY3uMfq2D9XN0/z1Z8LXX8wZrvLDEMndUoG/ZR+tFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aEq1X/BrtINGQFX/qFT34Lr29Is4jnykzMnUWdO1lVg=;
 b=rMp9C7feIbiqJ0vT2YioVk4ZGdFo2XpiKJ4quErEaqCsh2EdWLwnEkx2BVIJ8sryAbdUq85ocKt7M2oqfq+I2wr2N98mf6GGhORHdjZEmKf5c0kXJmYvElSLzBDCHfM7TcSguae6syahhW+mxZLa4NBfs4qcpt30d8ZwwAaqjHU=
Received: from SA9PR13CA0044.namprd13.prod.outlook.com (2603:10b6:806:22::19)
 by SA1PR12MB5671.namprd12.prod.outlook.com (2603:10b6:806:23b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:56:31 +0000
Received: from SN1PEPF000397B4.namprd05.prod.outlook.com
 (2603:10b6:806:22:cafe::9a) by SA9PR13CA0044.outlook.office365.com
 (2603:10b6:806:22::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.4 via Frontend Transport; Mon, 30
 Nov 2026 03:56:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SN1PEPF000397B4.mail.protection.outlook.com (10.167.248.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:56:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 21:56:30 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 21:56:29 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 21:56:28 -0600
Message-ID: <ef80ae58-69c7-44b2-a515-4cfeced52a6d@amd.com>
Date: Mon, 30 Nov 2026 09:26:27 +0530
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
X-MS-TrafficTypeDiagnostic: SN1PEPF000397B4:EE_|SA1PR12MB5671:EE_
X-MS-Office365-Filtering-Correlation-Id: 210a3fac-cf80-4517-82a8-08df4e95eabd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021135927099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZsfU8PY21DyFHxwVGW6y8urvUJoUkf5nfespyEK1A48G7FFCS6lckodCU/3zXkO6NTLOD8hEJPd5uKATmujLXPh/Km997VKDlu9s0jSeus/7UtSnwyIKYedEmeKOYg3w9ErgqeM45MN7iAv8YNwxjTa6TgZ3x52gp7N/wqpO63oQtW6so5lC/YaUdB4DOzxKl8QKYWvu7DYCLdZ4LdnnnWFGXY1XKF5BL9jpbfLvln1oRRtciZkSSmI6V3VtF0+7xKVlh3o7jLiyJUG0GwJcKYDYCmCBK01cGwPzBiXBidU63pV/yrh5upIg3WtlyvsO2EwuYIShkruOq3qwM+r86PizhEij9Fo4h3aCDh1s8DtdDk8th3+A5iFxwUuVS4zweTiugbMgtAEvrJGNZt+VdwarKiCdla49O13UBT0DYVfbleyTbVSXNjSeJzzmxUxff3HQ9HvExfn2aCvZwdqUB7laKAG3dzXnpjt9JnnrJUnNRM6JFLgYOOYWP3QWEw3ZIE6FYtkOqoDLICtYuWrQNVwYIBzxrz5kJKRI1l4PZrI8ji6auaovCletmM1DPVUaAFSIsWMsaH4eZe+kZdF2JhMML0E91HpOcBxWoAUC3eQCZhMa+QiVxZVAXdFCVYYO3W4X024c0RquN4fhHZ35gPZ3BetN8ztWWaW0YZhAKXaJWyd7aKP5RXdEJ0lTLmgCxyUc2cFQadgwpfgvW1VErA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021135927099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vvW2NvNbL5ZT82fGTlWo/48dxNgTeBEMjNv/Do6JbT44rWCxH1vqvhKkrXzt5Pi7qxRiSi9RGB8FPZpY7GH3zasAL6VkMD+bmhcL1Bnp8U5dFDH17Ne/7Vci3zamrF8cnFUttMM319CsEcJsIMPCEkhk9WhMqUAbjMGYmSLBtlLryVJAYb7piEoky7w0YjBe/eOe/iEXGKGSmWKMi8/kHiLYOAttKapZ+SkOAvdKyJ+iGUNJJ0VnkV5qwhseCwnwl3STH8EUr+gSBGcFeffz4EeXU/66qD3azzQtBlr9gKTZH0oxJY2V0d7LRUGy0xlaih9DkgP9X8XVd7rWNrL6qkb/NXiyn2fjHeFbbkKRIfyF9OjrmmxCHHUT7bWgPcxvXcXoX1uIbJI3KGFKsNfxc6/OPPoyoshp6mCHH6zH+0zHO2C/e8dG45wRCJDx0gel
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:56:30.4617
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 210a3fac-cf80-4517-82a8-08df4e95eabd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SN1PEPF000397B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5671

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

