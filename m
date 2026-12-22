Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912625;
	b=ms0nFtQqZoitYqnkgDGwvgSS6uhl1k/pCmwEkorGnIvuqT38W+Z8RZEdWtjATVFbpGhg
	 BVOc1ANh0yaF9Z6xe0CKhsWP9tOO/chOPVSKWPK2xD0E7HAA7xUn7OXWcZEoXuyf3A5So
	 HRdmcjuFeIVXZzNq47z/2GsUc8GlMzf12cP8oClIIH1PTDbno50Zfu+waevDYaJhq8sC+
	 UQAz1XPv9z2S4BrWNVOfrqC81FLXwgOCU6x5SBNQlSqGtVQfK/HRi4fn2C7nlcOAexQOd
	 Mp4ktctNmrz4JPEJ/WFXixvuKSMKDA2QvxyWw2wxGVpcxcEMJMvOlqYm04gR/hyMi3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
	b=ZBlt5nkb1CVWVJ/aFSZvHFqmgINZOKOUnxV1cxLcolOTtC97iK2ZZ9DzV5C9TfQ+03DT
	 T+s7cqwF3bxXbWZHvYsqWTaxIafEGI/j1aV4Y0lm901NhLh7+KqtdQM/y70jWtRlobQP2
	 LGcJvyFMC74LRFmzIH8wxCYGT7BHKQH95cqFRYIgbjVeLVhQPNsRnciFShlxFnHLI1AcU
	 Kq2k5ImJNU+CA5pL+DmABNwmzzeS/x3KWXRFpCY6EoXBnfjMeBmUIL/oWhUeKtpjwceCk
	 xKcqHd0OlLnrWIHnlcTfWR5P+2A74+hWibntoMyhwk2iOtXVp03ndk1n5zedOCAzY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IRuR9rSn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6107606A697
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6107606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IRuR9rSn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso763389eec.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 20:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797912624; x=1798517424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=IRuR9rSntXt7vhnCiIcs783bbKLzL7NYyM/OutgFqJAtyb6lQtfwpBpJPGRgoi/uJs
         5czqR/O0PU2x5NTEl73GvH0kMUwWcLv5BNEu7Otta6xbtZcpz3nB/ERgeS3BFcAgt1UD
         b0s3ew5b4z7zfPTyETtTvLa+TVn9yH9sr6XNcZWLvO/fjtjIHyWIqS4QHGe3d6U0K+Ev
         qWjJmgHVoA1GdEwoyK96b/Ciz9znmOb9IFn2UEKoPfjjcfF+rhOmFevPuOYh5LR1PZAX
         80pR8CSqZOVAExVAhEZkrgzXUn2v3vjTS9uNx9AFg4FhryEbHfIEm0FDYfW/aCjnpL5n
         6n/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912624; x=1798517424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=BFF4ygr2hDGuRtxO3zuugEvC+z7vSKhosbrhaAq+nfDvSgLOvw2qEwd/NBP8KPmJVK
         wE19MkJ8YDp2kbrGqwqYEM2oMq1SN+DwsgVcy9RTJhExLfbOA+wu3JMXeHZwN9+sRG3S
         elnT0k4NI+aqyViD0wl9gKG+uBPsnx7Gem4z6dVGMOO/TPNb1JeSz6O0OvwFF9+Do3Ox
         95j/PqEbqXDiORIEfE38z6t50p+3s6ZgKvmx12cDRpU/lk26civ5F8dYLbYc5dPMfMFn
         296j9GNlDTppOdAKHQrR/KGZxP6PKODYv5k+GQYbg5Rw+FpYo9PTq5p98JO/4K9eWzZb
         xIgw==
X-Forwarded-Encrypted: i=1; AL+hErEKLVlqQwz2tfR8rSv/nsHz4cq0VvfVbnhEnxMlBlgYhjRhL7gWaKDWKbzFUm9R9yyMtG03ZFPWHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uED7wZHwGdMeFu2emsnGFPUrp4PGIoZWxZgYcrQKyNjE3Qb3p67
	FFqcRfS8U8GASQl9Twx4vzAKKlOumV+BxxxDdkvIec2OURCv33xGAGorxPt5usm5Cv8=
X-Gm-Gg: AZFdTZcvZR3oXiiVYGfpWpWSta9IruOEPvfWNlTIy/YbZMnel0PoLxPr3GTMy16jvmt
	KGYaqghCmLllCGSQgMeeRhqqgXqijnWy/yfJ1p7ZF/nZQTj3T1IOpuII2hdiK99yIB+eqBbgd7y
	e40ovRbPrz+yY8hvcXYyK7tD/NyRYslV8NKHyDK8JQZD0GhYIYHO8JX+j525Ixrs78+JKxCUsF/
	dorLTRggfrs/ibImi9H3IsgOVas+/RVnuW4DWjcbCmaj5pBOsnpUAypvc8yJx6AY/CWWBhtsCQY
	6x5gReAWxTtKYm7UkjuHYkX1dGDFhTtYzAshSAYNnlPLJqVECdDzo6R+VpMrXYoiBAMSrbcBZ7X
	rTV4iWH8BffQo2I+5XkzgAiDihGQHiRlExaIhxGAQm3c17ViLi/ovBXE4l1DsUwtqhBS8sxDJT+
	B35XgDnHMGeZudN87grMnwY1I3ditN9lkGeYYZt5iJWMTMTjjfGnOjVAd4XslcXtrCZyMAzDGfu
	z65DopvFPWSFNUpHa7PhzWEwa3J0ZuZhjnWZk4137Fpp+8TxGTQWOtcAi38miAQ2yBPPOYvXfk8
	hlp6ZxuqAte2t5N35piIKLGUgKBab6zLCtL41iLwEGZm/oxJxJ8=
X-Received: by 2002:a05:7301:3f18:b0:38a:532d:86ac with SMTP id 5a478bee46e88-38b181e6bfdmr1295503eec.1.1797912623450;
        Mon, 21 Dec 2026 20:10:23 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm31927476eec.12.2026.12.21.20.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:10:22 -0800 (PST)
Date: Tue, 22 Dec 2026 09:40:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
Message-ID: <ayn4K86UWi0lwbuk@vireshk-B250M-D3H>
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
 <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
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
In-Reply-To: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>

On 21-12-26, 11:37, AngeloGioacchino Del Regno wrote:
> I have some doubts, because you're talking about something that is not upstream,
> and that needs a wrong devicetree in order to actually crash the system... this
> looks like being defensive programming and nothing else, and this is really then
> a nested loop that goers through all OPPs for each CPU...
> 
> I'm a bit undecided honestly, but still...

The problem doesn't exist in upstream and we shouldn't be trying to fix it here.

-- 
viresh
