Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119972;
	b=R0goHDUfLw8CnahzGzAhQ4x8uwoKUa9IrEQBJWVh1VI+qAK2Y6pnxMuRm1U0D01wbdfI
	 FEFlHVokIw5MLFr3Etlp/yNUrX6O+b5hp6Tf8uRToLTr8l6/SsNlhzHX1xxPBO+MvJ//q
	 WKgHooRrZkXh8p32xKMBxYlYm1YEDjX7xQjLnBj01airXI45Nzibp8PP/gFTiUy5x1n7R
	 zQp3Lxfbr9vj/9gwsafnijbq9RxDjTcTDcifMu/cER5sj9aK5eHwXlFTtU/cRU4LmKN/l
	 U8YD37znz8g6Fp8D+FTsiT5QBtFJ+hHzKrgf3CxmwUvPkbLiUYHLzClpxi4mMroUrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zJPfoxN43RDquqXdqiaULU423Eh9oh89Rabz/3P+w3U=;
	b=D799B12mpHMmQfd0EcRkmcw1GFwjFfJxO/SrvPh9cbkvXWIh3lr5EjK/25PSgZbKyQ/O
	 VI2htW8Suu4ZjW2/tK8GOtd7t5WiAk5mu2CLKazB8xmYDz7yphQoABxidGWprQmH7bRxT
	 epqnL6O1k/kcIIRPykeq+5YbHt3m8efLHZYIXcsEeSfKzyClbPSgrZB3Fq0NtC1gPyP0U
	 ZCBBX8BZaXQBesrQgpptlka4WP/64OrfPz8lbi7OAFafaDFquLbFYAZYCFKA9GQOkSMGQ
	 x7M8sFF3HaOEDDp0Zhfp7PPJ0UjVaB6QEhShbtUqkdprJBmFAex0mLlJygKHUWaIVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vyWcPAos;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73907606A330
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73907606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vyWcPAos
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386b8f2f671so6874706eec.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796119971; x=1796724771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJPfoxN43RDquqXdqiaULU423Eh9oh89Rabz/3P+w3U=;
        b=vyWcPAoslqxKkXau3zPT8UKfBngPJBLGT3UUEMEGZDiU4ftOPltadbuKvLhHnojH11
         EsERTlII218ZJLAwIv/Ni92aG2SD6CWPYHVogs9Tj8MGvt7T+DhuO7AvWIWRvSHW2+kX
         cHRtK2cKz3LP1kEyoU9sJPMsIuYmDIRn+/MV++nb7kG7Ym9/7ovmGiqbCLWB48fO6vH/
         64QkriGQTjBe8Hy6e/DSbbZZPqHdmqRF8Df+7yYut1D/udrLUfV1TscU/nDAYmYUEvO/
         MOBXw8gdRJqPCHqNov/ByWJQG9Yf8jxn8Hf4s66HYzKeMCukajmgVQ29ti7WhuoiIKSz
         0uEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119971; x=1796724771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJPfoxN43RDquqXdqiaULU423Eh9oh89Rabz/3P+w3U=;
        b=ge2ZPhWikl5s0lUQDy6Wch0kooQeG9vf/gX5ErS+JCbAahWMUD+UEjTiI7J4hW2Fbs
         XrPgXwPPp8onXQki22To7yZmqh794JJYX8n6/8T+vZaY8uIjZDqgDRT9zFi2CPwJbcor
         RwYs1cGHEEal5UHx30UiLD7yFdLOMMaKP9NnNw8wg7CjHHoXvGY5XMRKL3sKhZXAupWc
         SGRFW7E8ytqc2izCx0ReWA9XsbZomKgKyvzqqZ9iP7QoY7oy1n5MwfyEntawVHSi2YZk
         kn8ZjFPtSbW0sYrZxMo9pbufXK6FSfcdyikndO3NpHFAq1kkDYyuc+x+8EGe+VBxNAlh
         3JTw==
X-Forwarded-Encrypted: i=1; AL+hErHbCEhSq0dTT0MQkOOBesLmnp8XxOhqiWmgWuDJuwOr0Z+Kud7FMtGcbu8T5nI82DdNHfiDD/IkCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z90hDfP+g5mre9/FmD0JNFft8UeA5vsoQ3r5PlzCAGR+I0i/MS5
	zrCK+BD/gIwYKbJx+xZHRnbd+Qqj69sLx+PGKMPgZ7PiKNrwe4+Bz1Q2wLZ5xPEWhcg=
X-Gm-Gg: AZFdTZeWCaC2a+xWvDnM1R/7sNwBglTAyoW+D5Fi5vWPNJXOHT46c2w4XKT1fijt4iF
	+vUr5O9XF81sICkWPIYodmxRrPFb7ZKvnPgrVTHkwEajk82LCS4QZIvul7ZISpHBieqkQ0PNuR3
	rimaukvH/OF918V1eFeXBX8vI6XWC/iC/6of1dRl4mIpSKjxiGu0PjdxEKeiI5UNNrZ4RuuEccr
	VfYUj1FGohjb3EBtLWRC8Vp4mGmKMBNwtHuh0N63wM73jj1YJBNB9c3UxU3Po/SGFm3OFNz5HVK
	BXNEb2PFuBrkr8njw5Pi0uUBBmBXXmG7OnA8OF8GHh8ogOFe2PJW75SwpAQJ3wI+DDephgIPKlg
	L23+vNUX+CJNjdfElILK2KHjeuzqU6rlYNJVADWRO16bu8JNqnOJwvNy30Fo5xsdZVEMgQygqf2
	FoiRoRLowbZYZPmheVGtltjLksROxOUQOQoeWx2dNvEd9iUXkfJA6wZ637yrUic6yOMD73iJuFG
	kf7dg80sR6TXqsPSmyIWGgx+jMAqDUglmUEZgyV2f/TT+zTzqIaPcfrn+RGnDD0n5j/TugrfqqG
	YYkQ428Vb+k83+gvs0VvodatMvcr
X-Received: by 2002:a05:7301:4d18:b0:37d:bd4e:c378 with SMTP id 5a478bee46e88-3857181d8ddmr34413406eec.41.1796119971123;
        Tue, 01 Dec 2026 02:12:51 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm96992371eec.29.2026.12.01.02.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:12:50 -0800 (PST)
Date: Tue, 1 Dec 2026 15:42:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: chuan.liu@amlogic.com
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
Message-ID: <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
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
In-Reply-To: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>

On 01-12-26, 17:34, Chuan Liu via B4 Relay wrote:
> @@ -2376,24 +2376,24 @@ static int _opp_set_clknames(struct opp_table *opp_table, struct device *dev,
>  	opp_table->clk_count = count;
>  	opp_table->config_clks = config_clks;
>  
> +	/*
> +	 * We could have just dropped the "clk" field and used "clks"
> +	 * everywhere. Instead we kept the "clk" field around for
> +	 * following reasons:
> +	 *
> +	 * - avoiding clks[0] everywhere else.
> +	 * - not running single clk helpers for multiple clk usecase by
> +	 *   mistake.
> +	 *
> +	 * Since some OPP helpers still rely on the primary clock, update
> +	 * the "clk" pointer to the first clock.
> +	 */
> +	opp_table->clk = opp_table->clks[0];
> +
>  	/* Set generic single clk set here */
>  	if (count == 1) {
>  		if (!opp_table->config_clks)
>  			opp_table->config_clks = _opp_config_clk_single;
> -
> -		/*
> -		 * We could have just dropped the "clk" field and used "clks"
> -		 * everywhere. Instead we kept the "clk" field around for
> -		 * following reasons:
> -		 *
> -		 * - avoiding clks[0] everywhere else.
> -		 * - not running single clk helpers for multiple clk usecase by
> -		 *   mistake.
> -		 *
> -		 * Since this is single-clk case, just update the clk pointer
> -		 * too.
> -		 */
> -		opp_table->clk = opp_table->clks[0];

Why is this change required ?

-- 
viresh
