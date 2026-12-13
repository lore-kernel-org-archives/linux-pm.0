Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156278;
	b=q4zLHu7M66/4HHxYgIOr6wx1X5hkJaj5MGsdNVX5/GKq4mjQy2pBtHK5Mq/4LoaKwILk
	 KRCu7lIAEESYPBm/LqlaHysgy6dSM6uFlMMmDbmR1b4yV0/6leISfrJgeum/69PPqScLy
	 0wfUYCZibV8nK3djGrIxOIT3KhswoxSKqDMYon4S+a3aI28No6y7cJV4Dl1qfcKWjQ1Qh
	 IOwXeTF9hBW+K9sQFn7bGrS8RJ/2HTTB5mDFu0ul0XuOxZZv6UReLorlWclfWCndKkgrB
	 wHQJ7jtMWQAIwoyUjESrzQIDEB//9jeQ1UQf381d/2gEssD/rB9219HF/RRDGsIgB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
	b=EDDpHLKFvkK2yqJQuvKotetR1pUCwsJcgFs43ipNeQRHlhokYxinT9WaBnPIPtxnQtTL
	 n+92MRr4Vd2tPcen7KMOGQNEw5/QKegc7Gj+1rWDPBSv7EmCUYuY8bQmxHwzc8WcUdQzI
	 GJxws688zHvumu+q1AnP02ZZwg3LJwKVRceGtS6FYjcDM45rLtL7nET7EPPI5rhz0c582
	 1/+FCogG7qg1NoofwKkQMGhqGZ/fcze/4jbvx4KPbaJcIJUe94OyOxAXVI6dZ4pAOl6MZ
	 Nezm1UeHORMUSOHiefNvZ8q5KQh7FUXJBZz/3oYjKY9oXQ6h7mPldlhfxV8sZjVF/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29EA60A5BE1
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29EA60A5BE1
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3330325e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156276; x=1797761076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
        b=qzT4rmgTf7RxFwfPv3cg5+bbuMVSIEYNWf+zsqx0ZabI6UbDahrsFYwQDPEQmoL3mj
         BM50vCeYADDN9koAXcChN1WMoklQuKVgalf/1Q+iWAsEouhVZBhoylb5ayNUFpyJIECB
         T0M6fN+RTGkbIBgUoQzlbVyu0aK5fKsS0Kx7CEMWfchn1M0vYUBRHbtOLhoyWkPguUDo
         gWJwViGi+Geh3pVc1cNcCiV/UTpeIx974UTuuLwFEm1jFfEoKnGTubOV2fZECp6Wwd9A
         lB1YHnD2sDxdGagnuRjQNqlpvkrWg9bAwOPbqpNJ0AvhjKGs6Dr+vm2/Sf0jom+VBe1X
         Dguw==
X-Forwarded-Encrypted: i=1; AL+hErGoRRb0xv06O4UzrIIsVy+n3/ldYbFcSBdnLcQwecMdnxasWp3M/9OKrV1SOfKtH9qejBvBAuJJVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LBKYFVxS4W3R/2Uj0lNTey52V2jP4/J0YKFpq8r1yWqXgcbpc
	/8XPhFRiFbw10kHuJxPAaSd7KUnTGlBmt0L50wSlXWnaSPcMonf4ucf4
X-Gm-Gg: AZFdTZfe4XrwT9VLh6Rv48Cg3LkCCHY3JXtCz2NslUDBeAhPZzPwQBMAX1+D9puZpj6
	OKHgLTs8JzpA5SZTtPs4Ergv/5s/VxEVujsQf7CAvEOMzo3pGwl+h7LK3+0Y4V4l+VagLuVfZQm
	HPBmN5MrbZ3S/hZigEHRJ92TFwszt3kt1AE/v0AoB8rANcQ/1vZ+qm6v0hgKfBCpggLoIGAQTq/
	p0uCxSZ5djrqIT5rDq8R5XjcKBU6/i+Si6Z8nwar5P8mkU6iLYrwcuaFi8EKtVF1aCOrsooLipJ
	i4ZgVsO58HTpefe3jc0vsqLNQCOV4xVuRzj0xiiHWWn7+cTLdJ1TRAuwzYJcWzgSdwJ2pCdDXT1
	KsEucImi7wY0WOkuXB9x5mRZkt1kPcZwoG+D8cRqPNrw4eg7e7J+d3dDXuwtkpnBEdoSlyghldS
	2wxMyb+2GD2xirJ0393+At2PMMq295YxVtiBf5gT+BeZWu83Uzd/mq6r9CPWSq57AIVhEosGAmK
	1/S8LVejd4cgvLXY0EqYmQ0mXL/z7kg0NyoYyYxNkuyVUeq4tpydKjzof5fKP4MeM1HO35EQQmO
	vfKupQJITkJQc8XpNDQkftcqZEgz7OuqjNQV3II7grvOxLKImUEpqCWgLauXesROdv98C9JMrXQ
	6VEMgkahs9JLiykYiJ/CFJ7Ij
X-Received: by 2002:a05:600c:540e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc31c1a524mr85458505e9.2.1797156276360;
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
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
Subject: [RFC PATCH 10/22] dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:09 +0000
Message-ID: <20261213100421.907799-11-tanure@linux.com>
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

The T7 peripheral clock controller holds the video clock tree, the VPU
and VAPB clocks and the HDMI transmitter clocks, but the binding has no
IDs for them, and no input for the HDMI PLL that feeds the video clock
tree. A display driver then has to write these clock registers behind
the clock driver that owns them.

Add the clock IDs and the optional HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../clock/amlogic,t7-peripherals-clkc.yaml    |  2 +
 .../clock/amlogic,t7-peripherals-clkc.h       | 61 +++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
index a4b214a941ea..71c0094f7d7a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
@@ -44,6 +44,7 @@ properties:
       - description: external input rmii oscillator (optional)
       - description: input video pll0 (optional)
       - description: external pad input for rtc (optional)
+      - description: input HDMI pll (optional)
 
   clock-names:
     minItems: 15
@@ -66,6 +67,7 @@ properties:
       - const: ext_rmii
       - const: vid_pll0
       - const: ext_rtc
+      - const: hdmi_pll
 
 required:
   - compatible
diff --git a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
index 32c4b62037de..b88eabc5f35d 100644
--- a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
@@ -224,5 +224,66 @@
 #define CLKID_SYS_PWM_AO_CD		215
 #define CLKID_SYS_PWM_AO_EF		216
 #define CLKID_SYS_PWM_AO_GH		217
+#define CLKID_HDMI_VID_PLL_DIV		218
+#define CLKID_HDMI_VID_PLL_SEL		219
+#define CLKID_HDMI_VID_PLL		220
+#define CLKID_VID_PLL_SEL		221
+#define CLKID_VCLK_SEL			222
+#define CLKID_VCLK_DIV			223
+#define CLKID_VCLK			224
+#define CLKID_VCLK_DIV1			225
+#define CLKID_VCLK_DIV2_EN		226
+#define CLKID_VCLK_DIV4_EN		227
+#define CLKID_VCLK_DIV6_EN		228
+#define CLKID_VCLK_DIV12_EN		229
+#define CLKID_VCLK_DIV2			230
+#define CLKID_VCLK_DIV4			231
+#define CLKID_VCLK_DIV6			232
+#define CLKID_VCLK_DIV12		233
+#define CLKID_CTS_ENCP_SEL		234
+#define CLKID_CTS_ENCP			235
+#define CLKID_HDMI_TX_SEL		236
+#define CLKID_HDMI_TX			237
+#define CLKID_HDMI_TX_FE_SEL		238
+#define CLKID_HDMI_TX_FE		239
+#define CLKID_HDMITX_SYS_SEL		240
+#define CLKID_HDMITX_SYS_DIV		241
+#define CLKID_HDMITX_SYS		242
+#define CLKID_HDMITX_PRIF_SEL		243
+#define CLKID_HDMITX_PRIF_DIV		244
+#define CLKID_HDMITX_PRIF		245
+#define CLKID_HDMITX_200M_SEL		246
+#define CLKID_HDMITX_200M_DIV		247
+#define CLKID_HDMITX_200M		248
+#define CLKID_HDMITX_AUD_SEL		249
+#define CLKID_HDMITX_AUD_DIV		250
+#define CLKID_HDMITX_AUD		251
+#define CLKID_VPU_0_SEL			252
+#define CLKID_VPU_0_DIV			253
+#define CLKID_VPU_0			254
+#define CLKID_VPU_1_SEL			255
+#define CLKID_VPU_1_DIV			256
+#define CLKID_VPU_1			257
+#define CLKID_VPU			258
+#define CLKID_VAPB_0_SEL		259
+#define CLKID_VAPB_0_DIV		260
+#define CLKID_VAPB_0			261
+#define CLKID_VAPB_1_SEL		262
+#define CLKID_VAPB_1_DIV		263
+#define CLKID_VAPB_1			264
+#define CLKID_VAPB			265
+#define CLKID_CTS_ENCL_SEL		266
+#define CLKID_CTS_ENCL			267
+#define CLKID_HDMI_TX_PNX_SEL		268
+#define CLKID_HDMI_TX_PNX		269
+#define CLKID_HDMITX_PIXEL_SEL		270
+#define CLKID_HDMITX_PIXEL_DIV		271
+#define CLKID_HDMITX_PIXEL		272
+#define CLKID_HDMITX_FE_SEL		273
+#define CLKID_HDMITX_FE_DIV		274
+#define CLKID_HDMITX_FE			275
+#define CLKID_HDMITX_PNX_SEL		276
+#define CLKID_HDMITX_PNX_DIV		277
+#define CLKID_HDMITX_PNX		278
 
 #endif /* __T7_PERIPHERALS_CLKC_H */
-- 
2.56.1

