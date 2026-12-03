Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293911;
	b=rpv2ZwFwNhMXYA+0AD3LyEEJvArqGXkZwFdwc0Hb1D/+guZlhiS5o1HAMZ1Yz//91GmK
	 9eyhRbvId5afB3rKCDNWiyWGMhdgM+5nlBmhnjjoMMy0lDAzG4l0ZJmPw6MHZSgoNe+DC
	 WMB8MKqIK2eSZwGmgZRZ0+N09P1Vd2RiUH5TpFfGp8zoPA0XOBV6HDIhdAdsGXveYGFHt
	 H+gHlZjwb9GcltZcQn1L53iKT8/lK8txoa7+Acriwi8cELyCvoBP6nORdQ97wWNUnjwIr
	 rUoM37zFCgB0xuMYHrmNTOOHIOH/pM0X85mU2xM+Z1MvtIxtZCykRGHtbrdOIkn9rIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jFZ80J/+03/4orszLluwmaUwAy4bMJQefEQT98/M2Vo=;
	b=lvimsd2kz8g4WEeCZP08Ht0ra5F1VOGWBmdwKXjCMXVLWjAA7+6otgpzUN6f9kgUbkr+
	 KecrDoZjp5wU9JxUfSETJMcQnM4cfYZTwqmUn7F5Nb+zToWuetqBVoJUVhjNaLixUp1JB
	 2f/ZMfWUOpIylsm7twrjmLad/NsMLhwvOlSVaNeam5747fkR/t4bDI8yYHtd4TlhWPyQc
	 T6/+fVXvAz3a9MnR8IVw0ppDasmIxBwRLAabBgtIUVFRrBdG2my8zzgtVQpwgLbjsxpF4
	 j3m7kkCXysAJkLhEojGP9ZWN2GgXStxzALB1KmirEcYv0aKOV+fLl5Eo6jLBrot7kTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N5LJT1U1;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D464606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 10:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D464606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N5LJT1U1
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so21496519eec.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 02:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293910; x=1796898710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jFZ80J/+03/4orszLluwmaUwAy4bMJQefEQT98/M2Vo=;
        b=N5LJT1U1TC6vZtklAXrUJ+v2hDKL87rlRCPQnewBCTzMFVbzOKfCxuqJaFS9Q+Q8Gn
         VVCHiL91ruA3O5e/u/1859GlpiD0jSbSd0AOrFeR0YkHDoPQCs490tXSgP3zANDSAjKC
         Qcqz4mFY4wTux6CotVkAqY67VBJFyM49WVtRYDXCmnF2/Xgo5HyWHCZr+epmU0l/3Bas
         wN5of7nUK4HiKiNS3R+UXSKpO1TjVKGpzv7yL7V2b6FA3dXbAqr5aNRPfGDraGeZOMCU
         Iht2NUohDY8304ZUZWXgjrnYXiBXRLSnl0LOXam/N/jSqphyHHlFbCyN6JnKCHbqHgim
         4neg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293910; x=1796898710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFZ80J/+03/4orszLluwmaUwAy4bMJQefEQT98/M2Vo=;
        b=j9zTWQDHwwB/yvTip7LG/vvvTpRT5twGl+sIWyUZm02x1jmWVcPEUQS9jYuJrJ4NAx
         dI/+0s3Mnlu6oorKnhLF3NfCI1S1igWK+8sTGIvEvcubLylnE7u9h8C45oEAapKoMJbN
         YopyGBJzE6Lv4V6S628a0bmRDDthKbKNPCs5OdflRdTiXMPQpOA9vBKq3WDjgYhQZhdp
         kGvCqIXaRcyCwevMbV01rYVAVGdqKJoVPejyIrzPyZwhbZtd1ndNr7q2WuesW2Tr1Do/
         joJ/XvhGx7/VvOKWWuQj3weLGCWIpOTvZC+W1ADFxC3EYcPGMyhVS4B7E1eBMM9To760
         y7Mw==
X-Forwarded-Encrypted: i=1; AL+hErGi3rVdO3qUm67GeF5wa/l/XFgC1JJOp3j8pDgRIKbCNZ1HZbABsPZiRqC988b15nLc+FGW5fBgqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cugw4NL4yoQTzCLPMCXiSjBSI4F4snPl2XDQ2vOdfsL8GkhQ/
	EesthSTYeylgfSRXqJQL8Zpy345kPf6yHWIOUHMGPpEi30Vvn7lCEIi1P6vYI9Azv6I=
X-Gm-Gg: AZFdTZeAdYmbwCx+RX6Y+LifedLTgDngjmepuGFF2YEwqilCFSkczF3FqaVJt8P79fd
	NQdnxExuezhCqLIhJg71BmY05mD5MCanLH0UIxJh8DvRBZFadtNCh+SgQQxs5GIRWkxxpeUe3Np
	Dh1ukWDhyTZvPOEzAcLXeB0cYvgVGOsrwLVvVaquu+u0/jwlvHydKDG4PhQAbY4qBtZXOvNjWQq
	9eGW1SgSM3L8Diby0IuRK+SnKnUw5IfxreePWBd6xzc2Kx6A1UOH7OYuu+NfaNWOJYc+yQsjOm+
	l6o/A7WJz2V1mGiKWIc2Frxr+pnQVCHIZXLU1JtG00tQMIcQu1BqZGy5J1QyCO4sH53Cn6aTlFg
	lmWh5INCqlYjWZwP5roQjKU9qsWtKo9G0Nj+nP9lmrfHO2nfrBeLzz4kyIyIgucya+jkHwTAsZt
	0jQwCNDJeA6GKT2AIB56UgFFS4drqi/pzKK4x2xm2EZTXROb/zAGtMwLDVop4gIbY0oPm08e89w
	ykj8zq2vx430k688dZQw4xEgs/WgCyhIyq/35mIX/7fI+eCaxtlRrgNXz6KZ7WhScbc/yMVW8hJ
	LF7q0BLULtzAw5GEUb/1OzOsuyG7
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id 5a478bee46e88-3857141ad51mr44680920eec.40.1796293909410;
        Thu, 03 Dec 2026 02:31:49 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm91358727eec.18.2026.12.03.02.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:31:48 -0800 (PST)
Date: Thu, 3 Dec 2026 16:01:46 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
Message-ID: <axFFEsXCqN0JyPPF@vireshk-B250M-D3H>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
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
In-Reply-To: <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>

On 01-12-26, 21:01, Chuan Liu wrote:
> OPP core uses opp_table->clk as the primary clock in several paths, e.g.:
> 
>   dev_pm_opp_set_rate()

Right and using the simple set-rate routine for a multi-clock device is
incorrect. We need a different routine for that. Keeping clk as Error in that
case is the right thing to do.. We only agreed to change the assert, as
single-clk assert == clk[0] assert (as index sent is 0 in those cases)..

I thought your code worked fine with just that change.

-- 
viresh
