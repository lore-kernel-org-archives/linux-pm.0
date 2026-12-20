Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793006;
	b=AnzCJJJRAOaGMoyoGxiBOgXSeifzdIptjGE4eyB8NK8zClFV8rNPZ7AlfwQcjyxDROG+
	 VWYgkHfVKKcrvoc6dPMd2tW7H5dLHIyL93d7Ic9F7ezlGmUFDSNJbU5NaMDwxpcwslYTy
	 cOI1tpYOUI55gX1PxA124VK5LYekXLkpfUj+lrPVO01ClMqGDq9rKwCFRZ3g1HMbdKbtH
	 za1KpMl2hxJ4Yok0R4VO4Valxnd+S6EK6li8DWDBWItllCo4ogpFEwkBuiFQINH+cx2iZ
	 V5Acfce0zuF8+rNwTtQvRW2Vdo3rIvJVOipBSsfB4MbqgKLmHBaDLg5qZUMx3BVO5mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W9js0xorCGa87XE7ovxT7ZsTo0fo79JTXmmtL9q0QX8=;
	b=diI6wi31QWjNQ0srP0kCPSDQsuimugB4UtUFcG7vQsEJIEjuGgI2xvGWjZH21+rcoP8E
	 EDHC4D2KP+WtAMJIFNbIRBM6hw8nRJwzo3lA9yfSmedhFoZW72fttdA4lTV8/CPhSR8L9
	 2wmG9WJdO5yRdpQv03978fzbxLO+tL4jw0IDwiahW+SFIIqEKUqkemC329OKn+00gYj6S
	 6PK3UPZ3JcYiYqoOgf+kXpbcoTneCPLXF22b8wpxxJNOSWSjYZ8xhyxYWSnKuwo1svQAg
	 eNFs8euT66stQhSN8o5OX1envFkNnkRjt9B3aMNL2Iol3eUO2uoioVnFbM6ZQBYSMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyDdEx61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27EF606A31A;
	Sun, 20 Dec 2026 18:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyDdEx61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B211F000D9;
	Sun, 20 Dec 2026 18:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793005;
	bh=W9js0xorCGa87XE7ovxT7ZsTo0fo79JTXmmtL9q0QX8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GyDdEx61vEIxzdoNYqwxYp2I95LIrjtEWd4s+4S9up+UhnEkb5jS7Py4PKhpnrOQ/
	 l5y2XU7CAihAuHScajGxNLrgTydPJjzAxENUjHblXhA9m9XZ5UjtUNnyKiwzhpwA//
	 I8UYi1STzqmnLllKTEqrGTj7lsBPPoCh29cjbH2ZiUVagGe8zvlExOIl6N25aWCJFi
	 zxzQcGTZS8cFVJb4EWfAegXvkw7hArK+abub526gOf1ZoSW8vHwyyy958fu4kgNbn3
	 GDS6cYy1M9Qqt6m6ecCHvfOqgIg7EXr+U7l55ZjrutkpqhYAger6rmhPZUUvBt/3Zp
	 IQhq8l7BBaknA==
Date: Sun, 20 Dec 2026 19:56:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
Message-ID: <20261220-curvy-meek-oriole-bcc63a@quoll>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
 <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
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
In-Reply-To: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>

On Sat, Dec 19, 2026 at 09:46:33AM +0530, Varadarajan Narayanan wrote:
> Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
> interfaces. This will be used by the gcc-ipq5210 driver
> for providing interconnect services using the icc-clk framework.
> 
> Acked-by: Georgi Djakov <djakov@kernel.org>
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

Best regards,
Krzysztof

