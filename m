Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945752;
	b=Lq/vcUWk9OyqhXbQVTvpVSTK1shw+kwEOtcbUoME+xmP29x2n6BN8JEF/NzIGzFhG7zX
	 uz1GCuyycSpOZjagShtFGSjKgRInrVib9Eik39xbN1Gt8s6D5ZarpoUfUsPq+h5SaUHid
	 dSdIB3jNBQNj3QYORmTVR+2iWaMKauTFlutnt95wdDx1XIhhN+YXsbkfZFeVkARrszz3x
	 MhKf1aE8jmK0O8WGv0yIqutsEyhGXR1hsetGjUCfYHQN6qicjHO3+O8K+ACQWHh4x9zRc
	 epkkhjdekVsLfF/o9Ev+yJP2zuhA2vz50odgMoBijvMwQqTf4An3FICmf7MRvlTJNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H/kCJA80OMooPHkdSvm2mJYC4fU27qkw9pD1USRHQ8A=;
	b=0tdjR9oEOVhq1BU3duh19qfeV2WXqXfSJgxBPI8wc07dPEChetKLbanXTAqQ+CnhYl9p
	 3TSn/FyAHMoaTp2BYE42J+bUv2UKy9baaaCd2hdAtnIxUVXRzWzAPzDCU3r9NdrxK4ZOX
	 nVAOOvBs9D2G0aXzNdJvOCDz68H3S24bs28YjYONLwqsbRqCpacRd6QJi4IfIvOMDx5Ed
	 b23qPENOsHMGHy5MEd/tYTuRJrI/xsUYRve8H6cPJv1cm7NaYxhsyGlNFh924XiPvs82J
	 JfUvvPDuHGE9FBCmdrTlDK+zbmkJnjPgyFWVHaKEZeu4As3bQLJ8jRcO0LYcyBU61cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itZyzMFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D49606A31C;
	Sun, 29 Nov 2026 09:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itZyzMFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EED1F000C1;
	Sun, 29 Nov 2026 09:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945752;
	bh=H/kCJA80OMooPHkdSvm2mJYC4fU27qkw9pD1USRHQ8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=itZyzMFBXKBBSUWsqreqajISvVrYtOFYe54cjzJdjRCEN68O82c1CTJzW5L/7R8HX
	 nVfdWQITCo49w6FsKEMIK72PjdLPr3vJexCsHI9SgX/c1w0q6OX3grWwgRIEwQ8HLT
	 Fagu5e5vaSqS8mysSwlFrpKGabfy6rOT3GRMyeWDZpK/OgMWd7EoOBIhIWjNjlSMf3
	 xBJjUKG+M48jOGFWxCvLOBMUsMNGmOUr0ZV1vzv6xzRzNZNsY9E10yeX735CXrHKPJ
	 MqL8mkLP/+qpBaYH2evHpGuIqpyZeSVD1SE0AYaNXlg4I4PzCpUawOE1ZbXT6v764s
	 gKpUCuDH1cXbw==
Date: Sun, 29 Nov 2026 10:49:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: interconnect: Add Qualcomm Netrani
 RPMh interconnect
Message-ID: <20261129-polite-flashy-dingo-cf76d4@quoll>
References: <20261125-netrani-interconnect-v2-v3-0-1136e2cc6e3e@krgm.moe>
 <20261125-netrani-interconnect-v2-v3-1-1136e2cc6e3e@krgm.moe>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125-netrani-interconnect-v2-v3-1-1136e2cc6e3e@krgm.moe>

On Wed, Nov 25, 2026 at 11:45:47PM +0800, SignKirigami wrote:
> Document the twelve Netrani RPMh interconnect provider compatibles and add
> the interconnect port-ID header used by future DTS consumers. The master
> and slave IDs in that header form part of the devicetree ABI.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
>  .../bindings/interconnect/qcom,netrani-rpmh.yaml   |  77 ++++++++++
>  .../dt-bindings/interconnect/qcom,netrani-rpmh.h   | 169 +++++++++++++++++++++
>  2 files changed, 246 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>

Best regards,
Krzysztof

