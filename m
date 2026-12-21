Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855227;
	b=oym7FoopgDQHPN4nvER+QpgNA5yerWeKmi1StG8mHtWhzabIiE8uU5fEE4YJCnutR6xm
	 HvxydZWx/HY0m6/hfqELoqEAJ3vxTcCgPNVXHBUwffDJqvykFyTc27ol0tHxI32w7axcb
	 jDm97WLS6YUnWrs5or6ana+LcJay/KJnIlJ86lrOQrWJDnCQ32W2GHGFVEguO/GyXbpTV
	 2IONQ0NeiY39t2fMh1wx7EXw5PAp5nF1QgdjNA5ASXt4dp087mm4s4ElmSKRcX1GKi5eg
	 ESpfV+tApBFKTXvCe1Og+KZRHDiYp/nOC/LiWwhLpikcNxNVAv4S0VTYnReJx1H/3Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=;
	b=RmCPwN2pq0hFpNs0UpTcPZANpS3cbkRpRKQPojH2vfeZ3BVgM5FIB3vpALKkAPwuWDBK
	 S1DYT23fGHcK+cH68oTpRP/cBpLPc5WgXQrNpZnpQV1tkBzFEOqn1yQYYNMgyPdZ7gypX
	 nLbhzD0j0NFz0KwDJN3AYv/rjaAsbhNv/ZBcgonEnGDlz2il9iqpSs1RQxajHTgRIKMJd
	 9KVKAp/XDvO/7uAD0w9yQen6wUsCmEnhJJNN7KFtoshP07WJJFWEV9Afzr9NmUTFFPt8p
	 m6yiKyJuihG3n/Yk/vc3CKp4iF2HTg+PpuoOTW373DqqGyr1KxHpcqcOkD/jG7oF7XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuD8W3Kq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CF8606A68C;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuD8W3Kq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=DQiDq2Rfe6/M4KhyJA2tMjIm/CZdiKL9O2JshoPsqcP27rB3P+v6kkObhb1xLUFQvHnh
	 cn/UmOefpnh/6LTdOLhyPx3/VBzJA3p6Y4HUO3xLGeqKQ9CZjHxkLQaLjVnfASdDr4r3I
	 azjUyknJfP2JR0nEiWJLz/PcHGCcvqTPD36kgz8PFVZhVnj43neeLR0tS5hGAuqdeHkOn
	 vJwmRQXF4QeGwjWwZgtQnEYDhlokAJ/zxnXwAVx9r8XCFBl+Bmttw9UEBItAgQL5n8hus
	 cMihM/FKKuztc1M4nFBmlaNoVEbG7zmb+kn8oZYijwyYYlmQdCuuZBaE+F5VfcBbWWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=;
	b=z84wAytT+ErHLySSrLCugxYy/3fuMyXm1gaGHYzHwXd8R5+KmGjq2SJ8oUaVFbx5FzvO
	 SoErXozR4AldzRGpOJtv5WvxZu3Ag0qvTwr7cr92Qrvs/tr/PWvQoK+aW9bTniMvZHjta
	 4s9YeMLJJWLAmVpxRjUF7LvdYhRryZ24viwjFRzspU4RIaj28dJqbNCnzgGxOFuM9jKNn
	 sWe+Tc2WIReQzl0K3sNq9mEkC97J+jv4gRf39m3Cnb01SXbOV6QlNOettgue2Hx7BF2mM
	 hCj2ygIUTssxVHL42Nx63tnb03iycCk7CGeaaZJnXYfVqVuu+kFKvacJMGnP4OKRgaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7535C1F000DC;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZuD8W3KqtG8rAarV34rADJA5MgjUaBUs82/XR0GJv6JqAQECGI5VTI0kjEmq1kB+C
	 gHBtDdWsGiszilTIXmQKHfagw8K/4J1LAHDbgW9tRtTBFogD9zLzA806RqgmzHxAqF
	 e/M3i/y3lC8o5GjvVusHgIsferPp3GndJ11kUbyjbR7gOjjTTugIFUKCqoEHCUA5Rs
	 5FYLbBsNxWEO+luj5o+mIYDcYyQnJbr0RvVKLyHaDnufr7OR6G7HwbxVLAcBKVum0E
	 pUEBUd1m78iwqsO7RgXjzvhSuPM/vegPWNdDxBZBQ1AF7fIpcU1QRWNpmyarW5yv/4
	 38qccxr/tgTXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F193056232;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:36 +0000
Subject: [PATCH v2 3/5] thermal/drivers/mediatek: Add support for setting
 sampling mode per SoC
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
Message-Id: <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=2237;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=1udp9fFgmEKMl3WtSxupY7ayA5+531fkyGfBBYC5JSQ=;
 b=XZ+BCb/KCIt0V1akO0C5ulgoJ9WmUN3mFbNtCxEqfw4GCEggoQ7df9t3WLb3CYzne0TW9hfi0
 i8Wr4fiWgKgDT15EiQ731b/UCoZiU6XDDnmsVKl8oWlREceFUsf07TQ
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

The auxadc thermal controllers on MediaTek SoCs support hardware
sampling, controlled via the TEMP_MSRCTL0 register.

The sensors on some SoCs may suffer from a certain amount of
jitter between readings. To mitigate this, especially on mobile
SoCs, MediaTek usually enables this sampling functionality [1].

Add a new member msr_sample to the compatible data for configuring
this on a per-SoC basis. No functional change intended for existing
SoCs as the default remains 0.

Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L898 [1]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 4c8f155c8a50..2a1ddb94ef37 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -84,6 +84,14 @@
 
 #define TEMP_AHBPOLL_ADC_POLL_INTERVAL(x)	(x)
 
+#define TEMP_MSRCTL0_SAMPLE(x)		((x) | ((x) << 3) | ((x) << 6) | ((x) << 9))
+#define TEMP_MSRCTL0_1_SAMPLE		0
+#define TEMP_MSRCTL0_2_SAMPLES		1
+#define TEMP_MSRCTL0_2_OF_4_SAMPLES	2
+#define TEMP_MSRCTL0_4_OF_6_SAMPLES	3
+#define TEMP_MSRCTL0_8_OF_10_SAMPLES	4
+#define TEMP_MSRCTL0_16_OF_18_SAMPLES	5
+
 #define TEMP_ADCWRITECTRL_ADC_PNP_WRITE		BIT(0)
 #define TEMP_ADCWRITECTRL_ADC_MUX_WRITE		BIT(1)
 
@@ -332,6 +340,7 @@ struct mtk_thermal_data {
 	u32 apmixed_buffer_ctl_reg;
 	u32 apmixed_buffer_ctl_mask;
 	u32 apmixed_buffer_ctl_set;
+	u32 msr_sample;
 };
 
 struct mtk_thermal {
@@ -938,8 +947,9 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
 	writel(TEMP_AHBPOLL_ADC_POLL_INTERVAL(768),
 	       controller_base + TEMP_AHBPOLL);
 
-	/* temperature sampling control, 1 sample */
-	writel(0x0, controller_base + TEMP_MSRCTL0);
+	/* temperature sampling control */
+	writel(TEMP_MSRCTL0_SAMPLE(conf->msr_sample),
+	       controller_base + TEMP_MSRCTL0);
 
 	/* exceed this polling time, IRQ would be inserted */
 	writel(0xffffffff, controller_base + TEMP_AHBTO);

-- 
2.56.1


