Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156276;
	b=1uC5UOiPPbHP2rM1gRvSYgvYXlNWRchUnU5HJFg9QibK8YqsCGvz9ap7xRlfBvxVTtxa
	 Xhkvt5X4o/oeoaLz4DAqmmCQsaGCWJ6iGMojm9qWr5Kc9kmAX4+WHVk+1JPys7Yym0IRj
	 xOgFcjBTETpbgNxaO5zbwDwcpY2ia2os7GsDH2crz1ySSvlqM3zS7CR+0LzZ5UoeWCqqK
	 fGYa3eXT9h8zn/rzmfp9ONRrNRuaxMEIqfPlh7+WtCnsXQS1v7MU81WKJFVIg9lpoDQ6Q
	 2+hxV9emeuSrhTLY5EleQv95wL93Q4y9PoYx1Jp7riy0YDV5sqDAn2FKmXIyISShCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156276;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
	b=3vHXq5ncwGVe868k+nSjXVEdhpsVMQSCg0UtRcwFrRo9fyeOt1zHy0lNqG+8xRwAov3C
	 fhSr0MsRRmO5zKkuH68YxBuBA0O1ZnCfbdXgXRYLUI5HnyDdxBm7B10OWTk1FAvtJ5bVw
	 lxKvErDtQSEjagML3NaAz+F1WMcONg1TzQUvdXXvD/jHqsFSxPybmQ086jQmhNZ1u3epS
	 Cqu9A/tKZ67kXSeDgVdUb5JIiOvIN9/7ifKXfc7nQg5pVduIGBPX9J+j+R1RMjn17wLmn
	 q//wqQRQ+7MdKUWU9mmnQf39f1lvom8ypJdfOj4Fo/ISZ0qydrx6c0cS4YBi8o4+AmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD9C60A381E
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD9C60A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354725e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=E/1R4h1O+HvLYMnrq40jgTqtIKjq/DKFFkRMK1MeILZkIu8dCOIxxDRNnUxkkqf49i
         U+kKfJYS7i5jxAnPruIraElO+7jOl9lP3pgFCw5g8MD1w5NDqkW1cLM3AhNhLY2Nae82
         xqO3q/iNKnY+8tK3KCBjCtMOXVuoW5YYP4wVXnhm4EmprMEfXFfCnhGzzQmnmyf1m8kv
         pPnkOWuPIreQ7YsM2GYC3w9otjPJoI2iD+I0anf741V+5lsRz5XSxCm+aE8E4DljRSRY
         LZSw7x94wActWIftuNIC5yud8xv1+obYwzRH2HralnWjNYcDlvMD7lTE3ssLUyXlQum0
         mhww==
X-Forwarded-Encrypted: i=1; AL+hErHnJsHMCGYjEVMV3Ir+UHGG+6QtQOXIWbD1nrSEuINSkpcoyh9TgIyYjXmp58z44l2c23XWkj7MPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1yr9ZBCupGodJpKLWi7fQmHhWw62bGLe+r8kETscXZlZQD/AK
	KTKptFUxRddcDViQphATotf5zQTpMrkcDunrC7TMd5YK8Aid7d4wpNEo
X-Gm-Gg: AZFdTZcq0+Meb/RGP34M67kcZpyF5sEofR9864WOzo4htcMKVztfAE7Ro/Cq2mlgTIF
	zyV64YXOmT5xGqZAKVEnVonhSmghXfS3d1IxP7I5Bm0mu4lFdCWRpdKTB4ukArNvruFX3rGet1g
	KKzeuLGi0Re0VZ3HzhY6OLhKVMO+QVnsUn+ysmNOkdwE1DZbp1EfbltwpDaZYYhcCp64VM429sj
	7KNoQ/YeWUUydEdkyiKjPKXlozBf/tffgBbFs5LOuomYt4ulhjxG/8FUPkClGZb7kCZCBegd7Dd
	0UP7S4ePII41EgrGGuooWaAQlQpX13XA6A9Ym9lbOOREwaANOPTbGzGwqyLMGJkQAym+dZJ6/F0
	hczwAhi2lcvU6pIRcXi7nt3AbbWQJjs5tD+5/a32Gf0FV+jH78PpEKKRU+jlCO0fo6FuHeNHpS8
	2v0e1KSKTWMaC8UvH2b6r07ka9hlfz17GqSZC/sgz/XQstSxYRYs9liDSq6Z06xDw94gOtnMz3O
	57NaR9DzCPqWUcpBbL/mKZQT1IdG46ioRUA7x+hv6L1JZR6MsekTshFJudmy8pAaJoG0Ur78Syj
	gE9Nww99DRq2+Nincmrs/tV9W1L0tdXXXY91cJ6P8b7i6IesxlqC9GaAY45kF/5o8d/OaiAU9bh
	r9wEoNmr0WvjhuGzBuSALUHn9
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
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
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

