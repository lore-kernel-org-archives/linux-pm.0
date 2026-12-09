Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843611;
	b=VQsJ9VPstiAV8/Nl55WjRQk5aR7XhL4vcaNdj/f81Pwov1moE7SCwxx9E81l8dsc4+zQ
	 I2/EvCzsxww6KvWdz4RQ32NMB0YSon03KMmxkW2J+uAJieZEMeDUBMh5LwY8/ZqEZyyks
	 6BG0N9QXOIZ8ZowRccdGeOQ/yPj0WwwgwJDHU8KqtWaw3lPFTZcJxmEUCgj6rt/+MMZqs
	 9EQd1Dq6ogqUCu7RA1CEHHyUn4j+Hnv2eCyQ/rJ2YQ6mVQV1X3FBJVk6uEuFwP4GePcsg
	 fuRwQxkKxSuCfEHQKFk2CCOA3b3C+Sox3ER1vaZrbPnUtykLJ2PdmtojRTATC3qiJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D58vBt86uqdOl/KVqMNOg9YsmBB/fut7uI5vCN2xlnY=;
	b=PmVt61lUBg5djv/MDR6t9RFHdw6yvuZkYYiGGrqVbTbLVuPAisvm4dUb1f10XnBAKRrC
	 t32MshQrL9tAMkPaaR4qav1S48UfBFcg0ND15N2WNERIqheFzEraNobJQDHaulzxXmlv2
	 jY7G8KXsvibPedpJ4p9WK3N33hGydK+1Pxi6mTlpUFydz6/Emo2YQ4iN45EtRzbptsYpl
	 QenYNwEiUhZg+HP4UITTjOIRRR/hd9YPYMBl/MSX6ltv1AYubFu13DW0K1NzxWfZHXHq5
	 iJAKa0qbv2FMGExx7o2H11h5BmsKCOnxYYmJdZZqetd+kPhYwsZbPMfmrzVB+YfBWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANh9rN5I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD95606A33B;
	Wed,  9 Dec 2026 19:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANh9rN5I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5491F00A11;
	Wed,  9 Dec 2026 19:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843611;
	bh=D58vBt86uqdOl/KVqMNOg9YsmBB/fut7uI5vCN2xlnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ANh9rN5I15BlDe/Sj1cJKKtYoyjilURMKJvy9OlSnrIMyL4XyspHZFMnVQlEYpewJ
	 qMNVcSZFxpztFex18fGTbp4ZvhyHHJdlpVCGBy578k+xbnKAkWyQ/LdgtrghEe2Nik
	 TwgGuPRBxOXZczdGeVg6sdakwdeBNTvpI+2/5LB80Mbb3hrK621t/YE9N8a/YJ/Joi
	 TqSiKFt9ogFqYdeDcWpxixH+DgBgaSvnsm8Fm43E2ZPkUYTIprvgnKILMYEDyIZMPo
	 sH31p8tIMXhLosl8SLTV4bVCUluP4h0LpvvEVYAf6eDhe4/HRhFwkATe/wDb7IBgbP
	 zFNM8Fq0gIiWA==
From: Bjorn Andersson <andersson@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <quic_varada@quicinc.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
	Sricharan Ramabadhran <quic_srichara@quicinc.com>,
	Kathiravan T <quic_kathirav@quicinc.com>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] Add a few minor enhancements to the Qualcomm IPQ GCC drivers.
Date: Wed,  9 Dec 2026 13:13:16 -0600
Message-ID: <179684360162.665079.8444773155813375094.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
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


On Tue, 08 Dec 2026 10:18:41 +0530, Kathiravan Thirumoorthy wrote:
> This series adds USB, NSS, and clock-related updates for several
> Qualcomm IPQ SoCs, including:
> 
>   - Configure the USB UTMI reference clock to 24 MHz on IPQ5018,
>     IPQ5210, and IPQ5332 to fix USB enumeration issues.
>   - Wire the USB3 PHY PIPE clocks to GCC on IPQ5424 and IPQ9574.
>   - Add NSS MEMNOC clocks and corresponding clock and ICC IDs for
>     IPQ5424.
>   - Connect the IPQ5424 PPE clock to GCC and document the required
>     clock input ordering.
>   - Add UNIPHY XPCS reset definitions required for NSS support on
>     IPQ5210.
>   - Fix IPA-related typos in the IPQ5424 APSS clock driver.
> 
> [...]

Applied, thanks!

[1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset entries
      commit: 06bc56815770de285125beeb3dbb4c1ce1165882
[2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
      commit: 75fb3114613c6f05b3662deccd4b34746b958e67

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
