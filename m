Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491524;
	b=c+l3fboCYiOschYO9pM7IqNMyGMNKzLtlg/uAPl61n9smLIol+u43IkUe3g+wMTC+Hk/
	 YxOMwyEovrmypsF8yfJ4lmcR94U6u5H0SP0IfpN8qYtMXI6PwbKaBgqNAY88ZwNAdGJ7L
	 6pxuq8UlVHbgeWXC5PaCSnlcvWmGJ7b1RB5hayroa3Y9/KKGmqkIfbBZffepFeSlw7stA
	 kW4en97j/z+D/ehOvF4HDLcG04eoAV4D8euABJb8kuRNbOIbW4Pn4sAEfxpSJVsTu4QiR
	 uRXew5PrD8fzHlTnpJE/SK6wP8F5P/6vLKuHop3GkxUSQYvXVqwcMisn3n88KclC3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
	b=KqkcNCEj3Pk1FTa0QOUY/ERHgxAd7yq92U4eh5Akm8/hj1LfzuTzclVvd/CFvyhNCGzz
	 gwoZePkPkcVDV0ZdvakAjb+fDyThAGb4gSJWvODHypNe4CwnyLNGOvpLrAhsBuuFRpuZ4
	 uyX1xQ8K8UanvQn//dGOoTWmfl/typyzzMxWBndNXkerXlpxkBZXESo8OmhktL0CCd48U
	 XjeGY7nNSfVRwJDdTwg3J/cWotpY7dyHMTywywwIwJJ2t4r6muul8Lc3BDR3RHcGs5qdM
	 dGMkj0hInve/lTaAdPINszrR/N2+BZf2wBmZPiLU5Yg/iCbuqV5UGcjmOQjdqt24GkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PikP56ge;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756F8606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PikP56ge
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so223388a12.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797491523; x=1798096323; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
        b=PikP56geBdU/aRVugzpBxIcodCQYnnj8IN4+lrXYlmo27IxC3jmdaWzXIAfwwmVm01
         pvacUVrT8DCyTE9mgTwFGkoSYyVX3/Bpp4E49oKSGP7zDLUsOha+/F6snNrkP+mObYmI
         nOFU8kOCVWhSwAWIdeDLF9p4uGSjjG1W0UKSohGNZjVqvCXyKsA0wXVsv8XVotV0C7E3
         AZGYuiVXkSJo+/K2RsPQh89iSkvVn9z4IukvitPZKo8yva1MDkKBtp6ffrOzLsjwyoIP
         Sdx9Cv1QoL1IrrMxDYEM8QLmy8K1Z9QVYxSgo3OcOZQr1E1RpsnrgVPNZGHzN7ppW8MY
         o6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491523; x=1798096323;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
        b=eU+oMRamZ6vmP82PadT8kyxJ2WgxvFEehOGvjF41v55SxBzzXclFUyIhTM/iORTJfi
         msGsQx03CRtcSb2s/c9wBKVlBwKkDqBrFgueIGVQIO416v+ucnqf6hJSb23FeI14dide
         qpI4hwS4R8CPAu5FlOGMFpneaA4ayC0lgWfQVr44Nv9vgaB8VrsFE+VdW6bRZLmEbfRv
         AOzweI6TBjKvk29/pTX4Soevx+dEYnDK62XZQpnRWIFBxqH24YP1skv8R58R3VV8dOIL
         +GizXGRb8PhQnn9/4T/vONoZTXT6YC9T3EK5ofx2DiLoGsBCXtzYTDT/Jx4ELbwENnTW
         dO1w==
X-Forwarded-Encrypted: i=1; AL+hErHNnm3FEaEi1xzzwMp0BJnxnaHSBRjUWiMYniS44wKy/BsWJzue0bNxpJCocWzAWtkiQcCX2/TV6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXeCb/cTZResVhuWc6qu6NGxRzzRacZugoL9hh6mNcWd25Y8zO
	g+Ve14qLzTXU9UTC4bcLHMi8ZFTitht8+jarugMUgRPeHeK0RRFxnNm9VjzR5L4D4ng=
X-Gm-Gg: AZFdTZewyrDGie8FiXDA4wlpVA9BbLnUcTe74vwhzkkOcp740E0jENBUHX/ll7hT5Qt
	SQgiPE3AKchOIh2eE+aTeH7Q39nvTSr/lnOkuy/+2yUhGWeBNpL43fnuizin1OSwCmR6WUjo6l1
	fTe3qY+fxLv8yTTtuK7ZUO+BCbURzcW+IF/s1kTs84BN1zHXOoXbhgHabVdvMeamumtrn1UZFIe
	76ONrCJ10oh8UC5OJQ6BHNDjD5gwZNj+pnY1H6M85Y/iK52G4HnvHwyigqzUA29u+bhRWz85A2v
	Sd2nXIuRFH1g1j+oR8t8wQCxJiNQisjbdZI8wcU456pwSiOqVcGZegM8aJ2daLOko2KxeBrOie6
	hR+2Pmd2eJ9F38lYuMywg23ZNgxt8tAIrTdp+1mS+g14j7PNkrRvPfuCox26ehkny/s5R/Bf/63
	tU5J3/i9za44LlqxttM5Prv+HHxW8pEWqIod8eUM9SwcDM6zmUjV28lfuf8GNnKvy+2qkUpDYaO
	vGN4AYiPHC4zlJOmeahKT1vqZJSAFwG4TK/bsnrnQw9p8nRAB8HvlQoJaAU3peL92BoWQ8BYH6K
	ooGjHrlOI8dyD/G+gFmsWxDLth+wOdzLN6d0glYZu7PTE1OfyVA=
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr757996a91.34.1797491522127;
        Wed, 16 Dec 2026 23:12:02 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957abb34esm6465826a91.4.2026.12.16.23.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:12:01 -0800 (PST)
Date: Thu, 17 Dec 2026 12:41:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock
 frequency lookup
Message-ID: <ayOLPoVclvD2mG6h@vireshk-B250M-D3H>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
 <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
 <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
 <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>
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
In-Reply-To: <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>

On 15-12-26, 18:26, Chuan Liu wrote:
> To make it easier for everyone to assess the impact of changing
> assert_single_clk to assert_clk_index in dev_pm_opp_find_freq_ceil(), the
> following is a modification that does not change dev_pm_opp_find_freq_ceil()
> but instead directly adapts cpufreq-dt to support multi-clock. The following
> changes have passed testing in both single-clock and multi-clock cases:

IIUC, this is an alternative to the current patchset ?

> diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
> index 0ea69c5c50016..3070c81fbe6ef 100644
> --- a/drivers/opp/cpu.c
> +++ b/drivers/opp/cpu.c
> @@ -57,9 +57,12 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,
> 
>         for (i = 0, rate = 0; i < max_opps; i++, rate++) {
>                 /* find next rate */
> -               struct dev_pm_opp *opp __free(put_opp) =
> -                       dev_pm_opp_find_freq_ceil(dev, &rate);
> +               struct dev_pm_opp *opp __free(put_opp);
> 
> +               if (dev_pm_opp_get_clk_count(dev) > 1)
> +                       opp = dev_pm_opp_find_freq_ceil_indexed(dev, &rate,
> 0);
> +               else
> +                       opp = dev_pm_opp_find_freq_ceil(dev, &rate);

I think you can just call the indexed version directly without an
if/else. That should work for a single clk case too ?

I am more inclined to this now. It simplifies things a lot TBH.

-- 
viresh
