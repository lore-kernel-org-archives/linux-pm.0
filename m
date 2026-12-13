Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156275;
	b=TQrhEimB3IlCvz/cUaHtElPaBjU8KvJZNf6ZHZri8kmIhpB9bHQ8jFenw4+AhwN57bVz
	 ux+qXNNOOBm6MQJngEa+BXw+Zr5w0ZjBtMvwarpMaBKcx0L1+G0ASNahNkbkS527vkapf
	 L/lOOQR0fybzMvvfavlQGs8kXwHsSXKpGEWc3OqbfLkA213cEJ+R637XHeK2imKbjy50x
	 JbqIXnPvu21y1EgjubtLPh2KmUX92Cc+NYV4cWhbEolJqtQ67LqUjrIl7dA4tlnsc0/40
	 KbBd6lyoL5uEPsJYSuAFwM2t4bPR0YTfosAEs0ag/3oCY5m03hjtWOmjOoiT+KuCk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156275;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
	b=gA/PqgvRCOGShK3iRAswvL8R81Fc90ebjKPc491omB0P9nM2mEiazgX27AgdJ3Z9uqRW
	 rPf8SoMEyaZOWyFhGAKmDawMqkiEEtxvl4qjw0kgzvDEVVAew8nLRuHhHVDZmLulFihoh
	 vb25Sb6I2dDnB09pMunhqjBHOaSjiKpi8/1jlyBaoyNt8NpRBDOu65zeVZ2O0I7jfP0TH
	 txlZ2Py0wDYuiOBgf81FkjLY2DcJGX/H5ONq93c9Mx7WxZ078WErJInGhVj9qaadZuRAH
	 qLUxfqpmZl/T5mjYkQgDV/YUzTCcAJzFzfyPTrXKDP6/iGzoLV/nONGzv7HrOp0/mLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B43860A3808
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B43860A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7772165e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=zafrUi7VmR2kLLOnwKIqGSYh9blswBz08gJCPW++4zudCqYyHl8gggJhf2K4tgYC8r
         H9pCxmpp6om6hIfKH55lgIdEkfB4aYYDhSOX4DMQ9ye+jw4S0IeDCPzDrCwnER0Y9BiL
         CEN5dBLuxXMqUeK3xr+MvraT2hO2mwheemO6XYDfSi9mxD9ssH5mZ7Rs174iPhMs+/8e
         e1StpC9WuvOi2BkDT/sKXyOJ3IIcTf1bVMX5CSBxrgQBF7zIK7uxgq7NfTMneGoBTLI6
         RzbrI5a/Cu5ZjVPozGfxtwkEcvaXqdPeCACeKwBlgrkWkZy8UYJFavgYrfEfXWqUwGjB
         L3Ag==
X-Forwarded-Encrypted: i=1; AL+hErEcTX3Z9M/gvMAQxaS4xnYJPKcgUch0WtOELmoSx0wI76H2TzdIgqKkGJZYgTznzOhjVpslyIJ1fA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9siG1yCvz4s5UjrByDjCkOcqLc4+Qq0qOKVXJcAuHykVSstvyf
	bXmxyyYks5eNlti//+6OARS++bqzX4P8yfR8noXEiSjHFgezVZuAa4hf
X-Gm-Gg: AZFdTZeVhZCBrvYl9QHbc70dzelnJb4YcawICA+yHDpZHVbFuA2VbgXzYLz1El6hGG8
	90EP9ob/DBAwvW9wSOaBOZTnZPNp5zIcTOHxpNIzaXu8oXsvB+3RgH19EAgzmqWJnxLPcWPHEBz
	sHrgHWQ+eJLjDiqtIiHpa8PEeptkB+Yp0ZTiWP7fEpjthyj+vGqipwAf0GECXHY3ZpSzJQX5NJK
	46h3SwrWexEQ/Fy04Un8PYiinaRu/vjhgmL0mciZnLlSoALNXVZyfXej0xrsMB+8vEwno0JFB1w
	weKulyJ04lgP04o+hOxQh8YC2uBvdAEX449F4V0lw36LpyemBtMIboLT2O66sKsdziHLlv8QF0K
	ncezVbfiU+jALXajHRtH95l5l2twpAmmp9ljmrrhS0vklr9MGH4PwtfHo87/PnSU1kbmNyNUTUU
	C8RESjnmkPF7h94TzbfvVQ+69D5EKWaLsNhOjn0Ah9vA2OaVBsefo3Tp3GjB5ZSJZCcP0ETSGLA
	bBjAQeqXIkYoJtwAMAWpFwdzlu7i/Gqaa0O3wjeuPmazDaZCBYvmTwxvxy+M/5WsdTYVR6uN4xM
	vuKypE/weADcLLxfjcG2rzT6ooeP1gb7lfgsbykFqsOy4h3isw26JGBR5ZDqMhAkSgIRpfNiKdh
	FBkxCRxZqe4F+z3p50SISrFADjEqQuICFkzhPh0x6PkbWxQ==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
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
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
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

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

