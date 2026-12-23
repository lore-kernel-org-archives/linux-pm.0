Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035517;
	b=jiElLUTIhHkkeGmbDGZcmcWiFkjzQdoyQjn07EjWI/P8DbiHgn/AeOaV9/GDw15x3gcB
	 V8ONIPjFb0nBq7Zrs1cfWNlcHqWcceSuo8PtwlnQb9Usg3yOQVGaI4A/1GoP6JZqoskag
	 NRfoodi+w+/JgxXuOSL73eC30+fy1h3kKlTP1oYYhOoYFTc9+HojYk75ibj8xyeJY8ru7
	 gkcw9/2MjEQyj9qASA6BpijB8oXd5oszGZJHlF4QEXl4R7znID8b0P/kEYVJNPBscvHkB
	 43W2EBrEN+Wn0Am83XPyzPSffWwqysrNZRYCwep9DMoP439Ev5IYWdjIjn7kSEv+6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035517;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2j+AA4tq6e52OoE72VRv2Ym1XQySi0iB74NKcUVB51s=;
	b=DELciklWmgTWcqaAUmYZep7kq0g80H598NicMFJOO6rniXHpfoAH24ERqdB9p43s47Lm
	 B2HF9I1PamO8sHmAqiA8nUkFZZi9DW+ydujhQLUrUFfl0o1UsRq7WWA5CfrXPa7n3frt0
	 Jfq2I4A8hKbJp/6eXgsLgulZtQgS8vXMN35CgqZscB8cU2l+GsKI0bHlVt74+n2FbQdzL
	 /DZXkU8JzJ+7O/SXFlkTpaYd5WeT4fxcMtdClhyKZAJehEnOt8UW5bZoSTlKfx7VB8VZo
	 XsG1TtsjinzNMbXTGTB7q79msJ8DGXFmnWIcDKH5Esr7jWvouW/iOFw3z9G4vJn3hDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=crZWbH6q;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAC76606A31A;
	Wed, 23 Dec 2026 14:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=crZWbH6q
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCE911477;
	Wed, 23 Dec 2026 06:18:32 -0800 (PST)
Received: from [10.57.4.8] (unknown [10.57.4.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE0533FA21;
	Wed, 23 Dec 2026 06:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798035515; bh=itUBqKrysKeEVw3f65U8qD2JRUSTP9PRxQqZ9rniN+g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=crZWbH6q58cjYweKgQJyjuYydI5GGHrH7yU4HC1xo84KSXtD2Hkzwp44FZfx+2yDH
	 duRl7UqRGNslUaHK3oxlVOjtyolbvELgc2pXA1xm95YfBbWbjaq6y0EKHtQgh4AK7X
	 jv21Hq7YzU4WDl1fJBifTuuslnnTKHbVg/roxFAg=
Message-ID: <c4f1c778-3f2e-4b03-b53c-92f8c34407e9@arm.com>
Date: Wed, 23 Dec 2026 14:18:29 +0000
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
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Pierre Gondois <pierre.gondois@arm.com>, Jie Zhan <zhanjie9@hisilicon.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 12:38, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")

AFAICS the stale QoS request should already make this
Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")

(Testing this with boost disabled after enabling it, policy->max
falls to 3916800 kHz but the request stays at 4185600 kHz.)

> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/cpufreq/cpufreq.c    | 2 +-
>  drivers/cpufreq/freq_table.c | 6 +++---
>  include/linux/cpufreq.h      | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..994888e16708 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>  	if (!policy->freq_table)
>  		return -ENXIO;
>  
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, true);
>  	if (ret)
>  		pr_err("%s: Policy frequency update failed\n", __func__);
>  
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..2650fa98c263 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>  	return false;
>  }
>  
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>  {
>  	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>  	unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>  	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>  	 * it as is.
>  	 */
> -	if (policy->cpuinfo.max_freq < max_freq)
> +	if (forced || policy->cpuinfo.max_freq < max_freq)
>  		policy->cpuinfo.max_freq = max_freq;
>  
>  	if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>  		return 0;
>  	}
>  
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, false);
>  	if (ret)
>  		return ret;
>  
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>  		else
>  
>  
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
>  
>  int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
>  
> 

