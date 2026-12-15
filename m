Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354266;
	b=TrZNppI7uPtHI9IbyyKGjUGog+UnNSvZa+d96tN5dwtB6+3jtHa6lwbRMlKYiySW6gvi
	 8A3+rsZbJc15BbkfTeuSam68ITpjeA8tX2cgUEK93vzOf+cOVfCGuBiEqwcQB4IR9NrHP
	 cwW4bc7XNWsSErgcG3z6xTPuYEDW46tmdpNOKOAd88D+S6/5H4aTmpF15N8orTXlNlmKy
	 9oSK575gQ51Cn6iTtb84AM9+B43kBGEz1/6E7CrENYQaUPiJA1EOx2xyprYMFK6SsYmeM
	 z2t0xkMv+YwF5Ib/QC5zXrSFa+t/m6NwR60VEGURkN0G8Q3SjORcnMS7clK5WpGH0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
	b=xCGKIZ1Y02Q1P4VEWdMhQeLMovLxldECY2FE7uWecZKFRvXfutRW5c9Xa39G0ri829KX
	 dN+kXYLllHE56G5A8islNwseKFvqGPz89QeB3DKpPYOqXYOhbdgatU4UZH4aWalbJpGMq
	 K5ukwP1ytc/EWFDKn92I4W6ACrJg44411nDVv94dof7EtPMXTegRZgi6H4OQHKAflnnw3
	 dCaxXhid7cc0Jt5SxlQdtFbnmQdbtbR4aGoDPzLI4GPDNVtraolUuxWpzekYiRlpW68rk
	 +v3FbjA16UXdHBuSvvvL3QbEExJIbOllsliYWly10p3nGIv0Mz5KY8H8AvueP+bDoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9/0eiuG";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DB5606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9/0eiuG
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1544240eec.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354265; x=1797959065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=n9/0eiuGvmMF5yEw9N6mIzBet8/hBwCyLcYlJ4m17+pL749U2AcrgvIfo4u/7q5VoC
         nIzTXVqTQXcW22EvIavGzy5YOJTrZy18myO9JsonxeTn+akMAK5Ij+UWq5j5fXOyKTvO
         Bvz9VJLO8kf50yfLj4dLsv/LKzrVUXgrqcLU4xRBhV1eKFW4LzpkyaeQwQHyxeePV7uT
         9OUd429QLskU/l0qhuHgFwIqCBepXeD+RlknXILbkrk4Ks6hVHFk7O7EaH9FcLFhvSFB
         Ll+kKVFYUU5Bw6YSLj7HmBZOfd2onGOqcPX7ego9bgoT/lvemi6FMwGuxjBT1kGnDdVp
         STqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354265; x=1797959065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=fFNKkN5zNRT7PrAUdpDEkNtVEqRqsEA/s9LSy9o8t9Za4E59UEeRTwQ1wykPt67J9r
         XyAo7nOc7VoPVlSaQvH8dIn0eHdRqRhDn9PR6Ps07ejA0m27S/AKfjkNnQ54xUYNqUC7
         JLtNcVrdumt4I0kZR6iV2ZdZlyd746ZzGgv94fbXy+bfv748+kfwYOnRi7lgrvfJ9YSv
         3v0D+pVbRmYF71Pugx3ABJscikcCaxSqTDiLI8R7Sdnmdy+222CDI7ckdGBfqTbGoCSs
         kqEvY1g/2HaXDtVGXvGNRajVfJqr58+/4hosma1mnoZyhkqk/UxTNLH8sMLHYzOxtxHk
         VVLQ==
X-Forwarded-Encrypted: i=1; AL+hErGmXg5MndJuS9QjXMtQUm5GPGEgV/flTynVdOZ6NP4vUkngjU4vRNgWUQaMopsiAlv6ACsl2mT4/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkvzMP8rdeKpygVGIGBUx2lZhnO5DWBa8T5uylF5UdeHzkuz1g
	up8JhzuAafaT4x4OaikF4DDvivSAD3RrYzOFeB7v5R9F/3WHdgx/dWcl
X-Gm-Gg: AZFdTZdMJZM8W83mxDCzm4f/tiqiJOJY/SBtfcd1QYc38yAwnzljRZkhfBQJH59CaCa
	nEJH9en4sLZIdvH4DaLTfAJyKuWDqztA1EyG6OsrxrDI7Ooila46KNcbPxsILRcgRjDipSUl1fr
	A2fFI0zBj+y6Kk1C+uJqDGVlWz+KQOyOHJQpaAaHjGmbxruRhQ5zyptb9DyZx5OJx12clC33pIE
	hFhSeaQZT4DriRUAe2pFGpmnB4Q1TmhmkfearxcszpwB8NezSGRoHlfc9etkMYTDgkAiQXStcIF
	QrJ/2NwmEyHLBQrjtzvb9cqX+psSU9sE+C+Kezw3N9yhoutPlZOy1N8K73AvDdulYJjyYjhG0MG
	zL3hZH16QlKqW+F3PQpfAxVXXANLR7MMurHtm8TgmeYCdcEccRSCZw6xxR6Z76hwGmEVKSKoEOF
	g++/uQ09y9RAp/78ZCnHoT78uBOG9ZV0zNrbaHpRWvRp8dxF/+vj/WNi/52EsqW3sW9pe9VDfwJ
	7fhVuLWxh/bb1Oyn+Q+ZnRO2xw9DXSm7v6DKX+2SXG6yC3YVRap5uK+Tz648LA8Vtbrz795Scmd
	d1f+6pAXP4Xk7y/Kj6noOSSAT2DSOHYNiWnVDqpc/UM6MKX2EocLU8tZlz75qRrSYoIGnKFx4q5
	TDVfFpXvUSLnLrb/E1+Tl
X-Received: by 2002:a05:7300:b599:b0:387:474a:c46c with SMTP id 5a478bee46e88-389fc92dc25mr12616651eec.12.1797354264756;
        Tue, 15 Dec 2026 09:04:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm2430984eec.24.2026.12.15.09.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:04:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 17:04:03 +0000
Message-ID: <20261215170405.2073856-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com> <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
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

On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> +	if (option3 & SC8886_OTG_RANGE_LOW)
> +		return field * SC8886_OTG_VOLT_STEP_UV;
> +
> +	return SC8886_OTG_VOLT_OFFSET_UV +
> +	       field * SC8886_OTG_VOLT_STEP_UV;

Hi Jun,

On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
never used), with nothing in Linux writing the OTG registers, OTG_VOLT
(0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
microvolts reads 1.28 V (1280000).

That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
minimum. What does the datasheet say the output is for OTG_VOLT values
below the selected range's minimum? If it clamps, the getter could
report that; if not, probe may want to program a valid value. I haven't
enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
constraints.

Thanks,
Weihong
