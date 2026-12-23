Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068739;
	b=ZpWN0vl2+9E68pdDMjrWDUT2n7Bp6UzqMb8J7HGbFafOxcFmQCiJBUSV1nKseJQWbmxw
	 KthEQ0VdW0KrM56oWp4Sqw++qzmNts6oOowG1/Gu002N2oOqOGyKMs8EzEx2r2QokgQi3
	 q5aG7h2sjsDtMBYo8qrL/xMoo/5WHWx5ybQLT5yJmLvGpdOrvP/Fl2VsoIspZX20WHpgZ
	 po8kEGxBPap1M5+OaQXbPGruG3npqVng0GnUsv5dW1msyHkgZze1p0xfOMPb3bYnzZvIs
	 w1Ccr8MQNA1pBvSBIeK/ioU+7Jf2OGQpH4pHMNLxIuYrV3mPJ/5tzP4lX4Act2ZnavA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068739;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0F/gkDa1bUAdY2mSFisvGE1DmHVBD7ySTev9ufuZois=;
	b=Q2q2bHKmU596mBy7KJ6zd8bEkFH5cr2lVVsashtcCqEkzviFhJQaHziJm0Lq9jO4TQ6l
	 p+NkoC6HwjbsdclR1tn3mgiuTKEU1r3l6D86FxyJDOYRslMUmy6cnRfswyrE3mF+M8umL
	 9Vshf8oM1/rlcRnypXXKCUZnHH3VqYtqwiBWFQ0r8fz8LUNP+nscERWCTZEb5FiLIZMh/
	 Bupd62gcnw0e6ssy+giUxSbBmSmvtb69te7M/8qHha/d/XfpSD6EaP6XmRaRR1R1GG0dV
	 OX7HD3jb9Je0DNCN77DJe60Xo6wnxHRltYM5YNnrlLBAbwJMATIclHbjXMR4+c7A0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zx9wK3Cc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45BEC606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zx9wK3Cc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6C0FE1477;
	Wed, 23 Dec 2026 15:32:14 -0800 (PST)
Received: from [10.57.1.177] (unknown [10.57.1.177])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5908B3F85F;
	Wed, 23 Dec 2026 15:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798068737; bh=zYskhtUmnSI5pyeTZfYxlk1mGDVyrqAsk6igpk5n3YM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Zx9wK3CcnS+Aq0WLaxyRj6VpNlhYN52LGCYkwjJwHM4bMiZKHEp5cQ74Ejxq3dtTn
	 EeM9TTaat9jgTpgnIRDvDSXEVcDEERdChIc6d8HiezlL1qWHTxhQCPjZH1/byFyWuv
	 v72lr9IdxEPZA8dk/Y0M5bDvp5iimFeaXfR4i3yA=
Message-ID: <4091608e-d010-43e1-9674-6f4b047468cc@arm.com>
Date: Wed, 23 Dec 2026 23:32:12 +0000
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
Subject: Re: [PATCH] cpufreq: CPPC: Harden autonomous mode rollback
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
 viresh.kumar@linaro.org
Cc: zhanjie9@hisilicon.com, zhenglifeng1@huawei.com, sumitg@nvidia.com,
 linux-pm@vger.kernel.org
References: <20261223034144.256953-1-jiangtianfeng@linux.alibaba.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261223034144.256953-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 03:41, Jiangtian Feng wrote:
> Restoring the previous autonomous mode can itself fail after a bounds
> update error. The existing rollback ignores that reverse callback failure
> and always caches the old mode, which can diverge from the actual hardware
> state.
> 
> Check the reverse callback, warn when it fails and read the actual mode
> back. If the readback also fails, retain the requested mode as the
> best-effort cached state. Preserve the original bounds error and the
> previous min/max limits. This does not claim transactional recovery of the
> hardware state.
> 
> Qoder, an AI coding assistant, helped analyze the rollback and develop the
> fault-injection coverage.
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
> Validation:
> - Direct-production store_auto_select() A/B harness: the base reproduced
>   stale cached mode in two reverse-failure cases; the patched function
>   passed all six scenarios, including reverse restore failure, readback
>   failure, actual disabled state, restore success and initial errors.
> - ARM64 W=1 drivers/cpufreq/cppc_cpufreq.o build passed.
> - No real hardware autonomous-mode transition or power effect was tested.
> 
>  drivers/cpufreq/cppc_cpufreq.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/cppc_cpufreq.c b/drivers/cpufreq/cppc_cpufreq.c
> index b2af24ae5008..fc8ae6728e64 100644
> --- a/drivers/cpufreq/cppc_cpufreq.c
> +++ b/drivers/cpufreq/cppc_cpufreq.c
> @@ -933,10 +933,22 @@ static ssize_t store_auto_select(struct cpufreq_policy *policy,
>  
>  		ret = cppc_set_perf(policy->cpu, &cpu_data->perf_ctrls);
>  		if (ret) {
> +			bool actual_auto_sel;
> +			int restore_ret;
> +
>  			cpu_data->perf_ctrls.min_perf = old_min_perf;
>  			cpu_data->perf_ctrls.max_perf = old_max_perf;
> -			cppc_set_auto_sel(policy->cpu, old_auto_sel);
> -			cpu_data->perf_ctrls.auto_sel = old_auto_sel;
> +			restore_ret = cppc_set_auto_sel(policy->cpu, old_auto_sel);
> +			if (restore_ret) {
> +				pr_warn_ratelimited("Failed to restore autonomous selection on CPU%u: %d\n",
> +						    policy->cpu, restore_ret);
> +				if (!cppc_get_auto_sel(policy->cpu, &actual_auto_sel))
> +					cpu_data->perf_ctrls.auto_sel = actual_auto_sel;
> +				else
> +					cpu_data->perf_ctrls.auto_sel = val;
> +			} else {
> +				cpu_data->perf_ctrls.auto_sel = old_auto_sel;
> +			}
>  			return ret;
>  		}
>  	}


I looked at this previously but dropped it because relying on a
successful readback after two failed writes didn't seem like much of
an improvement.

If the rollback takes effect despite reporting an error and the
readback fails, we now cache the wrong val here and 'restore' it later on.
