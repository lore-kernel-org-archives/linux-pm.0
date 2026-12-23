Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036872;
	b=IdNDDzxFRu8En7k6Y4QleGBRlerGmlouGVtWkqOfExbrPuFz94jVHJlk7I0ctQhae/Uo
	 3IvpdoHlvWlqE4ArGA5jthSeqeDp4I934OsZoLQPvc05MWD8MN7FasG8uf03QFDASlUTI
	 kqLWq3mlNZ46M8dQ0dUp7fhgXc6FGHFMs3Jth/pLZ/C87ROgnHqae3s1s52RqYQo1mhlv
	 2ZsdXJOUJqaCmTMVj+o8i0vya6NPr0UnoyLe/VUD7M2sU7nUgkkhAOnfRWreR0JXIHvIN
	 cXbhTYhXUs1/sZefnrnTB8PrV7UWEZZcc2HxlOfKF+9YfrVyzcohX2FDprwzelCjDrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036872;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wrgpJGNje9FfJf+kEpyv9sAXFyJsFS0++2YKAhKrU6c=;
	b=uod8PhoyEELBzkDQL01mpLdyBEMXgAc3RNY6U0lhbekcKmr8HoOvO/EaQWf8G949kcsb
	 NIkY3+40WPoqVQGRvIAkeaHU82ZOVxrUUWGr1868ZIPw5T8/16ceXwNqXYpz2Yaav8RY7
	 0+beNoigeMm6RMG04mxGGkjq1wSVp2C0qsS/8nmiTVx4yqY2PZ/Dv8Vz8LzdjAesXoKtw
	 oFfBFMgh6kEY887WtECVmmIw257RA2oynq9/veO0fz2g4bzovwwscPBV+WCOoqd+nrfkk
	 mobtsnC+aRD5y/NyDWJdE1SS71Y9Rp2dABJW45dizOSZietz0/jUefF9QC10tzUKbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q6gPrqQu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 953F6606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 14:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q6gPrqQu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BF2C2150C;
	Wed, 23 Dec 2026 06:41:07 -0800 (PST)
Received: from [10.57.4.8] (unknown [10.57.4.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 352763F632;
	Wed, 23 Dec 2026 06:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798036870; bh=141Fz9IIQzU77szfEeI9a9wsKpItlMvBRI1PLn20rzA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=q6gPrqQudO7MHlJ6f92p37+jXsSMAxaU21ZuBgV/a4H2kfBQHIsBYwpMjFyFJdKJJ
	 LqLOHfnmBcSHHotEyZm3ee1i+Lnpw4vlhTbuDfly3+pG87uDAKrSBegoCMG0CNBujK
	 6HU86ykhWXJVaIwa0B3kurNpqAQgOW9c2rwiPSRk=
Message-ID: <6cd44976-3d88-4691-b1f2-2b810263df5c@arm.com>
Date: Wed, 23 Dec 2026 14:41:06 +0000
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
Subject: Re: [PATCH v5] cpufreq: Harden boost state rollback
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
 viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, zhongqiu.han@oss.qualcomm.com
References: <20261223142832.3372870-1-jiangtianfeng@linux.alibaba.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261223142832.3372870-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 14:28, Jiangtian Feng wrote:
> A ->set_boost() callback can refresh policy->cpuinfo through
> cpufreq_boost_set_sw() before reporting an error. Save the complete cpuinfo
> before invoking the callback and restore it together with the local boost
> flag if the callback fails. Also restore cpuinfo if updating boost_freq_req
> fails after a successful callback, and report a failed reverse callback
> without replacing the original QoS error.
> 
> No current in-tree driver has been identified that leaves cpuinfo modified
> when ->set_boost() fails, and normal live policies do not provide a known
> reachable boost_freq_req update failure. Treat both paths as defensive
> state-consistency hardening for the callback contract, not as fixes for a
> demonstrated driver or platform failure.
> 
> Qoder, an AI coding assistant, helped analyze the state transition and
> prepare this hardening.
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Blank line above shouldn't be there

Apart from that:
Reviewed-by: Christian Loehle <christian.loehle@arm.com>

> ---
> Changes since v4:
> - Drop the previous-version Link from the commit trailers.
> - Add Zhongqiu Han's Reviewed-by.
> - No code changes.
> 
> Changes in v4:
> - Use %u for policy->cpu in the reverse-callback error log.
> - Move Validation and the complete version history into patch notes.
> 
> Changes in v3:
> - Reframe both paths as defensive hardening with no identified in-tree trigger.
> - Explain the synthetic fake-driver fault injection and drop the Fixes tag.
> - Rename the subject and update only the commit message; code is unchanged.
> Link: https://lore.kernel.org/linux-pm/20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com/
> 
> Changes in v2:
> - Initialize saved_cpuinfo at its declaration without changing either rollback path.
> - Retain Viresh's Acked-by and link to v1.
> Link: https://lore.kernel.org/linux-pm/20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com/
> 
> Changes in v1:
> - Save and restore complete cpuinfo on set_boost and QoS failures.
> - Report a failed reverse callback without replacing the original QoS error.
> Link: https://lore.kernel.org/linux-pm/20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com/
> 
> Validation:
> - v1 ARM64 W=1 object and complete Image builds passed.
> - The v1 isolated KVM fake-driver A/B exercised the unfixed and fixed core.
>   The fake callback invoked the real cpufreq_boost_set_sw() and then returned
>   an injected error after the frequency-table refresh. This synthetic fault
>   injection reproduced stale cpuinfo.max on the unfixed base and verified
>   restoration of the local flag and cpuinfo min/max with the fix. Successful
>   policies and global state from the partial-enable series were preserved.
>   It does not demonstrate a current in-tree driver or platform hitting the path.
> - v2 only initialized saved_cpuinfo at its declaration and did not repeat A/B.
> - v3 changed only the commit message and did not repeat A/B.
> - v4 changed only the format specifier and patch presentation, and did not
>   repeat A/B.
> - v5 changes only the commit trailers and does not repeat A/B.
> - QoS-failure injection, reverse-callback failure, concurrency and real
>   hardware validation were not run.
>  drivers/cpufreq/cpufreq.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..f5b1d6a84132 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>  
>  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  {
> +	struct cpufreq_cpuinfo saved_cpuinfo = policy->cpuinfo;
>  	int ret;
>  
>  	lockdep_assert_held_write(&policy->rwsem);
> @@ -593,13 +594,21 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  	ret = cpufreq_driver->set_boost(policy, enable);
>  	if (ret) {
>  		policy->boost_enabled = !policy->boost_enabled;
> +		policy->cpuinfo = saved_cpuinfo;
>  		return ret;
>  	}
>  
>  	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
>  	if (ret < 0) {
> +		int restore_ret;
> +
>  		policy->boost_enabled = !policy->boost_enabled;
> -		cpufreq_driver->set_boost(policy, policy->boost_enabled);
> +		restore_ret = cpufreq_driver->set_boost(policy,
> +						       policy->boost_enabled);
> +		if (restore_ret)
> +			pr_err("%s: Failed to restore BOOST for CPU%u after QoS error: %d\n",
> +			       __func__, policy->cpu, restore_ret);
> +		policy->cpuinfo = saved_cpuinfo;
>  		return ret;
>  	}
>  
> 
> base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053

