Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525879;
	b=gJwGt49FcPzVIMd3ntqWEB6U5Ru01mmktDZ/X8QtETtsiE1f/U6lY/zo1kcnRQV/3RQB
	 fdu4XfYVwD0+5KQUcjvdOCugrAzXVhVleWgCLICS8knwB5t1dC5S+/fF0OrfxZ+ZMFHMy
	 XnkMARu21MknsGXzgsQo3w+NtvWZTX+ObJVHVQejEDWzwG0ODW8b6rvOkzhh+CtNMNJGm
	 VaieUz53vAWPUpd/efiSa1cn8TqNHUCCqKguvf/qDEcyhV3lxfYFkRJ3MwSmvLM/nmu0h
	 nEb1LYw3LT1RjGTN77I+O+MjXSgIdW7UdaIKPV7ia4We7of8YrUdCOq17iyCDk6CUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
	b=adS3RoKaigY0IR3WXdZr0/nnxMmw719tjAGouR/Sdx/6mLl++xGu0fJEFGTqb8jF714D
	 /fqqh4CtQlC9SB36mMLIQM4Ye4yOOdHPWAlwY9Y4azOFpI6eSSpavt99bBZGCEy9Hweaf
	 TA7KhZHPmUSwZarpNZ9OmJemhKuomztbGPmGOBbB23Y2t84SqC2o9HoXEjxK/3OFb8roz
	 nD4p2op1RX2GdGGUFkgle7tKf3RY+7VeB6IV51ViG+6bLTvICjMxXceelI2LXQ7sF0uy5
	 uVFz54oP5onPnkBRMkzJtvJWQEeVgapZnqmnqvFW5Fuf9Yls24hkufWK7a+/hXAO33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C92A606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C92A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5752309c88.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798525877; x=1799130677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=s0tywOeFgM4Y0tgM18FRH91P/AAzaPj3yD+WJMLfLvCcCWGvj9gn26O5+3rdkWJXg/
         7c1MMW2q+lY46SwOOPoNEWdH0l6RcJjTQ2UGhNw+FRtePKBB7WeWq54E4JDp+zNITPNv
         46ALP0KBmEC/Yn38TiNoEO/WFY+WAX9XzpMBDoflXBpPVuOYR/8MM3T+OmCv7t00m189
         Q/qbldCSDSgNGmfhHs1sjsJY4kY0gHlW6NT5Gb9LlzCZfdyGdNRdR7w5mh0y31uFklin
         /1to5NfphKbqfiMuIqi5mA1FgwwQvVKpic1ysxcwacIiaPvyhOvvXQ6ckMvgV6tQgo93
         pmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525877; x=1799130677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=Yoj6VdEcBQevk0rCWhTB8TsLwRGzjDBpMS27hUl39AMug4Rp7UIQ5ITBaLrj6kGFKS
         6NtfIYyyLdZwV7XY8UwFq+An+EU+vimdtUE+QYQ8/HsqHjr6Cu6X7H1X5tMJ/8PYzVbs
         BChpQUnkktBT+yF5mpncZxEdPvBu51kPzi8TIyeKs9PR/otBav4sb1rQ/sZn9I6X98NV
         AzqYFlwH32D1y56hh/FirRsr9tURR+hG16CJshkRtwrDiwW1Yy+SFnhkogWtKQ2AeGvY
         KALe7hqBqgRHtDbqlNNdgIUe2ufuM/YwGSyvxiISBhd1ubNrX3Xl0O5SzwNAVyO+0Ri3
         MscQ==
X-Forwarded-Encrypted: i=1; AL+hErFhG6Z+TKooooVX/PNhFgLbyk2rFoTkogPCRL4wI/sZ7ekcWm0NbkTc/vwL7I5awjAXhuMvGcu5Iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaKDQggz0Qghegbu+vhWrWRk663l8nJU3TIo2d42kG4xXovTV1
	+4W7SiVpSG+8gvZ28GXUrv5rYTsJeIlQsjlpe2dqRaNulcV1iiD5olbyqqnco/9UlRY=
X-Gm-Gg: AZFdTZcwVqSJXMrK1ACa4nkNcDO7Hlh3VZwdcghSIYpClqWq0ieZoebygX8UrJMlOHs
	nqRkgxnXjw2/kHPYoOHJWDDrkciweYbzofEsEXeY3iPyI0ENqEd5JxQkCWLnhKVzpdD1J1o+xgt
	O3qu2BG/Ww0vN2wqzfnc4BWodJJWDSpq5s1qhEDAshKHU9Lp/kJv7EJaFlgwHXk3+r3Go6Dt6jv
	Y/RXGlnG3ZYwtlPPWzdc3NVClNMpCEoGIsA4p5Ww4Nxaalht1+badfD7Ddu98wZXtm6ILdrhQpY
	nawXlAdygD8T52fhRSHTJqQe48wnlIuy5QiyHGKXI6X6fD5TRD8fzEFa1RJ/n1um6FvOXbC5EXW
	me6dqDgI72Ontw9hlNK+f3WQguuK1+CybfYb0Eq3FT61ADPPZTX6aRVyUxXlH6yb9ZQ0LdI6F+B
	Xb8zNVieQo68m8dSKmZzOmdJDEFCPiQ9hReqELg0USazfwaSJukH/f9qPxzCmlPLdHD1ZYlf7jI
	YlZNtxeVjdnfF/BCgWNHiOrP/aEdp247xrIzyXlp23gTuAWqar3NnSZFpIOrX3tHFNJO0PYvgHm
	MFeWD/jSm7Z3+x9no65mZUPRQjgjivhCxK6OJBJfFwXh3x/plLM=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr23436761c88.9.1798525877098;
        Mon, 28 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm86193535c88.9.2026.12.28.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:31:16 -0800 (PST)
Date: Tue, 29 Dec 2026 12:01:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
Message-ID: <azNTsR9OIGzzdR7I@vireshk-B250M-D3H>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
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
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>

On 23-12-26, 02:18, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>  1 file changed, 21 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
