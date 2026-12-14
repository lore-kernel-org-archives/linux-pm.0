Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252534;
	b=C1ybYywIRKsMg8ul09Y+OaHMv0B2fJ/UmvDjxVYot5ASh6yE0mKSOVcErhM2ot4gWkVV
	 Zqicw/AJ67SXLPEo9wOB2a/ZsSSXMuZ52N2c7odJC2elVsn32mNOV4Lb7OaFsJycBsqoC
	 Ll4QIgqo904GKU2XIBOlg0+mUNYVWcrERI78Tiai/H+gwbQQzQ/h33TMdDYtdieE0QYwB
	 c0TLSJaELBz/NesMBs5wnJSXZqgP8tOi9KtZSWi1P1jqoIPuquNisn8ZsihILrvN88CL6
	 bib1e2QwmV74zva3dGXhG6JXj9ZPN5N9ZVQqQKYcVwJU9S8YEV3edygCTsOZL+Dysmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252534;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KUuLx6e3rzGEJZG68c2IJC7be8VQSZ2GlP9z2ThR8GI=;
	b=FCxmUxsAM05wvDZexp9OE/m/lUKFu8gb0shS5sF8wKMf7/mlc41ikQT7AnMV5bZelZbU
	 6mjeHHyJz5rYOuEo5cUQ8nshRZhShJlzEB+ElK9vREABc4yDhohGUCEjp66NhPRuxRNu6
	 MiANiT4mXSj8/S27vDP4p9diaUdsHQ0FwcHsQVz2xcBkTl1vDb8XqhV5XVB9vwzyU3wGT
	 4EPX/6BXzlByiprctSmxxL+dgN/qOS+J0fTAjvDPHY5yFKs4MtDRsCk0H5Jvph9yH3Ktp
	 L/nKnXr32RwPbNovydYPtxX2Y0vMd+6RIaYjlqtq7cr0GO0kUzfJ3h56XWGWsug+d6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kgwZ0RQV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5831B606A31D;
	Mon, 14 Dec 2026 12:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5831B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kgwZ0RQV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0347E143D;
	Mon, 14 Dec 2026 04:48:49 -0800 (PST)
Received: from [10.57.20.196] (unknown [10.57.20.196])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0DE033F628;
	Mon, 14 Dec 2026 04:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797252531; bh=kzrZW60kqeOXCA08WU0Y9nK3/DFRXWocAnnQkFXn490=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kgwZ0RQVwpDqUY7AgREv5GgwVMxuB0qRuHDL7PwWW7ApPke7cn/H1HFGiw3P+9oBx
	 WX08Ox9uJJBQXqheWnbuMJIKpSgL/lliMpB3UtBuffDkvsGb+Xmc6mTtE1Ci8QrxVo
	 tDyScmHwFTfq8kMnjtGTH24HMd8DrVdbQ1zS4cNU=
Message-ID: <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
Date: Mon, 14 Dec 2026 12:48:44 +0000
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
Subject: Re: [PATCH 17/20 v4] energy model: Add a get previous state function
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, peterz@infradead.org,
 kprateek.nayak@amd.com, sched-ext@lists.linux.dev, changwoo@igalia.com,
 bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com,
 arighi@nvidia.com, void@manifault.com, linux-pm@vger.kernel.org,
 vschneid@redhat.com, mgorman@suse.de, mingo@redhat.com,
 pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com,
 tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev,
 tj@kernel.org, linux-kernel@vger.kernel.org, rafael@kernel.org,
 juri.lelli@redhat.com
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-18-vincent.guittot@linaro.org>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261211141119.1442608-18-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Vincent,

On 12/11/26 14:11, Vincent Guittot wrote:
> Instead of parsing the entire EM table everytime, add a function to get the
> previous state.
> 
> Will be used in the scheduler feec() function.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> ---
>   include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
>   1 file changed, 32 insertions(+)
> 
> diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> index c909a8ba22e8..89cf109cbca6 100644
> --- a/include/linux/energy_model.h
> +++ b/include/linux/energy_model.h
> @@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
>   	return max_ps;
>   }
>   
> +static inline int
> +em_pd_get_previous_state(struct em_perf_state *table,
> +			 struct em_perf_domain *pd, int idx)

Please generate the comment with description of these fields.
We have that style for our API in the header.

> +{
> +	unsigned long pd_flags = pd->flags;
> +	int min_ps = pd->min_perf_state;
> +	struct em_perf_state *ps;
> +	int i;
> +
> +	for (i = idx - 1; i >= min_ps; i--) {
> +		ps = &table[i];

This one is a bit dangerous, since we always use our
internal stuff to avoid some mistakes in API.

I would recommend to compare 'idx' with the 'pd->max_perf_state'
before the loop, just to make sure...

> +		if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
> +		    ps->flags & EM_PERF_STATE_INEFFICIENT)
> +			continue;
> +		return i;
> +	}
> +
> +	return -1;

Hmm in the scheduler code we would check against 'i<0'
error, so I would suggest to keep the style for this header
and 'return -EINVAL;'

> +}
> +
>   /**
>    * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
>    *		performance domain
> @@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
>   {
>   	return NULL;
>   }
> +static inline int
> +em_pd_get_efficient_state(struct em_perf_state *table,
> +			  struct em_perf_domain *pd, unsigned long max_util)
> +{
> +	return 0;
> +}

That is odd, since 0 would the valid state for existing EM.
Why we cannot return the -EINVAL ?
Do you need this in fair.c even if there is no CONFIG_ENERGY_MODEL?

> +static inline int
> +em_pd_get_previous_state(struct em_perf_state *table,
> +			 struct em_perf_domain *pd, int idx)
> +{
> +	return -1;

I would prefer to align with other functions there, so:
return -EINVAL
I can see you check 'if (i < 0)' so should be OK with this
error code.

Regards,
Lukasz
