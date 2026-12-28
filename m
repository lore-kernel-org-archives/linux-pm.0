Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462547;
	b=W9o8Qvn4aoRz52vNAszt7tJ3GyBnez9XWGU65IeHpwj01Nkxb8M6O02feCCb70Q5jnAE
	 ZsUcnzozPvLjeWi9SgXOJMtuv7h/1ndgBM3SbqXEFfNDO38bF5zv+aUFXYOQkqa/PXUIY
	 E2MO8DJNDDbGXGzOT24pdMbS1UpwRS82fad6wbDRwAqL2kUVc3O4SMpjEZ86ToQelKqEg
	 q80KX7dIgMoVvBIZSCbBQyzil0+cHx7q25HgxoVW5vQ2h115a2s0ivxOZCEconx+mw8Ps
	 MMRIitzAnzMiu3jWofAXTP7/C5yYlFH8lgJZVHRf0ThO63CG20O9+r8qGiIdk13/Deg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
	b=Nw042OjHc+mFhK5XPpuCgh8iMKoF38PTZtlXztgWl7zja/7q3VXA9hvIjvWSfGbyQmpM
	 +vNGfa4zg0d5p1M4qL9+AlqPFhzRxMcgB9CCFyjuBENH7RMoEO0XHYa92musEOng6H/RC
	 piDzCJXJh2WkPhgs4yu2S6kxuHxv6LZHXzNyeyZ+bfqu4PSq/he2tK8KFXT2sF83hts7E
	 LmKFBNgOAlW023IllYA/R9ybMgEMCqBh1qYqbeUIMof32hPoHRZF3UVlP7TBH5DbwzTLz
	 +xmebWYqNhiktRGTRKq1jQFqA8eYgPkFXpoEktmW5/eW49pEQfRYdnenv2wIhLUwe7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3390260A3809
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3390260A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so47756045e9.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462545; x=1799067345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=bzonPYhhx/VUMfDE1r1kzeoFoiRq590RBGZzfC/1BwO2s53aUQl8SV3Noc1oaepgUw
         c457LYgBuNSe/pE2Z2s0EtgvruhWzm6u7G5+ph3y4B1LfpE5q29o4ek9hJw9vjJodCOS
         FteEgYgtyR5V+bDTIHWTpUo+S/4F01S25NqaB9nsDv5uC73mLAh3v4zbAJOgqkFwQMMV
         SI9AGbXWGTlfp6KG2mfB1/0la2DDovrqt5hGDlvqPvapvRSafum234kqi+lpm5zV2d2u
         2wBzFUwnmoyCupSlJi8B7dJfDEcwYByzeUazfuO+TmCVNUfH5fAKYuMgNwx7Bc0AciDH
         CM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462545; x=1799067345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=rFfDP0AnNjHEec08fs56A36zJq6g4pUvoPh6ZgirPd31v/7B2YZ6JHQ4pg+q3FnXCs
         8eWqn6UeuNo00OI4I5tQwsoMlucChu/sFN0pd1QZMnl2p4bvtxGJQqSQ9y8SYdvH7LXZ
         Sx4y7Md3gx+18+CTY7OCQ3RAEl+KoBjt996VTxJvQuqsCrJaWCkJ6mFPgVxDIaIuKEdC
         j3NVQMGgZdpYj+uaaEdTfbusVLUUpc2mcjDdgX+fHoS+9blfeYpfK5Q8BSdx1ng7PO6M
         CKA9NrCXXUEi3wIRG2BWIFB0OqbL3//p9E5XxRKvIrSkrnsw0iX3nIV6tUjDbfsWhQPC
         C1QA==
X-Forwarded-Encrypted: i=1; AL+hErFOwtpnbv7AFoPDoVEcNSNNhEnqiXulwYDWOcwk95Axld3NrOcJKknY1D4beT8+yV3b4SckNQhDgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGz3g2Y7EU1bN4JIcgE5k1kljJDw7R1uMiQzeEiMw+dctJY93GY
	GHMXrqN3PDclEK+ioJ644JiSYJXcCJ0ctr7TrqVFEHOZBEuvgnvDQ8Ux
X-Gm-Gg: AZFdTZc5oTfoFQ+Uv+TtmJfCMxvtyj6ATOW8KUvL5eyz2CDX88s7wgsy/c+DcF2IN06
	3lXvp+dWnsWT9+U+nV6H47xZqmyXArknVmHs97j7mCtXzRtJOB5bcA84cPKpjgNYd1+S4fg77/M
	l1JMce28CT5u/tEeJ0+q6pO+HPip1ZbqLMzCfa0X0VsakKuNCZh4cPKBHDOJk9G7ngM2dnY+Och
	r/ykKfX41HGnospcxRhIFqf53i8EZXcrReoaQnL1aVhlPry9rkAsQWrt7U0dHnpLOcqqKZfDmqp
	4QJAzAVa5fb/UcT4ugK8XdrXWPtuXr4qpb4Y7xepv+qhlX1Vy2U3jZtAyImwihUwrlFB6kZHLC9
	ALLmfQEFBLJq/0E6pBSTaue7I30jv264u3e3qkdVFL7mQ0Dlw24eOcljuxLbzJ46xKvB+IcKud4
	AsB7iezSiYyXMFQESqw8la6GjUCr757jleU7tbP1z8onKQ1N60X3aJ2yt2WVOi+87v3FaFOPXNw
	0WorEI9ECRskJF6ZzMslXQXDrCNbwtOFvxrGOXUYAsXTmsgrY4MkYrxCrZHDfjej7KR5vO7cQYZ
	cPsNZ61ThsjOY0BKpxXNi+sZWDjNxkQWYTQ1rzoHAtp6B72AsS1R6bY6l+wXY/kU4qJKwjXHGoZ
	db85fVxFHrSfGFLrLRJlnMA3hyo4s1+Xk8Bc39uIr4oilyDGRzQuCYSs7rD9a5wnIP3Rkr72c4w
	cE6sbYkdd1axgTmGz+D3vR45US/2tj6+gtMQ9EyXmqzfNl1ztEj3EudXY=
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr313527495e9.19.1798462545527;
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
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
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 7/7] arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10
Date: Mon, 28 Dec 2026 13:53:58 +0100
Message-ID: <20261228125528.482525-8-robimarko@gmail.com>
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

The PMP8074 S3 regulator supplies the CPU cores on HK01 and HK10.
Include the PMP8074 description in the common HK10 device tree so
that both HK10-C1 and HK10-C2 can reference S3. HK01 already includes
the PMIC description.

Connect the APSS CPRv4 controller to S3 and enable it on both board
families to allow CPU frequency scaling.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Extend the HK10 PMIC patch to connect PMP8074 S3 and enable
  APSS CPRv4 on HK01 and both HK10 variants.
- Move this patch after the SoC changes (previously patch 6).

Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v4 https://lore.kernel.org/r/20261224164554.970498-7-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts  | 6 ++++++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
index 2a3b497f9598..9e4581627550 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
@@ -28,6 +28,12 @@ memory@40000000 {
 	vreg_dummy: regulator-dummy { };
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_i2c2 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..0c768c6e935f 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
@@ -22,6 +23,12 @@ memory@40000000 {
 	};
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_spi1 {
 	status = "okay";
 
-- 
2.98.0

