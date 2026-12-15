Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351747;
	b=SAPYdy0TIbVBTeu5Ic83UW9wQCH+51Nrjnvy75ZwwDQMnvZ5AjgcI9PFh3v5SEpw5J4c
	 rmkr2+q+shRXxqNa7wSKA+nzF5o18fJJjHlFgyl/Eo7v9EqjuJguPfE44yxiAS5n/29nY
	 ZNFqsV4cddDcB1bJ7NCrIeHSq9tKIMfo77hT9Q9gB8MxxGD7Yn4agARsHQNgLvkGk8T3j
	 up8Qv0Bec0CDjjqU8Ufb5yU0hZcbxIMzhumUSJX/VP6/IfOCI3BkhA/+C0t0ouJzzXRqc
	 GwBZ/wY1BkETTNIdw8Ax9cFk9gs0DczsAJiRmE/2UIN6GD8WUzUhUutcosSvNm6iZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iXe8TI+WqJ1h0x0Fj4Ue9yuNvcJo1NO1y6fIl7J6Dco=;
	b=m13CKhE3f3VNbESvzsmqydejE+y2xkeioytR3l17F0sawdDMGotGet+0kDfL8Cqu9FeR
	 hhXFhvsTC92shHKjYvErwPotxMNQ8kay9gySzDdQhNo+xkyuaYahahvHLiwiJE7a39ict
	 0avEvX/JUSbUnbtVqoKpQ0lZjWgPqHTP6l/5acB8hWz//YLK3zbxtsFR1WrAJ6sCssI3q
	 Er/daBu3U9x2SYZy10U0qDXDVpcXrCwcGVZeTn7WSjDwTmJ7MkjS/d4RY0wzLZbYfdsnG
	 cItlFZpdLGB0shH9D4Wux0PhujFftZazW0SlPpEqYUzpGFsk5p7uKcAMt0XTA+hagrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Qcf60UYZ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DFDD606A32F;
	Tue, 15 Dec 2026 16:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Qcf60UYZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9EFD2497;
	Tue, 15 Dec 2026 08:22:23 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70F563F632;
	Tue, 15 Dec 2026 08:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797351746; bh=okufaTKLWJ49Jq/TqDVCe5jLQhUVxlQCc7Tbckso4aw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Qcf60UYZESNB+G2I00RZAW4zQSCyGuknhPyZSQ7duytdubHSiBr95BlVzwLnyPp9E
	 LGbZDOlNjOUvYLBiaS7QopJxNpsP+8Za0hhtIMbMYEVx91RkuUHb5trhHAPSVn5rLa
	 OHZnklCfvcS2G9pQ0AH1aAdAYm2Dsy4G8vogveSA=
Message-ID: <3f50d8e7-5071-4dbc-82f3-87c16b000d2a@arm.com>
Date: Tue, 15 Dec 2026 16:22:21 +0000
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
Subject: Re: [PATCH 1/2] sched/fair: Use one EM table per performance domain
 in EAS
To: Lukasz Luba <lukasz.luba@arm.com>, rafael@kernel.org, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org
Cc: dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261215150529.304774-2-lukasz.luba@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 15:05, Lukasz Luba wrote:
> Energy Aware Scheduling (EAS) estimates the energy cost of placing a
> waking task on a CPU by comparing the energy of the performance domain
> (PD) with and without the task.
> 
> Each call to em_cpu_energy() looks up the Energy Model (EM) table
> independently. RCU keeps the table alive, but a concurrent EM update
> can replace it between the baseline and candidate estimates.
> 
> If the update lowers the cost of a performance state, the estimated
> energy with the task can fall below the baseline without the task.
> find_energy_efficient_cpu() interprets this as a change in CPU
> utilization and stops evaluating candidates.
> 
> Use em_perf_state_from_pd_all() in find_energy_efficient_cpu() to
> look up the EM table once per PD. Pass the same table through
> compute_energy() to em_cpu_energy() for the baseline and all candidate
> placements in that PD. The existing RCU read-side critical section in
> the wakeup path keeps the table valid throughout the comparison.
> 
> Fixes: 977230d5d503 ("PM: EM: Introduce em_dev_update_perf_domain() for EM updates")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
> ---
>  include/linux/energy_model.h | 43 +++++++++++++++++++++++++++++++-----
>  kernel/sched/fair.c          | 20 +++++++++++------
>  2 files changed, 50 insertions(+), 13 deletions(-)
> 
> diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> index c909a8ba22e8..e7117b617dac 100644
> --- a/include/linux/energy_model.h
> +++ b/include/linux/energy_model.h
> @@ -224,10 +224,38 @@ em_pd_get_efficient_state(struct em_perf_state *table,
>  	return max_ps;
>  }
>  
> +/**
> + * em_perf_state_from_pd_all() - Get the performance states of a PD
> + * @pd: Performance domain for which the states are requested
> + *
> + * Similar to em_perf_state_from_pd(), but accepts any RCU read-side
> + * critical section. An explicit rcu_read_lock() is not required when
> + * preemption or interrupts are already disabled, as in the scheduler
> + * wakeup path.
> + * This function must be used only for CPU devices. There is no validation.
> + * It is called from the scheduler code quite frequently.
> + *
> + * The caller must remain in the RCU read-side critical section for
> + * the entire duration of the performance states table access.
> + *
> + * Return: A pointer to the array of performance states of @pd.
> + */
> +static inline struct em_perf_state *
> +em_perf_state_from_pd_all(struct em_perf_domain *pd)
> +{
> +	struct em_perf_table *table;
> +
> +	lockdep_assert(rcu_read_lock_any_held());
> +
> +	table = rcu_dereference_all(pd->em_table);
> +	return table->state;
> +}
> +
>  /**
>   * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
>   *		performance domain
>   * @pd		: performance domain for which energy has to be estimated
> + * @table	: pointer to the performance states table
>   * @max_util	: highest utilization among CPUs of the domain
>   * @sum_util	: sum of the utilization of all CPUs in the domain
>   * @allowed_cpu_cap	: maximum allowed CPU capacity for the @pd, which
> @@ -241,15 +269,13 @@ em_pd_get_efficient_state(struct em_perf_state *table,
>   * a capacity state satisfying the max utilization of the domain.
>   */
>  static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
> +				struct em_perf_state *table,
>  				unsigned long max_util, unsigned long sum_util,
>  				unsigned long allowed_cpu_cap)
>  {
> -	struct em_perf_table *em_table;
>  	struct em_perf_state *ps;
>  	int i;
>  
> -	lockdep_assert(rcu_read_lock_any_held());
> -
>  	if (!sum_util)
>  		return 0;
>  
> @@ -267,9 +293,8 @@ static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
>  	 * Find the lowest performance state of the Energy Model above the
>  	 * requested performance.
>  	 */
> -	em_table = rcu_dereference_all(pd->em_table);
> -	i = em_pd_get_efficient_state(em_table->state, pd, max_util);
> -	ps = &em_table->state[i];
> +	i = em_pd_get_efficient_state(table, pd, max_util);
> +	ps = &table[i];
>  
>  	/*
>  	 * The performance (capacity) of a CPU in the domain at the performance
> @@ -375,7 +400,13 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
>  {
>  	return NULL;
>  }
> +static inline struct em_perf_state *
> +em_perf_state_from_pd_all(struct em_perf_domain *pd)
> +{
> +	return NULL;
> +}
>  static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
> +			struct em_perf_state *table,
>  			unsigned long max_util, unsigned long sum_util,
>  			unsigned long allowed_cpu_cap)
>  {
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..40e0629e9075 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9755,7 +9755,8 @@ eenv_pd_max_util(struct energy_env *eenv, struct cpumask *pd_cpus,
>   */
>  static inline unsigned long
>  compute_energy(struct energy_env *eenv, struct perf_domain *pd,
> -	       struct cpumask *pd_cpus, struct task_struct *p, int dst_cpu)
> +	       struct em_perf_state *table, struct cpumask *pd_cpus,
> +	       struct task_struct *p, int dst_cpu)
>  {
>  	unsigned long max_util = eenv_pd_max_util(eenv, pd_cpus, p, dst_cpu);
>  	unsigned long busy_time = eenv->pd_busy_time;
> @@ -9764,7 +9765,8 @@ compute_energy(struct energy_env *eenv, struct perf_domain *pd,
>  	if (dst_cpu >= 0)
>  		busy_time = min(eenv->pd_cap, busy_time + eenv->task_busy_time);
>  
> -	energy = em_cpu_energy(pd->em_pd, max_util, busy_time, eenv->cpu_cap);
> +	energy = em_cpu_energy(pd->em_pd, table, max_util, busy_time,
> +			       eenv->cpu_cap);
>  
>  	trace_sched_compute_energy_tp(p, dst_cpu, energy, max_util, busy_time);
>  
> @@ -9853,6 +9855,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  		long prev_spare_cap = -1, max_spare_cap = -1;
>  		unsigned long rq_util_min, rq_util_max;
>  		unsigned long cur_delta, base_energy;
> +		struct em_perf_state *em_table;
>  		int max_spare_cap_cpu = -1;
>  		int fits, max_fits = -1;
>  
> @@ -9929,13 +9932,16 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  			continue;
>  
>  		eenv_pd_busy_time(&eenv, cpus, p);
> +
> +		/* Get snapshot of EM table data for computing energy */
> +		em_table = em_perf_state_from_pd_all(pd->em_pd);

Given that we still may end up comparing deltas of different EMs across pds and therefore
the result not being reasonable, we could also just bail-out (i.e. return prev_cpu?) in
case the EM changed within our feec() call.

>  		/* Compute the 'base' energy of the pd, without @p */
> -		base_energy = compute_energy(&eenv, pd, cpus, p, -1);
> +		base_energy = compute_energy(&eenv, pd, em_table, cpus, p, -1);
>  
>  		/* Evaluate the energy impact of using prev_cpu. */
>  		if (prev_spare_cap > -1) {
> -			prev_delta = compute_energy(&eenv, pd, cpus, p,
> -						    prev_cpu);
> +			prev_delta = compute_energy(&eenv, pd, em_table, cpus,
> +						    p, prev_cpu);
>  			/* CPU utilization has changed */
>  			if (prev_delta < base_energy)
>  				return target;
> @@ -9958,8 +9964,8 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  			    (cpu_actual_cap <= best_actual_cap))
>  				continue;
>  
> -			cur_delta = compute_energy(&eenv, pd, cpus, p,
> -						   max_spare_cap_cpu);
> +			cur_delta = compute_energy(&eenv, pd, em_table, cpus,
> +						   p, max_spare_cap_cpu);
>  			/* CPU utilization has changed */
>  			if (cur_delta < base_energy)
>  				return target;

