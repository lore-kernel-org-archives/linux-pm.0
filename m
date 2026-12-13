Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=FV0BFVqhhkXFQiqs124ofhIFOjwY12UdQ9if5caHwAbZDtH1BVpyBg1HfkMylmtJAFoO
	 0UM+VPF/5VBmpUkKxD3fOvxEsMKS4nNHcLhJVmmYJhEs5hj0U19oiqZ9QT5sdM1O2SZ/r
	 dj6mAtCTacrAd1pXSnOvhCTOXhsJfpDYRbowUF4K/+QngGnAF/B85mDbkaBofVTFXDSss
	 eK6BIUWIPFcqU4gFfUVKAtDGXwYwCM0b6CgrY7Zv7pSNMBruDGb2P6jveTGgZJUwJEg33
	 72tkZ5Ts8QMHqCNT6fJwrz19z3Kt7F6O6ktqI9meIQKkbLI+YjpclSfczupxxLI1WQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
	b=HJOc6gKEGjCq3jvEXQV0DcELvDIMxUQ9HslpLzi1FhWwQVMyBe7WIjdTnmy5w+q3x2mK
	 2ONpJ2X4AbfnQh8sqrc4maAI4FT6amUuoKQRMu7pKGY0R9Zaw9A+6Vua5KkF1ouV5CUko
	 zQGwrRv2ejJdRjtaXhJV7+sBmh0zEAoklWoYzBKj6n4HNcSAEJV2aDVyq3wo64RBv4J6e
	 CsYXSjYssqJH2q82C6PYfW0Jl6UToP2GoqfZ6wOp242YhWDkj4zhv2638sTSxqkVs9crk
	 Kd4nSuneI8RlI02GggsxFelRjLuZrHSwmrbbrc7VhOglWVlkvQinV2G2GXDowNVjuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDAD606A681
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDAD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1328854f8f.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=haw1jD6wwENSvzgKdIhA36/JLBFKjCaBQ4CAoW9UN1np7OsCQ3cI0zmHvAbqvh8+H2
         WjhKAWzYKkPLLaNjb2A9fdyXls4QtG/1P8Ne/CKNz127jdyEFzGG7E835EKZxmLfaKi+
         jKUydFW//AAqupYw/6i1wTZgn21bEx7+GzsC9UNBiNHl1dgkM3O2kOw4kOG+Vl93ynzt
         63zOFdytvn97xALfkIxWUcnSOPdOcG41PHwzbIxqP839ITkIxk1suc18oGihgSrdymDv
         jCepgWn2bwig6MicUraMGKeoaDdOLZFVAMU6GdfWoMbTzxPaA/KeC5A3QQ1Kos+KTeE4
         /feA==
X-Forwarded-Encrypted: i=1; AL+hErGu9IxESQdJEQ9iz0i8n/ElDIVpvq4dvuDX+wHjYtp6ZFoKYBUPA4xfxFqoUwAiDYGDy2CLo8ZJRw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ElA9cb+fX1pOydQIi9dq8eGzlGgNRyA6ic59reN7R33wopGml
	n1oBldNETzpyF1kbTYwdBoEy3XJZtu1JL9n9kHZcTzlQPj7NVkNRgWIL
X-Gm-Gg: AZFdTZdqpDRyJ+IlnAgie+c0NmOzPy7C3CClcSIwYroxIAByhzdFGF+9LA5uky5ilv1
	Ybh2lbEfDYvb6mjDY+ppM33mb8n5yvMOugq2Lixmv0D4k5sEWVIq9js3ZyJH+nBbWE5Y8dVv108
	ZS8dTUCxlheuz5IlI0RqYv7GxiTI3NQWkKM3GfZxUVFqAk4im9ppxADB1HyF53LuKBSZdpEd+LW
	vfrDoPJhmEqt0Y2ihctBx0Stdie9gCnd1u1ggIwE8rsuWvwaChj6kmnjp/fvBy1ZoPxhNjW3Cr1
	HlA7S1rL4W+yu1hNCXTe9LUI6hIPQEFB6dk5pn59vLO29pM+zpmQCiTZ1Bdj1k4BRlX9iNWB0wW
	PUaqW4RarqJLjJc4DEJqLNqUgVxgdgG8AWNRUldhDftuiSpsGzDRu3HUyFS6D7UAereJgypTlCB
	O62xmkE3KFUmE5baFupw4FLBWECneYUJPktDHzKCBn6ri7W326rxp6wjzZnsn1RXUndYIfUqSUM
	4DxVKLE62gngPKzUvu87s8wUGYoYlMta8RRa4dRBdgrBWTJPff01ZurXPbIeSEna9Nd0pheg6/u
	aT2fWFS1z/0d7nczuvgi7LZtWQbD+XT5fNeLZL//saw/Y2cdyjwO0nIExLeCAocBlZTWQZecFxu
	U7KKZ19uEkYYKQvZqfbRYYcCH
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

