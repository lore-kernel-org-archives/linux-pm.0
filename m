Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827056;
	b=N4kq73LV7XoGAVR8nnG5Povoqo+VuA03VIid3Ery9bHgVNLJv5l5pPMml/RFaN9IMqGO
	 8w9yAOhU/7zRyqHTjxV5GVAuK4IBmHQffNiiY8LjCOapCTJ7hYkVj+laCIijWr+NssBCD
	 Rc/UJRTsF90CNs+eaM91AXPbmeYpmhT5PP8KMtwtJfKDabvKeyXjLiMhZnbi+FMbIflJ6
	 VEy942XTq1Sz0EVAbFghXdR+Iw0Vz9vPAb7mzq1fqPakFnCaDx41lfnuG1l+QhRz0BMlz
	 i8XLfXKE6nE13U8wz/jvzIg2u+ZqaWc1hVzUnNhwdeXAOjaBqr8hi08epbs8M6zWBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
	b=IjOUqgLPne+9VPHEdsQ1asNomQBhdP+whIYe8l1UnwRLWbR9N3we8Vyg+pSMMilsFZ1t
	 5AADo9db7tN5C8Y5ILTU5uwyD/SxsaMgAI0MgLEHExtvpAS8xrkGOR/37wfiWwPJEeZ+m
	 8Drwm7JD4mpPLPNeb4otpN7P44zN9YCam1TAVB14CpsvXsM5NE7yTKl9tZVLZTQb8aj4M
	 tPS9PSMcAo5XoucXPWNAm1THKM0FiT4mqioTORzI5X5iHPoGdQlAZzYxj4NAZjhmys6YR
	 Oje4w/Yu2bh1QuKDqPrJmpBkJk+pz5N/DMuHrBdHs+noebhCflXY12MMdXMLEyZhnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD4E606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 14:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD4E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49412eb1474so722885f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 06:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796827054; x=1797431854; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=lkUXloJBXXQ/6DhfHhJ0rh9vEXCKdWK5D87isOTyuEkv7jz17PXs08pYvSSxmGKtf6
         UDtq/TgrSK5FDtk2P74a9X3n/TT0u9CG0pI2WrQXIbQyQOW1jNn86wEu2w2ZXT2vTsmM
         jaPjZd+3af1QsxqFYNxnQUycFBp4i+BPvtSLAHPOXUczlfSLlCPZVIrivPgjuiSyxZBH
         nQxVWfg8Le76irLGgKdeKRU6EzD+zEdX5MkL4hAC08jrFyXkJd0mjvZn20qag+VSnF9M
         KBbgCekUxd5f7gasVbceVK/ALx19RjesKRQrj2p3lbhIpO7My9aI+Q705N0ufhCjpzmm
         xMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827054; x=1797431854;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=r7XMRAIoy2c0xG60hbaYT05/VhaurGdfMAware+8+WRsv8yXsC//jXqws0fCtWZuQI
         kWcfojZkqsHdxbI5nfs2vWhRzpfDRMdH3NH0Z7pMrwIxrn+I9qLXKL+XI84Nj6GnnQDL
         ozbMQvj3Z3CEJJ9mmpUzblbWrUX/0e1Fhb73nGVN0FspCRN8OBOwkU2Gj8RD8U3tT0WS
         Yus1xsuHRQZRU4y9KgB18lsU27BIahKX8Y3gp409ekNQNkyiv4YY3Q1+e8qA69J8h6yU
         dd8DZsquvif2G5weguT8fq5MO8wIobGMgq32L7FzJGPay3KA10yjvDA/xOnpkMAYNbB0
         7VmA==
X-Forwarded-Encrypted: i=1; AL+hErGJSPa/GMKnCXYjOMUeOTSgCNLEtGR0Q2FlKtW5VxaVfw+Z2iPjLUhPvxVIVoVbvtSr1Q2Xxym7aw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFytcJnGBbZPFAGi8yLlB8bKlEula8KJPO81w97CJ//ZkePJ0YZ
	h7gwyddtsIQKfWoJnlAquMoPBxcFPUu1eL5qvJej7SA23UFf9LLvR/lcMIh4lyNh9sI=
X-Gm-Gg: AZFdTZfPRz+VoLXwXIiT/oh2VTZ/Vk+kZhBQ1kPrdAO735WazqVrrHELrbgc0KqUpcS
	RdM7XbGE+e1fPYtFHX6kHxrtRLcmzuhhDGmGp4aq1Nis2qjJMz5uXos7m6/kKWtpBfnYFUO6seh
	6MwvigULqlXA1xyrhCPD9tLa43dfgFPBvgGKNCuTe7rDQqs6yhDXvOZJHt1E5kT90SgZrtVHUcQ
	JfFLIN03aNDx6NHYNblHHf4tlUr9UltYkQYn0f+0cgFTM6nN4oHjfvmgTJbAb4GZcKhgUjZ9JQJ
	XQ0G2iqFKSXO0IFt8XlrRZovj73jAJrVGp5HT5qKQdzOKBFFTijzU2K/p25aOoPVl+iWO2YJiWh
	KtMDqM4shcsws/bAk43c0U/1H5GvjGjd34q8j4IOmVKr0aH8l00WeT7zFdG58g2MmLEtZ4gANS2
	MjBy5h8YrbeaRhFEo9lWBxHoXmQwrHFfwdaWQDuHj7ny8wQ/2S4FB/U31zkLNGo9F8vsbU1jtiw
	CVzC8oA5b8nEHGre4EdLAmXZwugD5G4vXx5X1bBk5qzpPyWkpbOaw7LFSJWwT6ynaJs3jE1/xU2
	KKaE3+MnfN87nCRmDUGtIQwawxoz5/U1rXclE9B+bIiVMCWp
X-Received: by 2002:a5d:5c84:0:b0:4a7:b8ab:df86 with SMTP id ffacd0b85a97d-4e04c9b4bcfmr5061938f8f.38.1796827053694;
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm7080997f8f.58.2026.12.09.06.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 0/7] Clk improvements
From: Jerome Brunet <jbrunet@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Date: Wed, 09 Dec 2026 15:37:32 +0100
Message-Id: <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=/uK84nH/wBunmLFWMTCL296BRpwQ3gLPJS0xc3Hg39I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS6WsmMVx+orbztPjOpA3B1+81HzLZlLZr9ocmxlV6J
 3R/iwjd6ihlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzk9lZNgkelbwU1TX5IO2
 szabzIzxmLll6QG7iYZZX/fOD5+5WX8BI8NhyYhd1b85hE/NDuJvOLP8rcUtl4C1GxVu5v6apur
 T95UZAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 17:15 +0100, Danilo Krummrich wrote:
> On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> > This series contains a few improvements that simplify clock handling for
> > drivers.
> >
> > Patch 1 converts clk.rs to the kernel-vertical style for imports.
> >
> > Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> > optional_clk in C, and Clk already allows a NULL pointer.
> >
> > Patch 3 implements the same typestate pattern that has been used
> > successfully for Regulators. This is needed because otherwise drivers
> > will be responsible for unpreparing and disabling clocks themselves and
> > ultimately handling the reference counts on their own. This is
> > undesirable. The patch automatically encodes this information using the
> > type system so that no misuse can occur.
> >
> > Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> > of the guard without consuming the Clk, so that a driver can keep a
> > long-lived Clk<Prepared> and enable it for scoped sections.
> >
> > Patch 5 makes things more convenient by offering devres-managed APIs. This
> > lets drivers set clock parameters once and forget about lifetime
> > management.
> >
> > Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> > in any state until it is dropped.
> >
> > Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> > the driver data.
> 
> Except for the devres one,
> 
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> 
> Constraining the driver facing types with the Device<Bound> lifetime is fine for
> me to address in a follow up series.
> 

Daniel, would you mind resending without devres and pwm change please ?
I'd prefer to apply the series as whole, with its cover letter.
Thanks

-- 
Jerome

