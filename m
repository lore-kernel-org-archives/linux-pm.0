Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227271;
	b=YcyoVqPQG+RCdiDal96t/AxVu/cPMTGMeikQfxzCRPjJqHSN5hYBELt6knjRsu4qDYOo
	 sibABZ6QrEjo+CKwIoFt9iN21qYZJLUf1dKpIQprUhkVgRREUlLe1oDgMJTuXUubSuGLe
	 OMtUN2LdFlRhbRCbDl2ACRpd/3tJhl7jzv0HmNLTUWd0akeWwUiEv0rg+IYy7e12Uj6Ab
	 euB15bw2tWL0HuKPqdDJzFrpdjSrl15nnmSPSoDt6xXa+c7kBR3FcGtKmmN8fZLca65Zi
	 v7kL5drfe9o69URh8YYBO1ExhDfnrSo/ePICWh56x1bkhLmHJry3gdULyaX3MemwMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
	b=l/g7zwIF5o62KPf/H4HPou+XGdNNUfMRGcx7jCI72MKi0QOfqY63TtjgHHQ2nhOY5Er7
	 SdXKW71LTI/Ew1+9KFqEiqDFA46N9qzx1k83kIqKDG+Firtxgibw7fCYztFOUowxqyxix
	 47VnJE2ohC/N0hITubmiWO/+k3J387a5gJy6U93JO1Cp2lYzFt4O4YwYYt36x8Jbn27Kk
	 9rBxK9e+9E+kyzsc8A+/zruDVxLo4oO30xj0piY5eqIKwhrW9KJKM5w2DCIH5qTvYdvrn
	 T5BLitjz8xMMV2FnXMozuKVk7X/6i3AMGBRQldsLQ1vZLjRl3U5V96FAWHrW8/wn94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88C3606A32C
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1505996b3a.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797227270; x=1797832070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=X8DM9faK+2JfR9M7IwYr0I9zkHnsvXedjp9ZyAUHUop6AjxqkphD9H6072i6/GBraQ
         KWTtXPFga6XNh01gSaZ5dSmff5p6zQ8opvp/bxa+DCnzMoQj/1ehMrk0hoZtlVuAa63E
         TMJO25/z65wd6nV0DfpxFeTw9b1S756g4LMgtf/HAOFknEwVM384tJFvWksu7pBjaYY3
         DCT1HFRCA3oZQPlnmde9o0NivK/OrbzeKZWNQxlVX7unmRTfxBshNYGWgQhuwT3kzM2l
         fUd/L+W3cPzEo/zZviN2NyDKqbG9l2MK3PGavbKjbJktlPhVsjqCPt+OAxgVBiMJSLBB
         Jk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227270; x=1797832070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=OTxyCYwac0UvqNE9w843Wcv/kky4EGO8f2UrM8dCQ5SIyynvE1a2dS+XAR7rRNnto6
         fCS9YF1Mo8x/n3zxrwBzW0a2FCsFzU7MP4mHb9bqQ/5RjD02rWex2n+8Z7T0bNN53b0D
         PwQnc3/YUl7HT77fTC88Og8YInUsj5L5x5bYtBhY+2SxuSgm+ITaBxTL0s6fA+0eQ8cR
         o48xMii0i48ZuD0dQCD7w92LUG9vRjbTUU70rHSonmiawFtIYvb8QkgJMThgI7i0YwHM
         l4fbCRlP6xxOQtuPoyekKfJYuDqNZWZhhDwrVgJ+9W2STPfO1jNal0B4hVJHfv7JI+YO
         Kw/w==
X-Forwarded-Encrypted: i=1; AL+hErExE2CDdK/okhUw5mM9qKsXtGPxKb/AfJa8KNuq6PnlTd15BYGtbSSghPl+Qn6M8E6q/NXbWBxWtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6P1T3DUIIsIsHlzLqUJKeX6nAmsKtUpgtzysHMnTtAgQKPSfL
	9eQJm0nP2eI2jyA24BZx3lv2XoG56VQEoYNoTB/2H2jh9ddfZzbKGdDEeJCX7JFfras=
X-Gm-Gg: AZFdTZes0BAUHJV0ESdmlhFLLt9pJrGLzUz62B9YmTRK0+tfyGZMwGGAMNHya4DchWb
	YTX61uzNUNHl33pBWRlStliT2N5g7RpFImjwzmFLFWt6Fl6qdKp8cVmEDhQnYFD5+U9y979jZBX
	O3pzDkzu4x+tEoLLRIh5ChslOng4FbhLthxd3bBvGe/vVvTW3CRm6m3UZ14hKsshEvJIup9k4Kr
	CWAQhD88p91PPYr5pQ0H30/S3lXFq2ioKRmTv/txqwS2DQ/6aCBE0VLP/n+bGKfJflMWzDM5Jg8
	a9nw7NPovlfRxIExT7muXE0z30hQiNg2F4KNxH6JSYUfn1ubpcczhMuUqhcUmqAdcHVDGprHZmE
	+mbqxRMYtBIiZZrEZ8XE9Q4GWABjaT5J0gERFKi+s25zaIkqLJ//j92x2H3Yvcyb6TB0pbQNfOC
	si+LK/U3j5SybxWUbIuM+aq668UHqBfaXh0qcSipRfpS/X9GgXngQWgssf35xGvl82JUA4g5zHM
	baQSEHqhMIG1Qrl712zAO9OpmFAJWX0fBszGWDwdqAaQUED9Hj5YgdEwRBv+I0qOHs3dvH/kI1B
	CgugwZhxvIVUTaVdAit+ISZrF0751Vh8H9hfjOWlsYG7mQIBwZg=
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr4493359a91.31.1797227270237;
        Sun, 13 Dec 2026 21:47:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11321152a91.11.2026.12.13.21.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:17:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Message-ID: <ax-DA-jZkpQHTfIw@vireshk-B250M-D3H>
References: <20261212105501.82997-1-junlin_0118@163.com>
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
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>

On 12-12-26, 18:55, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied. Thanks.

-- 
viresh
