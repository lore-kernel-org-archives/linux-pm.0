Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778965;
	b=3iy2i5prpALzF62dC/2dkDYKOqv878J/Vl7U78vASeuYNAXi8Xybu9S1MxKaYwWG9Sib
	 FxLJQz7K97OoGG9sEDT1ChlcHNjNSXcR7Ke2OSddntBAyexfVI8gnO+nZqJIa27pp8zhW
	 gGVFVCzrMgOx9fUvi/DOrZVpTwGN35/tNlPBjZPr4PbkOiW9ioFIdbTDXXHFTjFMPosEm
	 3ecamu4y9Pgs5dKMUKvZzDqO+3dfEkI/rP+4HrJ9nHKj5tDeSnWsl9Il8lE1h13lPukLa
	 6HtkjvlHifY7ZnYoD7jFvTlClvuGh+eXHgwNUp1ufO1N8g1eGMUXNOZRUUK4RNsky/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778965;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KVy4QTV2RPr6EJWJmT+XHfZ0oO1g0MiYcD2ikJswFio=;
	b=5isFNb5JOprbRpq1fFURY8QFNpSA/GA6kWcVZ7qwUV3f6UWFX79FtqkJIsWFSCKp8Yd8
	 5wcTBCeb3wb7KMyD7agROrGRZe1k0+52o0ilS+1c32Z+3dYsv4eI1nu8GOXxrKp9/zRRi
	 h7lQgSwjhFpL5e2qkYjLCZ91cUBoKcz2HcXE1ImUraDwyv9BVkamyj/CuMrkOpeuXtdCh
	 5FN2fx0hB8kf2mpUFmRqgqXqP2h84a7W2Nt8vwifvCT9x4B3izI3Ni4nkYzmxkvru0LHB
	 JXU51P/nCto8H5Tgi3WQPx8SNXdkyMs8o98m5kfYaIw6rbyLRehnw0KhxyrPPpHEN1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="luvTg/Ru";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6225D606A31D;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luvTg/Ru
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778965;
	b=A/yqd975prqJIwabQrrf8RhWCvV+2HlqWEShDgQFgtIM8a6pYDXaIZf9zeafsYDOth8u
	 4VL94lZehcYyFBwmwO/MT5GOnKjKLZmq7nFKcHzsen81zCajxYDEzJ4h2KYxyzn6+Puvb
	 NJD4jdTV9RnyMQv49vovDPNCbzDyhdravb27mA5afypAWc2YPotMtPY3bUmOW/v/CuDKL
	 mLt6skQ8Z14Vs8l7OMM5XXiHEdQIFvqlW3QRTQ0zGWbsuL0QE1jq/p8yrf+9tSU+fBp4i
	 uVN/KbPPatTXZZm+a+eI81HuBzNc7fH/nn5RdegbHzb8/ZCLDnfjQE7qU771j6b8Oag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778965;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KVy4QTV2RPr6EJWJmT+XHfZ0oO1g0MiYcD2ikJswFio=;
	b=O6bKmJ6Rh2zOmRPedq7Pk405FyzJi2xoOisb39Ry7OAI5dcGgAaLT+NoTTkcrUyq1yfJ
	 h0a29COYSuYfaMLBaPfAXWa0+FT2Tmmrzvt7Iv6Gyjh98WKBQgxgE0o9hcEjsvjrETnjo
	 wK1zN13toRh0PZBYt90+9/YA/6nwl71K0eVLKJOI6l8xaI3T5+rHZzOPRAZw7LMGXy3wF
	 vmg5skbmUznHmxCuZGeFcpwSbZfUGmaDumCLW+ngDAyanrKhHzNQmp4++v72PztyOLyN7
	 JGpgQtXNDaMj2heGlhY+rywaqdKvtCz3DKqc6y3YtESJq5Ghs0tYwp5v6B8vmp6MXtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 232C91F00A04;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778965;
	bh=KVy4QTV2RPr6EJWJmT+XHfZ0oO1g0MiYcD2ikJswFio=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=luvTg/Ru8T/hBsmGTH97IHUrvI4jVSCREFpiQ6NuWBE1fTpwvDEk07OkJRR1Sa19S
	 tp6suWIZMzUjSrHsX0TBlP8VM6dc0y9MlT3uQDeIWDW/VEEH6OgYelWjWfYtRxo8pB
	 O0p8qbh1OJkk0yjKuzB5Ukin22XTeixdFcH26uruilLoY8AjFBxD1yQpdkIC/TyNdX
	 S/r6PNyl6Unc+q4lVSkczPNmoUq3N0NK2eP7dFV+CI+RRiA/5p4xW8AXmoStmLiQT6
	 OIV/oFwGPDBeiIDm4Y1C8LjB0nYKTHPyDyWeLoXgA8q5jryRy6r8+L8qheGtyJoAA0
	 6pOYT6zQxPOig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9D9E51672;
	Wed,  9 Dec 2026 01:16:03 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 00/10] Add Qualcomm Gen3 (PMI8998/PM660) SPMI PMIC fuel
 gauge support
Date: Wed, 09 Dec 2026 02:15:49 +0100
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB2IoVrsVYqLMU50ijU2MUUQ7
 27U5Qfv/RsE9sIBXtkGnv8SxE0JRZ6BGWjqGaVLBq10VWhV4s+4L87OL9yhjTxiTzGtHoqoqnX
 5tKQgnWfPVtYr/G5uh9h+2CxnDfb9AFmmOG96AAAA
X-Change-ID: 20261205-qcom-ported-fuel-gauge-40aa69257fa0
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3107; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=oTiXS7WDH5GFR5W2GT7xlKl/42giN02AOE2ZdHkNu7M=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvRYavQtz8uPz5rhrk84UWGkSfYrYFpIoyYL
 gpVCdct5OiJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0QAKCRBgAj/E00kg
 cttKEADDY8dqI0s2wMno2xuuJVzMzN6WU0v/lfOC8EXRmwkPXZHAA10Fz4Np0gJ59Ksn+hJkehF
 Hsf/2w15EJSI7wPE08a2hufOmHFbhNvc/c2uvMSSBQkOI0KZyH2g2FyRj3pSLJPeyJ1xeGHdUPH
 IV/Eg5VG///bwbjasr3oHC8l/Vc5FDhwc/WX1z8PhZbQ67lMW/qQ9cvN3IWIysUt8jYB+iMBPic
 UOar6NojybFLnjnQdyuzQqfFf3+BUOLOxbD76SinjETFSgZApX0KpLsp3YVdVi51VwvWzYG4+jl
 wc/Jxz+hNl2fZy4A8CXcKbQqs7xDxz1sp56H082ZGc9vmAIGJVWOR+m1I8LI0fWhoLbxTV6Htxa
 G7pBD1CJhsoFDW0quw+lOQWyfKHmp767dtV7DXLWhXKYxbvLjQr5mQBzfqWgzsnwsxNL4lQB3KD
 qb6o6NNOdxufV7dBel5EDG2b41cHjFz9geOXQXhG6g9uvSDlTcoV7C4STM1B+nPfOAyM1ZllBz3
 CO8RLTWS5baJcS2qLQX1EnUJkBzPW3zpDvi6II5Fob/CzWaihpTRBJuaXhppRsZNqBKL1t8LSDJ
 1l7PGl7eEWvFoYIfTGAi/BtqEuwGB1z4smJY4soe2Vp8y4ifAQxLDmfJoAUDN9tTi1ZXbDcfja6
 YF9PbWYJl3Vrqbw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

This series introduces a mainline port of the Qualcomm 3rd generation
SPMI PMIC fuel gauge driver (qpnp-fg-gen3 -> qcom_fg_gen3) for PMI8998
and PM660 PMICs, along with complete DT bindings, PMIC nodes,
and board enablement for SDM845 and SDM670.

It's mostly port of existing Android driver, tested and cleaned up for
mainline submission.

The kernel review-prompts found various issues after port, so these has
been fixed in initial submission.

Highlights:
- Full DT binding describing BATT_SOC, BATT_INFO, MEM_IF, PMI8998
  DMA0-DMA2 partitions, all 16 interrupts, RRADC IIO channels, and
  optional NTC thermistor/current-sensing hardware properties.
- Clean MEMIF SRAM transport supporting both DMA (PMI8998) and IMA
  single-word mode (PM660), fixing downstream DMA SEC_ACCESS and
  partition-offset bugs.
- Revision detection via qcom_pmic_get() covering PMI8998 v1/v2 and
  PM660 (including PM660_TSMC_OSC_WA die-temperature calibration).
- Safe hardware init from monitored-battery, hold-soc-while-full,
  ESR clamping, PM suspend/resume/shutdown hooks, and read-only
  debugfs SRAM diagnostics.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (10):
      dt-bindings: power: supply: Add Qualcomm Gen3 fuel gauge
      dt-bindings: mfd: qcom,spmi-pmic: Add fuel-gauge child node
      power: supply: Add Qualcomm Gen3 fuel gauge driver
      arm64: dts: qcom: pmi8998: Add fuel gauge node
      arm64: dts: qcom: pm660: Add fuel gauge node
      arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable fuel gauge
      arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel gauge
      arm64: dts: qcom: sdm845-lg-judyln: Enable fuel gauge
      arm64: dts: qcom: sdm845-google: Enable 2nd fuel gauge
      arm64: dts: qcom: sdm670-google: Enable fuel gauge

 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |    5 +
 .../bindings/power/supply/qcom,pmi8998-fg.yaml     |  219 ++
 MAINTAINERS                                        |    8 +
 arch/arm64/boot/dts/qcom/pm660.dtsi                |   37 +
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |   38 +
 .../boot/dts/qcom/sdm670-google-bonito-tianma.dts  |    1 +
 arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi |   11 +
 arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts   |    1 +
 .../arm64/boot/dts/qcom/sdm845-google-blueline.dts |    1 +
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |   12 +
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     |    1 +
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts      |    8 +
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts  |   12 +
 .../dts/qcom/sdm845-xiaomi-beryllium-common.dtsi   |   11 +
 drivers/power/supply/Kconfig                       |   14 +
 drivers/power/supply/Makefile                      |    1 +
 drivers/power/supply/qcom_fg_gen3.c                | 3773 ++++++++++++++++++++
 17 files changed, 4153 insertions(+)
---
base-commit: 4270fb2ceda67bee93550a31235250223d39708f
change-id: 20261205-qcom-ported-fuel-gauge-40aa69257fa0

Best regards,
--  
David Heidelberg <david@ixit.cz>


