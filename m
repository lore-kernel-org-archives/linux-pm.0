Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016394;
	b=beL6iDTG7HoSJjaSM7yZ5ReCYDWaoyeIOMe9bPEOWG5YH6C44FRFxoQF/e5YcMfCw4xu
	 rwBpZEKaZFJtjDnyCF0Lu3PysKL3OvAlhh0uUSkGj0GhPOr+H+zSUxnXNd1W+0j0zt452
	 N3WG/mzgxgEKNqKyF46kqzvxUtY8/sMHdpJgTfhyb72zXeu00xHVxOwhXr0xIhekd49vf
	 aAqk/HoFPpNu7hgoDlQiuZCFsCznD8v4mBZMwkOaAaXt6ogeFGvbUWRqe5R6XBhC1MMsx
	 Vs966Sc8J0QbTY6ab/aAKJYInMieE797CycEQEFbW5jViSB2gLkwRknN1A6KMKBRUxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xwIl+R1R8F6ossHNMTfcryxPLdG/4hoCm6/pU133zz8=;
	b=pYCdT+0Z8M6Zv+sVXmGYxFJOYaZVsWTw0YOQpCI4MZVODDmNvAsy/QVYKbi4u6Y5OEPi
	 WYOZfadmpt4L3E6FvtooFx6sBz9eRjLDgrVP456yQQ3/+1cLOYJcb0YNnU+NlLUNlK0aS
	 bkM7tc49tNu0Zl2uz3KeHGW7CAySxEjRIdpOdj/IUfBt0lZd4fISgjIuvDz0l5Rf658sz
	 LD1XY75f7zB7llrVfG68MWtvb90h8NGKGUMWB+NbaK91HFP6/LC7uwjHkTqoQMcZWiKmK
	 9jxsaN9I01OBEhZu08dBWgUAEx9M0GTUXVVmE03LDRdxq3pMgWM06W1B6wiWxOW8T/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MhwAu3ZP;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D879606A325
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 19:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D879606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MhwAu3ZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797016393; x=1828552393;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=xwIl+R1R8F6ossHNMTfcryxPLdG/4hoCm6/pU133zz8=;
  b=MhwAu3ZPZOcB4kSEiWm/TZkIEd3Esbl6eDkAgrW75S2/MB4Ogps+kAB4
   TefDOJSYNVueicBEFabzeQ1RShjrZDDAWbe3qKYpbIAprerfkBV3kGRHy
   258u7RYWotRItdU9MecXCOUl0Gb0N5RH56ZXzSucickVerQf22H7QyoGL
   uU/cmSRIJuowmTEluFOnsBDymfoZulnj3wJFJUDJMejZbkLNnQSXlzfkd
   +thyK5CFiO7jMfQyEumh8lcYt91g5YLol9BuDB5JyKFlZTfol/CzPoVS6
   iXs8771r02lrj8Ua29QLImwjM2fk3BGLxKbdnQ5DadQkYx4Vlhq5UVgw4
   A==;
X-CSE-ConnectionGUID: XI2l3++iTeKUMnBj6BG5tw==
X-CSE-MsgGUID: ZCPwCeNVSOGZRYB+pQTwTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6058825"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6058825"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:13:13 -0800
X-CSE-ConnectionGUID: sl6j9QeqQPiDAJi6XdezxQ==
X-CSE-MsgGUID: j6Nk3qpwRheyzOTwOaFWiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17585023"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:13:13 -0800
Message-ID: <77c88ee8-5c65-4a94-9a0a-ad3263f5fa0e@linux.intel.com>
Date: Fri, 11 Dec 2026 11:13:12 -0800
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
Subject: Re: [PATCH] powercap: intel_rapl: Use package scope for MSR RAPL on
 Intel except CLX-AP
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 rafael@kernel.org
Cc: linux-pm@vger.kernel.org
References: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 9:50 AM, Srinivas Pandruvada wrote:
> The RAPL package energy counter scope is currently decided by vendor:
> AMD/Hygon are treated as per-package and all Intel platforms as per-die.
> The per-die choice exists because of CLX-AP, which is multi-die and has
> per-die RAPL MSRs. For every other Intel platform the assumption was
> that the system has a single die, so die and package scope are the same.
> 
> That assumption no longer holds. Some newer Intel platforms enumerate
> multiple dies per package, but their RAPL MSRs are package scoped.
> Treating them as per-die creates a separate RAPL package for each die.
> Each of those reads and programs the same package-wide MSRs, and gets a
> "package-X-die-Y" name.
> 
> Make MSR RAPL package scoped by default and use die scope only for
> CLX-AP, identified as INTEL_SKYLAKE_X with more than one die per
> package. Single-die Skylake-X/Cascade Lake parts are not affected, since
> die and package scope are the same there.
> 
> This also makes rp->id consistent with the PMU helpers
> set_pmu_cpumask() and is_rp_pmu_cpu(). They match CPUs against rp->id
> using topology_physical_package_id(), which differs from the logical
> die ID previously stored on Intel.

Commit a74c332aaf46 replaces set_pmu_cpumask() with get_pmu_cpu. Rename
it.

> 
> TPMI and MMIO RAPL are not affected because they do not use CPU-based
> package IDs.
> 
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> ---

Otherwise, Looks good to me.

Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>


>  drivers/powercap/intel_rapl_common.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/intel_rapl_common.c
> index f58649ff4f53..383b5bc5a22a 100644
> --- a/drivers/powercap/intel_rapl_common.c
> +++ b/drivers/powercap/intel_rapl_common.c
> @@ -1726,15 +1726,16 @@ EXPORT_SYMBOL_NS_GPL(rapl_remove_package, "INTEL_RAPL");
>   * 1. AMD/HYGON platforms use per-PKG package energy counter
>   * 2. For Intel platforms
>   *	2.1 CLX-AP platform has per-DIE package energy counter
> - *	2.2 Other platforms that uses MSR RAPL are single die systems so the
> - *          package energy counter can be considered as per-PKG/per-DIE,
> - *          here it is considered as per-DIE.
> + *	2.2 Other platforms that use MSR RAPL have per-PKG package energy
> + *	    counter, even if they enumerate multiple dies per package.
>   *	2.3 New platforms that use TPMI RAPL doesn't care about the
>   *	    scope because they are not MSR/CPU based.
>   */
> -#define rapl_msrs_are_pkg_scope()				\
> -	(boot_cpu_data.x86_vendor == X86_VENDOR_AMD ||	\
> -	 boot_cpu_data.x86_vendor == X86_VENDOR_HYGON)
> +#define rapl_msrs_are_die_scope()				\
> +	(boot_cpu_data.x86_vfm == INTEL_SKYLAKE_X &&		\
> +	 topology_max_dies_per_package() > 1)
> +
> +#define rapl_msrs_are_pkg_scope()	(!rapl_msrs_are_die_scope())
>  
>  /* caller to ensure CPU hotplug lock is held */
>  struct rapl_package *rapl_find_package_domain_cpuslocked(int id, struct rapl_if_priv *priv,

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer

