Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738888;
	b=3kjX22hsbbQ/vKMZRPBc1mj7Kl07dPUPtg/8SlAb2O/81vD7OBZYfpn0Tzddiwmf50J/
	 1DkOpSKdwJVHhB1jDfPGLq1DtC2d6UGZFp5dWVgZL3chWpAGjz7SBnpPxLvjNk1Mpfhp5
	 Vz+tS2ZQ/zSDPI1M5HhSSCvkgTUkXIzc9T9ZnVfAxLGur1HJKgFgp0eGvwmw+SXsHKrl9
	 CUJh5slfM0EzdajiS2nvP1+6cj6ObVKSB15NYMTgwFG1OJ5Fw3EDE4S9ZHMnwBMwyUHGw
	 vbyHRNADC1Iyknr2KzvnlZc2JDT3+/YBIvc/kRDqKtLhiKWhh+EE2x8vOGVK2mRBjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jurecaVaIxBdLN5WqYTRcK1ETv/CMElEH1TxvHHG/R0=;
	b=l+4YOM5OqlRfiwfPQX7xDGCgx5ej59HDNaDfTP5SPIhoqyMkgpDzey8jeT8qhbgsztgN
	 olE7HaYHEECm8PnlvInn1I/ALXPM7Az+cOmLyLcJlRu8JboTigKWvToaaA9uXZobpglyQ
	 G1Y2DQpAf5KhZfYu8J+RmAqZPapKkXKZNQilBzMKC1fB4HgMEKUtLGwrKdMgxWzcGndyt
	 P/JKAesR7F6C53p5Eg+y2bhdCfYb2OlZR7vzhXh6KTrp2fa6tDbJn3N0t26YIBusglw6k
	 Pig7QpKNc8mwhdnxw13aBZRu0x49fZFE0jH0WK3WmP8gV3dzsm5S898vI8QeJ98OJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9YAb3jx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96A060A382B;
	Tue,  8 Dec 2026 14:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9YAb3jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D861F0092B;
	Tue,  8 Dec 2026 14:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738888;
	bh=jurecaVaIxBdLN5WqYTRcK1ETv/CMElEH1TxvHHG/R0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P9YAb3jxUdvHY3daf6vjJv8ZbjHD/czYn50dPeHfymbDIF3hAr/93E4qbmDfrZRQy
	 WdMIQ8bpHBdlkBVYic8yS+oQo9ObeQE/F5utosdoqqF1KP1nIpvKDtYDdI1iQGvvY7
	 HHoOlwPbrxog5MlX6iq7HgrZKXr9BdH8TyAyXPesBGK3xBN+PyUXbfRC3BoAj0Hfb0
	 ptM7xSj9uVucOqahS5qGMxr4Nkn4OXnhcdgLPruQwCNlPxsRPERHp1abqu0vyDvo0i
	 Z74VfVkopwoLcrhKELHUnpwTDzpdo1QgA57VGRSgIoWd/JaP9aGcWqACFl6u/OimO4
	 ieqJXOAqViRSw==
Date: Tue, 8 Dec 2026 08:08:06 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>, linux-pm@vger.kernel.org,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: interconnect: qcom: Add Molokai RPMh
 NoC
Message-ID: <179673888562.3785027.13112859490414263241.robh@kernel.org>
References: <20261128-molokai-icc-v2-0-7806842d166b@yahoo.com>
 <20261128-molokai-icc-v2-1-7806842d166b@yahoo.com>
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
In-Reply-To: <20261128-molokai-icc-v2-1-7806842d166b@yahoo.com>


On Sat, 28 Nov 2026 00:35:53 +0530, Venkat Yadlapati wrote:
> Document the RPMh Network-On-Chip interconnect providers of the Qualcomm
> Molokai (SM8845) SoC.
> 
> Molokai is close to Kaanapali, but its NoCs differ: the aggregate NoC is
> split into aggre1 (0x16e0000) and aggre2 (0x1700000), the MMSS NoC config
> and service ports are split into HF and SF halves, and some masters and
> slaves are missing. aggre1 needs the UFS and USB3 AXI clocks for QoS
> programming, aggre2 the IPA clock.
> 
> The header keeps the Kaanapali IDs for every node the two SoCs share and
> adds only the new MMSS config nodes, so molokai.dtsi can keep the
> interconnect paths it inherits from kaanapali.dtsi.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/interconnect/qcom,molokai-rpmh.yaml   | 144 +++++++++++++++++++++
>  .../dt-bindings/interconnect/qcom,molokai-rpmh.h   |  26 ++++
>  2 files changed, 170 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

