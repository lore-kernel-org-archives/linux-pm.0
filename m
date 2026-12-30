Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592329;
	b=qkr3nfwKxtLIzXGEQpG9OXlqYjSFv9MvYnd9X4ndgCrih5xA9tUGgNRUv1ReLhL3dVKi
	 80i/Yfdcunff75Oy6l3jlk9x6gmrk5GIJJewJdp2QT8ZglWi5YoCPBE1a36mZIDyXD/sS
	 Lt/m0vNfSjwGXM6/idmNaQ8n1N43glwvH4qHvoL7ddc+wn4OuyGRzMYDKj3DroMplnloZ
	 kf8EwX4iMJSpE83eebkGy4twS//Tr1ueGJMYAIomiPG6zJ+fSnKcsL5UMbTzZLMVyGiKk
	 ST8ZC1cbZ1TKQcip1GrTIYW5InvO6i0eQPYOy94gicyqCczeK/YxebEB0glaIQJqpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592329;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nHFR1tWUqh4Dmcstty2lgpWyLikq/ExO8UXEvKMdfq4=;
	b=2bXbWv4KWl+2cQ+l8mKJbcvL6wDwkyp2Dc6dl+u5Mhj3Wq/+pLkPn1QPQLHGiKM60tx+
	 l2jxSB6/fbfGVDrMiCGHHyknPNL4SZl3T8KDblEof2w8MH2l7utr418fqYVdCYgLY/87v
	 +kEJvfzbTNEEaDBYupmsUw32D6WJPJTH6gXpgok6PUfMFhOEv6hS1AKxFpjgCDgZQfwbY
	 tsPjwDGBawie8DZEvZPs+6zWcCXPpcIOh+V4bYbFWcr8Du7+D9DOfF0HYJH89CVbkSlj1
	 TdDB4Jk1U0ZB8jQ6aUgiFTPeDyt098h2IRtCBCccaFdAiq9TRWecvaKn23GJ5ln7SYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRta6uMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC8B606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 00:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRta6uMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DCC71F000DA;
	Wed, 30 Dec 2026 00:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592329;
	bh=nHFR1tWUqh4Dmcstty2lgpWyLikq/ExO8UXEvKMdfq4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DRta6uMQMlOuqSbVkBPSDueXw8cbrrIJ/e4+Y5iAm0wpo2698Wn/Z/uXWwiRRDtYS
	 MOGut1W0SnND8OOpEyzbyNlYwu080xqLzhlnoL8Lredd1dI3JDZoTseDwyL7h0L89Z
	 j82EwGbv2E9E2/eTSPj3lpiu25/Gc9y5ihzBU2VpQVv0iILBfujClEBgm1mbObtCSd
	 GqEvwuABRVRtNv8TcY/D6sphNtwQYNzbGtvHNsY/ni4qIqDWrPywLVyWBxNZnyB95r
	 gnzhdnEO51DwkfuFaLzAkHG6Lx/bo6AbzF5aLY/9htF6C2Obj9NSds44xCnNb0AqmE
	 fGOxdCYmlcX4w==
Message-ID: <3c68d39c-f154-42ca-8604-6ced5c6ab29a@kernel.org>
Date: Tue, 29 Dec 2026 18:58:47 -0600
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
Subject: Re: [PATCH] cpufreq/amd-pstate: Synchronize CPB disable bit across
 CPUs
Content-Language: en-US
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: linux-pm@vger.kernel.org, Sergei Serdyuk <sergei@redleafsoft.com>
References: <20261229-superm1-amd-pstate-5800-stuck-v1-1-1f6cd87f42a6@kernel.org>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261229-superm1-amd-pstate-5800-stuck-v1-1-1f6cd87f42a6@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/26 16:18, Mario Limonciello wrote:
> Some systems boot with an inconsistent MSR_K7_HWCR_CPB_DIS state across
> logical CPUs. For example, on an HP Pavilion Aero 13-be0xxx (AMD Ryzen 7
> 5800U / Cezanne, AMI BIOS F.12 and F.18), CPU 0 boots with CPB_DIS=0
> while CPUs 1-15 boot with CPB_DIS=1.
> 
> Currently, amd_pstate_register_driver() unconditionally initializes
> current_pstate_driver->boost_enabled from X86_FEATURE_CPB, and
> amd_pstate_init_boost_support() interprets MSR_K7_HWCR_CPB_DIS per CPU
> as a lack of boost support without ever clearing it. On systems with an
> inconsistent boot-time CPB_DIS state, this causes:
> 
> - CPUs 1-15 to be marked boost_supported=false (with per-CPU sysfs
>    boost=0 rejecting writes with -EINVAL, global boost toggles skipping
>    those policies, and passive/guided mode capping max_perf to
>    nominal_perf).
> - Hardware boost to remain blocked across the entire processor (even on
>    CPU 0, whose SMT sibling and peer cores still have CPB_DIS=1).
> - Global /sys/devices/system/cpu/cpufreq/boost to report 1 even when
>    firmware disabled CPB on all CPUs.
> 
> By contrast, acpi-cpufreq derives the initial boost state from CPU 0
> and synchronizes MSR_K7_HWCR_CPB_DIS across all CPUs, so boost works
> immediately on the same hardware.
> 
> Initialize the driver's CPB state from the first online CPU's
> MSR_K7_HWCR_CPB_DIS bit (matching acpi-cpufreq and respecting firmware
> when CPB is disabled on the boot CPU). When CPB is enabled on the boot
> CPU, clear any unexpected MSR_K7_HWCR_CPB_DIS bits atomically on the
> target CPU during init, CPU online, and resume, verifying the bit
> cleared before marking the CPU as boost-capable.
> 
> Reported-by: Sergei Serdyuk <sergei@redleafsoft.com>
> Closes: https://lore.kernel.org/linux-pm/CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com/
> Fixes: c8c68c38b56f ("cpufreq: amd-pstate: initialize core precision boost state")
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>   drivers/cpufreq/amd-pstate.c | 114 +++++++++++++++++++++++++++++++++++++------
>   1 file changed, 98 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index 693c30d0a3e55..04c17e81acd25 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -86,6 +86,7 @@ static struct cpufreq_driver amd_pstate_driver;
>   static struct cpufreq_driver amd_pstate_epp_driver;
>   static int cppc_state = AMD_PSTATE_UNDEFINED;
>   static bool amd_pstate_prefcore = true;
> +static bool amd_pstate_cpb_enabled;
>   static struct quirk_entry *quirks;
>   
>   /*
> @@ -928,36 +929,104 @@ static int amd_pstate_set_boost(struct cpufreq_policy *policy, int state)
>   	return amd_pstate_cpu_boost_update(policy, state);
>   }
>   
> +static bool amd_pstate_cpu_cpb_enabled(unsigned int cpu)
> +{
> +	u64 boost_val;
> +
> +	if (!cpu_feature_enabled(X86_FEATURE_CPB))
> +		return false;
> +
> +	if (rdmsrq_safe_on_cpu(cpu, MSR_K7_HWCR, &boost_val))
> +		return false;
> +
> +	return !(boost_val & MSR_K7_HWCR_CPB_DIS);
> +}
> +
> +static void amd_pstate_clear_cpb_dis_on_cpu(void *info)
> +{
> +	int *ret = info;
> +	u64 boost_val;
> +
> +	*ret = rdmsrq_safe(MSR_K7_HWCR, &boost_val);
> +	if (*ret)
> +		return;
> +
> +	if (!(boost_val & MSR_K7_HWCR_CPB_DIS))
> +		return;
> +
> +	*ret = wrmsrq_safe(MSR_K7_HWCR, boost_val & ~MSR_K7_HWCR_CPB_DIS);
> +	if (*ret)
> +		return;
> +
> +	*ret = rdmsrq_safe(MSR_K7_HWCR, &boost_val);
> +	if (*ret)
> +		return;
> +
> +	if (boost_val & MSR_K7_HWCR_CPB_DIS)
> +		*ret = -EIO;
> +	else
> +		*ret = 1;
> +}
> +
> +static int amd_pstate_clear_cpb_dis(unsigned int cpu)
> +{
> +	int ret = 0, err;
> +
> +	err = smp_call_function_single(cpu, amd_pstate_clear_cpb_dis_on_cpu,
> +				       &ret, 1);
> +	if (err)
> +		return err;
> +
> +	if (ret > 0) {
> +		pr_warn_once(FW_WARN "Unexpected CPB disable bit set on CPU %u, clearing\n",
> +			     cpu);
> +		return 0;
> +	}
> +
> +	if (ret < 0)
> +		pr_warn_once("Failed to clear CPB disable bit on CPU %u (%d)\n",
> +			     cpu, ret);
> +
> +	return ret;
> +}
> +
>   static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
>   {
>   	u64 boost_val;
> -	int ret = -1;
> +	int ret;
>   
>   	/*
> -	 * If platform has no CPB support or disable it, initialize current driver
> -	 * boost_enabled state to be false, it is not an error for cpufreq core to handle.
> +	 * If the processor does not support CPB or firmware disabled it on the
> +	 * boot CPU, leave boost_supported as false; this is not an error for
> +	 * the cpufreq core to handle.
>   	 */
>   	if (!cpu_feature_enabled(X86_FEATURE_CPB)) {
>   		pr_debug_once("Boost CPB capabilities not present in the processor\n");
> -		ret = 0;
> -		goto exit_err;
> +		cpudata->boost_supported = false;
> +		return 0;
>   	}
>   
> -	ret = rdmsrq_on_cpu(cpudata->cpu, MSR_K7_HWCR, &boost_val);
> +	ret = rdmsrq_safe_on_cpu(cpudata->cpu, MSR_K7_HWCR, &boost_val);
>   	if (ret) {
>   		pr_err_once("failed to read initial CPU boost state!\n");
> -		ret = -EIO;
> -		goto exit_err;
> +		cpudata->boost_supported = false;
> +		return -EIO;
>   	}
>   
> -	if (!(boost_val & MSR_K7_HWCR_CPB_DIS))
> -		cpudata->boost_supported = true;
> +	if (!amd_pstate_cpb_enabled) {
> +		cpudata->boost_supported = false;
> +		return 0;
> +	}
>   
> -	return 0;
> +	if (boost_val & MSR_K7_HWCR_CPB_DIS) {
> +		if (amd_pstate_clear_cpb_dis(cpudata->cpu)) {
> +			cpudata->boost_supported = false;
> +			return 0;
> +		}
> +	}
>   
> -exit_err:
> -	cpudata->boost_supported = false;
> -	return ret;
> +	cpudata->boost_supported = true;
> +	return 0;
>   }
>   
>   static void amd_perf_ctl_reset(unsigned int cpu)
> @@ -1781,8 +1850,12 @@ static int amd_pstate_register_driver(int mode)
>   
>   	current_pstate_driver->attr = attr;
>   
> -	/* at least one CPU supports CPB */
> -	current_pstate_driver->boost_enabled = cpu_feature_enabled(X86_FEATURE_CPB);
> +	scoped_guard(cpus_read_lock) {
> +		amd_pstate_cpb_enabled =
> +			amd_pstate_cpu_cpb_enabled(cpumask_first(cpu_online_mask));
> +	}
> +
> +	current_pstate_driver->boost_enabled = amd_pstate_cpb_enabled;
>   
>   	ret = cpufreq_register_driver(current_pstate_driver);
>   	if (ret) {
> @@ -2171,6 +2244,9 @@ static int amd_pstate_cpu_online(struct cpufreq_policy *policy)
>   	u8 cached_floor_perf;
>   	int ret;
>   
> +	if (cpudata->boost_supported)
> +		amd_pstate_clear_cpb_dis(policy->cpu);
> +
>   	ret = amd_pstate_cppc_enable(policy);
>   	if (ret)
>   		return ret;
> @@ -2238,6 +2314,9 @@ static int amd_pstate_resume(struct cpufreq_policy *policy)
>   	u8 cached_floor_perf;
>   	int ret;
>   
> +	if (cpudata->boost_supported)
> +		amd_pstate_clear_cpb_dis(policy->cpu);
> +
>   	/* Set CPPC_REQ to last sane value until the governor updates it */
>   	cur_perf = clamp(cur_perf, perf.min_limit_perf, perf.max_limit_perf);
>   	ret = amd_pstate_update_perf(policy, perf.min_limit_perf, cur_perf, perf.max_limit_perf,
> @@ -2255,6 +2334,9 @@ static int amd_pstate_epp_resume(struct cpufreq_policy *policy)
>   	union perf_cached perf = READ_ONCE(cpudata->perf);
>   	u8 cached_floor_perf;
>   
> +	if (cpudata->boost_supported)
> +		amd_pstate_clear_cpb_dis(policy->cpu);
> +
>   	if (cpudata->suspended) {
>   		int ret;
>   
> 
> ---
> base-commit: ba1330c0ae5ab70baf73584b039f2a67e941a668
> change-id: 20261229-superm1-amd-pstate-5800-stuck-b778b223dedc
> 
> Best regards,
> --
> Mario Limonciello <superm1@kernel.org>


This can be discarded.  The reporter confirmed it's fixed when testing a 
modern kernel.

Thanks,
