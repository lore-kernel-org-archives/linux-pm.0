Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665695;
	b=pusLIPl35pSONbiLrw7OKzUey1EDniUkwBWr0wqSmHCGx/bGW4SSYr+ewhnkDtBnNLAl
	 gzQZ5qLDQLiP9xUS58+Ovpw7bYN/3C72C/X3/M2ZVsmo7PgLGa+nWUtyvtyn5SdhPpEb2
	 GoVgjvnwmvT6ETFKLKC58TM2/G10QeCMxDOWBnWwsK9Eil1B+zeW8aD2jUtDCYUvLgwGv
	 lBfrLlhJhhPFT9uxiq6jVkkZEn5rBJfovemteaPXOW+vNMJAHTtRBwQJR4vMeZz27J1CV
	 DgE/RIDbAZ74h2wZ5Vyi/je6276P1vS7FS+ZTR1RuuNO9d/LExHoofsQEDqvA7kaKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
	b=JcdSD9lhVutrUZR0PDihlD8PQxYeQKuJiHL77BQxkJSl2vkqJ96finwUxQVkn9n55pYV
	 f6+Whh667TDr3yl9tnEO16seymEN+nxD5VYKhtmYCCKJNqVbYbyjO8fEepnbIkB0WcWDK
	 o03DWklgjSrKEYzFcHketqHINRUnA4EJQp5I0k+N46/nSRzaYeiglggrCuK+s/1ByEBrW
	 UUpdRnEh1mJwEXkmSTnEK5C9soh8QFvO3xtT6MoCKx4KnIvvRptjQeYk3m0qY2ktw8YBJ
	 75o3cagB/1IDFVhl/0ZJL5rt+hPArPGonDH+oEQVIG9DUmfxyzEqpnRsgkL1+Jb/lyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW3FZ03T;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A170606A330
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A170606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW3FZ03T
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f06ff94acfso24215385ad.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665694; x=1797270494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=IW3FZ03TDgs8/ily+m5tKxtV0x+qwgCvXJHu8xppfy+nVeQJwVDVLlUj01Yr8HsneS
         YZKvQ0jznnIAiQtWXqT3lxLBNNZUFuvfFWck0JxhJumbzD6zFEnplRZ9sjfyNc0UGqgH
         J9+gRnZFNUnGK38hwkfTV3qgTzA+6v3+l188UazTevZJOcK2rEnuh5904VJ5sKytVK/l
         YBuWtZ5Y4OHzAYIVeasdSlSSSKsNxFh4EGzEUws0UNWd+af0Y/MSiR2RqmAmv42Mzjjz
         EKWgSKPZqgbJ4VPtGXgprMDWtioDo07BeYyFNbWK/xdVkm1Eg24U9tLaQihSK9C6zEsI
         3Y6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665694; x=1797270494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=26dZDSMa/S2UYgFuEtKpBi0HhPLkOcf2kcwN/G0NsvmOhlVm6SlVba5Ud89U1aWjtm
         6ylAB9h5DXqW/sjsdl/5IGDITtAcWvp7KKho2jBBycmaejBAoQEbwmLsmkyveeV74Vtw
         ljWPgMMhVrbeG3Mw2dFB3WVazk2djRxbQ0gkJPGQ6aeht92d3XzdrpPAk92MBntJ7mDS
         uEpe+Tq5NljuZNtOTQ7aoSn+VOFpqnE8Xsyo1QAbP7QL+VYZUGsCWoBCpzJU6ouqtyJ1
         r2mRfdqi4wTv1jlWkKjiWFfj0ZrzQmY6BPgeNFZb3UDutBbbvRwvyyPWiEFQbkgQ6chw
         42NQ==
X-Forwarded-Encrypted: i=1; AL+hErE8LD7+smo+7M6y6MOKik2Y+qQmCh2nrJda/yCM/j39Cfd4Q1/H5uLlR2bcNTDWFah7XWjoJxlcKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOTMqbPiQPi2XKKEiouLztB2IQUA1aWLxQI2yEW0t/FfcNiUw+
	lLW4BDsVp+XGU+Juv32sZyVZ4S36ll6pCE4wrb6XU1W5vKL3Nq4Ogz6X
X-Gm-Gg: AZFdTZcK1Es3AT9ZZe5Nb6D7Ow2KbOPu39+AOhlrwyjTBmRV9FyQsoVQDMxlppdpzLD
	7BsD6LRQFGcwD3p1gZMNZckvMjJlG0IQubLOtiyDPnczAEmAdmQ8E1pHifl7jwVJWXb+tIxcL+B
	PQCQdwBBGsDuMYD0dBoVAktqlNHGdBi/sNjxShYwLqKOq+AJPiZ57CAkfkc0nxMSqyjJuuWx9Zj
	MCT7wVswckFwQXAkQEUQ01lFjO7GoM84Z/GKQjGRM6iDhI0y/HHNp+9LPhCkrSs67VlZqGPBe0S
	HdXZo5BYOEESsqjLcaaDcJGreB2PGYFyNaAUUGjF6PNkk7wcA6+RJEZakJJ7tAvzd7S9peM5pC4
	93w2hQIiCHEQed+3MFhxfFoZZZau6p8ihnBMutNa8H++WpjI7ngnq04cBsFQAvz8WqmHykpaT/d
	nRvz1XGt3MgdpsFdPlXGsefP8vgK++p9umg9Ky9aeyHHzQQv0SW7b//qy5d8Af7HkVYemYZHtyM
	vhht6M9XzCDXiVK29+4gXkBZU0t70Rm6rdb4WznmqyM9SDnim96RYBwSOR6ronnzPZFdm+bHitj
	I/d++olWA4MW7iEugl6rcQ8SxDEgzw4+l0kPAZqr7JUDEDG9NZN0lHZLbRYnWbWucFOb50Fbuyj
	0bG5X2LZk9liPEqJio4BH3DyB6PjvSLj4j5PJbrfYdoo=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr97606325ad.31.1796665694220;
        Mon, 07 Dec 2026 09:48:14 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm54548265ad.74.2026.12.07.09.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:13 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:48:05 +0800
Message-Id: <20261207174805.4047-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axbtRR9crCH5hYGu@SMW015318>
References: 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/12/08 01:30, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
>
> Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
>
> >
> > pm_runtime_get_sync() increments the usage counter even when it fails,
> > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > instead, which leaves the counter unchanged on failure.
> >
> > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > ---
>
> APIs pm_runtime_get_sync() should be removed after convert all. Can you
> grep all for each subsystem to fix all instead fix one by one?
>

Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
without proper error handling(leaking the reference).

While replacing all calls to `pm_runtime_get_sync()` with
`pm_runtime_resume_and_get()` is a viable option, it would result in a many
commits. Would you recommend applying these fixes on a subsystem-by-subsystem
basis? If you prefer this approach, I can follow up with the corresponding changes.

> Frank
>
> > Found with a Coccinelle script that checks runtime PM get/put balance on
> > error paths. The patch was prepared with the help of an AI coding
> > assistant (Claude).
> >
> >  drivers/spi/spi-nxp-fspi.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > index 66cb58f95fdb1..814b4feefc8e6 100644
> > --- a/drivers/spi/spi-nxp-fspi.c
> > +++ b/drivers/spi/spi-nxp-fspi.c
> > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> >
> >         guard(mutex)(&f->lock);
> >
> > -       err = pm_runtime_get_sync(f->dev);
> > +       err = pm_runtime_resume_and_get(f->dev);
> >         if (err < 0) {
> >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> >                 return err;
> > --
> > 2.34.1
> >
> >
