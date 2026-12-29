Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565563;
	b=yF7gMH90/y81rLIRoOalUR1fk2ev1bPUlHuKXnWHmROWvz1YqAA6nWDHGYwq+UZ+i3Ab
	 jR8wWetVYiim2E8TnHBJe678y1M7QT2qrm3CpMuFdm/uYzIvQermQ1m//BJYTQDq+U/iZ
	 J3uCE4udBxHQC/vRbPTSFMIQXtF06CdwJvN6r3nrAaZ0aAswA9XVY5e2vGgupmRltQczf
	 GLScG6xCkfOQXQwU9RulXJAd2Fx0oeNWAd+k8hu5X1K9wzhUS3aBJMEAVRcQiX0OlgUww
	 n9q+4mXCkPK5yDv3M/ql49LPMIUcxFWGSSiGMwKkvBqOJrEngVNZO3OHf6cSMKwK0Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
	b=frdMTn8uBN57JmtWyOEI+TYw8sdvULnKbZC4KHqFxKPvpB/JsHauwjt23PxVJvJMDjHU
	 lFKoN/cfvtohK0c9RZ8M41uoRbJ1yFHFcn7sTKtks7WoR60qSM+N/6Cmcj1EaXOg4aqtG
	 ESZVEJQL8QRScV7hYHdUBD7vzJVZDLTl8nJt9D3XIBDZ/HRONdxqcZNFcvdPRUNkZGxQF
	 blO+gVZlEcE4Ltj9JZ9AWEKD0jN7PvEBUZKqhs8fUXbLBRy9an4gZgBf0FPHJhlzHBfpC
	 dRmtW+pBpaZR8LuAoRKiQbbcrUbxGGZnX/6vxLuBMe4+My8Uh+Vs2anoK9Gx7vWVhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="XFT/bwiV";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5146C606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5146C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XFT/bwiV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efce28383aso3906594f8f.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565562; x=1799170362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=XFT/bwiVY9oWwtDLQu/8ktQvFaHgtmphQ+dotRqzDa2+35kUl3W2bC9MNhsYKpgHPA
         9FRavU32sIRVeZ7PcB4/Y0BQ53/qGIYqi7K/ikMX+P43R0zB6EOKnbgl4Z3YA96IzbHY
         hrJypretFUbb6Xy+SZG5764MFkvEzphn4g1fA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565562; x=1799170362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=OMs4MRy2kQ5XGiNmxeNC9AuZriOKSXnW79U1pXlclPgFMUBnH4gwhhpQ9o+P38Ncck
         ONZplLos7YhhwfeoJUdddzsKRuqBfpDLkpt84sHcuPwpDQQQJxTx2/GqB2H0+T17mIyq
         4B1ev7T2lH2pxHhpODgigJ+pyxb397WpCI0svPh+AVSKXrBopMPXAgXB7K4BW/PPG7hn
         xquawHuHzNda9BDoRvhB8ZJHMIAMTWn+LiYj+KRyiSC149Ie2QlppOzmjJZxrcXBfRho
         xChMXYHEWMUPOo8TbfzN8k7hKWzqIS/9J/+py+fojTpzhWPa4geYBZQyUpPXMqOWTMAQ
         5yoA==
X-Forwarded-Encrypted: i=1; AL+hErEpQGAkfgUCA5lpRhsISXPnyKTcdClE7nsCO0EVRxmhriX2E+8kejt1wfrlpR8ZDUqy7ShkfUdp2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5GC1i/Dli+Pn8bb/C/ppjv9RiCcqe3mKEJqiU5Qqrs07Sat1X
	6WgfhU4PTvW1PHDrpQ9YOBZR5mCPivlYamMeISKz3O01ZmN82Mo1ULgWXLwoyse33/U=
X-Gm-Gg: AZFdTZfcmUm4MlPFg7w5xmv+1chwlFBqcZ9auN5rlZKznCa7Kez7q6E3lmmbvz98Gdn
	Dxe4d/OiMgaoOO4j/MTlu3hUcbe5ruzfiBNvybexxzoG69kXGIcRGA2/bDMozHb86CCIk3TRJqR
	P0KitXZr/eEmlm5W+N6XhClCzU3wLfIGxNDuFes06GjrmeUiDSpc63NMLZ154OpO8IdQfS9lblh
	aCiswGt0tmT1b81uCydFfMx3a7N9jCF+Ql8xT54OvzwObe2oo60IPhlcRrn1cwmwU6Zeyy8zewW
	4y7wh6eZDZegwT5YOwBy9heEzCahzeloO21bUStZ2ktMYrPD5x/2snhC52hhuPZq/Hy8LeBDHek
	VB4lAnQCrPxqaNPrX7B8Nzv7AYdWZhxFlm0SlKC745Pbhx6iKDA0bZgTrckPl1kH2Jw3+aspsfo
	mFjXayB6Ws3jsnu187P87ZlgGG8zc2NzOSdA9RSfqb7vaj8iTsykD856Hkzo5c46XvlLMtrbzoW
	LIXo2PypC9sX3t5QmjSnsouJyJYzfVe5/U49xg9e6Sg1KSuHtmaEJHPWnRe0ru83Tv59bXHDxpA
	4h1EkGUMWtVsrG/YlFdKi070wsW9ACHPiE/UJfhkBtl+fHxB0Z+9sciQ6D6VQrYjBRoXW0k6YDQ
	4SSAQ1A28QuUEp8Dep3pZFfv6aGQStUyuf1IH6U2mZtWCO1q9FMHjRbMRWvgETxoJ9wCCaiu31k
	HLidyXB7MCXjjAQRYHm4ADZQMgM5odDL3gDPjNLN2yMJ3Z
X-Received: by 2002:a05:6000:2886:b0:4f1:68df:c7f6 with SMTP id ffacd0b85a97d-4f168dfc962mr12330511f8f.57.1798565561699;
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Vitor Soares <vitor.soares@toradex.com>,
	Yiwei Lin <s921975628@gmail.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/2] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 18:32:32 +0100
Message-ID: <20261229173236.457952-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
References: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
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

The domains left on by the bootloader are detected only on the i.MX8MN
DISP blk-ctrl. Enable the detection on the i.MX8MP MEDIA blk-ctrl too,
so that the display pipeline set up by U-Boot to show a splash screen
is no longer reset.

SFT_RSTN does not reset to 0 on this blk-ctrl, but CLK_EN does, so a
domain left on can still be told from one that is off. Reword the
comment of the flag, which only covered the i.MX8MN.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam i.Core MX8M Plus FE C.TOUCH 2.0, with the LVDS
display left on by U-Boot and with a U-Boot that does not use it.

(no changes since v1)

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index e1990adb05a1..2b8ec35e3264 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -89,7 +89,7 @@ struct imx8m_blk_ctrl_domain {
 
 struct imx8m_blk_ctrl_data {
 	int max_reg;
-	/* SFT_RSTN and CLK_EN reset to 0, so a domain left on can be detected */
+	/* SFT_RSTN and CLK_EN tell if a domain was left on by the bootloader */
 	bool boot_state_readable;
 	notifier_fn_t power_notifier_fn;
 	const struct imx8m_blk_ctrl_domain_data *domains;
@@ -1012,6 +1012,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
 static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data = {
 	.max_reg = 0x138,
+	.boot_state_readable = true,
 	.power_notifier_fn = imx8mp_media_power_notifier,
 	.domains = imx8mp_media_blk_ctl_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

