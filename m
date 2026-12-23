Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985148;
	b=FpLx6ztlBo/44tOyRUaTzT+hAOJiRNm9FhA6Wcv5+6Nj39trtJqdzj47Sv+91oz01QgR
	 qkFVR4G2QwcH3H5xSPso0Ew1Yj10Uv2Z14ymK+uot0zSBmdvDri9aPz2E+u4LFWK5igLF
	 zNVJTnTYcFgoILCt2+mvcEizbB4lXsrMO5NhrM86+pD00tuQ9MYPx3Y7tzd5dun/4o8M5
	 QwiUR4ZDb6LVzZ5KoGKGLBief3dI1SXKYiYx0cak24pcENPtJCKxQSdHyIDz8pDS4667x
	 krV4Yg96EID3wf8lKYAAKbiAIJ9CDJRNZVYUGMgXVlGWgl0eLF5/i5P+S1sXBa4UthQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985148;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BhmINaOAOkHPdubN2QaqH2bYyG7iOAlcbvCR6Dh0RqI=;
	b=B60eBsRLpv3K3RC5s22CmF7l7rnHQVMPUbH/oVJs7vxefwHzv7n0BTWHhhmwpm6pI5w9
	 EtkBSTzx75BOv9eVZhWeN7K/CbVI2UbztFKbUpK0AYgxgX9p+VdoxxvVzcSWtEEV/bkuD
	 5h0yoYHbmQvXyAECCYvyNb5t7SaoquJGBUH2AhvpKHQ7vuaFoosgO3eAb0i3vJVQr9Myv
	 MvGcz6j58xxXAgBU4xXPnDIkxCpLGHvQV7B5vtyowFdOGXrrTgL4e3SakcDxbxhnjkkXb
	 130pRQ8ikiB8ogCZ7L7AQzzGh0ZmLc1ybkKN31h3tls+rLV4cX3fGM2aWV+1kebIZrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NePKeQ2x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA71606A31A;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NePKeQ2x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985148;
	b=G0ifJl7IsvrrSYfPMsDf1zzL7zz6H5kPBZvluolxwr8XBA4ESoEKBCv8bFIVEgE4giwy
	 9H8Dh0mBRwnJMkne4E75OGAHujNhWTXhW4j/FH2jyFeK2eviuv7+i8b+aF1a2PlbKWGk3
	 sDm7tUL5iok3BNKMtUaexh2Mo8yE5wL511zVbrrIv2/UJCB52/GNu2rEJMGPFq9uuZCKl
	 6uhAnSX4CwqS5KWVTv2UverdeuwfIUTZ5t6X8g6opOxtKxYIY7aBKDH2VPGPA27I818xa
	 9TK8Y1fMMT5dfpVpI0uF4XFX5xDbcZIGka9T9HMmEFLFX2mzeJ+nZJURYdmyHpy7hVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985148;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BhmINaOAOkHPdubN2QaqH2bYyG7iOAlcbvCR6Dh0RqI=;
	b=Qq6a1eSNvew/4JcTWHqUSFdTsOXMy4+hye7UwjEPiJvcWJ2+vU/QkxgN+4GlE0kcpbOp
	 yWJ57HwExz+m8zV7JaL+esnyGBs8FYa1bZZmB+YQ/0/qs4UbJzL3LDveKSbvC0pdQ/+JQ
	 49LF9GM1c+KDbX+d4LYvKWEHyA68fmUncGcfxw2KlySdt6MQgYeDgFmdAxvUI44GuBPCA
	 CdGxngr9oeUq/c3spBPolK1m+gU2MX49WaxV9bBKZk/DWgB+0lHvagZSOcjO+udeQmO4P
	 r75u0nTXR3f9ZX7A/VzxWSw13eT5KBMvW9z95pnnJLLwaEIRiO82tdVbApLP3SROGvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF5CD1F000DC;
	Wed, 23 Dec 2026 00:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985147;
	bh=BhmINaOAOkHPdubN2QaqH2bYyG7iOAlcbvCR6Dh0RqI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NePKeQ2x5XYiTpRe/tF3YFhU6l3ivhL6SI7AbM2iNG/L+px3irKIClhBQhdt2V7WY
	 2RqwuGnkvsD8wTRjnZvhv1ffvA6mGpDl9ANIMBhmNDivQOOmf0TGo+6okaLn2dVLkS
	 0MllDqKJbryRC9TOiHi72Ti1fVKbRzYaiglzcBj2pY7sjOKtGPnd/4bzYtTERiEL2l
	 QUGiLuFpF8YKmmTn8UaLKja7lVSW9sYHgzWYTSUPGvAg5HPG/HrZeK1g/tMDh7C74b
	 hXII/kRNyS43alt/wcvX77GjnsA9eLVOi2kvMZh/yC6FTlOnkQYbuv7IFSNQ5eq0Fw
	 lS6AXCdOU3UEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B3A856C44;
	Wed, 23 Dec 2026 00:19:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Subject: [PATCH 00/14] cpufreq: qcom-cpufreq-hw: fix frequency readout and
 boost handling
Date: Wed, 23 Dec 2026 02:18:54 +0200
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAG4TK2sC/yXM3QqCQBDF8VeRuW7A3SihV4kudDqTI+THTlYgv
 ntrXv44/M9CjmRwuhQLJbzNbegzwqEgaev+AbZ7NsUynkOMgScZnizjrAkTtx9W+8L52FRaBzk
 ptKLcjgn/IafX226fmw7y2s5oXX92TkuZeQAAAA==
X-Change-ID: 20261221-qcom-cpufreq-hw-fixes-3b7fa1c5fef7
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>, 
 Mike Tipton <mike.tipton@oss.qualcomm.com>, 
 Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=FBBsyG61I4AeSuR1bY7XWFy2MyswDAGJLURFOHAcMM4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2cEHWrY47cxjVygL2bTp0753asqDPyp5WmwzFIr1lr
 qSf7jHvZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEok+z/+H8f1A8JJU5/NmE
 rg/d01/r1q02vtP+r3F60L/w8HlaZZEaa603d9glG8cz93xKtem2FcvaO8XXq8hYj12o39FMufR
 bZUxKsO/br+ZWa3pY9h/0MWT7PmsJy7ScpJmT3ITSTkuWZjQ3VrxrnXLXWfakUUJOh8+qP11aEq
 nmhvKnPfTqdgc9nfwq5ZzRtSOOZ5gcC4/r3NzRdnNb9TrFu/ObmJ7PyRVnvnt8y49vR74nnvE5P
 k1Vl2VG+TLDhhr3ZLkSppar/+OnFZpqPfwRcnxPWfWEmkkdXSeFi0pYiqfdzfsj2d/apzotedtF
 +6X3hdazLPj8Mdt1cW9fj55NbAH3l4k1H+SLJJ9LbV0CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

Measurements on the Qualcomm boards in my lab show several mismatches
between what qcom-cpufreq-hw reports and what the hardware does:

- On OSM platforms with LMh, such as Qualcomm SDM845 and QCM2290,
  cpuinfo_cur_freq reports the LMh limit register, so it reads
  2995.2 MHz whenever the CPU is not throttled.
- Clusters running their GPLL0-sourced lowest row report 288 MHz
  instead of 300 MHz.
- On EPSS platforms rows with a reduced core count (2803.2 MHz on SM8550
  CPUs 3-6, granted only while CPU7 is idle, and 2496.0 MHz on SM8450
  CPUs 4-6) are offered as normal frequencies, while on OSM platforms
  only the last turbo row is offered, so SDM845 loses its 2764.8 and
  2784.0 MHz steps.
- The LMh polling loop can leave stale HW pressure behind, and with
  boost enabled it reports core-count fallbacks as HW pressure.

Several of the fixes come from Qualcomm's downstream kernel, where they
have been in use for a while. Boost is enabled by default before more
rows are classified as boost frequencies, so that the default top
frequency of the affected clusters doesn't drop.

The DT part wires the SM8150 LMh interrupts into cpufreq, without which
the driver doesn't see the throttling there, and drops the CPU cooling
maps on the platforms where LMh already handles CPU thermal mitigation,
as was done earlier for SDM845. Finally it adds the missing SDM845 turbo
OPPs.

---
Dmitry Baryshkov (10):
      cpufreq: qcom-cpufreq-hw: report the applied frequency on OSM platforms
      cpufreq: qcom-cpufreq-hw: report the GPLL0 row at its real frequency
      cpufreq: qcom-cpufreq-hw: skip LUT rows without an OPP quietly
      arm64: dts: qcom: sm8150: wire LMh interrupts to cpufreq
      arm64: dts: qcom: sm8150: drop CPU cooling maps
      arm64: dts: qcom: sm8250: drop CPU cooling maps
      arm64: dts: qcom: sm8350: drop CPU cooling maps
      arm64: dts: qcom: kodiak: drop CPU cooling maps
      arm64: dts: qcom: sar2130p: drop CPU cooling maps
      arm64: dts: qcom: sdm845: add the 2764.8 and 2784.0 MHz big-cluster OPPs

Jagadeesh Kona (1):
      cpufreq: qcom-cpufreq-hw: offer all reduced core-count rows as boost frequencies

Vivek Aknurwar (3):
      cpufreq: qcom-cpufreq-hw: clear hw pressure when throttling ends
      cpufreq: qcom-cpufreq-hw: don't report boost fallbacks as HW pressure
      cpufreq: qcom-cpufreq-hw: enable boost by default

 arch/arm64/boot/dts/qcom/kodiak.dtsi   | 204 --------------------------------
 arch/arm64/boot/dts/qcom/sar2130p.dtsi |  72 ------------
 arch/arm64/boot/dts/qcom/sdm845.dtsi   |  10 ++
 arch/arm64/boot/dts/qcom/sm8150.dtsi   | 206 +--------------------------------
 arch/arm64/boot/dts/qcom/sm8250.dtsi   | 204 --------------------------------
 arch/arm64/boot/dts/qcom/sm8350.dtsi   | 204 --------------------------------
 drivers/cpufreq/qcom-cpufreq-hw.c      | 104 ++++++++++-------
 7 files changed, 77 insertions(+), 927 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-qcom-cpufreq-hw-fixes-3b7fa1c5fef7

Best regards,
--  
With best wishes
Dmitry


