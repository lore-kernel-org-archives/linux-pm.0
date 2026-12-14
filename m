Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228331;
	b=A8rw12yWUqkU8JtKBbScZmEvYcKLUv5diBLw//MIKhksJRZ+Qz8At8cZiXwcSHpRTBPU
	 yxE1izRJQK3anYIzgWXbfbYoKN1mEluJVrOm68uFPBZO698Dya1HoWHUkE0r1yDzSe5H4
	 B/O4eJUEURqY0wXIQJo9PUTawZu+OYFrN5oT58XDxDUMpe5351/rG+/MbBMTNsoplvlBZ
	 RiXKK46yz3acga8iXUf7THS24JsK+BnXoJd7tpFTF1TtmZXPF3nhOw0NvwQBzKu547RMX
	 Ntgakk85zCHymtNiimTDpGaQcf2l5gnASPknbyJwywuApzrVYVFYfbboc6faQuwdoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
	b=s7En+P6zYzhXzG81iQzhwKTJBX3JA4MW+XL5AVGMDLN6GmztOhW+SecqaGpcC8sLTmrO
	 zlinoqz70kj2og28KOb0x0oSMPHhkK0tLz5WZjMCm6y9fmcKzYVtPh55iL9P2OrBsNBYf
	 duD/S2gwEudJXvTNzc93tHdv+YAHN9ZmWyex+Qc6szWg1e+Mh1y0rIlsy/bb+tWWZSgM7
	 NzJWmM5W9damlUorAkE3HhlHHCHgkF1tceNmUcbTa0OvY8x9yMUvfYrTR8E1zPcc1LuRi
	 Bh3YdaCTIT9Er2vJzLtz6pJgFgpMYuuxhJ/HfhA850t0Ojt78TsM09R90J5THWMaOiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x6IlkXud;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31829606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31829606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x6IlkXud
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03920c477so24309145ad.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 22:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797228331; x=1797833131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
        b=x6IlkXudcEmOGzUPztJhYBiIVP7p005YT4mH5F5YaWbK/UgeN8LLdYzCVaKm9pnAMS
         uT1rgfPgbwHO1DG+ZN1nzeSyi+2UUETMIPtAZBlHwehidmwXhQYEYab5c36ypftoXa7L
         CKUGybPWl+08KM5VfxnTIwGLnPKDeyl1w/U9PtpzTqtJJEznY0778l95BCwAKABTvwAS
         jOZBPE7nGCJSg5OuAikDuoT2iWvYrvBvS6IeU47NKosY2QUCuWUOvcapPHgVQGXFAXKr
         UM3uf26PSDUx6NL+LrOkpEr8cSU0nPvIxbWp6M8NsY6IJEzxZ0fcAyIoHELAaMUJsKVW
         u2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228331; x=1797833131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
        b=ILJqmgbLsKKEmSqDdqGfndextOwQws67HjjWkYdVOi8sh8MC5QBS9JXfuffMWgSQoT
         /9oida52wcZFy7r8BwE1CLlG/rCP9SKzqUXJ/2s4rZWnvXs4gQM2UOU252mPMwZMGiAT
         HYpx+xfFsgLISq/H4jRIrL4RjnQSfhNnvAwM5tms6wLUgbgtirx2scmg/AEf3w+5xFi1
         cpKOuXorbeuIxrEJf58Y0M+BsiWvEHFM001azNmlx4lm8G8FWVZ3kI/3Yv3TLML5dsrw
         lvmeu+vin4Uc4yfvgGZwqoewJSu13Zo2k3r+1QIwxvjvP3AIO/B9olIsxr2Cq/uyem7d
         rqNA==
X-Forwarded-Encrypted: i=1; AL+hErEOgFe5NZqYOUGpIAXXRktM3Bbf0QCZ/b7f6fkk1xznyxAUAnYTUhbYbU85eevmYDBeAqFjwEd65A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFaIwb9XQf0ZT36QYfX5Mgz5xAlXi9EFgomJlX7pZCSeGQQz3J
	aZmEozQCKZb4XnpYU1kw44HZbSSWTe+s0s4qZXngtuC8os6WjhLYJ3Nh34OzGB8mQH0=
X-Gm-Gg: AZFdTZf5mIDtrTnFPRu5tKL57VkxNM4SufiFpaMEJ2cqzawWioXAV6jNGLlU0jYnY5j
	sHBUlllbzlCzhztSPEuXIqY0V02O4fra42uClVuFrJlLWey5Vglcabkj+glp7nsctS1LSywIvmB
	kthf1nRellQopPRAZTqGU/BpR1FYaMpaAkg41FlIUH6NM2PrQE4ATainJ0CrjA1lu6XylpcI3CT
	xgm62NlBVOb4+VcmSOjW5rSbq6bzvuH+ny87tKIfb3giA+LXLaCSUBHsJmIIhf/SUzeiNTyomOx
	F7jigfYb/eiOvfUK3OU4iFNyxIN/2se1VPwXXdt4Zfc3yd7pcjsYptAwZLJ5He431HRs8o4vJeF
	YNCNR4aFl9MIUEZ78XBZ/n1weqFIMrWlFtP7zvEY5Hy7K9V+HvgOhF1AhRn8qDaSPDTWdXyC+7o
	2qS2eh2TEXTfXjReF/udzrAXh4m9XxAcCIDXIvN5fEgmXJ7j4UKgXiFcALnoeMTyshLua9o2DMw
	blYnS7ff3ZFpVvjzC+EE+5Ib3I6wVTDuKd0o+0u9U8zWtgcMkn5g1OboVRJBs8xCzbhUpDBpq1Q
	8EE/pBRD8oDUFB2Uj4pOXzBw1TrJjQ==
X-Received: by 2002:a17:903:4b28:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f4a92d8b75mr38146035ad.46.1797228330156;
        Sun, 13 Dec 2026 22:05:30 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b3b4csm31643115ad.34.2026.12.13.22.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:05:29 -0800 (PST)
Date: Mon, 14 Dec 2026 11:35:26 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org,
	daniel.almeida@collabora.com, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com,
	sboyd@kernel.org, zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH v4 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
Message-ID: <ax-HJhcZGU7WFZnG@vireshk-B250M-D3H>
References: <20261214040216.288458-1-pgovind2@uci.edu>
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
In-Reply-To: <20261214040216.288458-1-pgovind2@uci.edu>

On 14-12-26, 04:02, Priya Bala Govindasamy wrote:
> Dear Linux kernel maintainers,
> 
> We are developing a tool called FerroLens to detect potential unsound
> behavior in Rust code in the Linux kernel. The tool internally uses an
> LLM to detect bugs. We then perform manual analysis to verify these
> reports. FerroLens reported the following bug in rust/kernel/cpufreq.rs:
> 
> `Driver::PData` can be moved between threads and shared across them, but
> it is not required to be `Send` or `Sync`. This is a soundness issue and
> no known failure is currently triggered by any in-tree users.
> 
> Patch 2 adds `Send` and `Sync` bounds to `Driver::PData`.
> Patch 1 first removes an unused `CpumaskVar` field from the `PData` used
> in rcpufreq_dt, so the driver still builds once the bounds are added.

Applied. Thanks.

-- 
viresh
