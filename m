Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156277;
	b=1sc4Ft2Gkd89l5CliBrHIyhOLkjgNMPuwh1YknOyXO+ggd1Z9LhjJszskDCPYSGDguU2
	 CysU29zaUPMJtNyvkRzCNOS4I+qrHpK2XFqEIg5t+cjzA+LcWqMV1UQYobkxpc0AAp85U
	 kDlJNaPizQJ6JQfU2nf37Wfp4t6OHx5ROe67R2IY4buIFQin0CN3nvvtL2rRJ+IccvmWv
	 r5hBC6LqqDRYPN8cqLZOyR1VEVlw+JTzTtaUdO7i8+C5HuLNzyme4BRqcsFwzlwevvs42
	 pdNOnAdWfDGyBKF+kC6ldNz2H0cADhzRJD0LxgCYvCNZDNppbS6d0ivKutvuOa1b2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
	b=L4Fla5mzFgFaII3ZRXZADTpRehbhZHqtv+sU4lfaLKnSiekVyoHXS+n8Ok4VyYeOq3LH
	 /3h6a5aXdjswEsH2qzwHsE/gbwTsigiq+hR9/o6z6BQ0IN4fagY4CP1LLCO+RjZwoaS5L
	 qeSkZ8rq4E4RaFdDQDestlAPFmkV7njJ7jF8g8Ta3k3uWL/875xwlDphZ4Ue6cq0Pgl0x
	 GvgO7y0Pntr/oqv9WvqvxX+kl3rEmEkrZCAbi5S0gzh7MElE+MdgAwTpezEm1d3fnJffE
	 o2vEro/cJhcJKVDN2IrEdjUeIv87bu2V7dtwZ3FP1VVYmxinJfm3YgwT6UB2TRh/BMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F392360A5BC3
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F392360A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23297875e9.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156275; x=1797761075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
        b=uUwwDgpu8+U6/C2YA9gEKqWeFw5pEhOrcfiorZ/e4VzOKd/9rUYBWfIda0MKbbj//S
         CtSh4YDmpZbz8ZwwYcRoUnGqDZm0+Sb8SHijUnN3P2jjEjTb+ZkDZwReoGZZ/CT2yAMC
         py9Aql2JAmG5MZrhUk/Tt+QU0mduBk3yoROcxy6bFBhVBq6JTu24zZpPZqh89HOJ4+ke
         59xyvFBU9mGc+VgIQhrZQZqA2jP2GXQc8GmtfnZSB/zrcIFubLGmn/lv5b/MI3PCdun0
         FPBnfnKi668Xr7fD39ViqHgTjwRz+Ndi31DXIU7y5GGNMAGDp4oWKi1QtmVZ2DXrImY0
         XLnQ==
X-Forwarded-Encrypted: i=1; AL+hErGsICZs19mUoNT9F43UJnJMNqvcu1i0sf/hz2RzbsVAAS68VUYrgKWJTttwiE9YPzHuYsjR/Lu68Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qH0RdsNkRVrPpyWXMS0VTGHeeie2BmskuS3j9FuJcAB3RXUOm
	dmWtV51gLV7laaJMS2oPAWPqdLnrWBuLtj8KG3CqpFEeohsuU6lOmB1r
X-Gm-Gg: AZFdTZdkzf8q5h5C99bdrL8AVdAelPZBetddt4zfPGx9N2SIxwyZvSb+fANmvR4et3m
	ZsEJe5aH/pR1l8K32TAalZLXq/eZwcDzyJhuV3gUkEN0fq4bmUB0znbnpV5wEL5rlccy6MtUVZR
	pfIV/QIXY/A+Zr4+BJZMZ5X86nvMEOCTbxNDvn25lNjZZ5/k3lKLGmjDOw15YCN8MddM4NcT3G3
	7CkcilM4KPrCy4/oKyN26rL/G+7dutYdjZhao78y8iU3NNSlIQvBB/ZVz38hnZleS2LPnlMPflG
	vqL2nNcFajpjiaDe8G7VA+/8GvKK7zQz4QfhbjCAla8GLX5QJkgTlljCyawuhZMO0hao99p0WF0
	dP0IUIMMJReAieQLf6f3oBfZCzTwVCvnxCRGKcw8V7t5lOoo2ZaSqxQOT7J1pKIXWhLKUO+YmdV
	zj5ay2Ivc+EE1p6HbPf65yMpJ4QR47W5gcdryldVlWNocqpgsUzQik/+rBySE+qjfyATMXHwbiw
	DiH9rQ4Efo/iHLabye+Vu3VsS0DYO0ya5IqoYz3n8ejMx0qk/Mh3444gv7fAIr1QP9ESsjDp9TR
	aRR75cgKUkbdhFk3KV6EkvZpYqfC3xzT9yXYfRyFCREOE/58WwkcB6c5d9ysOyBZ4HXcub2c+yP
	t0ZSGrHLBrsDW1hh5hsA0aKmuIH+JkLgZ8VdRNFZUJ8AQIg==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr56027425e9.34.1797156275197;
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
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
Subject: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Date: Sun, 13 Dec 2026 10:04:08 +0000
Message-ID: <20261213100421.907799-10-tanure@linux.com>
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

The T7 HDMI PLL description is wrong, so the PLL does not lock, or runs
at a wrong rate:

- the multiplier field has 8 bits, not 9, so the rate search picks a
  pre-divider that does not lock;
- the fractional part of the multiplier is missing;
- the output divider is two 2-bit dividers. The third one divides only
  by 2 or 4, and the HDMI PHY clock comes before it;
- the PLL locks only with its reset held for 50 us after the enable.

The new init values (CTRL3/5 from the vendor U-Boot, CTRL4/6 from
meson-drm) lock on a VIM4 up to 165 MHz. A PLL left running by the
bootloader keeps its settings, so the boot picture stays.

Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL clock")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 52 +++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..5d668282cc13 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 = {
 };
 
 static const struct reg_sequence t7_hdmi_init_regs[] = {
+	{ .reg = HDMIPLL_CTRL0, .def = 0x0b100400 },
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
-	{ .reg = HDMIPLL_CTRL3, .def = 0x6a28dc00 },
-	{ .reg = HDMIPLL_CTRL4, .def = 0x65771290 },
-	{ .reg = HDMIPLL_CTRL5, .def = 0x39272000 },
-	{ .reg = HDMIPLL_CTRL6, .def = 0x56540000 }
+	{ .reg = HDMIPLL_CTRL3, .def = 0x6a685c00 },
+	{ .reg = HDMIPLL_CTRL4, .def = 0x33771290 },
+	{ .reg = HDMIPLL_CTRL5, .def = 0x3927200a },
+	{ .reg = HDMIPLL_CTRL6, .def = 0x55540000 }
 };
 
 static struct clk_regmap t7_hdmi_pll_dco = {
@@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.m = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 0,
-			.width   = 9,
+			.width   = 8,
 		},
 		.n = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 10,
 			.width   = 5,
 		},
+		.frac = {
+			.reg_off = HDMIPLL_CTRL1,
+			.shift   = 0,
+			.width   = 17,
+		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.range = &t7_media_pll_mult_range,
 		.init_regs = t7_hdmi_init_regs,
 		.init_count = ARRAY_SIZE(t7_hdmi_init_regs),
+		.rst_delay_us = 50,
+		.flags = CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
@@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 16,
-		.width = 4,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
@@ -692,18 +700,43 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_pll_od2 = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift = 18,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_pll_od2",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_pll_od.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static const struct clk_div_table t7_hdmi_pll_od3_table[] = {
+	{ .val = 1, .div = 2 },
+	{ .val = 2, .div = 4 },
+	{ }
+};
+
 static struct clk_regmap t7_hdmi_pll = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 20,
 		.width = 2,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.table = t7_hdmi_pll_od3_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
 		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
-			&t7_hdmi_pll_od.hw
+			&t7_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
 		.flags = CLK_SET_RATE_PARENT,
@@ -976,6 +1009,7 @@ static struct clk_hw *t7_hdmi_hw_clks[] = {
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
+	[CLKID_HDMI_PLL_OD2]		= &t7_hdmi_pll_od2.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
-- 
2.56.1

