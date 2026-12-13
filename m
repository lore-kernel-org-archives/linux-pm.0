Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=Kt+OTrdZ1T4M5FcFvpUk0RMUpWGIXBcc/WyD2Q4Zliy6e2UkrzaO9WGQtHw60S97Y/Tz
	 RZ14SGEjDcUJNFyjbxhXuC/nA0qoDnr2JuXMyvPmHF3l+QUlZuydeX9qwB4wJrrkH8uBc
	 mU0dCw8MXfnr0qMnwt7lvgcIj99AdWlL327Mgg3M6NhNb6ZWX1XI4sxoh+9JN30rbDogK
	 XwwgUSOBS/3vrqlKKeR4ag4lOFQN6znU3+Vo4r0V3EK0XIjNvUot5r62Hc7EBKe0fa3Ba
	 d+cawxErsWwGDMwd9gAKOGb9bEuE5ExNFwgpTavvf4tc8hOjYzqRUp3CN2SS1mSR2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
	b=5e0algJD//IZe/lA1b+MlN33kzOFA3/6O1EHkNzHRRXswCpQnCliMSOC8gUh1UhaxJoO
	 wbx8aXp0zSJ9X81kE75uVRTyqQUmF0z808gNhyqgTsH/yK0k9SKdWOAppLD8q0ANfYG1u
	 iwc5rKJ9mcPv5BYIfNeM6pvmQfaxuYsAkZk9ZqaCh/ArcdXWoUyIx95Iwoq6acJgciYCJ
	 4RWbcscTt2FilgYuxm62ev4Ey8GbiZUJELCLu/f/UmaBFf9/rhZrKGleog/1Ri9p/VGvR
	 FYlMykVsmxkZPo661I1I2rC7eS08tkiXaTyLvYiAy8bu27dHFAiO4do9ysrMaD8PHeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711DB60A262E
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711DB60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7773215e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=zbN2ac8UeIuzFWxgK3YuCicGFwyVpfWNVdShnmpbrVj47hBoAOc7Pw8Zn+uklWsQJu
         lK1QFw/CVX9Q4NHetRSGM8Z067f35Tw3miYeXs7ojsiIfP+5l4LxOEmg9bgm0YTzTx2G
         mlaVPT9d+DFuiVYDRvMi9nwafTDajrQb/z/g7Djs6sZ+TqyTgTZv2jENt/FZTMYz3gdj
         dz6PPSkDK+411Y4cJJF4v8ra0jGmmhlZ4OJ4YWyHnhHjPtfTZiN8mO5jGPV579/vXEEq
         8af5wBE+E0eY/F9FtkWEHP6L/LXn0DvmjP/G/DQFvH9zqPpImkNgIDVbDztOU5CGlqta
         mvEQ==
X-Forwarded-Encrypted: i=1; AL+hErHG/d7Pkmaoa1AdG2SEtCUnoO2pZ0smeImWns9MOr5JWzA+V2o+Sn99fAw6EpSqHdI6Msyru2MAjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sr7PiafWJW3OWJr1wI2/OXClGFxGK/Pz7mOvLKyg73BcfmD4s
	iSaWoCrBKSy9UTtjXJ0envkNZpVsXuqEuD03zEwTj/Au9FNaWwWhTXZy
X-Gm-Gg: AZFdTZe5Bix3a7DGvKuDC6a9H1CpJVxmlDWaHvfEp1xNauswSBJFzA3aukogevcXbnV
	godgowxyYnH4fxPOTUHepuRSqs5lDi3nL8Lmf9+xCwFDJsDid5BIN+CN4NMvzmqhVMwN1pEq0/H
	n5pZ6DlkdIw55VPJVII0Vth3Us2jm0hzPBPjzSwlrkIefqDj22JV/eszDkhhxsqxjh0i4BEU+eT
	in7PQfKdJY+A7WWS8zJxPYKfF4pSHhOiEu+pgITwia7GxvYDDD17qNKsWbVeU49jdvcZSTbNzpW
	Zub4vmNsb0cEYq4cIXkwTPi/AjhITadO4KE2DSX37w4V2ktp8HI3PMa14Xk9XprsOwglozeu/BB
	dTFhgNjGXVAgjnSfamy989d5S7tFk86f6Wu6lOyMdjuR/vLyLeTB08KD3WVVCFivXs6Pqee9KTK
	qPPg0iHkqtoXS4EXRZMdRW+COSuojwH6UXT1GaDLOgnrFpyc3bO3Q9zA2rwDaiQRF459wwTXp8l
	c1tMYHrKa2Ups0i3O7SnWL8I8rmaydgaBZaG45+75nLtLvxpx0+9yPebgNSn8gn7EMtwJ1bdTH7
	RFXqPmRiNSoE7GjINmmH9cOnGcp2r2a6WuRTXPa8QMi10lw9R1EXJTjMNRAUWy54SESWOUwX3zD
	6OUgsEGL8saQobclYM++/cVCg
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

