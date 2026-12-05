Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.87.244.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500605;
	b=V4ojMVFUtg0uCvUSQZyrzz0GMdxWUEnneb+FwSzbimW15w4dXB4BRdoyffteJfk0pR8P
	 TN/XlPn2mA2oqIWM2Kx1zWDUhKmUQSCPtxwmilUXKNzO0wOxly3ZkolwJlU8Q3RK5g7KA
	 I9dU5xw02vyGRbYdvGGtM10GO5Cq/5tFIPzw4BY2ejNzrQt7Z0l+W/u5FE6PeAblabu1p
	 ZKCyk8bCDqIHDue8PJuapUA/5TdNJlTs3bME/OO9QVxGbMtY6eDmpTihEcSzYM/bKdMJx
	 /2cF4xnIzbAQQcUAS+JYrsqz83CZgWmx3fNNqpPvsDNNp83UJgdibTDd3m+uLhd4j4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500605;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z8n1F/ZlCDzXwRVJ/9mL8Jk/s0Idxg0N4gnCXO4/lI0=;
	b=YTM72vIdJ//TztdEIebgNFAKUCHD3mdF5jjjcPUoAlunWALkEvGb7ZY+A7e8U+ngEgr6
	 uf+z7/3j2TcVINoTVwf9NPol00DvlrxzO37NVUHTy2//Ci0poqOMnDNZITL30G5NJu1Rb
	 mDg4r5+TOnbZLdWlu5it0GBLc1FLUaadUXbNcgt80vGUQjVlkMxTOE7C8z8DgZavUQbPO
	 I3uRYL9IImeCXr/uVRYge+A96eOF7qwrScjJBTGn/ntygGm2J44b9Uf4THTi/2Ch9HGax
	 fQwduk2wfo+83VATDxlROYXvxYsRutuNRaYN+40C5oJF3lGhpgIMEy3p2cU2jzrczRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=arvanta.net;
	spf=pass smtp.mailfrom=arvanta.net;
	arc=none smtp.remote-ip=93.87.244.166
Received: from fx.arvanta.net (93-87-244-166.static.isp.telekom.rs [93.87.244.166])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0678606A32F;
	Sat,  5 Dec 2026 19:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0678606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=arvanta.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arvanta.net
Received: from air (m1pro.arvanta.net [10.5.1.11])
	by fx.arvanta.net (Postfix) with SMTP id 60FC541E;
	Sat, 05 Dec 2026 20:56:37 +0100 (CET)
Date: Sat, 5 Dec 2026 20:56:37 +0100
From: Milan =?utf-8?Q?P=2E_Stani=C4=87?= <mps@arvanta.net>
To: Natanael Copa <ncopa@alpinelinux.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Aurelien Jarno <aurelien@aurel32.net>, spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: dt: Set the initial OPP to apply its voltage
 constraints
Message-ID: <20261205195637.GA35858@air>
References: <20261111130430.10359-1-ncopa@alpinelinux.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261111130430.10359-1-ncopa@alpinelinux.org>

Hi,

[ sorry for late answer]

On Wed, 2026-11-11 at 14:04, Natanael Copa wrote:
> The cpufreq core skips requests for the current frequency, so a policy
> has no voltage constraint on its supply until its first frequency
> change. Another policy sharing the supply can then lower the voltage
> too far.
> 
> On the SpacemiT K1, both clusters share one supply and boot at 1.6 GHz.
> When policy0 scales down, the supply drops to 0.95 V while policy4
> still runs at 1.6 GHz, causing random crashes during boot.
> 
> Set the OPP for the current clock rate of all CPUs before registering
> the driver.

I tried to reproduce crash on banana pi F3 and spacemit musebook (K1 SoC
both) with kernel 7.3 and 7.4-rc series without this patch but in all my
tests clock works fine with different schedulers.

I'm using mainline opensbi on these machines and not vendor (spacemit)
one. Maybe because this all works fine in my tests.

-- 
Kind regards

> Fixes: 3b9c34556fc1 ("riscv: dts: spacemit: Add cpu scaling for K1 SoC")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Natanael Copa <ncopa@alpinelinux.org>
> ---
> Reproducer, booted with cpufreq.default_governor=performance:
> 
>   # echo 614400 > /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq
> 
> buck1 drops to 950000 uV while policy4 is still at 1600000 kHz, which
> crashed my board within seconds.
> 
> Tested on a Banana Pi BPI-F3 with v7.3.3 and v7.4-rc2. Without the
> patch, v7.3.3 crashed on every boot with schedutil (three). With the
> patch, the reproducer keeps buck1 at 1050000 uV, and five boots with
> schedutil were clean on each kernel. Not tested on other SoCs.
> 
> Other OPP users that never set their current OPP have the same gap. If
> you would rather fix this in the OPP core, I can rework it.
> 
> Found and fixed with the help of an AI assistant (Claude). I reviewed
> and tested the result.
> 
>  drivers/cpufreq/cpufreq-dt.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index eb15650f99bf..2646dda10aac 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -153,6 +153,30 @@ static struct cpufreq_driver dt_cpufreq_driver = {
>  	.suspend = cpufreq_generic_suspend,
>  };
>  
> +/*
> + * Set the OPP for the current clock rate, so that its voltage constraints
> + * apply before any policy can change frequency. Otherwise another policy
> + * sharing the supply could lower the voltage below what this one needs.
> + */
> +static void dt_cpufreq_set_initial_opp(struct device *cpu_dev)
> +{
> +	struct clk *clk = clk_get(cpu_dev, NULL);
> +	unsigned long rate;
> +	int ret;
> +
> +	if (IS_ERR(clk))
> +		return;
> +
> +	rate = clk_get_rate(clk);
> +	clk_put(clk);
> +	if (!rate)
> +		return;
> +
> +	ret = dev_pm_opp_set_rate(cpu_dev, rate);
> +	if (ret)
> +		dev_warn(cpu_dev, "failed to set initial OPP: %d\n", ret);
> +}
> +
>  static int dt_cpufreq_early_init(struct device *dev, int cpu)
>  {
>  	struct private_data *priv;
> @@ -251,6 +275,8 @@ static int dt_cpufreq_early_init(struct device *dev, int cpu)
>  		goto out;
>  	}
>  
> +	dt_cpufreq_set_initial_opp(cpu_dev);
> +
>  	list_add(&priv->node, &priv_list);
>  	return 0;
>  
> 
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> -- 
> 2.56.1
> 
