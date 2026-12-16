Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=quTbwZCG3WeCaBSrEx2vAhcNGQ6oluuzo0ziwBCKCcZEtbZ/heTeYD6osaj/Uv1tSg33
	 b6peYy2j3K2zbLRtlv/6pNMDZtlo3R7NMViX7ExAkKy5zClnF5f73itOqtuwcu5y9U+c3
	 qh2UdBl8czM0/NI9Cj+pIYeERmxzjqJyf4gma+quNnRgMSmKLrX5AZD7sq8MeJnVv8V5l
	 vNt38VYHEV6nxmsb+dUCLI2WUkziVI/wfP2fHy+xS1i9+l93FSK69Lz4AMcA/T7iN+lCw
	 mPHtEPslOhSrxc/Om0vpmRuna0/Xof9ZexvMp399nfRW41sxe2sYjd2WBEpg5lLS4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
	b=EzNZjj8xRep9XKnSZX7sf2v06mPZAA6WkDYgTOttqOdHFuhN5nFxI62vdAUq4hnFkr4G
	 0kwW92qNLjHUsSku/pceslINPJqanz/erU6SB/RFzPDGLDNw9tmTvmde67HBb7WLaxup4
	 NiTgBmrd3mdOAyhLxJgDsHkv/lkeBKiw/YKZOPZcHhrdkztOmQ1f5Oe3luKfH/29a4yG8
	 o4EQtxz6Lu85PTSOkZ7rME0uTGx/pc4MozoRB5mr/luwFE2JSc/10TxMUzIOC8pK7vg38
	 TpavbyQ6XUJ0Mgw/8/epLwgU9Xg/oNla8aDj8My41lzd0oG7KmpjW80pMNRb1A2iuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F35606A32E
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F35606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso123175f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=D08aLm3vix7rLauu1dexk45RpHv+2x9q+OgGlwXizHcq5xp7Hdi9H9zJTQ2ZPhEA54
         EaB9Iz61C8VrqDQRJD31tHdlSlSoaNw93mWGgL9pQas8Fid0bfu1WEZIcyATTn6BOQBw
         vCwR1dgKH4xw/Wu+PpGNnoCKpqOxpDwG1j6TJScqx6yqMRzqm/PxNVLv/j9d3xYRwetF
         xG9RFN/eEqsLknBzwFfi/upcZEsud8jiDsuZyvazBiBxbPF8zegJWVt00KGohkFyAhMm
         h6CWjPtimJFzflsFLFAwCoVHZWfyTJ24RT0pSzHyrfZhmrQWt7aq/Lg3OSOVij+Do/zx
         Otgw==
X-Forwarded-Encrypted: i=1; AL+hErF6Q4lHgHX5Op49qKF4/ltikkge2OT/ZdhRGqtnDaWMxftb0UWa/DAoNznpsKebiXOkjE2Mm+em9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uExhnWXdz/zJhoA0Zp6TtFUqDGQTZ8c+4zK9lfYwF1WYTDAIS81
	8xljLnG5rydUlvkwXY3hzyejEIrShfjCRZcLJxKh1lUaFGt+pks3Eorc
X-Gm-Gg: AZFdTZfGmBbWDWveiVGw0dROx3+A2Wo3ck2ILqtOJkDnUUuvhoj72bMaP/EAodUX2UM
	urDO8IevE7Wo8diZuGLT6vMu6H91/vnItvl8ojWn6Abpz27lJjp5Gjh0Ey7cmyKTpfTIyzh8boB
	Py3bNmeEF3O4zxt6gEww3ao+VuWGDXApTzbZ2y/3hA7ycdQTHz3CKKZ21Smnj1BxTMcS0jdUzdE
	zgujAnnWOBeCYMOiW+Qs+4Jj/h3qqmtvmEN7ScM6q1kR6quuUwStWo+ir4/RX6Mb4ucxT+90ShB
	hwTM8XXTJW19KWsUA2RdHoqCfN0MoElnLTSTcdF9TB6UH8vOH0SKBMn+5AGwCL4dSu08rOuyLh5
	iD+IT2babGw9mAEnElj5xVDyQ6yaKoFbV5JykCxD1kUXJiIGph7ur/I8goxMFJJMFchbDRNL1Al
	V12nDcsVryYQ8urlA5axrTxmIipNC3tQakuol+xE0pZXmQTB6KsCW4akercLXKrHRvZ0zKmaCNd
	VjYdp22HRWhnB7pa0ttJPfZbj3gnhFnVWS0mfT3yPV6h2K7tXgNVIS3KP6yvRR17hruxv/0LhoA
	fwM0BjKjjgH2JsrY/dHxuDnGhCcC9ONL3JMZg1JR7J2l49yPKw66DnqaeLSkLiFuRiktnPpkXRf
	2ineMjrm6EjYwaM0o909PXLhOt7cCC22hftQ1Z7hhnIK0Ow==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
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
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
