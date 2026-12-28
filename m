Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462545;
	b=uKdU7kydJphWbHRAHis6vjTEDA93NjqYZe2YF74nj391Vu0ExPxC5M4WiMcGvCJPj863
	 GUFFqXlo7izj0usVsQflycQoqSSJ8AfflOB4V6VOaoxb0BckIs6J0tsVp5txi6uO3AyIC
	 W5yCyRgKtyBtjVINNp5pUZkE8ROa/rPQhGVzJUlUif4ci/FLILC87kKnjNUCxAJ9JBP90
	 JDkLpfkOO095XBLHyd2TfDyTmc65o9Tvd+iJmrNzmk0bbVwdz3kny1zpWk4DOuFNSS9yi
	 neGcEWT+VnrcZteb+6idQGDPiAHzNoM/j0PsKPGWgm6x4gBk0StfOh4Oyz28hNSn9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
	b=gfQUNYjQfENTFpW55TeWugWbrIXaABW7tOkAsf/CceC8bmJQ1ZOIjXjll1ej08INjq/B
	 to+g+1kWYb1CzH/KDHoXIPVwWiOPUQaT7xH1Ny5vOSutY9jRKdFXqI9kV/mliNbrirowh
	 z1MXRhIEsyBOF4pFQjKsxMeV8ugCnNILAAJvNiirOTIOmVzR+VaGoJiQXvjeJkO7Tyz4L
	 G9uP/vzj+fXhx1QGsZMrEQu+nDQ8t7tG+xXWQd9rVNdCPyantLBOTCx7zy1wHwSsJcrS1
	 5zpQeONOlWc7Jly4kpyq0nJNW+g85aXsN5R/Yd9eQFgeiQIqave1YIxM/2agWJwdfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B416760A260D
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B416760A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so48516985e9.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462543; x=1799067343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=FwtZQQhTbVNi2BQImDyIDnFa2R17lJeSbXLupoS5yToZ/Nv4fXNrbytzhEEQloLXIm
         h7EIQSlLXyixQizqlsvgUJmPPsO+xqZj1Fpm5Px7cMTQMrVlOp8OIanB2MyfjoO/iy0q
         VL/CIbNU6yJB4Vkve/6Mzd/Iu3WYLeqZMMMRUXI5m7pslBTqFU50IpkYMGo8jkJmOwaO
         YtQcilZhlcvH7NbjxThLvxwvBWciehJWq6wP3AzoyEWmRNszj0g2y5KTNaEcL3UW6is6
         Hv0VeFH3xRqkmZoiU5+S6CYfLTduvjAWmimKzYKmaSwMqJKtRrDzpK6HEANY5WWDvtZz
         Je2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462543; x=1799067343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=0XTg8oi7dAL6CjVp+nJLsOlbUhOQtFmG5YciuVDIK5isGIgZYKim+dLSeYPCa6s/A3
         zF8A+PsMGG60+NNs2fzE8iJlIUJvtNnrZwEaHi46jR8JrJlViQf1WnWtrQR3WLl0PMSj
         dDvYf0ceSN8+7mx76Lnmm1C6/+fLWIM3AT9C9DrpiPLerFQPwAQ7vKAZE1yn7o7vh6CM
         yzOfOWx+o0mes8gI/Ruszzad5TJ7eWx6IRJb+fsdRe9vxIges3mDFGBY5JLbPHfCyNu6
         5CrnXaQmdPEhBUm3Q3kXqlVCaWStbvTISd1V9c/XdbevuZV1SV1etXVBrHMAMpM+BWFY
         N0DA==
X-Forwarded-Encrypted: i=1; AL+hErHr3YzdpcG3bjNfuXbAEHRZbk5vdg9YCXsZyie6X4FPDfN4W5dV1OOHZb5nvYax1W4uIDAScpV0sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmuBbYbzGh66dt6ERL3efV//Ljz1DA99H+AHpFmj+m/VWhB2St
	tFsQ+thpwp/Fzcw48vBYYeWhrq2hiZtiUPUjlPQdwHtsxDzjvl3At8aB
X-Gm-Gg: AZFdTZdqZ2RMEhbNoHg8X8QQvOj13o0jMCdm0e9upf+7EyX4PNbR7CTZRqiXYB0sMSo
	U6YKLnXDaRBgQg90ZeTGNCxpmATtYEjL+8Uy/cTIo4jh/s39UbKRwi3/1ZBKaqrdZLGnDpryIp9
	U1qScYowX9NCU7UDOPPkNYhJqK8wIW1iQH/pKYm8/HtFMmlCNtencH1Sg82e/LUVlGEKFjq1L7G
	2IbwkLFEur6DNMRomsxVKu36fmO29tbdrn6zsuPSOIh3+l1afUMYC9Fuo1m2ZQYv7sFxLF/LhS3
	RxCjB5c53txvZqq3FlhSJ0gZRa1MV8ZVB2lZ2ZKxHl8cxEhpJdLehUcJuGJBR07eEyf/qut2Nco
	hFYzszbF/6S/r2O60ljfrarzP8QU7AY3lTiQzTUtAoGlAt/DNELLELsFqEEvwODwo4uCl4BIDAO
	TLYeUlb4kRnC25amKryKhvsPL/zpexQevpizHGR459N2FElCOMuLWwsowqTsAGy6Es9q7bkMh16
	WazktYrGJCEivQYEcIlXAFCZR3YmVkBqeQBFoPnYt2og0PwGYrZLIM7D5Zdr5JGh1TCsTzhwn3w
	7w8kYXFtW9IcVFUnQSrVILxmnzC1BMcsS5Ors0MjK6xLZiAOXnj1wNfJ4W2Uv1y6sBzVdbuXg+K
	0oO+7SebVbJnFpJByDnDwpDWVHSXTyvh5H1EDL9HAPD51IEu5EcBv8/PUoFq3UftJ6ejujZ4zqc
	CsmUiQvdfV7pDj0FWQvD6N8jPUNixtJRw5FivyeKL0JdsxItPDgh9G6Qc=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr296584855e9.17.1798462543110;
        Mon, 28 Dec 2026 04:55:43 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:42 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v5 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Mon, 28 Dec 2026 13:53:56 +0100
Message-ID: <20261228125528.482525-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v4 https://lore.kernel.org/r/20261224164554.970498-6-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.98.0

