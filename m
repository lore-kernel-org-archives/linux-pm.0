Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156279;
	b=WQfwSIvoHI9dQte1xqyUPonfvU61ikYm9H9vYys94tSkto1ApxwMcsiMfGGa+P4a6HKO
	 L1N3ybJwXpA3hUTsri9wHRS1g1ts27Zc8fjr0KVP025Bp48KD0OyriEJYkk1EEDuaQtmE
	 c1GhWAHlfQSDPYMl3k0yvkHrtMbLf1723Z+qbcUmQqebJim1ntO+7lTS+mkH0kUYHV72t
	 rlu3AafbAPq70L6JgW7SczlrVxg69XZy52ZMoHRDs9ZcHCEqNxnNb1XUERsS85aPBppe5
	 s7c/3FU4EosnJLtv8y4YxZ75GxCAguXzCj2Ttr/FG1JWi9QxM4vJiALMA/CsPBDApGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
	b=RaudvktqOCGezG3Q62cIoXYmTsNQ/dnxKfIa4yUI5DyIDLV3WouB6g58204gIzB+eIyE
	 X/b58V3m78MuPEZvK4P5bH8xVX+zurGzuEP8B5izsvFxZvlWRmTa82P6os612eFFPc8Va
	 DAYGNIyqCHncLJQlmzisOxb4Ia4zlR+UNRgWV90gcDvpHBZeP4G9aN90HbPR2TtIdNyMF
	 TLMrMmBhApflEuQ9nXoTig9PKEtoUBU9vP82ay68LAdWKjEgtuA03xBUFh356y5RjPuvf
	 5b+lXvZcGJ2fd9N7tAIyIBMcF9gHVdvvn823jlwROUitBTbzxbSZWYgEROokYTV36rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB4560A5BD7
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB4560A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764935e9.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156277; x=1797761077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
        b=i4GY6XZL7WtrHOapk50jRBa6xriGb+dFbgtlGBid/tO/pe5oFCZ0X6Aux7Log/gmQw
         N8ji1dLA1dpL8B6QznroCeOJQzwTi7pteo0JHmbapj7pElKMG3I2Vpu481NURDAni0+m
         Z9kRoYOaV2PMEKzsNOKZCeSo0X+JrVgLqnQ0PlVag6r8aZWWe0PMba7YiFuO9qNPEZtR
         O4tAaA91hoYEDhMGtmWRCHncaCon3ZKnkSt5NvQvFjyKVv/mF81eFom+jJ0nNCWIlaNQ
         2k5ma0kdHKsqZY9CDeuq+CCQ+e2Lj9njIwuU+YrCJhrIvPEAjTdd9y9o5MaJRYw9/qvs
         /ENg==
X-Forwarded-Encrypted: i=1; AL+hErH5n7Sx/1pIU+59dOaa9S034H0P1BagYs44p7ladeUjPnS+YgYt2ZExLEK4eb10rZlilv2/76SYkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9zyoTgifN1x0PhGrZn1rfpe32NCaddQNp5/dlYFUhgfFX0ToML
	5y1jRb92QFyA3c12kyU71I63Gua5wF2WCd9kJyKac3K7B7sElDQHRV1E
X-Gm-Gg: AZFdTZdobZomoZHk5VvHhiCa6sBgZWklOnH1+MyAsKzVHa0/PKDBsf3xeRkEE0lEkum
	rI2dSM/lBtkvRsUm/35UcHd1nO6kjThTOMbYLPSXH5/DcDVSqo1wMp/vMGUhxzp0oaoIsIrUeOj
	d+v+8kuEjzd1Fjmih86HoMMJfeGyDsTxMGyde67mkxWzsA9480ZsrOmRGHNIliQYF2GPLtWhvLi
	FViGasdv03FdvXXC10vDoeRLQazP6vsFV53ZUXdw3IrYi2MykBMFUd8GZH3+TEyMNnh3WJgM19K
	YEvejiQZd+g8q6UKF3qsc4smET83xDxZ0bLwncT+85tqBUQPr+vy1pRDDPc5sYwTexysIibt3vW
	x8ylfqi42bWu1Qpx/SPPP7E6y8W2XIxqAQueVBi7sRav0ux4BhS2GpNjbGMcMh1n/TgaMk25VXg
	Y44SW+bFtIHqpyi6qpq/2/PdAhUWdE+if07xZzSIho1ZXHH/gBaYeEzzUYVY+sbhzZu3QVZSsrB
	NvESMhg9KuZHo/ciZtYoFbacEDMLtWUmIrP5JXGZ4O4lJBb59z4+MEhW3aOZQVufrJiTBR+9UMY
	4xSPVSDTP255yylM0fw1BS3vUugSFIzH4gxtELigMcLzIBYyuJX8em5sn66nAyQiq9MJgLz/3e8
	6TafOqIhTlhrtxMjs07cd/RZk
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bc3aff58d4mr23793915e9.6.1797156277357;
        Sun, 13 Dec 2026 02:04:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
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
Subject: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Date: Sun, 13 Dec 2026 10:04:10 +0000
Message-ID: <20261213100421.907799-12-tanure@linux.com>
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

The video PLL divider only has read-only clock operations. The clock
framework cannot change it, so a display that needs another divider for
a new pixel clock keeps the one the bootloader set, and gets a wrong
pixel clock.

Add operations that pick the closest divider from the table and program
it. The current read-only users do not change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/vid-pll-div.c | 66 +++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..be36d04d6cf2 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/math.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops = {
 };
 EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
 
+static const struct vid_pll_div *
+meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
+{
+	const struct vid_pll_div *best = NULL;
+	unsigned long best_diff = ULONG_MAX;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		const struct vid_pll_div *div = &vid_pll_div_table[i];
+		unsigned long r = DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+						   div->divider);
+		unsigned long diff = abs_diff(r, rate);
+
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+		}
+	}
+
+	return best;
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(req->rate, req->best_parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate * div->multiplier,
+				     div->divider);
+
+	return 0;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(rate, parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 MODULE_DESCRIPTION("Amlogic video pll divider driver");
 MODULE_AUTHOR("Neil Armstrong <narmstrong@baylibre.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..d6f0313e5791 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -13,8 +13,10 @@
 struct meson_vid_pll_div_data {
 	struct parm val;
 	struct parm sel;
+	struct parm preset;
 };
 
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
+extern const struct clk_ops meson_vid_pll_div_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */
-- 
2.56.1

