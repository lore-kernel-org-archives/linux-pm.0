Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778968;
	b=sjhMpV9fcTEm+WjV0/q+ZBDq8fJiX997n2Wo8xUIqiNs0eiqvzs66GcdxSD/mPh3q290
	 ur1QpSCUeXZGD4dvI5sfYWcGxO38yrM/y6QgnuK+3KHgBesEYJ52FmKwL5WnBBFqnh08h
	 6ixT8rW7EaMqZuitZvII1kIJzguHv6ynMRu1SbSPW3M9jmE7n29/9lvIJvuTNTbxCjLp8
	 VVp7z5Y0VCIjYcMVd0ImCZPz5xfYOTHLsVzbxdibr6ssoaKYAntAHSm6JWHfQ8PwfAHe8
	 aTNUysnT6HHyHrbum6KXxJfKnjQ7hLDmchE+zO2TsFbAVfCKIJD+VS85rZhdVeAztvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ckWozXJQxRa0/zDBUGg5A7iRAuR2c8l5mCrnVEMGze4=;
	b=xxwEYRmc2DpS6lbUOvCbktpyR8r3zNfKaJMakBL1rnAYzmNSXBG6sMcjXLN/ds5T6o1c
	 XhyQLRhrMTtucnjdymNhLztkdlaeowE8GtBC/3ChbV3pTwDee8Y0lqkgHmPj9Nbv9FCJ9
	 X4aXxEk3AowU9KvDwVFR4elMEuz4F9xJEMInnemysiNl5iO68XhWjMF6V+GynlSkzhPLd
	 jrqFCsAlEDUOPgCNmzDhDfQMErvl64T7xOiEfTdSwcgjU5rQtlFoV+Z8jrb/u8OKU/hMt
	 bvQBVSYlxAT2d3z3Rrcl+QZwx8WrYyN3KicGYgP/Wh4Jc1YR373bUeH6MzG0zFrPLCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKd4vxi+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D758606A691;
	Wed,  9 Dec 2026 01:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKd4vxi+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778968;
	b=u1n88OTBZ/2s+phhI1LtiEhU9oV64V8Sd9llX40wxVhsV8kGG/uAlLtaBEARHxxUkfTs
	 Oe4/pNRpjv3q23Sw9aPZEvs48qf1NJNJMLS2Q3x36ipG3CwOWM5zDtAse5ADCOVqkdcRv
	 CFVF6j8qd+PpApOkBLPZd9uoCIk85kLsgMFKbhd8+5fyBNo2t4RvUvNsW9P95CoLhDbUW
	 SfUYRkUEt4wxhHf1nb5a3vV70jwsoxVkuKcElchNkvIIRjqYnTHdP2zKMbErUDWJmVmPF
	 +BMqcRzDZDS4fn96zDYio9QNQT7BnnL0y8sVBsDMPFioapdpN3MIzxcu6P+t8hi8ljA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ckWozXJQxRa0/zDBUGg5A7iRAuR2c8l5mCrnVEMGze4=;
	b=kZBW1AydChc6L1lKaS+ZXXbIc/gSJWzfY21ALG5BAxmCCZYZH+62ZlQ/kviOsI8P1f1U
	 OwvWuW6UkB+vlkuBChfsED/5RZE7McMI8zX4BaVyfE32pGPqqxU4Py79UvWhgIa6vk8eb
	 CtLNDmotVKRjOeQrS8V8d8XQIqNemo4Iw1HEMDk3WkAR3ddKTbjWdObmvq9MVBL7tuIrE
	 r77TKRjBRwqKu8YB9x8EITwIfF7Fv/GVUzspNT3QPzZAsrhumZ7V2gymgvo0eJgrSDOXL
	 OSbxFbDVOP87V2hCciVGwLr3ISD+rbecO6lFxEi0S10NRJjd/Cr4R2xhvVIb0NP3/ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B27671F00A1B;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778968;
	bh=ckWozXJQxRa0/zDBUGg5A7iRAuR2c8l5mCrnVEMGze4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CKd4vxi+cpLfJB9uQ/OCnM1ju+DQFAknj9Qop52q6FVYnp8QTt80hYvOFxj40g5jj
	 XXaZjiqahw2+8sYHV2EkP2th8RuY5z4S/HNS9Wq+O9hderZUiAQBL4VqEuy+35xNfD
	 E0gIXULGJiSshO3+PSqm1ZlUY039Xd2/9/aCEdSoy++XRCj98yS+rmiNO8yUFOxZeD
	 2DDRK32DF1grsO3S7A5c10c2i9IFbS3dLG907EpdznToebx+wy24QLQfJYmuy2iYnQ
	 ElUs+loJcFlFIL4B3erwfL8NmCtMJUbCLaCPcleH7g+P3mdDMKmthN+o3IQ2GJfUKW
	 9sgoDV2XKvY0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 795775169B;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:59 +0100
Subject: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2989; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=o4ZAVUCuMZrdUYYw9DuxlB8y2cjdNoRLT1NgummNZpA=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvSYlJCJVKGUY2qNAK1BKVTAkNqfJ8I4FtvL
 fnJG366QSCJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 cvybD/91gLHsDIpSIINqmijN77CU6BiiQRtFPdH5vJhWjFkKUorhsiuEPbOY6CSIjLBL8DpUlF/
 PBCNGY59PZCWtfcOR5Z+NAMbNLN+He1OrcyBaEOx9kTFJ6pvPo07qHyGS90glYyW21gGd/Gi2LA
 gwHoRHwXISX/4BRwH3phIChgTBW4g5+unxrjqP1c/NGiuiMynJzr/ouWbc2P/wZoVI5oE+eEG+U
 SLoPzubZ4Fc8i62ygdSwVQmB25g3HbWECeLfDFwrSc1FHbad3zzGgNOoFx//Y6ejbFEmeffPTRr
 sNOXaTkLuY5ewLr1Gq8KT19uvzC11mTCis+p2wllHtyFO5DA6QXzzyPXotXhA3rQy2RPZFhoEiy
 CXi4MiSHDeMmp4i7gueGnubrOMTdUsVmr5Kxp8Jb/2yhRS5/psPCJxZkse4/1BhbdS2j+Ii0c+k
 Cc4PU9fwh2/u5WDWLhF8wEv8ZeYFtlOgPmCfeYusmFhYyhtPkKptlg0XY3B3DamPfCfy1x3S4X7
 1298hZKsF6xiPrka4c+Sq69O3JZdrsyz/Q07gtwmKiPAx5zIFNoS4qcHEC/EglNSWYSRPmFb4w6
 Xc/7+gOs+PNxkX7x+2YpvJNvT3GY//6E/o8cGxT5cGHb5HnYMieuqmWAC+9o+IzbO5w6Jv9moiz
 hTE/WyAkUre9RVQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
(bonito) with their NTC thermistor coefficients, BATFET current-sensing
configuration, per-board charge termination currents, and JEITA
temperature ranges.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dts |  1 +
 arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi       | 11 +++++++++++
 arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts         |  1 +
 3 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dts b/arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dts
index 42ddaf53d1503..dbc6e7e545d15 100644
--- a/arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dts
+++ b/arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dts
@@ -11,16 +11,17 @@
 
 / {
 	model = "Google Pixel 3a XL (with Tianma panel)";
 	compatible = "google,bonito-tianma", "google,bonito", "qcom,sdm670";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3700000>;
+	charge-term-current-microamp = <185000>;
 };
 
 &framebuffer {
 	height = <2160>;
 };
 
 &panel {
 	compatible = "novatek,nt37700f";
diff --git a/arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi
index 46853c94d5f6e..593539a505ed1 100644
--- a/arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi
@@ -34,16 +34,18 @@ aliases {
 		serial0 = &uart12;
 	};
 
 	battery: battery {
 		compatible = "simple-battery";
 
 		voltage-min-design-microvolt = <3312000>;
 		voltage-max-design-microvolt = <4400000>;
+		operating-range-celsius = <0 55>;
+		alert-celsius = <0 55>;
 	};
 
 	chosen {
 		stdout-path = "serial0:115200n8";
 
 		#address-cells = <2>;
 		#size-cells = <2>;
 		ranges;
@@ -684,16 +686,25 @@ &mdss_mdp {
 	status = "okay";
 };
 
 &pm660_charger {
 	monitored-battery = <&battery>;
 	status = "okay";
 };
 
+&pm660_fg {
+	monitored-battery = <&battery>;
+	power-supplies = <&pm660_charger>;
+	qcom,battery-thermal-coefficients = [d8 50 ff];
+	qcom,ibatt-sensing-source = "batfet";
+
+	status = "okay";
+};
+
 &pm660_gpios {
 	cam_vio_pin: cam-vio-state {
 		pins = "gpio13";
 		function = "normal";
 		power-source = <0>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts b/arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts
index c67a0396436b6..d57bf0a24e2d5 100644
--- a/arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts
+++ b/arch/arm64/boot/dts/qcom/sdm670-google-sargo.dts
@@ -11,16 +11,17 @@
 
 / {
 	model = "Google Pixel 3a";
 	compatible = "google,sargo", "qcom,sdm670";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3000000>;
+	charge-term-current-microamp = <150000>;
 };
 
 &framebuffer {
 	height = <2220>;
 };
 
 &panel {
 	compatible = "samsung,s6e3fa7-ams559nk06";

-- 
2.55.0


