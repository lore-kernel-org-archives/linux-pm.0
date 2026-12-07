Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796614798;
	b=bkGWShouOqhh7xX+759uH13CA7JiJbHEa87s85GKZWHtMqe0pXeYOTvLt1RCXJW23CGM
	 amSyd2i7DWDOZInFulL/jYTKBYbZrZCG89iA8RfEaNOxM4M2Iv6HzkzJmy3IDulmSdnUr
	 Pa7omi1rrxHmMX9p672bpZ2wn1/ePEyB2Kv18+HJHxYhZtAiMYzPPqHQne6W+DgjdjAI1
	 GhjKPm9WIP3dsHYnym1TiNcXWERoAI9UYqXzBEh8Qa2JZGaSUcpYdbCaHEBBd52p28rwg
	 qgxIi6ALLb/Fck8L9qtay3ciLW61X6PiTpl5Z6kR2aKptrUAZIXYPw4/ljecWYfd2Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614798;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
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
	bh=1j8oGJbCYr0pJLR0fr1Nj8p71LVz0wziIuxSWjfw5pw=;
	b=45XbZaClF6SFfcH4ABkyNgdJEDPui5vPVqz/PjJssg/SuQbJtZYjUFKszS0cZmughFib
	 ChwAGv3KiyGRdob50SnQZmHGDSJCYBYZYJqR2Pf8veGbuaqXzmuIMm/0WtQ70WdA8aUO1
	 IUPofJgFcZh2UBVGaiegG+L4grKS9R3CyldB7k4/fsCp2ZV1NV9BMzrFgZolbcgw4kwT2
	 LVfIeGpqgGInG7M6WrEiH966VHFFaTZ0xU3AyWjTTTUsxUkl8/eSEqHEiQH1XNDdxj1fS
	 EsUra8OyqpGm0oW0+AjNU/wUDJpQQMUMlLx3Xv+AjQJ8rrHyGh5EOzP/Gkn/LyRmaUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fzXi6qD0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDFF606A31D;
	Mon,  7 Dec 2026 03:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fzXi6qD0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIqL6Qf4nBRfZtxre4Mi6I1MwcqWl12jClSYuIbx2/kwTPGvmYk8PUZYPAcAoG/btWF3yYL18pOD0gG4lApKLR6VGMg97s3iJbdaiq98v/xHWbKJjxdfftlpm/qazLNIpdECfSOrTnhAmWuCMbJR2h6K8HOV6qvFp+7mi03MOof6rwaIyJga3AG/DI/wpjue9EwSqYNnUBvzFTQdSpzbGSDqd8tSl7dOtYnvReo6zhnF8YfWYcBQ96pFKkIpNRsAAxtmBgTkOyI4B9sSSGD1SX6+KqVx/mw4L48xs8lAaRQQQcJK38toRIr8hPsiqKp1M+efFr65UGuRJUnycQKQ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1j8oGJbCYr0pJLR0fr1Nj8p71LVz0wziIuxSWjfw5pw=;
 b=KE4GzCicd938HOCVp7xPbjUQt1iTDXhKMNDhTBl5IljLeX4124PgDmavEDP9ZOih95fpUVaQDUhlfgKYcdXcyuXJs/El7XJYJq1CQJbKPaDkoWmiuhUBUWt6cQ3fGbSsDUbIpPZQsUPphF/mRbnODx6rYE3kqb0np6JWtzv8ybLBXkN1GWggRp38z+qfcmxhjXUknb4YiRmsSzXlbivqxD+ZDqiC5kXMzVBhJHPCGhPamQVtfcvAMre0UHjHkrO+VFe+l5+1x+Lu8/mgIHB56V/uCrDi7+TOVrn5ZUd5TErZAyme3KNZJjjudKfHFEDIS8rXzu/FOb5my/7tTpuDOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1j8oGJbCYr0pJLR0fr1Nj8p71LVz0wziIuxSWjfw5pw=;
 b=fzXi6qD0IkXezSz/aS6m3YtzZ2i0qeJ1Wm1apmNpBkPVrDO1DKVVWDuYdl+pY0alT7ofnbhtcvzRkAHWekXJ0P8juOKWf5S88jC7htX5Flcs84Dtqa3GS05ZvYl3sXKc15zAqTmmyKiiyzyXhutNQDeFLB6dmvCLDb62QGJmuXw=
Received: from CY5P221CA0134.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:1f::20)
 by CH2PR12MB4197.namprd12.prod.outlook.com (2603:10b6:610:ab::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 7 Dec
 2026 03:39:50 +0000
Received: from MWH0EPF000D8950.namprd05.prod.outlook.com
 (2603:10b6:930:1f:cafe::82) by CY5P221CA0134.outlook.office365.com
 (2603:10b6:930:1f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 03:39:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000D8950.mail.protection.outlook.com (10.167.249.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 03:39:50 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 21:39:49 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 21:39:49 -0600
Received: from [10.136.32.174] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 21:39:42 -0600
Message-ID: <84067ad5-9751-4439-8f97-e031396e4267@amd.com>
Date: Mon, 7 Dec 2026 09:09:36 +0530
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
Subject: Re: [PATCH v3 2/3] cpufreq: amd-pstate: Set asymmetric CPU capacity
 on hybrid platforms
To: Vishal Badole <Vishal.Badole@amd.com>, <ray.huang@amd.com>,
	<mario.limonciello@amd.com>, <rafael@kernel.org>, <viresh.kumar@linaro.org>,
	<perry.yuan@amd.com>, <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <lenb@kernel.org>,
	<peterz@infradead.org>, <ricardo.neri-calderon@linux.intel.com>,
	<x86@kernel.org>, <platform-driver-x86@vger.kernel.org>,
	<linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-acpi@vger.kernel.org>
References: <20261204132715.1668516-1-Vishal.Badole@amd.com>
 <20261204132715.1668516-3-Vishal.Badole@amd.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261204132715.1668516-3-Vishal.Badole@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8950:EE_|CH2PR12MB4197:EE_
X-MS-Office365-Filtering-Correlation-Id: e4954723-18a6-4197-62d1-08df5413bf62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|7416014|36860700016|376014|23010399003|4143699003|6133799003|18002099003|261009223027099003|22082099003|921020|10067099003|56012099006|261026121527099003|261022075727099003|11063799006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261102130727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ZTBkIYHJoHHqNgfhrYSEWGx1HxdxtCHjPWc/SqBU6so/t/csCRrbNBX2BAzEbaj75/B3wtwaiZdJeUC+NoobBnUCvYn79xvQemT4lbY2gKqwh4qeEjIFpJBOOLfDwOd8SnNudl2y/hammCaEsK5gThNarzMpnX/hEnAgceQzKNZg7/ASHcwcu2nPR2omuHtfxGPBTrWuyzEx70BT3jIR0/iBRgHIo/MS2B2g8dxoMlaSjhLdcLIDc1Km296IiE8tv+A4y0e+MiMyZfQ7LOdTvcZMCQBWAYT8BZqiS0TOIdOccUhgnHW+FXZaulZqVMYYS4JD57HIltgjsh6zZ4rOenG0wmmrJHR94+0eFVLrq9eqVgM40l1udzzac7kw7UINZqLR2S8EnnueLw4u6mtuAMTO1ahP6H1SDslIIqQQO9nYywso7J35Ex3RL/+Lwfin4t9/OL6o3qzvP6c8nJfOOypu10AfkOorhZg8R7D4YjExGt8Hj0aZexo4zbVw4ex1nphcGdtTmcvDpVBXPAnhzwu7KJtvQdIecJ3s1oxmo82OzQv0+TPw88csFDI4dIGSB/oq7DY1gIOiutcJ6XJS5BhfV7GaS6ISfBXGVyR6rmjP4DUZpXVIQvqZ/8+pYhjGvxY38HqoY+tp2x168FyNXSz9CGDpFnsvhQJcTGnBUM0cUJVOZpDtUuOFwufCUE3mLUlgmoS2HtKmEIjGRzwU6afExY+Mlq5f7UT4CqCx/EKwujMaExxBvOQl++pSje/+
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(36860700016)(376014)(23010399003)(4143699003)(6133799003)(18002099003)(261009223027099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(11063799006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261102130727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WgyP9uf0V5cztm4sJ8oX7je/gPxNydR6knR1nXYvqPphP5XZSX52ZGS6vsJ3u1x5Q6L/TazffSKTFCwVIVRjme91yp6lXapjyNiXCg3pFZWbmQ/I4NiKC16NKAEDKMYflTbSS1YEJ631phmKFpOL4vXKabZsjchTKf7+qlldkTYZUx3vP1WHa4f5Q1Y3abDslFhfG+wjB82iH0Lq2MSQ8PHaVR+XYpqqnUfuw+Ys0evKeCeNNt91wBj17N0oY8il0U67FDUaYOPGVfjBJFi6+ZURvso7IXg9fA4f/sNd0BDoNDbD+hRLf74zJs6hyv+Su3XNv/ODK2rJWA0Yqr4Gi8vVVqHGRY2UgdLdacWVXQReLJgud4ioIca5Vz86gjbQEERXiQlC8AzEMnpk/zXaMfkva5lQzbenuSBZj/u//izx/56n/C0RNcgCFe39RjKk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:39:50.0588
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4954723-18a6-4197-62d1-08df5413bf62
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8950.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4197

Hello Vishal,

On 12/4/2026 6:57 PM, Vishal Badole wrote:
> diff --git a/arch/x86/include/asm/topology.h b/arch/x86/include/asm/topology.h
> index 1825691af9410..ddcd550e25846 100644
> --- a/arch/x86/include/asm/topology.h
> +++ b/arch/x86/include/asm/topology.h
> @@ -264,6 +264,12 @@ void x86_pci_root_bus_resources(int bus, struct list_head *resources);
>  
>  extern bool x86_topology_update;
>  
> +static inline void arch_mark_cpu_topology_changed(void)

This is only used by x86 so it can be renamed to something like
sched_set_topology_updated() instead of having an arch_ prefix.

> +{
> +	if (IS_ENABLED(CONFIG_SMP))
> +		x86_topology_update = true;
> +}
> +
>  #ifdef CONFIG_SCHED_MC_PRIO
>  #include <asm/percpu.h>
>  #include <linux/cache.h>
> diff --git a/arch/x86/kernel/acpi/cppc.c b/arch/x86/kernel/acpi/cppc.c
> index 1c6bf56c3215b..15590e9da2dca 100644
> --- a/arch/x86/kernel/acpi/cppc.c
> +++ b/arch/x86/kernel/acpi/cppc.c
> @@ -248,8 +248,8 @@ int amd_get_effective_highest_perf(unsigned int cpu)
>  	if (ret < 0)
>  		return ret;
>  
> -	/* without preferred cores, return the highest perf register value */
> -	if (!prefcore)
> +	/* Reuse the cached value for homogeneous CPUs without preferred cores. */
> +	if (!prefcore && !cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
>  		return boost_numerator;
>  
>  	/*
> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index 3e0308f644778..366ba3802f3c8 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -39,10 +39,12 @@
>  #include <linux/power_supply.h>
>  #include <linux/static_call.h>
>  #include <linux/topology.h>
> +#include <linux/cpuset.h>
>  
>  #include <acpi/processor.h>
>  #include <acpi/cppc_acpi.h>
>  
> +#include <asm/amd/amd-pstate.h>
>  #include <asm/msr.h>
>  #include <asm/cpufeature.h>
>  #include <asm/cpu_device_id.h>
> @@ -86,6 +88,9 @@ static struct cpufreq_driver amd_pstate_driver;
>  static struct cpufreq_driver amd_pstate_epp_driver;
>  static int cppc_state = AMD_PSTATE_UNDEFINED;
>  static bool amd_pstate_prefcore = true;
> +static bool amd_pstate_cas = true;
> +static bool amd_pstate_cas_initialized;
> +static u32 amd_pstate_ref_freq_khz;
>  static struct quirk_entry *quirks;
>  
>  /*
> @@ -962,6 +967,142 @@ static void amd_pstate_init_prefcore(struct amd_cpudata *cpudata)
>  	sched_set_itmt_core_prio((int)READ_ONCE(cpudata->prefcore_ranking), cpudata->cpu);
>  }
>  
> +bool amd_pstate_cas_active(void)
> +{
> +	return READ_ONCE(amd_pstate_cas_initialized);

Why isn't "amd_pstate_cas" enough? I think the driver should just toggle
that flag disbale instead of having two very similar flag.

> +}
> +EXPORT_SYMBOL_GPL(amd_pstate_cas_active);
> +
> +static bool amd_pstate_update_ref(int offline_cpu)
> +{
> +	u32 ref_max_freq = 0, max_freq, nominal_freq;
> +	struct cppc_perf_caps perf_caps;
> +	int cpu, ret, highest_perf;
> +
> +	for_each_online_cpu(cpu) {
> +		if (cpu == offline_cpu)
> +			continue;
> +
> +		ret = amd_get_max_frequency(cpu);
> +		if (ret < 0) {
> +			pr_warn("Invalid maximum frequency (%d) on CPU%d\n", ret, cpu);
> +			return false;
> +		}
> +
> +		max_freq = (u32)ret * 1000;
> +		if (!max_freq) {
> +			ret = cppc_get_perf_caps(cpu, &perf_caps);
> +			if (ret)
> +				return false;
> +
> +			if (!perf_caps.nominal_freq) {
> +				pr_warn("Missing nominal frequency on CPU%d\n", cpu);
> +				return false;
> +			}
> +
> +			highest_perf = amd_get_effective_highest_perf(cpu);
> +			if (highest_perf <= 0) {
> +				pr_warn("Invalid highest performance (%d) on CPU%d\n",
> +					highest_perf, cpu);
> +				return false;
> +			}
> +
> +			nominal_freq = perf_caps.nominal_freq * 1000;
> +			max_freq = DIV_ROUND_UP_ULL((u64)nominal_freq * highest_perf,
> +						    perf_caps.nominal_perf);

Lots of duplication. Last comment has a way to reduce the size
of this function by getting this to do:

  for_each_online_cpu()
    amd_pstate_update_cpu_capacity()

instead of trying to find the reference frequency before the driver
registration.

> +		}
> +
> +		if (max_freq <= ref_max_freq)
> +			continue;
> +
> +		ref_max_freq = max_freq;
> +	}
> +
> +	if (!ref_max_freq) {
> +		pr_warn("No reference CPU available for capacity scaling\n");
> +		return false;
> +	}
> +
> +	amd_pstate_ref_freq_khz = ref_max_freq;
> +
> +	return true;
> +}
> +
> +static void __init amd_pstate_init_cas(void)
> +{
> +	if (!amd_pstate_cas)
> +		return;
> +
> +	amd_pstate_cas = false;
> +	if (!cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
> +		return;
> +
> +	if (!amd_pstate_update_ref(nr_cpu_ids))
> +		return;
> +
> +	amd_pstate_cas = arch_enable_hybrid_capacity_scale();
> +}
> +
> +static void amd_pstate_update_cpu_capacity(struct amd_cpudata *data)
> +{
> +	unsigned long max_freq = READ_ONCE(data->max_freq);
> +	int cpu = data->cpu;
> +
> +	arch_set_cpu_capacity(cpu, max_freq, amd_pstate_ref_freq_khz,
> +			      max_freq, amd_pstate_ref_freq_khz);
> +	topology_set_cpu_scale(cpu, arch_scale_cpu_capacity(cpu));
> +}
> +
> +static void __amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata, bool refresh)
> +{
> +	int cpu;
> +
> +	lockdep_assert_cpus_held();
> +	lockdep_assert_held(&sched_domains_mutex);

I'm still not seeing why you need the sched_domains_mutex.

partition_sched_domains() should always be called with the hotplug lock
held as per the comment above it so there should be no cpuset activity
going on at this point since cpus write lock is held.

> +
> +	if (cpudata) {
> +		u32 max_freq = READ_ONCE(cpudata->max_freq);
> +
> +		if (max_freq > amd_pstate_ref_freq_khz) {
> +			amd_pstate_ref_freq_khz = max_freq;
> +			refresh = true;
> +		}
> +	}
> +
> +	if (refresh) {
> +		for_each_online_cpu(cpu) {
> +			struct cpufreq_policy *policy;
> +
> +			if (cpudata && cpu == cpudata->cpu)
> +				continue;
> +
> +			policy = cpufreq_cpu_get_raw(cpu);
> +			if (policy && policy->driver_data)
> +				amd_pstate_update_cpu_capacity(policy->driver_data);
> +		}
> +	}
> +
> +	if (cpudata)
> +		amd_pstate_update_cpu_capacity(cpudata);
> +	WRITE_ONCE(amd_pstate_cas_initialized, true);
> +}
> +
> +static void amd_pstate_refresh_cpu_capacity(struct amd_cpudata *cpudata, int offline_cpu)
> +{
> +	guard(mutex)(&sched_domains_mutex);
> +
> +	if (amd_pstate_update_ref(offline_cpu))
> +		__amd_pstate_set_cpu_capacity(cpudata, true);
> +}
> +
> +static void amd_pstate_set_cpu_capacity(struct amd_cpudata *cpudata)
> +{
> +	guard(mutex)(&sched_domains_mutex);
> +
> +	__amd_pstate_set_cpu_capacity(cpudata, false);
> +	arch_mark_cpu_topology_changed();
> +}
> +
>  static void amd_pstate_update_limits(struct cpufreq_policy *policy)
>  {
>  	struct amd_cpudata *cpudata;
> @@ -1093,6 +1234,9 @@ static int amd_pstate_init_freq(struct amd_cpudata *cpudata)
>  			 bios_min_freq, cpudata->cpu);
>  	}
>  
> +	if (amd_pstate_cas)
> +		amd_pstate_set_cpu_capacity(cpudata);
> +
>  	return 0;
>  }
>  
> @@ -1203,6 +1347,7 @@ static void amd_pstate_cpu_exit(struct cpufreq_policy *policy)
>  	freq_qos_remove_request(&cpudata->req[0]);
>  	policy->fast_switch_possible = false;
>  	kfree(cpudata);
> +	policy->driver_data = NULL;
>  }
>  
>  static int amd_pstate_get_balanced_epp(struct cpufreq_policy *policy)
> @@ -1916,12 +2061,20 @@ static ssize_t prefcore_show(struct device *dev,
>  	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_prefcore));
>  }
>  
> +static ssize_t cas_show(struct device *dev,
> +			struct device_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n", str_enabled_disabled(amd_pstate_cas_active()));
> +}
> +
>  static DEVICE_ATTR_RW(status);
>  static DEVICE_ATTR_RO(prefcore);
> +static DEVICE_ATTR_RO(cas);
>  
>  static struct attribute *pstate_global_attributes[] = {
>  	&dev_attr_status.attr,
>  	&dev_attr_prefcore.attr,
> +	&dev_attr_cas.attr,
>  	NULL
>  };
>  
> @@ -2142,7 +2295,14 @@ static int amd_pstate_cpu_online(struct cpufreq_policy *policy)
>  		return ret;
>  
>  	cached_floor_perf = freq_to_perf(perf, cpudata->nominal_freq, cpudata->floor_freq);
> -	return amd_pstate_set_floor_perf(policy, cached_floor_perf);
> +	ret = amd_pstate_set_floor_perf(policy, cached_floor_perf);
> +	if (ret)
> +		return ret;
> +
> +	if (amd_pstate_cas)
> +		amd_pstate_refresh_cpu_capacity(cpudata, nr_cpu_ids);

This is only needed if the frequency of the CPU is greater that the
reference frequency.

> +
> +	return 0;
>  }
>  
>  static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
> @@ -2151,6 +2311,9 @@ static int amd_pstate_cpu_offline(struct cpufreq_policy *policy)
>  	union perf_cached perf = READ_ONCE(cpudata->perf);
>  	int ret;
>  
> +	if (amd_pstate_cas)
> +		amd_pstate_refresh_cpu_capacity(NULL, cpudata->cpu);
> +

And this is needed only if the CPU with the reference frequency is
going offline.

>  	/*
>  	 * Reset CPPC_REQ MSR to the BIOS value, this will allow us to retain the BIOS specified
>  	 * min_perf value across kexec reboots. If this CPU is just onlined normally after this, the
> @@ -2431,8 +2594,10 @@ static int __init amd_pstate_init(void)
>  			return ret;
>  	}
>  
> -	if (cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
> -	    IS_ENABLED(CONFIG_AMD_HFI))
> +	amd_pstate_init_cas();

Any reason to do this before register? Since you have to do a
for_each_online_cpu(), you can allow amd_pstate_register_driver()
to initialize the cpudata->max_freq and aggregate the reference
freq there since it is serialized and set the capacities after.

That way, the logic in amd_pstate_update_ref() is much shorter and
you don't need to duplicate the "max_freq" logic.

> +
> +	if ((cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS) &&
> +	     IS_ENABLED(CONFIG_AMD_HFI)) || amd_pstate_cas)
>  		amd_pstate_prefcore = false;
>  
>  	ret = amd_pstate_register_driver(cppc_state);
> @@ -2441,6 +2606,10 @@ static int __init amd_pstate_init(void)
>  		return ret;
>  	}
>  
> +	/* Per-CPU capacities are set during registration; rebuild domains once. */
> +	if (amd_pstate_cas)
> +		rebuild_sched_domains();
> +
>  	dev_root = bus_get_dev_root(&cpu_subsys);
>  	if (dev_root) {
>  		ret = sysfs_create_group(&dev_root->kobj, &amd_pstate_global_attr_group);
> @@ -2481,8 +2650,17 @@ static int __init amd_prefcore_param(char *str)
>  	return 0;
>  }
>  
> +static int __init amd_cas_param(char *str)
> +{
> +	if (!strcmp(str, "disable"))
> +		amd_pstate_cas = false;
> +
> +	return 0;
> +}
> +
>  early_param("amd_pstate", amd_pstate_param);
>  early_param("amd_prefcore", amd_prefcore_param);
> +early_param("amd_cas", amd_cas_param);
>  
>  MODULE_AUTHOR("Huang Rui <ray.huang@amd.com>");
>  MODULE_DESCRIPTION("AMD Processor P-state Frequency Driver");

-- 
Thanks and Regards,
Prateek

