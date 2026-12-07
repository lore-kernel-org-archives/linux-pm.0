Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672599;
	b=tSz2bipS3fVH4gM1XFgP7mMNRBHARLkh5TixIISuQTlLsA8CUdFPgwZofJaU+PxyL4aX
	 qU8h7w902IEey7LdXGOPk9bAFB0aXR73Ha2O4v73ba7UsdB+j4kDjaRWm8FPM/1Gx4uCE
	 LBDlYASGSuvPSEpA0KuQS90r0YKPuePLY1XzSDdiNMosKz8YMwDYx0F8d4gm58vcgjwVi
	 Fzxq7ptAnn/Br9X7YFYEHMRNXXEYgIOfCriBXvlMX1MMvcA5efBeX1R5vdhKy5eBSPtLG
	 EGRI5Wi/TNW9sKz8GFP5CYb4GCMyQMCMguXbGtJF/OMYb+CdwZbbhsCWlDSoMwbBTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672599;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Evp2k6Z/67IOpzdf6jMOR7aITNxdptxlBJbXlqWP7wE=;
	b=YmWxOgZsaIQ6jCojUTqN2T0YJQj+4wfl9Q/uFyDueVLefku80bRAISgPbX6UfDArcmLQ
	 Ddl1666aeIMmaXueO13TdepzyeZq95RGf0HsQUhdgzOk9dfdaG0BFPDu+2Y0NazH/72E6
	 Rf/2W1zOij55RUdypgsxlLRNKnAXwvluO7pMcKlMWzeJzfetzg6t1llTsaoYz1SMqX9R0
	 MQ4JBSLk7FMxRvdhu0CCoqqyq6gwwagjBQ53e1yxpGcMg67xwflzmCwwPvoBn9kjexnll
	 WuGtxfipZBqBx3jfcP0pddQ7Did3qLtiHPaN04jQsKWef9DCPxPp+Pw/tZ5ZYMsafjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9PlNpez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A5A606A31C;
	Mon,  7 Dec 2026 19:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9PlNpez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488441F0093B;
	Mon,  7 Dec 2026 19:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672598;
	bh=Evp2k6Z/67IOpzdf6jMOR7aITNxdptxlBJbXlqWP7wE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R9PlNpezMzeDdPQTCWih7esMXVH2Ujd/HlguEl7SstebHnFRs02IF8pn+TDBz2AnN
	 izOHTOb0Su0itor79zmZ57BF7BNJJPf+GGVsHAaL0pu2ws0LRuHLp7pct45DXX+OEm
	 QbCYEnd2ff2gkr5eAFdYmXrFU7JFsCckdbL7T0R77S5XGtuCafCuN+ZimYRULAr3qZ
	 rNw9CPy+KjM/zKJYRKD3CVP/ZAYsSNN3sP9OIuX7oCB4QRKZa5sQPOsuv5HUQUY2kw
	 zry6qlwm0LeCjut45o5p+Z/g3gynbM4OZvK5aNxpLC1Q/iS2Qn/SSsUcbGA6vvMiQC
	 yH+S9NDB2n7oA==
Date: Mon, 7 Dec 2026 13:43:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-pm@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: power: qcom,rpmpd: document the RPMh
 power domains for Seca
Message-ID: <179667259588.2950858.2753454757614864092.robh@kernel.org>
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
 <20261127-seca-pm-domains-v1-1-013c28eafc5f@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-pm-domains-v1-1-013c28eafc5f@oss.qualcomm.com>


On Fri, 27 Nov 2026 12:43:09 +0100, Bartosz Golaszewski wrote:
> Document the power domains for the Qualcomm Seca RPMh SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/power/qcom,rpmpd.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

