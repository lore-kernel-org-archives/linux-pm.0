Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473768;
	b=EpvIZnmCoJe0PtM59JK/k+TmsGS9K+Ysq8DEohZrArqKwuA/oLADEFeXbxvdp2gKJea5
	 uv6TldM2s1nGabc6n85Q2XxISKU1Qid1fQlO2pNFUT6eOxnZVt3ieks+QKweLLuA5lCey
	 xcqPUZBCTM6jgkiScpkPrvWSS+sRJv+x4M0mwaCzCdGc4AoavVHMKfVioUbdhmsZGgyyu
	 jO1HvlffrYWGsoCnB5Yle5r5pdxIFmIZ+oSYXYG2RasmNyvNgLV6Wbo1NaXO2J0xYPw2N
	 VaQlGAUJ+dN7OZm+2w6vVVRF+fhtjQGxQajcaN1Yvkuxdi5FLPo4YXHSS3uH9rnHQeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FwrcfG+uNgF5NtztZ60hL28t5/+1gSXkf9C62Q/3Va4=;
	b=zfpzp8HuuQVqDcCJdTmrylV0jh6cCiuaCL8s5dGVdwKAE0zTNcNNNKqVIuLmrOIHA9si
	 zhrHhAJlaLY6mKO4Shbfc3a5zzm/e+uwvExtpIRRdTPC9PGIGhOCDs4oMTxpFHgbIr5gz
	 EHlT5FGot1pq5ywp7+F0gHlAiTl0947kqlQx/JBiucEbmFIQxdccY/YHboizm2X7QN3oo
	 yxCV9ASuA/9zx5ZxMjldIByxRKMHotlT5KFDof1lUBUJ93iIMuw3nhmGDlzZYB2FJDGS9
	 slYctU9HwnDJVNgPrCL+1Tmj4ZYmB354UEblSBOvzmCF7bBVSSpGFqeJRmlINB7pA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvYtqbw1;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB29606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 16:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvYtqbw1
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso48963835e9.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 08:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473766; x=1799078566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwrcfG+uNgF5NtztZ60hL28t5/+1gSXkf9C62Q/3Va4=;
        b=TvYtqbw1lO4QS4ARMfs9thagtgNceAPmdmHzBAY04Zin1d1G8er3hrRDvOE3JEGIaU
         hG2xRNLW8ByA4SgBCNDK1C5fZsLCCiGpnt+otyehJJkYYCFwz8FuL6lg53KW9UZd45aP
         sHqukhfTTrEY9IlGoEwl8vKGghBJ+uBCmYk7bibk20UR2joxf4ICKhWtliCOFC7X1jtr
         y5k6rfUX5QG/yY2e1jvBzWUayu2gYXdYceUZ4GUT4LHR1tdCg1/z07EyUlw9/LBN2pCr
         bsMi9GCPaDNFLhd5kijaRCJ6cTVTLxScGrI5ggNCrH0y5cVai72qSB4Ps8B4on4uK4U3
         3fUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473766; x=1799078566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FwrcfG+uNgF5NtztZ60hL28t5/+1gSXkf9C62Q/3Va4=;
        b=hNvGLPASTmJ21M82TkIvvq1pxBqEXBZny+h2SOOJB+pdRWXb/tI5AurkyTCmuKj3dm
         pPFYK0Vm5zzASNUSiqU8pdyZECSo6nROMJpvcAsAi855stqBGPSCqUQYOKfjeTqsrvKD
         SlZacaJ8HtUx+gut24AaAGsZIGqdgk+U6F0YkW/IokOm2XMezQ8BeYEb8n0GLqgvlrR8
         4tDo+5QdVUJ0gK57EoX8hktkpk3/RavUsVgiv0FmRijj+phvO1D0WtYw7hRaWyKQhO/m
         zfdOOs0apgbDz3xPylbR29GlXTs44q0dkkAjyDCXUvCLSkxEe1ptk3QhmaYEfUIs+YZx
         A7pA==
X-Forwarded-Encrypted: i=1; AL+hErE46565DqcepeCZjrBRmYZrEe60Wn5WKlP/GL2IqTEP9408QYiwl837Vh1LMVd0ysCgSGCA0JDtUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0aOE6IZ1Is8cl7P19KSCsaP6/UdIde9HQ8KZpDCTuUz1ZxKG2
	eNX3EUrhOMg4a8VyXFahi1hF6YkuZcbc/HiJSZN0regNLm7tfzV3D0qjXwQ8mXb9
X-Gm-Gg: AZFdTZcCLMwdDZEwQDj/zPB3JVXtF8ttq5nKuT5oFe75+1iOO5VDPMSvvNYmfZ7V0N/
	h3AKefe4te2fpvvDY/LnjKcUBRnl8v+zhCIjfhTs0fL3BEb2Kb3wmbMrXZt5K0Ifx54W1cR9/p/
	EhPrwl4J0ckGMMqcluu1I4eCypx9JZHiPdXAGJI6d3bZ5wNz2bWVcaYcX+hcqjI8jF9q2b1hW9h
	2aTsvHUpZIqwPQg/NwLgRO+TtUirm2Ypk0LDxVsWYdPGinEiuoYd2zAxry/2QHze2rDO5dv4kXn
	qBtmTj83GaH6zP6De+Sf0pSg65lswL40eNxxZJjoQotl1Icpjy+3Q+vavg5buTmH7lZkrrvAOcs
	qxG8xmTMyCRAyX6ilt9lqVXmH+dmytMSNP1BmjYxU4/rWGI1CRs58TKN2Zz0t673aI/Zi9YN5PO
	T0tIgdIontPafE3AcNK7c+zBe0p9/L0VhYgf7MAOGK0kPpnULPtzQbX84sidQ80f8Ge4nsZNjFU
	agHPHc3Qf5NGT1KfG/IuTFWApeEgVzGW3zkfZPP0ZFFsrSNmNasndMWrqefYYKA4Sm/Tw2uoo6Q
	f7dKK6ocMfPAT7TRZcUcqLYOpE9zuxtJLKCriC3pt2x08/0K2g0G1gVib9WuFo6rv+gFCRmte1r
	nSCNATWfC5VQtp+YKOLaA1UGgwpIW0zCi/dzJF3H2p8uZDsM+cmT420FGPJAV
X-Received: by 2002:a05:600c:34cd:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdcf8e348amr349866355e9.27.1798473765970;
        Mon, 28 Dec 2026 08:02:45 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:2ab9:5e8d:4e5c:c88a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm344274735e9.4.2026.12.28.08.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:02:45 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: rafael@kernel.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] thermal: intel: int340x: Fix memory leak when parsing PSVT
Date: Mon, 28 Dec 2026 16:02:41 +0000
Message-ID: <20261228160241.368290-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f3097f6e337c2ccf3812af4fd978a4229f88e767.camel@linux.intel.com>
References: <f3097f6e337c2ccf3812af4fd978a4229f88e767.camel@linux.intel.com>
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

On Mon, 2026-12-28 at 07:14 -0800, Srinivas Pandruvada wrote:
> What happens to after cleanup?
>
> static int fill_psvt(char __user *ubuf)
> {
> ...
> 		get_single_name(psvts[i].source, psvt_user[i].source_device);
> 		get_single_name(psvts[i].target, psvt_user[i].target_device);

Everything fill_psvt() reads is still valid at that point.

psvts is a separate allocation, which fill_psvt() frees at the end.
source and target are ACPI handles. They point to namespace nodes, which
the buffer does not own. A string limit does live in the buffer, and
acpi_parse_psvt() copies it into psvts with strscpy().

fill_trt() works the same way. It calls get_single_name() after
acpi_parse_trt() has freed its buffer.

I ran the three PSVT ioctls in QEMU with KASAN enabled, on a mock table
with one integer limit and one string limit. ACPI_THERMAL_GET_PSVT
returned the right device names and limits, and KASAN reported nothing.

I can add this to the commit message in a v2 if you would like.

Thanks,
Aaron
