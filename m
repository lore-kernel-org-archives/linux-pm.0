Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849440;
	b=xox4paZh5XZFs6w1aR5JiHM5MPeK0sAu4U+/LJ2hilyJpctAp0rnAN73icq+RpntcbYy
	 dPluNpET1coiIKDX3fSt8MUGtFCDFj9R/4Nm6qKZVegzO3LukdyREmO7mt482T8zVZ7fK
	 ZflBWo0YHXyARCiqwO6+bw9RAgkJ0TyeuNPfOLnWM3Uau7jJoDitvwM/KY4PVAkMzfIRo
	 Q2l0IYCcKDB0ggUmQFWhLCDOgcScynZJs6tkER7ZlnTeugpLxx7laWg+BAzhIYz5iX8Lr
	 cS8UXVP6sZruemw6F1vfr4saaLMmaUv7OZZgweZrfq2tTW99vcUl5DWc8c/XpiKajvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849440;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8j90FeRuRKq4nWVQHPon5wBm3/S4ENvjr1DhnxJxkNY=;
	b=nuMCpHXOhkYXirObAMiapR/dFC8SMioIXFrpZNzENOwfunjqiuKnuFSySdDQQmAg1fPa
	 N7SPjmWTFJHzudV+eF8AsJWncwM6z/R3zxRA4N5EAs9m05Be4L8HXr0zVoPTZxKe8Kjct
	 FmiMJc2Bz2Y+bs1dj/UHToJ7JwgLGdRTodi88Ka7x2YGuo7zKhpJdJlf9P6Ms1u59rBNo
	 zrasQcTRvmCTk7PNMy03hiX933oF/1zJc2VAjtopjJ+H6+HxG/DHfcdSM+zDtITWWNDbf
	 kDSwA2S8x4HCapTnwATprX6WX4z3p8glZaLsibXCFHbG9urTVQQX3LV09HxWvfv1eXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TO+q8Q7C;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ACB606A31A;
	Mon, 21 Dec 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ACB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TO+q8Q7C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797849432;
	bh=7SSexROLgg/7IUD4DiqOK0ArlNxTu+pEdCx/mzkdlN8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TO+q8Q7CIDN35K5vpKG1oJMKpWVXvh+/1SzffhzaXlpvoHtxyAnxI6c1UtywWC1B+
	 weNkPpGF4Eh6Ewu6hTQumhI2Aja64CX5h+I91Z0sjzNmvA8g3+EkwqfVCCl2mxsmvb
	 i/8YQMumk+hq2GAOLLWVi3TYtV9QPNZw83kuXpjp+DoX+nhDUipEwQaKUPQvKmuv7x
	 n5B2pSBaraPw98XAD8TItV1G4G9LgN+AWSSG0rHMZ684s9Xuaguo4mlsy1CeCbqqEF
	 ygC1vhFY+GUaaqqf7zQwMQKSKIouSONuiq1o3rcpI8HcyhqUwNFJKBI/7Ca8yuLD7+
	 /iz/rQ1RxaKBg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 16DF017E04DD;
	Mon, 21 Dec 2026 11:37:12 +0100 (CET)
Message-ID: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
Date: Mon, 21 Dec 2026 11:37:11 +0100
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
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
To: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 09:11, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The driver limits every Vproc request to the SoC's proc_max_volt. For an
> OPP with a higher voltage it asks the regulator core for min_uV > max_uV,
> and regulator_check_voltage() answers with BUG_ON().
> 
> Such an OPP is a device tree mistake, but it should not crash the kernel.
> Disable these OPPs when the table is loaded and print a warning for each,
> so that the rest of the table stays usable.
> 
> No in-tree MediaTek OPP table has an entry above its SoC's limit, so
> nothing changes for them.
> 
> Found while adding support for MT8135, which is not in mainline yet and
> has a limit of 1.25 V. An OPP at 1.275 V crashed the kernel during boot.
> With this patch the kernel boots and disables that OPP.
> 
> Prepared with help from an AI coding assistant.
> 
> Fixes: bffcd33313dc ("cpufreq: mediatek: Record previous target vproc value")

That's not a fix, you can definitely remove that Fixes tag.

I have some doubts, because you're talking about something that is not upstream,
and that needs a wrong devicetree in order to actually crash the system... this
looks like being defensive programming and nothing else, and this is really then
a nested loop that goers through all OPPs for each CPU...

I'm a bit undecided honestly, but still...

I will leave the decision to the cpufreq maintainers: if you are okay with this,
the code looks good to me.

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
> further MT8135 patches that are not posted yet. The kernel was started by
> kexec from the vendor 3.10 kernel; a cold boot was not tested.
> ---
>   drivers/cpufreq/mediatek-cpufreq.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/cpufreq/mediatek-cpufreq.c b/drivers/cpufreq/mediatek-cpufreq.c
> index b3d059a2e42d..cefc644e7962 100644
> --- a/drivers/cpufreq/mediatek-cpufreq.c
> +++ b/drivers/cpufreq/mediatek-cpufreq.c
> @@ -381,6 +381,33 @@ static struct device *of_get_cci(struct device *cpu_dev)
>   	return &pdev->dev;
>   }
>   
> +/*
> + * Every Vproc request is bounded above by proc_max_volt, and the regulator core
> + * treats a target above its bound as a bug, from the cpufreq governor's thread
> + * with the regulator lock held. Refuse such an OPP when the table is loaded.
> + */
> +static void mtk_cpufreq_disable_overvolt_opps(struct mtk_cpu_dvfs_info *info)
> +{
> +	unsigned long max_uv = info->soc_data->proc_max_volt;
> +	struct dev_pm_opp *opp;
> +	unsigned long rate, uv;
> +
> +	for (rate = 0;; rate++) {
> +		opp = dev_pm_opp_find_freq_ceil(info->cpu_dev, &rate);
> +		if (IS_ERR(opp))
> +			break;
> +		uv = dev_pm_opp_get_voltage(opp);
> +		dev_pm_opp_put(opp);
> +
> +		if (uv <= max_uv)
> +			continue;
> +		dev_warn(info->cpu_dev,
> +			 "%lu Hz needs %lu uV, above the %lu uV limit: disabled\n",
> +			 rate, uv, max_uv);
> +		dev_pm_opp_disable(info->cpu_dev, rate);
> +	}
> +}
> +
>   static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
>   {
>   	struct device *cpu_dev;
> @@ -464,6 +491,8 @@ static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
>   		goto out_disable_sram_reg;
>   	}
>   
> +	mtk_cpufreq_disable_overvolt_opps(info);
> +
>   	ret = clk_prepare_enable(info->cpu_clk);
>   	if (ret) {
>   		dev_err_probe(cpu_dev, ret, "cpu%d: failed to enable cpu clk\n", cpu);
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261218-b4-mtk-cpufreq-opp-limit-ec4b544e7ebc
> 
> Best regards,
> --
> Erik Peterson <emcp@enser.io>
