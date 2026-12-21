Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828922;
	b=z7eeO08SbV332Bswiq5Vtg94d61QAngT2i8s01whOPnDzLPP1rXiGnvhAFeELCubZQZV
	 W9aMZ2oguGEIOHlRPbZeKkl2cdKAdJ6NHaXP8pki/fbSZgXgn3PvxogYbsgsCLxGmmkdR
	 QFXeU7ZVcTYV2GLxBUdcwlTY5/G9fuQZoPgw87xbDGnsnFzqA/pwqWt6AW+xQ4og2aGtN
	 a0OYHuIAdU3GksvDWsSy8G23aKHhjUPs/h6uAkb92IpqAO0LgX8QJyjX4cJzNviT3u4yw
	 IlSaD9c95xh6QUgOeod2euUO/JoX5HUhr7n7z9YRS2u+GuHysmnrDFdMmQMofaz9oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
	b=wcHdrg0lJC520lC/N0lH/Nny/mWIWErCSXo/8zMossyVww39mIkXoFKwTDSkP6TZAYoO
	 hyu5Z2dnrm8JYD3CQLs5WpiCwWXUPDe/lsJqjQZZXEVgahSMagtSyjr04HEMx/RHj6L2j
	 yYrF72dfDK2GV9pjdI1EpaqtMDqEjJjhl/yiFAOmz2OD6Ak6dvxX/IYTZxjMKlV0Km+6g
	 l/8G1K6kE/SZ6UeMNjgZuKdc1+3tpzsQhnCFUpTIHdLddJEx+z56eFmycSLBXCIbsJ6+G
	 1ESSHZGXh2ZSFLvm3IXr2nOf6fIqNlIo7+ZDPTQN33PUGLlRf+RWCM1TNC1WjZPwkXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vZXJ/e0Q";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F27606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZXJ/e0Q
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2290493eec.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=vZXJ/e0QvmmeGsNmzwoXueM6kKdtisSRXDRHTAW4vBvG4UUODR/g/xL2p7Oskt5M0M
         lAVKEg2qjo3SmLcRjbVibINmRrhTrveUafwY/ieCy3auUik34ZbVf6ASWdOpINyrQVJA
         q/z0GSbttQ/Y1cs9YfCcZJBo4rcPBkimw27eq9M/zbITc9jE2lNHVvDnw3ie6q4B4Hyg
         YiwZI9fGdVOTldcqZobP+bvhKe1zD0GrSVqlqmaRAvzk47lxBLXEVwrgHU36CpBCx/qm
         Kj0lecMlYntJwFboEDCQpq5uYFq6qIDOI36JaimvG0GpDxBpsTE8z3eDVtSETXzNZU2g
         mnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=wSDWZXALBRoNkN+6PRFxsFqtKPlwQeh1dlj4QwX2hzgFnS/UO0uP5Ot00rK6ESPKNJ
         OMD5L1EgC+mMojEnSY2HPr0lrW/fqrpzy7/pZhUI5WhI3E/fqHnDVqNIvxAoi3W88B/2
         W5G28kL2CLG0HxVlWXgZ994OXk9cJuOcP5Y/FUsmasOjT4GP3nM0gA4EB0wxZHQA88Wy
         7EBPEXQDUW1KlygCT/WeMRE3Yav8/7VUdKwIywElbyTU9zwM3i9+A33Dz8E2CoPoFB+f
         R7MtTiDMAy3liCpfMDy14FHkRrka7OXbvsjKBnsejih/Fm+Pgt7VnSFBbe6btEVq3CZ2
         oZjQ==
X-Forwarded-Encrypted: i=1; AL+hErEA+QICPt6lt+hArsD8+80lHyH7Dcfp2z97EHUJfuE6j3ZDa2rU7JGRt9RK9aQio5WphV9PIzF/tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfOMc0DwAJ2XiYcQarcUQqiwrK6dGBFyJ3x1wo6CJFUOE8QJkt
	lgdXK//42noStmhLcmoE6DSftzYuoG7g4eg1jBSDxlxj2ARMnLQVvjVU38IylcAKBSU=
X-Gm-Gg: AZFdTZexnvbPe7C1pxxktSF045m0PvGEiDGBv3l94pa8TWCRjo6Df5LPO8zBwG9y5KK
	Y7ZJEwQg0BDUfMI0QNB5xXpkHOJyH7nnHaI35SDu8I2+9rLTqHgdi511mw+lCORVNGsASkMve55
	xEngpBtzLhBAuxNM+FW86wOFLy/FO/qVFr2wBhzz4LmiAbwDgj2sxOjCkANdiHzS+U4Xs635KMU
	CdPaq7y07Y2Jsak8HiBXATbUqJ9c0DWEw1RBHc2aAWi7tzcAE6jBe3ppDNTo+xyPpculAXWE9VN
	0Yb+0bLduLmxS4YTLmfN2Qk3KamjcRl7R3KVxZEzSXsN3+3KfAtXbBcRbALgxqQgW1R5LcuYjtO
	zclE5RiczDp4swja9jcp683WpySyUaL5fxt7S2RYZqlMyDaefM/Y2pjS6ZBzQJ4V9FzqilEYAxH
	+4GmDYRy/ihNwF+GOw+3+Nq0orMp+IxFFA9CFErK0g5ISbti6nj4NAo4z3MLODAeSFNWd5ITKsd
	JR2s6NxrCM6XDfhcowcGN1cvTF94nA6JWdn7zHqJFYwUmqH4OFEnBEONzf94qSUApc3cu2skB53
	UCNetG3TpifYSCJ+GjaWqA1d7jlZ9c7gpeV0vaN/+AKuY5IjNGg=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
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
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh
