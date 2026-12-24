Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115000;
	b=UvsZAJSrJ5wEUfzfZhluc5ZwuDZw2xMrYESPxxMy4nU2Bwuj0Wwlqbwhgk20o2kufnVA
	 DzqgTwheukcqZxH/WfS6uHf3AmYH5h9WAtNOGXWbrWRAEtR/LD3291Bk7zFp1VbnL0t7L
	 yfxXK9x9y8gEA0uW4C9lZ+/WdPRNXpeqAvGo1WZnLPZDLoBvRdZ0FIyO9U4+yvi3tBNMJ
	 7RZ2r6s70TD7w1De2Nw6qbcUuuuitV6CPo5PY73/GpQTzakGVKLwIthavMt1hevJsOI3U
	 r7yW2W/S9VJ4QRtkCE3+iG3cK16k+tJIZ4BY+ZsUJZiv7LVFVzKOCECLpvb9X1ocbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115000;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cU+FJcZ5aXfrq47XDW7pGPHf4235lytGZ/dx7u8/UsQ=;
	b=avk8tYClYy6I8UofuJsWkysyGrjMeBEQch7/BDBfn2CFL8eSuyeML52Bp7G451bwowpK
	 fAD6KhgwCEJxhAuGR7iRZmdr3kVR+SWhLhteOnqpKaBecxcYQd1i07sDXrsfcYb/yXq+5
	 lzua2iyIcSHcP2WUBsw0MmAFUQXTsQ0oYraAcdaSGRTF8U+L/+LJlOXkzg5O06im2WsvD
	 nrsQ83LMnh+XUINRamtnVy2zTyDEZIY/qHsM14x6f3VIkuhZTPR2pillIdfa4b3cxTTEP
	 MyS5f4UQOztBtY9e+vY1oZ2X8X2dox0c4VkAkPwR1KjDj30upvOgamIecILoSRqHTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qORx+aqf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B242C606A320;
	Thu, 24 Dec 2026 12:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B242C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qORx+aqf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 581321476;
	Thu, 24 Dec 2026 04:23:16 -0800 (PST)
Received: from [10.57.1.142] (unknown [10.57.1.142])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0C2663F85F;
	Thu, 24 Dec 2026 04:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798114999; bh=wb1IjclrcKIadhXwlaMpiZnE+pXGxTVI3cbbFfbO5iQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qORx+aqfRxvr8cd8Aux3oEu9Z+/wHp0e1HlVLE25B+evroNARVd+jkJRViq8Qt6DR
	 wqQvjv4XVMaUCfDp6UHpq+EU34uyAiFxFj6+hjNBuBsNogAYGDorh90mF5/ouw1B6G
	 jL4Xvd2WWVK8wgOVAjKcdMzmt6pp2govyGfqsAqg=
Message-ID: <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Date: Thu, 24 Dec 2026 12:23:12 +0000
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
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Pierre Gondois <pierre.gondois@arm.com>, Jie Zhan <zhanjie9@hisilicon.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 09:03, Ananthu C V wrote:
> On DT systems, CPU capacities are normalized again once all cpufreq
> policies have supplied their frequency references. Policies initialized
> before this final normalization have already computed their cpufreq
> pressure using the previous CPU capacities. Normalizing the capacities
> does not refresh that pressure, so the scheduler can continue to see a
> capacity reduction calculated with stale values until policy limits are
> updated.
> 
> This matters when a policy's maximum frequency is below its frequency
> reference, for example when the reference includes boost frequencies but
> boost is disabled. The resulting nonzero pressure depends on the CPU
> capacity and must be recomputed after normalization.
> 
> Update cpufreq pressure for all active CPUs after CPU capacity
> normalization so that it reflects the final normalized capacities.
> 
> Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/base/arch_topology.c |  7 +++++++
>  drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
>  include/linux/cpufreq.h      |  1 +
>  3 files changed, 32 insertions(+)
> 
> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> index dd5bd1b73c43..d88f00943ebd 100644
> --- a/drivers/base/arch_topology.c
> +++ b/drivers/base/arch_topology.c
> @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
>  	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
>  					 CPUFREQ_POLICY_NOTIFIER);
>  	free_cpumask_var(cpus_to_visit);
> +
> +	/*
> +	 * The cpufreq pressure of all policies but the last one has been
> +	 * computed before topology_normalize_cpu_scale(), so update it now
> +	 * that cpu_scale is final.
> +	 */
> +	cpufreq_refresh_pressure_all();
>  }
>  
>  #else
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 994888e16708..fd565b7b8fef 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
>  		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
>  }
>  
> +/**
> + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
> + *
> + * To be called when arch_scale_cpu_capacity() has changed while the limits of
> + * the policies have not.
> + */
> +void cpufreq_refresh_pressure_all(void)
> +{
> +	unsigned int cpu;
> +
> +	for_each_possible_cpu(cpu) {
> +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
> +			cpufreq_cpu_get(cpu);
> +
> +		if (!policy)
> +			continue;
> +
> +		guard(cpufreq_policy_write)(policy);
> +
> +		if (!policy_is_inactive(policy))
> +			cpufreq_update_pressure(policy);

Nit:
Doing this more than once for the same policy is redundant, right?

> +	}
> +}
> +
>  /**
>   * cpufreq_set_policy - Modify cpufreq policy parameters.
>   * @policy: Policy object to modify.
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index 67629bcab646..62b446daaa3d 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
>  void refresh_frequency_limits(struct cpufreq_policy *policy);
>  void cpufreq_update_policy(unsigned int cpu);
>  void cpufreq_update_limits(unsigned int cpu);
> +void cpufreq_refresh_pressure_all(void);
>  bool have_governor_per_policy(void);
>  bool cpufreq_supports_freq_invariance(void);
>  struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
> 

Reviewed-by: Christian Loehle <christian.loehle@arm.com>
