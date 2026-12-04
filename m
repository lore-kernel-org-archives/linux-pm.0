Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420414;
	b=v8w6uwSxQPjwIy1+0N6HUhkA+SwaqdreZQu7iIFYO/hADHqF4nI20qQJcEbnleuvw7sy
	 L5RB5n0A2SrLi9SMMoTSSkZmekMNKzEQU2jme5x1Kxhq50+TzsmHY3LyxJ90nR3u+N0Pz
	 Bu/txpDpm2KkNK0AiIPNHNypcSsJljwI4Y89mmc+C5KDyg/bMkYxU4URN5OktuIzQywiD
	 EB/E310c2d5xpLlLQGzz2VGp5QLhoWM58OXAm1FajOQ88nvj0aTIs+Q1HNOcMU1CJjxKZ
	 9uI7HWM6Ca5J6fa8oT1QzI0pIBHJ3exZAHEoG3tFAfy8zfipjUkwIq4Khja6PUZHnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JCNlflCPulQxO+cgzTBaOlclV2UgZSWrvnbHlkWREKw=;
	b=N/R7nocdUikwDKkj9GlYwPUilAHIc6GOWj871d6g6+XkDfiRwoGiCl4S8+HbE50/wtXw
	 wS5rJcsKTt3g1AJYOi+PAwUK2WmCJMrMgFDng1uCGi2H1A01li8YcctFh3QRSfk0SBphD
	 Sckm1LFdsxrslH2z23lmMpSIjfrg0r15gNkRdGeZWKA87PJsm6UFHRBPFFXlr4JDm99Nw
	 aWcM3r+6mifqUFUFRx1jbrpDTInw4sixnDX9iTqsVQUG7Uf+qFuuFUF2r3Ti5CBa6iPVD
	 EIakeJe2+SA6VaefsNLUKr/cBcGyNdWi1EojFEIbbB4wKfHnDRlA0AYOB1TNifYzOsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjFjYAzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78489606A339;
	Fri,  4 Dec 2026 21:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjFjYAzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA301F00A13;
	Fri,  4 Dec 2026 21:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420414;
	bh=JCNlflCPulQxO+cgzTBaOlclV2UgZSWrvnbHlkWREKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DjFjYAzd95rgbHnC2ZhwZzkPff37fybSianEnRK39DvytA/Wg4GxxyyNuqZJNG6zb
	 CUQ8ipByvZyObNrxuIkkmGFiqAnzidn6Ww4k6C5yimpOu6+abqXYbGXBAGyj8kY/wO
	 ZALvHOeWgSp/Cf1Z5B0dVcezaF3XfSxBtP+Jp7jTcAQbvtWlI0lVd7bwADjcSEKxCp
	 i7KrsAFvgTUROPHkz18P9fmHqjPtPcO4FHfwCuV97vJI4Slx5fxyXo8X2UhVlYjeAf
	 h8oC5RGVX1BWUZQ8g6WIqrS5n2vOZgybLra/DStLIWPcXlPswi8KzY4okwSVSMoQOG
	 pyPsIyKSzRgUg==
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
Date: Fri,  4 Dec 2026 15:39:40 -0600
Message-ID: <179642032070.1328189.15450345469338583893.b4-ty@b4>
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

[1/4] arm64: dts: qcom: ipq5210: Fix xo_board parent clock
      commit: 096bb577bc2c35e7cd694614a59f7cfe5f4a4574

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
