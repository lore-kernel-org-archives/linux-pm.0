Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828980;
	b=qxom55B/waKXVx4U/MY4jpIn5u9jBw2eCm1nT1UvdhJPT3oreNkYiMrR5ocZACyYPraE
	 PUw1TJLjsxb2V8sWJdaC34uGR0WlOzpr/kTuV8YLHzXiWWwXbmBXpm1TMk0LUbasA0eF9
	 flTV/yjr8KVpCVbgjtjaxnuOrnRjBKcVpv5cRJLuv0KqGwWKEec6zdqhDyPFhu9kZazRv
	 iruTirfkiyW/pGP8BPHX3uKLbWX7YQUu8AL08TfzIMA7HES7ZArxKXxB5sWYObw2tjml6
	 jHK6+Ujh8YCE2Lc6gQTYSJCawB+MxQhqLIqO5Y3S8VuUP0Euoz8e+PQ51vCdWh1xWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=OtyfLG1u8LKeGBGnkfhX7rvF6QKEuA6Y9syIxauZpq1y/4d/gmsE90Hv+v8F1wHSlzi2
	 DiNN4QaL1YbHBlWk0begYgH85CVfxXGMLfjzuAXrbdSCJQToAl1WjygZBg3Mkmu6v/5k3
	 cRuXAQse4kqdDKSwqkFKVBe+AnBhVlcfgVaAJC4h4Cz6uOHSFh4w/wAcqQqkQB2H2RRMT
	 e8ilIghEtS7FsEojaERs9tWuIx7I9WdYFaYsfpVCKcZaYAbov/GBaKph+qDNLPKSRtBhK
	 g6/74MXDvWrN+qjQRREdXG+9f95o5NWkQiGOghSljEW2PziTy+KYix/k/N47dTV+vzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B5606A335
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so9756679c88.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=JweBMPL3EpQ+xkBwnDCwFJ32ZeeBGLL7VNURuMlnALPWAr/uFa/spNndUTmRuzXOKC
         7GLFgosqwmIWSJfy3BNsxN87MkuHQnIEfl6eUVJvPv49LGNN6SHcEHevHB+OQdYMF4iM
         /dO9fUHD1cFzfwfrSLTBY1SOu/SblQ3G3CF+79wrg9bpL7VZIJbPFbOHT8gKSdJjm54t
         +R4me4oMSEICJlF8iw1osmw1OASGzszpH4iFsbjS8C0rDuh/+Jbx8Gic5PQ4iYSD3q0P
         IGEkkxuxXW08EjJGUAEnFQO/N2MkJ/QqUDB4SmYPfVSMSGQnbTKmReWmEkdB8K/Clc8r
         asSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=vPeC4wry08+sZmNF/3mNE7E2HOjUpm3fTNzb3PSl0J07FzgmDD7O5WaI/4Z47k2gSc
         3Q75VN+/DdR5dcsdcLD1EiBQCjVHg3Jtj66kG5ugRhF/yWizhsdHxQBBAV2n79lnw7Ro
         1oJ1UE8LtWzeQyVm/GvAh6+D/UhGs1s480R+7swddtp2HD6irNJMDeLNkfDwNW52L2tL
         lRR2rcWAvc0nCow6hNh8KlvriT1qkbhNtm6P3hBBvH44jZUIM6dPUw5AuHsShbWpKdFw
         qokIs2N8Va4J4cwSg1uguWkME9p8vtmg5S8sthWr80yVq03vMKliRO4PJtup7shYbvtY
         TSHQ==
X-Forwarded-Encrypted: i=1; AL+hErFkciHdgCjpiJD40zmGRGJSgR+QggtL6voNx1ttIF+YkLaClOuBCpm3MtejIuWXyUDb3KtT+zegCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs0MsAvcQ42HlTQLJTtSzxEULjSt0I8V8xylvdrMstogBW0aTI
	NqdHoe+6wZTDOnKhX4PymNvQjrCwacxE+rmo1nMn4ln2dGjaXicbosFZFPZgJ6vu9xQ=
X-Gm-Gg: AZFdTZeI18pmrsBGUeTkLUdvXaKoIIP+Bcx8DkkpZZwuAsrsIw3lzbktycaz1HmFtit
	wI4ellTIn15Uv1fta7sI6syUsAoU7vZg833MIIpa5tBiHr5Lv5YQ/Ifowy+v6xgd0+FSVj35LW0
	deGYOQcZMwFeQ1MIkL9np/qurq43Yt4xmvxZXAeTA4+tZtZULU9t9yFMtB9/jVn2hgLNu94DR8y
	BmVOtLTdNqXnZevWxt5/I6ou3I9kY9pI5WtjhHWH2bxHpeoYg8VJGgfqYKfDmQpWZH87pj5PdZB
	2PQrfN3kv8oBHMBvUzIwgB43t2ItOhsxWWlMsq/j+/xPycE41VrWqX9ouDf7OhLLRO3TyFq5CNk
	B5QJ+926qGiEK/dViO21XbSNE4VZPAkTbqYFavQPUBL+V4wnShCJhIPH3J4DA9lAeCyqVB+Y2dz
	q5az1d3/L2u57qN03vfuEbyDWqXyoaZ5WHXrxOgwj5Eu4rPWRALfrgH/Rkw9qrRs6U5CqkucB/Z
	P1E66FsYD4V78suM+aJjJ/tBgTxnrjXfl+aLxCWVAwHGiNHIGYLYqbJ/ymwtk0WcgH+1AnC99Lt
	U7QoMzFykV5rpXwzcXMLDfYsUSbLApkagI6s3mlzjko1DSz07W0=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
