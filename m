Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372792;
	b=VGAi5RtEqvEnnVWY9Jb6PEKQL04erRkBUloIzF5XySh5OXf6rNwTuhmzLpzXQjRFgcQs
	 Z5FRowK5L8cap3ZvBFKUAeW7hdWbMqxnoZLlHpAmcQ8pOYViojENM1+IVEaND7m14NSj3
	 egcL1vqPwhJjRCRRuC4uK3+qfq0CfY2uNnATL1S/hr7FkMU6snI6vvabSNxuMzc1LWXbW
	 N9eAU2Zlaub67YzIJkibbFgJmr2oov7Dlill72aRsKPzn0Glt+Y1u3i1jpE+ag5gFiYg7
	 aIWKvI6bwT7l+WdxHMHiV5WmawoUZkK8V6Vo2soD1mq1zGyvQt6oaHbqcmNwZi2rZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hMHmXOxL+6GuZ1yJHzHx3wFYFbrGnX+9iTNKHe2tkAM=;
	b=iuK3mP1gUdhSGyTiJjOCqT2XuCVD5AM75zFQrUZ5NFPZ+qBj4Dy3pPsU6e3+99xuVoFF
	 U/Fv6uiuDND8ir0Y44YFeIh3q4Nnjd7RpQYeNHAn7m+bicXoD7xvuHsLLiFAFqkjYiY23
	 wAFuouuWNs7OaQHjh0nxmBvwfFDyrJ+65zWCWRWXBvGo2J/I/K+56ukLL+tKSo1RHi8aI
	 lyoAIHiibxVD2Ip9+u6j2SAztVyMRg0zJBexTNIl0X888OPFbHvyTmxbOTUPe08pSR5pH
	 2lrUXigAH2AWNgfdorJi3F9m5q7qq1fJLnLFd3xl6OoiHglh88aX+n7MvINzJE4GcMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzX77rkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1618606A329;
	Tue, 15 Dec 2026 22:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzX77rkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46591F01566;
	Tue, 15 Dec 2026 22:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372792;
	bh=hMHmXOxL+6GuZ1yJHzHx3wFYFbrGnX+9iTNKHe2tkAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bzX77rkgyNmmpyT9CIWMRPn69LYyeCianftdBYyJLgphSHzigLs6wcNVIlIsXpKvZ
	 MramTtExBei3BL/NI7/Z9eJCVSKXStJPJ4BIPS5FW2GnjDRPgnEmGrfQsCegkH9lHq
	 8V+CV88mXFYz0SKL5Z/RRRiMAZJFCNFlDf6CzXph+ExEZv1aKAmluJhIvvFipKA3H4
	 o8lvKVQhtMd2zQ0Fql7WU789F7h0oQ1oeLB7NtDk2iGXfj9/HRzrNVGHfAv8Fy1IBA
	 i37gh9anubiv0+/ap3gJtC9M1fMkyO57XtvbK7ebKFUUl/klgMKt2CUFVRS1X+fM5S
	 KnqJi+CVJc+mw==
Date: Tue, 15 Dec 2026 22:13:10 +0000
From: Yixun Lan <dlan@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <20261215221310-GKD253862@kernel.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>

Hi Shuwei,

On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> Add a sync_initial_opp flag for platforms where multiple policies

I'm just wondering if introducing the flag is really necessary?
If possible to do the sync on condition of a) multiple policies +
b) with shared regulator (probably doesn't hurt? even is false)

BTW, if the flag is still needed, suggest name to 'need_sync_initial_opp'
which more readable for the goal..

> share a regulator. When set, apply each policy's initial OPP before
> calling cpufreq_register_driver().
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>  drivers/cpufreq/cpufreq-dt.h |  1 +
>  2 files changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index eb15650f99bf..f4a861bc88dd 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>  static int dt_cpufreq_probe(struct platform_device *pdev)
>  {
>  	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
> +	struct private_data *priv;
>  	int ret, cpu;
>  
>  	/* Request resources early so we can return in case of -EPROBE_DEFER */
> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
>  		if (data->have_governor_per_policy)
>  			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>  
..
> +		if (data->sync_initial_opp) {
see above, can drop this 'if'? which mean no need to add compatible data

> +			list_for_each_entry(priv, &priv_list, node) {
> +				ret = dev_pm_opp_sync(priv->cpu_dev);
> +				if (ret) {
> +					dev_err(priv->cpu_dev,
> +						"failed to sync initial OPP: %d\n",
> +						ret);
> +					goto err;
> +				}
> +			}
> +		}
> +
>  		dt_cpufreq_driver.resume = data->resume;
>  		if (data->suspend)
>  			dt_cpufreq_driver.suspend = data->suspend;
> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
> index fc1889aeb4f1..e926298520fa 100644
> --- a/drivers/cpufreq/cpufreq-dt.h
> +++ b/drivers/cpufreq/cpufreq-dt.h
> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>  
>  struct cpufreq_dt_platform_data {
>  	bool have_governor_per_policy;
> +	bool sync_initial_opp;
>  
>  	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>  					    unsigned int index);
> 
> -- 
> 2.55.0
> 
> 

-- 
Yixun Lan (dlan)
