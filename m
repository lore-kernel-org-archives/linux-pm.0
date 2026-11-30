Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053341;
	b=2bAxGUvTRTkGcYmKboDWv3LMJvRFk0LkMWB/FpXMNDA0K89EDSkvJm2b5CR0A+9LT4do
	 p9NcmTIc5YxOjI7EJRRplOhJq5fFgFAfBRfMTFh8uVDMgwNsehqPlNQ7A/oseqS4Qlkdb
	 4y79kGoL3f+48aH/rve7qOTRB9qO2UWywmziPf0InnfVbUAOmDGZHo2baYlTxdHFMZMu7
	 va3RayFfgVykCdXVjn/K1fFQL2wb4deEZCta2fo3o2bxgzfLpT7j+GcpCdMRkjmPaEq7E
	 XMfNw3ofzy3xNJij49SMglJ8FRcJ9z9ywrpdEnF8XmogTGSa7Jx3bO2gkFP6BqFvJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053341;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qQFbDa8HJ7KZ7YR0o+mXv/Ij47FcI8iCp2qRvxzJbYU=;
	b=yogv+lfD3/8Z6hnp4ZQ77OZknz1oIiHQ+Krq91kUrlUuque1dFnVDAEbUvglTT6XV4N9
	 RwgS4BPF0C2rqL2cIs+rqKKQJFDnwx0hf+VGJ3jOD0neZHWqcjl9RU4/vaf2SaZrJNWtA
	 Y9JptMhmUOxGzzMnblB+gE8p9FnPnt84x6x//57IJSc+rcZSBOBPVn6W7Ucrmx/VbjfCG
	 w33TwsRElWAgQhIeWy+ZEbpvYwt6qOY0Ls9R6KWslvvUJ+ZFac3QUOhf8qB07sxS439/c
	 W1fg6zq/3AfkMEcq/9DTsew+Y+SnuJaCLfgvVJqqzxNgGhkMcO4gcNa9DNdd1l9QDlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4AY4UeS;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCA5606A320;
	Mon, 30 Nov 2026 15:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCA5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4AY4UeS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796053341; x=1827589341;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qQFbDa8HJ7KZ7YR0o+mXv/Ij47FcI8iCp2qRvxzJbYU=;
  b=b4AY4UeSPd+apFxFAC+OnkZJDNvbnGbGsE//crKH14cpbZ78S2T2Dxif
   hS35fu/fL2I9u9zpztND2V+yWBlV0gKABGpIBJXgFZ6/sqeDqJGLBsaiI
   hnLi235BnqKqukCAikSuJslRXw2HeMkhv71BlzfuJYEeEdPkPjYhDNS4U
   vHKhuBkTtttdSTJeo6L9uE8v8GBooTg+AD28nlvvPxqyLNSVaOzzrmQx+
   sMyDGevDjRmPuDGLz+v+fWW7NV4FAN85gbyb5ySBj6934rXU9ZpBihlRW
   JxOeALlRvZ6yqPEkC5l2X8ce8HhFEKOd+UVVBcOOhyJtoThRWUbaS1MAf
   w==;
X-CSE-ConnectionGUID: dMmvRsf/RameoYL/Fot0Fg==
X-CSE-MsgGUID: 4cMevH9lR6iYQp/HtPGYfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4803843"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4803843"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:42:20 -0800
X-CSE-ConnectionGUID: Df2mQwxERH6rDNMqpbXOgw==
X-CSE-MsgGUID: AzG2k+TPTtqb1GKYO5pErg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13268721"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:42:20 -0800
Message-ID: <1cc6e6dc-cef6-45bd-b53f-25e1bd282925@linux.intel.com>
Date: Mon, 30 Nov 2026 07:42:19 -0800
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
Subject: Re: [PATCH] Revert "powercap: intel_rapl: Expose all package CPUs in
 PMU cpumask"
To: Dennis Chen <dechen@redhat.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106203115.237269-1-dechen@redhat.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261106203115.237269-1-dechen@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/6/26 12:31, Dennis Chen wrote:
> Commit 525e0064f3d8 ("powercap: intel_rapl: Expose all package CPUs in
> PMU cpumask") expanded cpumask to include all CPUs in the package.
> Since perf opens an event for every CPU in cpumask, the value returned
> for power/energy-pkg/ is roughly scaled by the number of CPUs.
> 
> On a single-socket 72-core DMR machine the reported value is roughly
> 72x higher than when perf is restricted to reading from a single CPU:
> 
> $ perf stat -e power/energy-pkg/ -- sleep 1
>  Performance counter stats for 'system wide':
> 
>           8,052.48 Joules power/energy-pkg/
> 
>        1.010483558 seconds time elapsed
> 
> $ perf stat -C 5 -e power/energy-pkg/ -- sleep 1
> 
>  Performance counter stats for 'CPU(s) 5':
> 
>             112.15 Joules power/energy-pkg/
> 
>        1.009685587 seconds time elapsed
> 
> Reverting this commit restores the expected behavior for perf.
> 
> Fixes: 525e0064f3d8 ("powercap: intel_rapl: Expose all package CPUs in PMU cpumask")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dennis Chen <dechen@redhat.com>
> ---

Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>

> Changes in v2:
> - Simply revert 525e0064f3d8 and don't add associated_cpus sysfs attr
> 
>  drivers/powercap/intel_rapl_common.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/intel_rapl_common.c
> index 70cab5f08bc6..f58649ff4f53 100644
> --- a/drivers/powercap/intel_rapl_common.c
> +++ b/drivers/powercap/intel_rapl_common.c
> @@ -1139,21 +1139,23 @@ static struct rapl_pmu rapl_pmu;
>  
>  /* PMU helpers */
>  
> -static void set_pmu_cpumask(struct rapl_package *rp, cpumask_var_t mask)
> +static int get_pmu_cpu(struct rapl_package *rp)
>  {
>  	int cpu;
>  
>  	if (!rp->has_pmu)
> -		return;
> +		return nr_cpu_ids;
>  
>  	/* Only TPMI & MSR RAPL are supported for now */
>  	if (rp->priv->type != RAPL_IF_TPMI && rp->priv->type != RAPL_IF_MSR)
> -		return;
> +		return nr_cpu_ids;
>  
>  	/* TPMI/MSR RAPL uses any CPU in the package for PMU */
>  	for_each_online_cpu(cpu)
>  		if (topology_physical_package_id(cpu) == rp->id)
> -			cpumask_set_cpu(cpu, mask);
> +			return cpu;
> +
> +	return nr_cpu_ids;
>  }
>  
>  static bool is_rp_pmu_cpu(struct rapl_package *rp, int cpu)
> @@ -1435,6 +1437,7 @@ static ssize_t cpumask_show(struct device *dev,
>  {
>  	struct rapl_package *rp;
>  	cpumask_var_t cpu_mask;
> +	int cpu;
>  	int ret;
>  
>  	if (!alloc_cpumask_var(&cpu_mask, GFP_KERNEL))
> @@ -1446,7 +1449,9 @@ static ssize_t cpumask_show(struct device *dev,
>  
>  	/* Choose a cpu for each RAPL Package */
>  	list_for_each_entry(rp, &rapl_packages, plist) {
> -		set_pmu_cpumask(rp, cpu_mask);
> +		cpu = get_pmu_cpu(rp);
> +		if (cpu < nr_cpu_ids)
> +			cpumask_set_cpu(cpu, cpu_mask);
>  	}
>  	cpus_read_unlock();
>  

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer

