Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011848;
	b=M7f3nQQIQy4uFwixSiuIy0cNTy2LSOVdEtKqMpsPw9WfLHNyEnmWE84wGNcsT380xQ8m
	 Q5tpbs+LXa8T9jMCu6tJTTJSaupuQCevwl6ioA4wDTS6W7jmX3YVfwIe45lIxWTChp3O3
	 uvQPkw/2KvZ0bvO4xS4MCqm+aJBNs5LNQoJ88mKSxUbPA/oOa0XSNpvc0CXmUzWAMEh0V
	 gLEuR/p+cbsJHZQy5wtvF/KmGetgn27xfeSlWQWtdrcc1yUWTGT2b8hW1bLOwS9JcNzFg
	 fDSIFpx/cCXq6+YxAF5WUeCzsmUjUjMa52uNM7RDz2Ue020ZLuQJa1Mm6QMO/VgKFwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
	b=FoKIGNlQYhW3WphOKLokJA8N7/6t9jXLmHFquJkPO3DMy/fGrSh9riKpppdBKgegBQSl
	 XaATAjyvX1abSBvpsQn2I0ngAi/IbaPv10I4WEmDxLHEvX3XEEvHGR6QyGARIqTIsCTM9
	 MuGd/X6KkAGKojfObeRXKO4FNiG3QWUdblmhdSQcugTwwLPTWN8oVv+Q4U413HRpgU2ph
	 9Xsofciq8rjjZAati2ulcVyxMDKDZI+OVuC8/sq/BBkB+Lay0jeHBicLoFH+qPmeMckEr
	 gt+726mAAZsbOgPcfQ2OE6k8mLkkyYnUBjg3GWpdPRhnKyI6WyqsbgUeZC0HdkDae0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="zbUlY/w3";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82C5606A6AF
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82C5606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zbUlY/w3
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so1313003eec.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011847; x=1798616647; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
        b=zbUlY/w3ndlsH9N/UhFrkhUJLq0KXfaPQTGeYZzA/iD3baN7BQHnkqjWfFVJJD70G1
         VPj075jzV6nuDexs1pe8ZUJXgC8xagoTLZDlMKeRyR2zsVhMcHH7poAbkj/hC5Vqv1oJ
         6ZS2VERpqyiIfn6WhwtrsD/D3YMuLnz31eW9edMk6i1IGAnZo0alFNIwK9TInqt+Sk3d
         a6lPLIo+DObREysr01lrFm1TkE0edIspNHQizdkPvBTTNDrMJKnGxFILOGE2dKVoL53N
         t4ho6wRRsCZuLP5o02OyYiAjI+Q41ASPus7IKS7TCRFIHraGXTiwOBylbTrdx3XJ6BRk
         LVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011847; x=1798616647;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
        b=PPzsnPp9pfWPm3toEqC2DKw6+oVpEZiSQsLKr6COvvUJ3XQy/0iHY2MJCfpsHr2l27
         6SgxRKj6W9S6buVGUdbfmgiQ+GHJGFvrfLalsPovH/kRzGPhx8m/QRti27qfRcXpGayB
         PtT4LNk+o7NcOR25MvOs0gbpRmPZuwnFmUgBXC4lYj6XYjOqfpKegg5JYXw4IQCRinag
         m347dkRctK3sKB/kEP0DXK+OLM09JCLAIQmTWotvgzKEOlm1T18DKhaqkn1ELgCCNk4D
         0oWXa0UzZuuwwkLwSJD9WgeUzKHAdyWSue4wqEdpcbEatX6k/bZZ1CegPgZKndvPSu6h
         ZwxQ==
X-Forwarded-Encrypted: i=1; AL+hErFUYNnb8pVOtyZQt7c/RV9A2wg2dGKnUTAEqva0kaussK8rgTT18VGMO+VjictRo3k/IQ9em+G7BQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxMDePN0mIBzbkfHgzxkGq8IBrcX6n90u8b/T6uUtu11JdV2ZK
	czxzFGnWp/rX6dGdQn9cYfW2TR/g2wSKDYFZYIVJ079igwh1WW59lF1eo8zd6saGVqA=
X-Gm-Gg: AZFdTZf2gcZySb/GmBYDzgk68qj6xJDJxqER8RiS2HR8+nZ5yBqRCFl+YvrHzSErnTg
	Z6SjaumODXDV6nJD+thFBPvCXfZ2hpA6/hJg/xiinTJvejly+yL77wNAi4w95vUXO67rsZM0gaX
	+ity7xwNBi3o/ttXAVA3Vi6crsZnq4dG7AdksT9DhVliHoyA7RFa25g3hAUeGdXxUg0d1QJDQBi
	9mxh6yH7Ufn/vtLDGvLFesdlx+YW03Of2va5nF2UsNsp1wex4u+vvGxxiOacsWfxkjyZyRY00Mz
	LOzIAkQNEWBBA9d7UruiMSkGFlpyE9sZ9h3vVd5uzxGS+V5GNkvSwTuhsw3sUZP68e2v29iAvAD
	AUP0HaBOegaeMpNl/T3RWxyIDftSkeqA02z36ckuy6KzDMvcFJTBtsFYZUKIPu6/LaPRlGE5m9G
	meIK0Cn+xfJvjmqXAW2gy+KM/uxhLOXwNLrLBmG/xLAMLT18M/HAAS6vvH/MRYwr7/I1q3EUCjC
	1tZ5yYvhzu+HXXV4Phc5qWboBvQKtHYDh00RYBvePluTtPgh6Pr5cXFlxmk44ndNkjE98t8PhR+
	8OykgDPh8532eg6KHTUsXXgtQ/y2VJsw7jk60AKHjFa4Bh8TS9Xr
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr6939740eec.16.1798011846484;
        Tue, 22 Dec 2026 23:44:06 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm43019656eec.12.2026.12.22.23.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:44:05 -0800 (PST)
Date: Wed, 23 Dec 2026 13:14:02 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: chuan.liu@amlogic.com
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v4 0/3] opp: Add multi-clock support for cpufreq-dt
Message-ID: <ayt7wr0uPS4H04AS@vireshk-B250M-D3H>
References: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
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
In-Reply-To: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>

On 22-12-26, 20:30, Chuan Liu via B4 Relay wrote:
> This series aims to extend cpufreq-dt to support multi-clock OPP tables.
> 
> The OPP core already provides support for configuring multiple clocks
> through the config_clks callback. However, cpufreq-dt currently relies
> on single-clock OPP interfaces in several places.
> 
> For cpufreq-dt, use dev_pm_opp_find_freq_ceil_indexed() with clock index
> 0 to find the target OPP, and pass the selected OPP to
> dev_pm_opp_set_opp(). Both APIs can be used for single-clock and
> multi-clock OPP tables, so cpufreq-dt uses the same transition path for
> both cases.
> 
> Additionally, the CPUFreq frequency table initialization and Energy
> Model lookup paths are updated to use
> dev_pm_opp_find_freq_ceil_indexed() with clock index 0. This allows
> these paths to work with multi-clock OPP tables while keeping the
> existing semantics of the non-indexed lookup APIs unchanged.
> 
> Finally, the initial current OPP detection is updated to use the first
> clock for multi-clock tables. This ensures that the OPP core correctly
> identifies the initial operating point and maintains the proper voltage
> and clock transition order.
> 
> The single-clock and multi-clock tests pass based on cpufreq-dt:
>   - Amlogic C3 (1 cluster, 1 clock)
>   - Amlogic A9 (2 clusters, 2 clocks)
> 
> The corresponding test patches are available here [1].

The series looks fine to me. Will apply this after merge window
closes.

-- 
viresh
