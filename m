Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053154;
	b=HkhhbRM05ZOi4D4CXp+Gr3wesfW37xQY6MAd5Yn5Yu6J1Kp560gHmkONoYv8hBCG4NL8
	 8T102xdlNgMwPc0GHNP7a60YtvTSPobEC3SEuv8SbnRA0k00ZcZR10aHphHI67PRFJdtg
	 EbICvGGK15Or7CgSYJ64YDZY4nnJZArDjReKy7nPrW3xkaL3G/ocbU4JbYdkzTdjHCDIM
	 UKAn+9powj/aZlJ3Jy5XDEDnMWCAWJire4IAsLLA8dpqX7/etBRaQudQCmhKHktw0aISg
	 SODP+HoWycZnhDrlUjzBcoXJhuFyKkxPRqm5SMhtkXXGbNcth3fVjCTMxU+YQ93rgPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053154;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DW7AQJii3GeAZ5JunyHqwrIkempFAjf/d23qk1k8CFI=;
	b=x/AQZQfaITgAG4NiwnyO0WiDeLoTHrRsLoU/80IJe+AQZhqfWBSjU72Woybcevx3DDK+
	 236Tbl+giDY/q2puAsB3H+d6+4SRsAn+xBoOJQQeLvzLad1ts1iApxYew1fuC+5bKQmIl
	 d5jkSPK+UJBhsICwjm+PLc4188d7C8tD9tlgL7mIefjdHXnwIyLxdn3BvNJz8r+2rtWjE
	 rWIJSmI0n79MHE38Uq4UbPICqyZRR9+gLzq294n17A99ILNSsyHRiozWKNs8dU8yTmv6e
	 13JDF+e8D7Kfn/fOEJnnziuESonEZYEqmHhNnm0b5RjaC0pO3dnnelPf0/4CTsLobpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FT3hVawF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D959606A31C;
	Mon, 30 Nov 2026 15:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FT3hVawF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63E41F00896;
	Mon, 30 Nov 2026 15:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053153;
	bh=DW7AQJii3GeAZ5JunyHqwrIkempFAjf/d23qk1k8CFI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FT3hVawFsUcvxLVSrlWHsEaC9prJA5QFr5sGSZGQfjZ8WMc4ldKHA76GyxNIiSTJr
	 5P9HlPtWo3OS4n5L4wywXQSKrZVgtWh4/O6LM154mMmGKL+oUw7LnzzipJSoV1iCx7
	 iYpWK4DUk/L5ScfvVdUJFAGe+87XOIhwokzB3r8m9eYObeQqkHITs2T2r1dndNQstH
	 PaFKBz6QgdpcPCbQC0wQq5GxtaABpt1KfkEmKmQL50rFbMgnDiWEmE2oFoHq6JIfjc
	 y4M/weaBTpknF/KJJ4ez0V4kZvTX2NfMAnY95Atut8naIk10ixP/vxtzCZOWwWhhNF
	 qhQbOWR9dyklQ==
Message-ID: <5519c657-b4c8-4e9a-9300-05053b92948d@kernel.org>
Date: Mon, 30 Nov 2026 09:39:10 -0600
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
Subject: Re: [PATCH v2 3/3] platform/x86/amd: hfi: Stand down when amd-pstate
 CAS is active
Content-Language: en-US
To: Vishal Badole <Vishal.Badole@amd.com>,
 Krishnamoorthi M <krishnamoorthi.m@amd.com>
Cc: ray.huang@amd.com, rafael@kernel.org, viresh.kumar@linaro.org,
 perry.yuan@amd.com, kprateek.nayak@amd.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125172031.741740-1-Vishal.Badole@amd.com>
 <20261125172031.741740-4-Vishal.Badole@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261125172031.741740-4-Vishal.Badole@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/25/26 11:20, Vishal Badole wrote:
> From: Krishnamoorthi M <krishnamoorthi.m@amd.com>
> 
> When amd-pstate CAS is active, it takes ownership of per-CPU capacity
> values that the scheduler uses to distinguish performance and efficiency
> cores. amd-hfi manages the same scheduler state through its ranking
> mechanism. Running both simultaneously would cause them to overwrite
> each other's settings, leading to unpredictable task placement on hybrid
> platforms.
> 
> Avoid loading amd-hfi if CAS is enabled. Defer HFI driver initialization
> to a late initcall so amd-pstate completes initialization before HFI
> checks whether CAS is active.
> 
> Signed-off-by: Krishnamoorthi M <krishnamoorthi.m@amd.com>
> Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

> ---
>   drivers/platform/x86/amd/hfi/hfi.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/amd/hfi/hfi.c b/drivers/platform/x86/amd/hfi/hfi.c
> index 86a7f4332c35a..73e53203a838c 100644
> --- a/drivers/platform/x86/amd/hfi/hfi.c
> +++ b/drivers/platform/x86/amd/hfi/hfi.c
> @@ -27,6 +27,7 @@
>   #include <linux/topology.h>
>   #include <linux/workqueue.h>
>   
> +#include <asm/amd/amd-pstate.h>
>   #include <asm/cpu_device_id.h>
>   
>   #include <acpi/pcc.h>
> @@ -536,6 +537,12 @@ static int __init amd_hfi_init(void)
>   	    !cpu_feature_enabled(X86_FEATURE_AMD_WORKLOAD_CLASS))
>   		return -ENODEV;
>   
> +	/* amd-pstate CAS owns heterogeneous core scheduling when enabled. */
> +	if (amd_pstate_cas_active()) {
> +		pr_debug("amd-pstate CAS is active, not loading amd-hfi\n");
> +		return -ENODEV;
> +	}
> +
>   	ret = platform_driver_register(&amd_hfi_driver);
>   	if (ret)
>   		pr_err("failed to register HFI driver\n");
> @@ -547,7 +554,7 @@ static __exit void amd_hfi_exit(void)
>   {
>   	platform_driver_unregister(&amd_hfi_driver);
>   }
> -module_init(amd_hfi_init);
> +late_initcall(amd_hfi_init);
>   module_exit(amd_hfi_exit);
>   
>   MODULE_LICENSE("GPL");

