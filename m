Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617581;
	b=rsI7GzEcyOGlJj8vETa8z1OXAEJgw1jo9KgrPNvWdrPW2TI+VJo+F8iD4xDkuqbg6v8L
	 Vkf9CIs63kcNFvEkr0OxF8cnYhqkTLVy63nJzSFHbgpbmDV0nny7NIO5wW3B3ZAGYQh1V
	 D4zQPk6QMwY/fXKfVaByOVbs3hALdchXBe81vFnuTBNOHp99VXtd5J0T2/aitm5CrilzA
	 Gre95CFkPneOx9pWx5tCAvUFmPWJMZk6Ga/r6sTFL42BeFIj2ss9AZCSeCPkEqRhoqvl7
	 CU/nlWv3jhzCrmbzeqZ4ws1ORcTOAPo563gFmnyBXfUr1Bw8sObNbYAlFf1/xxPp1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617581;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=9PTXZ5NDgLu1ZrIniOrYpR7Si2f46EREN076+GjRvYg=;
	b=Bef7VqBJf83PuMOFCfe+YdKB1CKr+XM8nE6LNVkLM5cQ0fVLIMD2coVqtLzzxdO1+JJy
	 yGz74YsvZn71T3rlOx9cEqRQ2hRi0+9PSdnFBO2kEl6QjLXIqE/TicZJlq4+7M371FX8O
	 S3KC/woBgzID/3N/YLdbiMYC5FYdX3WFJeFyBUMlDznAiUZLiyiFn/f9nW+eeUR3ewXDr
	 mtI50VPlJ0ojJCwctreR2pWslmDbi5ObOOBsFK2gPP8jPN/HKq11ZxOzJ9foQz174Ax1t
	 RINQ6Wq5f9GhBz1SBdfxR13DC/h9NRPC12K5dddofFkfzTbkib2CyotXHb6mEQXhIiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNAeeDVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF88606A31F;
	Mon,  7 Dec 2026 04:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNAeeDVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0F71F00936;
	Mon,  7 Dec 2026 04:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617581;
	bh=9PTXZ5NDgLu1ZrIniOrYpR7Si2f46EREN076+GjRvYg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dNAeeDVrSTj8WNrE40xedxf8UGKFSzESqVVz+Qr6F9NIFFOffzNiKSwSjR/6qTH1W
	 kn4fBO1HyLOGMxQf1WXkaJS0f1MY9K7hDmOCSgjOYZDRSYe5x2YaLwnLDmKhvmHFhF
	 eX5yIVwmIAYJ/GbLY8U84CA7ihqH1wKlYqlvjL4sXd2V2ECXpXjozBQ1DJo1MRok8i
	 8JfOfBys0htwSrU4tP48yshIRKFvADVToP2/qsjnRLnM0z0+adVcLhHu5Xshr9/p4a
	 lFAr3L4fUA9XYUJV4p4IjlcnengPKG67hKulsCIH52rNGxPwbkO9lmL6ZVYrn+5Ryt
	 PHo1Sf1fSICYQ==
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
Subject: Re: [PATCH v4 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 05:26:17 +0100
Message-Id: <179661757724.531324.12427304778369207548.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 17:26 +0530, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
> that provides power monitoring and limiting capabilities for various
> power domains in Qualcomm SoCs.
> 
> SPEL enforces power consumption limits to prevent thermal overload,
> maintain system stability, and comply with platform power budgets.
> It provides:
> - Hardware-enforced power capping with configurable power limits
> - Time window controls for power averaging
> - Energy counter monitoring for each power domain
> - Automatic throttling when power limits are exceeded
> 
> The hardware supports multiple power domains including system (SYS), SoC,
> CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
> independent power limits and monitoring.
> 
> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---
>  .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 63 ++++++++++++++++++++++
>  MAINTAINERS                                        |  6 +++
>  2 files changed, 69 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
