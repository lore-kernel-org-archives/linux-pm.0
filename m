Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985152;
	b=CoC9apIR1/z0uLe5dFo48ryWVQAZfF1PsC5f0A77v/4HbUEDGxiBHhj3ELJ1iT7tEMM4
	 hW3LG0/SIGC90bcmrRIfG+s4wygEC60Rch1rHmHQVJaiwojTZy0QPgMzLP1QsPAxuDpHi
	 KwBBiJaHNfN86VaXiGce7GMn0MuaJj6ZX9mKxiTJXJi6yXsVSRtuc0lV1oJL0vZgAGNgT
	 WVbyTstcqliC/uFiyU7Lovb7Q4m1GxWnJ3UwB2x7PhWMO55jCqbgpiXwlXYFS3BG6+Y5y
	 iDkoV9LUc3Y7XKLDhL9rtm5wFiLZVgw68u+9XFH9RkKq+GUwBoCh4sE7VMrTgqzeYbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985152;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d0gRYr/4ySejd0J+XAdamtub1VFdP9dcahE+kRQ05FU=;
	b=GgNtJJrG9xnWVJUPgi/dJHk9rHstmoonVlKrJRXM58ISU3dsII+mLSBnOtZKXsjw1tXJ
	 LK8ePP3/7iWx40pZroqVFyoU1eTE2aKGntIHHbcnNISTv0U8lKycvuCBUa8APV+PBR3qn
	 8L1Oo1qTZ1fjsZK8QfbYRykle0TVn2YgLkbA0BfCeNcA3MH11hSrSb+0xbIoNhtltX7aX
	 ia7BFInzOF2srV/T4dPFhPNY9Atr+oQjHMgnRKRCpGMAAkhd8EBbZd3zGunDqVwHfmLuz
	 JQ9NpGwSrt7pJg7HTajLsgLvPuQbtdsxmP6+btAAjQbVQjzLSeSFAHX9agj+i2thtUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oR402sKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE1C60A2613;
	Wed, 23 Dec 2026 00:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oR402sKq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985152;
	b=cjzNX56hwTpFZsAz58IQ4y8U1HE58rzgURzZzFCKZ75F9bRaoPDTCjA2/8wYJRTCCT+g
	 N5VQ6HVh3oOWvoYZNPTkY3f5msdjLhsjDP3AgaewZ9aXG5eFX55Jv7XQ/hus91VRShPFE
	 TZTJTqe20BtUpiiM6Eb0uvm37B9C//CBTBvIXsuNoOVszLHDlSxBlSAfP5TBiiuebv9/T
	 taw7xUGKgbNC0vcHbr6PKU1HMCefS43TCVCL8iRfoojwKYAvSx1ro6KseTL9IgitNAnGr
	 zhxwrMdTomvUwcB0tGDBv88i7sI65MMd8RG1oh/HDtmdG7Z+E8LUVrsnDjpSX4aDldg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985152;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d0gRYr/4ySejd0J+XAdamtub1VFdP9dcahE+kRQ05FU=;
	b=tSIQOc3flkaOjMFZKMMnmOptZzDnt91YPnLsRpc2Cgul7gUHZVKAYYlYgoK34lX7TOq1
	 CeFd035KPMVFtWxbd5qLKqQcDu1CrvNUQ1QuMu3d/hXdYKFaW8ToALVe5ffu1VoPHTCIQ
	 8VU9TzVesfQfEjzRqlskea6caeoF0J3hvtO78KhANRG6Wa5aUlsToLZIL45Te/wHn5CWr
	 KGt+HqgdIKvqb2F0OKq3uYe7/ZTvPueARbklcY/4qOdvxYXG4SdDQZAS04GmS4v+0y4tF
	 nwbjX027/6Xh2/dW1iTdVhGCSGsTabmUEEVpEVwivAWQjqA21yKuy49hfUH7r+iXJzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68D031F000DD;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985152;
	bh=d0gRYr/4ySejd0J+XAdamtub1VFdP9dcahE+kRQ05FU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oR402sKqIbFdOqcHMIq1ude7vImGnWkXsekMJvoxyj7cbzzkx8x+mm9tI4eauJB6I
	 5aXzFTwd5vw+RhbpM/mZD/8sBVIIzlCDKAepTVKLhP5FPvyZ4J13PriPznzmLuO+rz
	 rdORZQZ7nA4qxUK6dHN2xsqKQnygo19X+DGrJNLR9ysw4cK8oUfM2+NCdAbfNCslmt
	 RVi5ozlINqHliXazG3b48CHE9Jk2RpkfTu2fbpzjsXDq3ioV23kbsdriwtF+tcE1Mm
	 SK05DOSJGyB9zP1K745iV4dXsVLu2xIMuxpcDRK5aBK8RcSm0NNA0Jp7Lx1LwKPPzV
	 DKJeYDI9Filxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4EF856C6E;
	Wed, 23 Dec 2026 00:19:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:07 +0200
Subject: [PATCH 13/14] arm64: dts: qcom: sar2130p: drop CPU cooling maps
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-13-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3670;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AobkGY0hT/zz4yL3h5oPO6DZoMNImXmcujS0yBfIAS4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxN4L2CbMTbvAWfPfUXytAy+GnfyHyDyKxYFR
 uezmEU81fGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTeAAKCRCLPIo+Aiko
 1X+bB/4kaxpvrn03CLi6fbEIGfAs2QvsCPqLrtULMUlENlD4fLcG8/Ma5Qmjna7TxnBdyZ010U5
 +oODoic9d0SUHyZjjVd7yrvnMea56Nk2r/pp2UJUgodPfBcD4vAx4jLd0WmIjrSN0gydOFQrIQw
 3Q4b/TW7symCnJ+Vjztq/u6wp3Q0tPzSq/2kt0AuoxTZvgYWi0g3vp695O18Vi6gf+FtN+f0I1c
 WlNl6by7FfsN7yiknK3y06FhqxEjsOl6ohqN748b2RvwftX9cuU18FrSoYQlvJ193lwTcxqOxeM
 3Rc6GUp0FGu/T/eX4DHxhCut2ZrFNnxuvZdA7cdf2qRto2aE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The CPUs are thermally limited by LMh, which throttles them in hardware
and reports it to cpufreq through the dcvsh interrupts. The cooling maps
of the CPU thermal zones add a second, software throttle driven by the
same temperatures.

Drop them and leave CPU thermal mitigation to LMh, as was done for SDM845
in commit 52e3b2ca6f9d ("arm64: dts: qcom: sdm845: Remove cpufreq cooling
devices for CPU thermal zones").

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 72 ----------------------------------
 1 file changed, 72 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..911735b95103 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -3208,24 +3208,6 @@ cpu0-critical {
 					type = "critical";
 				};
 			};
-
-			cooling-maps {
-				map0 {
-					trip = <&cpu0_alert0>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-
-				map1 {
-					trip = <&cpu0_alert1>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-			};
 		};
 
 		cpu1-thermal {
@@ -3250,24 +3232,6 @@ cpu1-critical {
 					type = "critical";
 				};
 			};
-
-			cooling-maps {
-				map0 {
-					trip = <&cpu1_alert0>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-
-				map1 {
-					trip = <&cpu1_alert1>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-			};
 		};
 
 		cpu2-thermal {
@@ -3292,24 +3256,6 @@ cpu2-critical {
 					type = "critical";
 				};
 			};
-
-			cooling-maps {
-				map0 {
-					trip = <&cpu2_alert0>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-
-				map1 {
-					trip = <&cpu2_alert1>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-			};
 		};
 
 		cpu3-thermal {
@@ -3334,24 +3280,6 @@ cpu3-critical {
 					type = "critical";
 				};
 			};
-
-			cooling-maps {
-				map0 {
-					trip = <&cpu3_alert0>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-
-				map1 {
-					trip = <&cpu3_alert1>;
-					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
-							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				};
-			};
 		};
 
 		gpuss0-thermal {

-- 
2.47.3


