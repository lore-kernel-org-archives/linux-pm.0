Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156284;
	b=tSspQegpqJXCrsmArxrJy1B6JBFSQoZP/oNXEihTaVH1SXTLktGRInQ5vUAaZ10V3jje
	 jpZ+r6eD4TR7JhxCw2JyIfTZMme7KVnRvQA/bNdGUZ4rmrVEgoQgS2QXeH6NHiF/R1Abu
	 6c/yimCKz4ai7gFfdOxbO2LpOGpCVU4rhD+dFZjeb1Au0PjSCmas7MBkhY/4jjqtZht2x
	 jNdyJFNA7QNEkwp/Q6REMFptUR0SyCn4AZ2VNff9IsaznSoPUHox7lqOsBMnXE+4O3+jb
	 7lL0aQTRweX9jNaAIu8f9oXzkutKPAbSOV/y3DEt0OkDljs7dV4/MCzUmnlv2RFXY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156284;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
	b=4LcxpcSW3S4iDViR9t4G31pwQ8y+G0Q0cgm5tmvyTXDH3liFhyTwaYrhCnhty1RGgSqS
	 ObEbEjC7ek6sQu+N2LFLH4IaXJPNDp3Z55maaBY84xV8EnU/qChFi+O9/9IfHxSoE3s9A
	 MRd8IGeLyYYt8G/OjnHCNBPCa1fI0TtocHmAw+ttbFswMm/+95bFGcrBjf1QZlfI/oMdx
	 WjTcUolfJTAkp4X2hpSH9Zp+WM0Ine693mtxsDKLoUQXOlFOkRliT2L1hJMFh6bkjZRvl
	 ae2fniPE2/q5aHWv0tPylrJpnXCLIEMdAYYSSDkAoawEE3IYdn9+SkgLPa2Li9JG3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EDF60A6F70
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EDF60A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370545e9.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=YRQYoxSYTbq+AHGS1gxFNvtFWmMwL4/nsxDPcyVTu7H+0T1XzSeouN3doNQQdVpCnY
         qe20XJPj+CkbvqIIAIdWvHXvpz2854Pv4q2U2EyqrAvI+W4JaKwxMmD6fLIOG6Nlvovk
         PTL/UALliiFSO6GkwlcupuVPwRpgclX0q1bzjfdFInWTCVtsx48IWizuigWoShnzSMJt
         Lb30ZNrXfWeUqP9h5WJmszknR2RNBpOXO00mRLiiO+0BC2ulqWH6ztysFh3+PHp7GAi6
         ZOj8eCRbnHDW0KolejcJcfAS1jLauYxh5EDb/xbKEz9O1eQKptUoZSWrGv74G5/M2KtV
         ungg==
X-Forwarded-Encrypted: i=1; AL+hErECqix/LxuGAH1zyTlbE5lMgSfCHUw7EVRIoblO5MLSx834TcMuoKuxBM7EaQ8DRagMpb3ypX/bDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+85Dblr4Gko+SEJ10h6LByR9XS+ZUaYHn21uYSmF7nNIIeFU9N
	JWFz5/XtRcCBbZtQrZ7TuPEXjCBllJqCQBK15cyg3N/Xgd8tPSMEEBpn
X-Gm-Gg: AZFdTZdZC9/E1E0OZo+fqQ4DBIqymSJuEfjXjxe8oujoeXwEmz8GbtSjEmbLI8uLWiy
	YW1PrJhmrl8aOuG37g0sFGaMEUtpyYFEa8H9MJ+PhYFjNc+JQCORjrnNqU6NNMbg0CX24mtw3As
	x53Fh85mjCDpXWHi0SUvA4omKvUr17KZW3cU7YiHO4HRK4+px3bZNizdnPBwTGOOX3/FuXYzf7q
	6NJA2cUQyNjVLD8be87bjl4UilCJbKyVyyAqk2YjYjCgwsQTeweDVlkZkOa5Z7Sa6kw+bEGkjGq
	xfNw08HotquRV7B9Ot/vl/HOJfNVPtMW5kROKUwCNYhkjsroFV/vtGtY4nCEEYM3W8oGOSfp5Kv
	iSQuCuCEQRKw5Xz5ZUmnAzi0f7WyN5o2GNGOg1osXCpwC+DHuv8B4g+nX8bWrQjuz/wz2z2k10d
	M5t4u9sGDWAzlq322vYwqP2xVQaCXHuadyIXtCWEuUReOtat5KCdUn5P8Jy9fHy3Ghuw9l3NxqR
	NXg/lciKppMqp4Tkyq1r/OLu0ym33pShSLyZlpi/RnG7vaGMua1kWTjwMOzKUFdwmLYy3o+bTeh
	FWCw4hQUPWjn2qfYvyr53tvDCW7HetK5UKJ9glYJUuecMPpA4I+U/H4MVAnVceXcZUxnwd6hAb7
	Nzbp+BVs7bTMGVuX8CKpqdiqJ
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

