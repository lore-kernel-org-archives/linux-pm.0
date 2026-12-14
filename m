Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220113;
	b=ciuDBeunalhroH7Lu/xfM6BFGq3lcfwUku+2ljdvOpVS6rYdb/pnK/o2Je6/ZOKM7avC
	 FjebVkZP5AbAbEjDtDiyjkBtgeOJit2Gm6h4GJ5XBXJfOVSNNQHgC2NM8Dx2Ew3+pwMiZ
	 fTAU3JCWm//70GqXw95bQvYQXt5rYmOE8IR6bK5l8RW7yB3Eu9hoxk+VOSIu0phtzOxoS
	 9NFroj8agsAhD6Qx6xYtAQ1LBbVs88DZU2To1x96y1X+4dSOoDzoM/Kc+x/WouiE9Kljs
	 0EqR+VeXIuzeeYmIYd3ePpCV3BOYX2xAjaVKuuPctX2YT5ThFZq9l6RxoMV/qtM0DlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lByVjveOql5v5SG6dgtPGuF5jc9Bw5ISSU09Ie6KEA8=;
	b=Hf/CNsa+UnLSR075lPnpc+VDsqtPXxjNFrRVB231uVVsAWgFTz47K78jqfX7UOlbl62T
	 r7HLV6+lIDvyf4il+kixsE6qoYFa+ovzqIm8DOZIutRmM9oeG2OTpjDy//qb9rO/7YHq+
	 x0DyT5f3PcsPBGy89rTYEVXM07PCokdfV2OCFkom8SlHBxgzkPeWntx74xYACiq+Dljcu
	 UoE6cGsqqTDuPdadeAyldFsWdqCkr8Ui2u/sMSJu2OZ6EjThBC1rNjsmYUQ3GVp62K3db
	 hU18i7Vjz+3yEXTASlI3xiAKHADxzZqLma5JEqSuPpGH1uHa8YpICIjWip7JZcb2xiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBF2vXUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1259606A31D;
	Mon, 14 Dec 2026 03:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBF2vXUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8481F00936;
	Mon, 14 Dec 2026 03:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220113;
	bh=lByVjveOql5v5SG6dgtPGuF5jc9Bw5ISSU09Ie6KEA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBF2vXUBKLtiF1Rjr5VIZpdKLnyaMzE/ogLTpFhFKWtFPyLu1bEwmac77QG3PN283
	 aPReHfJg67DXW8qyICnziVxdmsgdS/BwLb8lyImqyFD+zWEf2FV+LTVxh+ezm/t/yC
	 UE3Z9rwvzpMQUAQNuYVIMcGYBaLzyuGK/g3S2Q1QEGLL6ssipIXfqO76p1izE4nmTH
	 ZCRI9DhqZtXPbd93rvFqyRVriZFUQw4mvG7dI8ZXGQxN2x8G/+sLTAk9q9UtJKFEkm
	 oUuna4wF6qFNhvVSfZBjjFrJ6SEatVwrpuaUUlCAxzZ8o+GRomb+ooIm1XvAGsa45Y
	 pn+AznbpICELQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Petr Vorel <pvorel@suse.cz>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
Date: Sun, 13 Dec 2026 21:48:27 -0600
Message-ID: <179722005695.1366814.4337619772375882019.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> [...]

Applied, thanks!


[1/8] dt-bindings: clock: Add SM7250 global clock controller                                                                                                          ▕
      commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
[2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
      commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
