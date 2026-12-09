Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809784;
	b=c9fzto0hHPRTBfKAIVfolGGHHWabibt3pg+8TJuQgqlalKaRxVSyNMzvu7qukCQ3RgFE
	 z50m0KX8+IMCgB7OsKtwzdXLNQcpIcUPpXidunXf4lsZjTYgFlZJLF395vGflOtichmV1
	 RDaP8aM+13Sm23TZVD9ekqNTa4Yfd5gKfh3AAOzEsLXlSaR+kq1ms00rZML3i4kIwb7s/
	 /TyylFNpMowwQZMMYYp/D7C7W0yev236K6/HaU4JVlu/VbTMBSEPar9isuiZCk8UhsNwX
	 CP7yzlx32Dsbg5pRXeucBfGrE7OLPby/USM2nhDO/wmxxzh6OGrkBRz3xNClMO1kxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809784;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=wSiBIgG34GKT021R6t7eRVfxCxAfSS+sUgFJxVoUCzs=;
	b=L1HAwU3uBxPf75f7xtWzIoeA46MWCTwCNyOozoYq5ccFHpZphK971ow7a6Z1D6r8uYqh
	 GF8jaxWbIW1w0zdza/preBIXhUHIL098exOZYHTdtmONyezt8B5sjztDiAR8oEN0y4Ife
	 wXOyzftCoB9WsOHsfMioA7kyynK1RczyD3UjWlxEUlXTd4bTLE0dvtP6z+drXDDQNax0j
	 V22AAZRBpZX0MQe1TwrKga21Luf6fU70gtgmwSuZF/5sk1WkwakoR6IDmIYZO4WRXADWH
	 3VKVp2XPMv5x1ZK7ERDCISVTey+PAGiWX5yNShXBIOHeSRuAJ9cONsdYlQPMdhzGtXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV9lc1td;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06723606A33C;
	Wed,  9 Dec 2026 09:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV9lc1td
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40CD1F00A04;
	Wed,  9 Dec 2026 09:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809783;
	bh=wSiBIgG34GKT021R6t7eRVfxCxAfSS+sUgFJxVoUCzs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QV9lc1tdOqCJHvxfb66m6lrXHHw7FniDNAtNn1dsA+Y9LBE4Cz7mr3gcZetd5x2EW
	 r+1pXCOQXveN9zek23WJNZGoYJjVi+ZkTgOV1KpkpqJCLrUN4qoBA1oxmqTi5f2nD1
	 5etUV1rhemZWANE01BfDYKWz4Q/SPKlguq1vGPCOCVexuD04lMpy/2yADgj9+N/ce7
	 DDsYETuD5A3xvXDLOCqRbohH1HAKafIAn1jJaTLDGqZaJpsyMXRi49fufHK5x8rGlN
	 99voK8bL8INgrg2QKgUHigDDFVLGarIb4kKkF0bSf3xOu2puJEDi1aOLaX0oUFV19j
	 /nG1zK6MK+GZA==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/4] cpuidle: exynos: Let AFTR state handle RCU idle
 itself
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <20261204111722.1354682-5-m.szyprowski@samsung.com>
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
 <CGME20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4@eucas1p1.samsung.com>
 <20261204111722.1354682-5-m.szyprowski@samsung.com>
Date: Wed, 09 Dec 2026 10:49:38 +0100
Message-Id: <179680977840.66300.2008206897520288733.b4-review@b4>
X-Mailer: b4 0.17-dev

> @@ -367,7 +370,9 @@ static int exynos_cpu1_powerdown(void)
>  	if (soc_is_exynos3250())
>  		pmu_raw_writel(0, S5P_PMU_SPARE2);
>  
> +	ct_cpuidle_enter();
>  	ret = cpu_suspend(0, exynos_wfi_finisher);
> +	ct_cpuidle_exit();
>  
>  	cpu_pm_exit();
>  
> diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
> index 3ee142ced666..89894bebba18 100644
> --- a/drivers/cpuidle/cpuidle-exynos.c
> +++ b/drivers/cpuidle/cpuidle-exynos.c
> @@ -45,7 +45,9 @@ static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
>  	if (ret == -EBUSY) {
>  		/* CPU1 is offline, but not yet powered down, fall back to WFI */
>  		index = drv->safe_state_index;
> +		ct_cpuidle_enter();
>  		arm_cpuidle_simple_enter(dev, drv, index);
> +		ct_cpuidle_exit();
>  	} else if (ret) {
>  		index = ret;
>  	}

https://sashiko.dev/#/message/20261204111722.1354682-5-m.szyprowski@samsung.com
Looks valid.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
