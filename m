Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234133;
	b=mIP0Ef83XXQt/6fQcavkGXtQaIsIQh4U3k76gMgqz/Q6vD3/TSDpxGZnI+3n99xL9/+g
	 thNjGfM5xE7pqBoZhptLCEiOZEJFyme/Hrb7CUVadJ8y/iFZ8Lg0kAMopu/zgViXQbirn
	 m7/llV8Dqu4ShcbC4Ph3pJNkzwc0byBcjth/OiZ4SEjlFtXG2+uTp+E0reU5DPZcHXaHZ
	 EYbBSLO2sa0KLX6B1TpkyX6Tt5bE469/JQR7f21QdXBuUyMhSLXA8QF1sXEdvRbDl79Hh
	 n9VAUNa3tKWXQh9vfTgvxql/q9gIFcba+Y4MGwuiXFE7ZKKSzib4K/TZk9UpHGDHWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vBFdf6PX1EGcCQ5k68pI5xk6QY5CKbuRSybXMY4Fl8A=;
	b=AMY5o1PWQvuRV6xivXKf0QX+ObMpOy5zUAUK07iQUuyseCutV90HYnRu2qtOfkolDi2T
	 tv3nVU/ClOBcMe0ut8EnZV9n7gQ34I2iFb8a7xtqoODqnI0oG/ubr+vLXwv+6lUAbFR7t
	 MCYjUFNQa5M2rI+HmPwTObQJnflaZ229BXetDV3ZLNObHGKzt1M1Nir+x1hfYqa/vUNwN
	 IjXMuI0erN148hw50nUoqWOP/FeUzNzOUNl8/YRdWeFgSENtQrP1BlAWbrzCU0P3gB0Hu
	 r7NmQGX9cbr8vjcSzhOAzdgo7wwLzN+luyJzqysglqDIbXxqueZaSLiT2JY9FahDRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrD6FkZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FE6606A31A;
	Fri, 25 Dec 2026 21:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrD6FkZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEEA51F000D9;
	Fri, 25 Dec 2026 21:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234132;
	bh=vBFdf6PX1EGcCQ5k68pI5xk6QY5CKbuRSybXMY4Fl8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RrD6FkZjDVhhlLBjphzDTJ5Uxohyf1KnA4Bvd8k3fkaVmYmPgf4Fk/Uv7g87JxOtN
	 BlsYXKssgZNp82u/TR+Gf0ESmC3YZp2gBz3J9aMu3yEuhh2AnZtJ+HGTThGSttrLM3
	 uE8TEl5E6k5cFMPt6RvT6/SKSWCEDl4fqMU/5fsQOeMI8rHbQMxRXBUOZ7IaJprM1q
	 a3zH9wMtsb8DIQ5DuoN/x5u1e5gJLX3ABybH2MZMASWRhp1yjUbrdxHne4R7nGx+rc
	 EBgVH6nSGhXw6DoHju6+YARzeRSEl3vkr2MBxklRRFBam2kwYusAsuk0i4UAv1JC+p
	 Hyh4Z7fOi6Ktg==
Date: Fri, 25 Dec 2026 22:28:49 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>, 
	Cristian Marussi <cristian.marussi@arm.com>, Ulf Hansson <ulfh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, 
	mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration
 from OPP table on SA8255P
Message-ID: <ay7f0hUqiaMyL-hX@zenone.zhora.eu>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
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
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>

Hi Praveen,

> Praveen Talari (8):
>       soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
>       soc: qcom: geni-se: Add helper to set SE clock rate via OPP
>       soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
>       serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
>       spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
>       i2c: qcom-geni: Vote for SE clock rate using OPP
>       i2c: qcom-geni: Use common GENI resource initialization helper
>       i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

on the three i2c patches above, Sashiko's reviews make sense, can
you please check them?

Thanks,
Andi
