Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829506;
	b=wCQqF0asv5H/e6sA/6ICe8a+4/ng4iVKALSRvN3jcq5iNHuMjKar/mmF5kkWtek7gjfk
	 tVGJkSdkI0U+xaRX1QlW/HAvHTogbYmXijE0U3gqDp2oB2NE316Hs7rPS0RbBo68biJyI
	 vToPxU1p6XnlIcY/mZpVOPda2dXjLzVTXYO9MeQtFcgCGS58zWaFImT+qgL9EMAArAN03
	 ULr78cmwBQ3iIHqpxjcZtdo/L6gqnbtGrCzg68VhFKHGq6aSFAFJWxAk+pszTgpOiy92i
	 ludGmGoaBW3LNtO9PFzY0KHI+ZAHUBJr8DXDUvbw7ruxXCQakdefbk7vmXxBnmAMfBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
	b=BYiUMzoyjHpuzFDUysq9Sl/2OHZaXA2QO01RWjdwhCeYKtd8e4CsdtLNfhzwMAIblIB4
	 PsNPGUjsjZa8qwURqGNmevg400L3LJdlBZdjYZwK6KHk99b8IaMvfUIVq/jSx9qHTfkW7
	 64g/j0sD8hVAg9kRK4NJZ0d0Pj7iAmL710UwtLnJOWtO9nLb5Q9CwxVQ6+s4IWedFqLlB
	 3iTUckWJ7ljbQ+3TWdaEfvzXwAMV2gqiBHEnLzDXb12ZHhRJ7RXwRBiiUo6YLhUvgqvSO
	 1sNMyzEo7umUJe8PL+sfd1eWErp2QdC2csXVuJU1L+tGhsjLnUhwwFngc3uyPDvfbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZjTslGlL;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F316D606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F316D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZjTslGlL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so882764eec.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 21:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829505; x=1798434305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
        b=ZjTslGlL87pUrjMmRC32ww54kMqZSv1O6BwoTax542ZPtoI/JhsnTuZth/hkhgER2n
         Y99jPESdPecKv7cJdjbrBU7UWOC7hYRiHw3HVu4i8ZlNRR7Zo0aMNYLTrYhalJSDhlHy
         cEn1M2wFCtDfidia1vjsJUmwt3J3BzGD3IgudkM0DGsywKL+19z7AB7izyLMUD5StQYG
         PgK8/7LkV3j4lGpzjQdiGiTPBFnRFrivhUZUV7hEk7dtnLqOBdt3C/rs542f/f3LgBHh
         5+hQi6BPfxrEWQzdcQDpluYtCFN2CjcaErOHu6lrFoNJ/xKbdgB41P0WaoVhtjrv4P3k
         rJgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829505; x=1798434305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
        b=iwoStnU+6SVg0pLIo6fyrNv3ErkeJC24dADWHco/YPD4Pk+cf4DATo5uMhCy9duZmL
         MNEU2bE2a8OtdUy6kP0q6vCSTFrcYuqzU1FWdMB70s8z8UVpuxiiY/DbgmVQNDwSUtGI
         bAMRo1fo0UL7e9Xkb1WhTlS0/oxTDo/kyoF+eSrA5+XZB0zG+ZjGoUXqjEtBsWvDL82w
         6dpTnmtMrqiG4A1wAq8gpPPlq+BcTnoAtqGe192Et5fpoEkqHAPCxMkKI2QBmWBxACti
         uE5o/f6wwLX70YBm9TQI5daheqCfBZ0CocTlvfaIIyaM96dphpxPIYZX6Hofz733BMvL
         u9Xg==
X-Forwarded-Encrypted: i=1; AL+hErGF+ETPqkwgnPgbx3aPgIG3FIksW1MDj5OKw8Cw8ziawk0nnc+ns/4gLuUzIW8klWCcbTgvO+ZYnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxSN+6iTcaOKnGHtJmSWqoSuQSVLygbZOsPe5nXWi03nLV7F04
	Nc4cq3t36I/tNLZScOkNK/dbIe/UZgreKtOHWHLTdGo8aBCrK2GndUz6lIQZMlx0vOc=
X-Gm-Gg: AZFdTZfB7QvuSLsZ3nH3H+p6rgE3CsjLUAfl8UoNlSzqaqv6UbIpp/7p0+jZcGYrZz0
	zy5z6zUJDbGXJFdJVpFNNDwbYSWh5UzCJuVRcAiBscqHj/RlgLpjxeT+s//0RC3lzT9JG/9KkfM
	PAm/SYxxWq2XOXHDWulAw7mebt40OOF76es3TW0k+20Z4K+v3Hhn2z3xEHT8UdJQaznFnK0wwUb
	MuRxc3uXV338218QoA3pUAG/hFkoPQES+FqJe7BYXyMKeR4jWXK8H3nQg/e28DyQ+dumRHpLwS5
	sJV0KoPvE/mcqR67RHxva9h2XNlYDwZ+h6FsNibFB/Cjk/+6PPu6rNhc9KDASP5W6uuHf7jd2Ii
	nG2Nq0gOiAvPXWA41Wnm7eNWxe0lU7jJaYK9aA1UBXwpDxlqvc3yRpZbzzrbKyb1fgOt52+ds4i
	IqmiIhk3w6y2Zn9BARKspIvXN6RS/hVep2THjo4INVEQrqp2KP+KRDMkJE50krruerVQ2HyIfiG
	tU0K31BxCv13hFInkCv8XvKmUs3jzRI0+JAUDijqP4QrRx+ubdJRx3OYL64h5FFHaFTCkHh7ozR
	YeJ5FVaydgMyYqt6oYHrmYYQURrLLqA9JgTL/WDEX7BOe0k1cSss
X-Received: by 2002:a05:7300:6146:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a9a0d3c49mr9173202eec.5.1797829504805;
        Sun, 20 Dec 2026 21:05:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20903801eec.17.2026.12.20.21.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:05:04 -0800 (PST)
Date: Mon, 21 Dec 2026 10:35:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: chuan.liu@amlogic.com
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v3 2/4] cpufreq: dt: Support multi-clock OPP tables
Message-ID: <ayizfY-Mv3vCUgQg@vireshk-B250M-D3H>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
 <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>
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
In-Reply-To: <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>

On 18-12-26, 17:12, Chuan Liu via B4 Relay wrote:
> From: Chuan Liu <chuan.liu@amlogic.com>
> 
> The cpufreq-dt driver currently changes frequency through
> dev_pm_opp_set_rate(), which is intended for single-clock OPP tables.
> 
> For multi-clock OPP tables, use the first clock as the primary
> frequency key to find the target OPP, and pass the complete OPP to
> dev_pm_opp_set_opp(). This lets the OPP core configure all clocks
> through the OPP table's config_clks callback.
> 
> Keep the existing dev_pm_opp_set_rate() path for single-clock OPP
> tables. Use dev_pm_opp_get_clk_count() to select between the two
> paths.
> 
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
> ---
>  drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index 7d5079fd1688..10189b66c310 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -31,6 +31,7 @@ struct private_data {
>  	struct device *cpu_dev;
>  	struct cpufreq_frequency_table *freq_table;
>  	bool have_static_opps;
> +	bool have_multi_clks;
>  	int opp_token;
>  };
>  
> @@ -51,9 +52,23 @@ static struct private_data *cpufreq_dt_find_data(int cpu)
>  static int set_target(struct cpufreq_policy *policy, unsigned int index)
>  {
>  	struct private_data *priv = policy->driver_data;
> -	unsigned long freq = policy->freq_table[index].frequency;
> +	struct dev_pm_opp *opp __free(put_opp) = NULL;
> +	unsigned long freq = policy->freq_table[index].frequency * 1000UL;
>  
> -	return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
> +	if (!priv->have_multi_clks)
> +		return dev_pm_opp_set_rate(priv->cpu_dev, freq);
> +
> +	/*
> +	 * The cpufreq freq table is built from the OPP key, which is the
> +	 * rate of the first clock. Look up the target OPP using the first
> +	 * clock's rate, then let dev_pm_opp_set_opp() program all clocks
> +	 * of the OPP via the OPP table's config_clks callback.
> +	 */
> +	opp = dev_pm_opp_find_freq_ceil_indexed(priv->cpu_dev, &freq, 0);
> +	if (IS_ERR(opp))
> +		return PTR_ERR(opp);
> +
> +	return dev_pm_opp_set_opp(priv->cpu_dev, opp);

Why can't we have the same path for both single/multi clk case here ?
What about using find_freq_ceil followed by set opp for all cases ?

-- 
viresh
