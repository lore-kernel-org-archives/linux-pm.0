Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779544;
	b=IB/rejCBBri1rsYPqvMncxbhbZ2SCjYIHpesiiOjGUzDjU3DH1WAKf511Zd4VH8hk1kA
	 kcPrLSSAPexPGmOYSVi73E8wlMFO1aL0Ud6l3JuMIGDGVcO8cykGpnNVf4I5goW351z6L
	 eGlmG3b9MSA74AxxFd3eO5L8gfbnuWyeICt50b7O1DUOzC5WlqG61Otghkq9NH2CWoLbA
	 G0OHvZxC2p3cdEB3RGCsidRcSaAw8IOXu76r0Mq8JxzXby/KqcPWlTKERD9m1Mn+F9jGh
	 8M8Ev2XC7aYzOHghSKoLU6fiGlhDsOPVXtMdXCYf3WjWM1+YNLaz1Y9fWLRhrpkkR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779544;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=L2dBzxCJT2h/J1hiSOjH7FCODPrWPMAcZQt+5kj3IqM=;
	b=2hlNEWcVldzULFg0ZldgJeDqbv881sLYm2N505Hz9miXLYyHPK9eBjO6tWfRcvDxlAkW
	 NwkguzvabgdRl2yUIRdjkBqdAm8u4v9zUZTP5EFUKg0jR84ubcx3XX9HCaSoUZEZB42ml
	 BxsIXrRDtZNOFJIby3VWUmBOfwG+TnJeN3Xje833jVq0d7fqhKm3MXgBvwlG+04BwzMbD
	 JqIuVISgrqely479Vh2C85FhdCu5RvEDkgh0w3j+cBEuxLZpxsMnQ9qTGNYaTuGVTgtRf
	 iMsbIkHfHJ4RwTwCbWLmRCxi6IL1zQcXTZtYpRK8EtMAtzphnlI87Hn25w4yJIg7oiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy5XV2uS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF40606A31A;
	Sun, 20 Dec 2026 15:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wy5XV2uS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749311F000D9;
	Sun, 20 Dec 2026 15:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779544;
	bh=L2dBzxCJT2h/J1hiSOjH7FCODPrWPMAcZQt+5kj3IqM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Wy5XV2uShzbB3qN+sdzu3F4DSnnAwWYTPrM3e57JoP00SrOW9w1mn8AkdU2vuOX6e
	 Z1vOmAyB3BD2MrQmD0iv3TJFXsdy8zDD9TpWxY0bf/yV2XFFgsTtgkqZwkmAzC03IJ
	 H2yQk9IdBn9USa3S11cQcYfNvdu037xdJgCq+0vXz2rtlnRF8SKGljIPhB2A4mJDXN
	 3KsAAiai95/HxJTKmc2NcWIaG1qiK21TrDsGOVjX6ZPNUy3WB2ZK7R/r/wNqZzbmo3
	 qAiEAJknhCm/fGjqhYrnQfqwIJGiOjlMAWGwZfB1osXBjrooFkHR7oOE4RoMUuFS9K
	 w74cKUcBiMOBQ==
Message-ID: <e7af9d05-25bc-42c5-acfc-115259d36e69@kernel.org>
Date: Sun, 20 Dec 2026 09:12:21 -0600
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
Subject: Re: [PATCH] cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc
Content-Language: en-US
To: Vishal Badole <Vishal.Badole@amd.com>
Cc: Jagadish.Hadimani@amd.com, Rajesh1.Kumar@amd.com, ray.huang@amd.com,
 rafael@kernel.org, viresh.kumar@linaro.org, perry.yuan@amd.com,
 kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261219033537.2821602-1-Vishal.Badole@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261219033537.2821602-1-Vishal.Badole@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/18/26 21:35, Vishal Badole wrote:
> SoC 0x1A/0xDC needs different tuning values than other Zen 6 SoC.
> 
> Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

I'll add this to bleeding-edge and it will be 7.6-rc1 material.

> ---
>   drivers/cpufreq/amd-pstate.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index 230eeb44958c..acc8419c641c 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -227,11 +227,27 @@ static const struct amd_pstate_epp_soc epp_soc_zen6_client __initconst = {
>   	},
>   };
>   
> +static const struct amd_pstate_epp_soc epp_soc_zen6_dc __initconst = {
> +	.efficiency_core  = {
> +				.performance = 64,
> +				.balance_performance = 64,
> +				.balance_power = 64,
> +				.power = 115
> +	},
> +	.low_power_core  = {
> +				.performance = 64,
> +				.balance_performance = 64,
> +				.balance_power = 115,
> +				.power = 115,
> +	},
> +};
> +
>   static const struct x86_cpu_id amd_pstate_epp_soc_ids[] __initconst = {
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x80, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x81, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x84, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x85, &epp_soc_zen6_client),
> +	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xdc, &epp_soc_zen6_dc),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xe0, &epp_soc_zen6_client),
>   	{}
>   };

