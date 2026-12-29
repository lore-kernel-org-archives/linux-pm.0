Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798532117;
	b=n10ApzeSp0pt9rflaBDYxl2TjUg998u0g4ilfWKUzemserDS39td5toRGt0HlIsyBWtm
	 QcE/bTRkiKJkTtK4AgqZ4FHsV0UcfAPekQ358QKUao9Nve55phiXkWkFU876XpWGpmqme
	 wKKd9kFgMW8SXaskpR8kk/EWJmaEcgb/d8nYDVfpZCNJqAQY9Jv9leqb9OnBZQWzgfdCo
	 fO508Y7K6tC9ZA/gqGW7tR5QguQhw0ljOfTQUvj2iN8opDsesxAC9M1NYo3p3k8MEJRFb
	 /pnYZ1YYt78X30Cr13TLzF3V56iW1B4oRhDwo62MM6dQfz5vc8dVJ9kopVoT9pu5xJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
	b=2zaO8x8MJLP27uP+o9nZUVwYQDC95h2N/FHRqDpfd5o3b3q+Kb7qkttpTQJuLMXcYwca
	 GYvwVTyueTGGCHUxfXzw9jkIVveZ64OlHhvMDwv1ZuqxhMF5QukOyRXuQ9hMs776X2O3k
	 57DcVRwSo42Om44kmTfslH9wKoMbSe/d8Yzt4XXZDtzquIzM1F7bnlFjjXgmAwQeABqC8
	 +CV5MxT0yGRPJh1Au10oGlI8mS5Av3gcXqx7HwQFx722tQK2Stqcx0rmY7QRy+M6UiInX
	 C2S3GZ9nVsmvuCG6RicRbxoquAa9BOCeMxYZ8lk7pEA8yj00VggS99FO405F5XVqLEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC937606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 08:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC937606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db7f87b82aso1597956137.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 00:15:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798532115; cv=none;
        d=google.com; s=arc-20260327;
        b=h0X4giH9g89FzlATkjmhqrW5H2nHNXtjbvSi/xhQVow8yvmMbygyPYsVA55OH6lNFx
         YydYow2XXN0XMblfL5iX9gDyKQPukwnq+tX0KW9avTsZN8sLPaVRumTSk9JrImVlVR1b
         Vq5cHhgP2Ghh+X67T0OpxoS2aSL8aWixBDRhhkatZf7Q/DP8yew8C23d8vyL2L0b7aDI
         YDtBXYnPGuFD3LjQapm1g/CSxpflCLnd7Nk0ti+A38jEXTJsHUXBORz+qcnE0G9rMcUo
         JM7skMK70aM1imYhPWS0l9djZ9LRSHVIVdHK2k4MVo3eMPxisGj2gkrZD6twhiVIsr/X
         7vkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        fh=qhgZefBB+AgoN/B8ePz3i05nRTJ46imQkr7QNTmrBxA=;
        b=q+t2woHNCKO1TiIuA7p6TIyHWi9mFuChf4fSeCwklm0sOTbiqseSIMumecFzO6ji19
         ZEXu6bCX8k4hd0b8lDlo10ijkcqHbab2nT9HsDO19kI5Sp6+PldlLzpbln02FBFJaGm5
         mSVfMbKzQByIoSRDT/dTna3gslXQvAe4L90zvXSm8s4YcL97WiS8S4VHfy73wL2alJgK
         SZ0ID/LRVmje4ObMaVwakpc9Q7FRXOufOyjzQ9hIep0IzGV5OucGn0sJYHtGsSrHWqS/
         XEfS7aIYiJx5PChfCmplfHOhSnJWHFN5BwT4kYVPGpRXEPSoKfVmzz2GTyLFBdHJ9Zxo
         q4Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798532115; x=1799136915; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=sxccwHxONP+FLykzuCURgjkLlxtdXh1T/nfdmri5AAKqYWLF3yvQD9JGVWkjf4PsEq
         OcTH2L/hLc7qut0JvAQtHE/qtCpigd4xIEl7FTUYMr5iP1E32LD+z+LXnZ0YD3XgZBTs
         Afcuo4aKTwaZeBvfBtQHGn8U0/3D2/AxmUOv/R6REyHeomDhEvRUsCfsDodGbuElqOJm
         +wCAgefWxgWvSPNw9u1QW08S3nW/8SFuFypClLtsKqMbhQEqKyAuKucqU5sGDxZ7Ro80
         80CSURJLlf8cTGCbNVS1ROnEI6uRwOJgfEJPq2A7ZB2Pk5jq4QdKtNjt14kIfUtTbXpf
         B5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798532115; x=1799136915;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=0MdPjjb2QXoGQl8RUdmyCYaFyn/3/dMUhIGLXikdxzKyRZcloFVSi3noZK52//VPVm
         6ba2Ro9ld7dFDJTMOht719M/breqgLzkV9rxVwjYx0r0/vpcnPIl8W9oc8yLKF8lyyld
         BIHQx/SfrnYI6UymIBgnzFz7yXtrPtC74Ri/5Mep4jl7eAMmq7or8kheeugv9Gon5fcj
         tYG71B2fgR0di5RjNgGBhzXju/Zp/mj2294xRxYM/3dwIn6qVuztFsnjhDnLiKw+EzvF
         0u//pkrFxE8k2EEGylaINJYNqLmUWEPWIINJwdwgKfzO9CR5HTCWwdYYHDzHwci5aAV9
         H/Dw==
X-Forwarded-Encrypted: i=1; AL+hErHABxo29wHzk2fe/s9Rh7A/iFpYwbTEhHorTBLsdfyoFwiwRtb8d2EonEj0m17WWNxpi6hUpl/nAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkI/3T/y3xCD4GJ4GhEL9dWuGa5ztfWFIjnJpHeCQvzsYMaCN9
	CAP1he7NJ28+YYlGRJN4yOwlA7I/i6DKfWar6Zm45Kp8x6WjUR9oGrblT31cp75OViwHQZl5nHC
	lc4tTIxCed4ujT61sgM0mef37CfN3/Zu79Tt4flI=
X-Gm-Gg: AZFdTZe8XStYP/Houoq2lgjp8L134ua0ZJ93q9vaDwUPav2H1RbfNQTL8gYGph5puz2
	PHlHAcqAO8K17Jcp841D6LMybKMVH8LoZGwxpbPeRqGWBc6zSvSbbqZ7351QjTIV3p2SBWefq3W
	qXYwF3Y9dqU+yl0SJdwiGSD3Ufo1QcushwX0pM22eDCA1nA92YdHGFj1hvrZTWmQA0zUzNU2brA
	EFEBMUOlKLOrwcGqH0hqNXT4aqY7E45HKFjVFmxrFp+Kp4XWSwMae8GprzD3MhWq0/n5soTRFR8
	MCQrS5ek1QMS3JeZXpWKz40fYw25HIetm6SCb7XfMBF9rdqvI7EDHpVIbuQiGDkb54ZN0MQdXV5
	m1vOPNSk8T0an9CkZAmIsNoHFay01rbBXfw1O9czJAScgCOaYfOZ1gVltzwFhIRQZ1abcI/03+K
	9WiSXdUwgRFuxzd/7YfGK/HecGyjpI7lcW2657xe1gH2sKXHOue/ftwngA6t0hyM3+rVlUGMxhW
	CqNjzh9Ml9DunFc/wZvTHLPkw==
X-Received: by 2002:a05:6102:148a:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7ddc0010f49mr5698979137.19.1798532115558; Tue, 29 Dec 2026
 00:15:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:15:13 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:15:00 -0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:14:59 -0800
In-Reply-To: <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
References: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com> <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 08:15:13 +0000
X-Gm-Features: Aa3M54pdO_rRuCAWZi_vrGm_5OsHUVGzWO3iuK_8hTmSdrFLxrtSHS08qNEraZk
Message-ID: <CAKHwh-GXNe3Az7OX-240VSw8Rk7nn7tfUCTK72nTL8cjpyhiLw@mail.gmail.com>
Subject: Re: [PATCH v2] cpufreq: rcpufreq_dt: Propagate supply allocation failures
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 10:25:03PM +0800, Zhongqiu Han wrote:
> Nit: maybe it would be better to split it into two lines.

Thanks for the review, Zhongqiu. If a v3 is needed for other reasons,
I'll put the CString conversion on its own line.

Cheers,
Peder
