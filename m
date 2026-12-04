Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427414;
	b=nGCNDtMQiHG1gjyGOuH5PFuwL4RSgWwjV/y4WnQlte3o97itGAvTS5ShO9ujwagH6qXl
	 IV8Ze4irU6YqjKkx42eaD06TRucMx2JuWd6rmEeGPq/itMEV01suDig51rzAF3ggTPhAa
	 nUxX4x4bDcO4c91OKXK9U8oKiToRvI6WSTBaRSN/exCw3BQVbG2xS7oeVW/USYUSbkKwb
	 wSnb0MN9oq7Fa4UvEmk8zsMOqufY7aHMuXA0CAAnI1QLURSkDNBZey1DLRNagweY0dAPD
	 VAXTqq/xiqohWrfk9fR15M0bV5kH/g1SaFvzB+zx4pqiiC3Z6q56bMt5MTSqXNog/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ISyLozEG+eIQ30ClrWAUVqjYU/ZUNVj4y7qm8BdrS/k=;
	b=BLb6IGA+0kZZLAaG/780xw1DRn3lwwQ7Sfo8JwSf0uG7O2GirbLpWlnDncleXdGz2DfK
	 abIEBDQAbSZP0J69Ln4c0E0UvSXPEIjxryNzdD02ziCaity+E2GwWIOHWjZg8ofhh/RGy
	 x7L5f12skzbFGY8Co+eISPpabLeHRK1grbPISMcfRS72M8weSzerZ/LMDjTN43exX+YLC
	 wFMc6/phYzlozd9kMp+hvxqRHSNLSC3vHmTK1QItkBe0flBJYTrNU4yb+2/es+VEv3GOm
	 eh3dxJ1s9rJg6+Q9ly+wLUAGjckKSsCCAZRMEo3ajvpF/6RDLAdet8Qq6BVYzuVbh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRF8qtCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F688606A6B4;
	Fri,  4 Dec 2026 23:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRF8qtCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF65C1F00ADD;
	Fri,  4 Dec 2026 23:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427414;
	bh=ISyLozEG+eIQ30ClrWAUVqjYU/ZUNVj4y7qm8BdrS/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iRF8qtCoDda2bBOSJFMAfE4ugjBbMFtp2Y7xB7sTRvcN7I752fKpSOM1AgEOLCgku
	 tUdNtMQl2jAA3O9gzrde3izVFXTSYbIn0swS+amSg1W1agSYG2lXV6Qqu+W6XQIren
	 pusSkTtUh0QNKtiXTBu93t/VkqGxMLS1HamRSbQWaJBArZkvdJ0zu4cuzgzXQB6mMG
	 68V6j41d6eX0jBleqRKRjLk++29YIherrY/KCrqY87yLqbZlc6L5WWgclBr1Y/3N3n
	 QbsAnnmE0DibzFk8DbqekgMfFb0WqdXvV8T65N9VIbQtEuVenv69zRwRukvlK8c1zX
	 vT70aFufbs+iA==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Richard Cochran <richardcochran@gmail.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Luo Jie <jie.luo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	netdev@vger.kernel.org,
	quic_kkumarcs@quicinc.com,
	quic_linchen@quicinc.com,
	quic_leiwei@quicinc.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/4] clk: qcom: Add NSS clock controller support for IPQ5210 SoC
Date: Fri,  4 Dec 2026 17:36:12 -0600
Message-ID: <179642739258.1649732.16745391994995867940.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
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


On Mon, 16 Nov 2026 02:19:47 -0800, Luo Jie wrote:
> The NSS (Network Subsystem) clock controller on the IPQ5210 SoC provides
> clocks and resets to the networking related hardware blocks such as the
> Packet Process Engine (PPE), the six ports, XGMAC PTP reference clocks,
> PON, EIP crypto engine, and the SoC-integrated EPHY (2.5G Ethernet PHY).
> Its parent clocks are sourced from the GCC and CMN PLL blocks.
> 
> The NSS NoC clocks are also enabled to use the icc-clk framework, enabling
> the creation of interconnect paths for the network subsystem's connections
> with these NoCs.
> 
> [...]

Applied, thanks!

[2/4] dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
      commit: 04ec4c08f276bb0558610e1b2739419505329310
[3/4] clk: qcom: Add NSS clock controller driver for IPQ5210 SoC
      commit: e41acc0d2073f022fefb50dd29a1da1f65a82b32

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
