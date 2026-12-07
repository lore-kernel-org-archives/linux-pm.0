Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663983;
	b=Ks5HXHTNhn6XjVGpjsjswUjkA7of9s8kOTSf8Uen2uQThOt3BIWMHzuB+1rHgHaNXMAA
	 y4ylhSBScTgGNvPl6RL9H60Sjo+ccx0ATTgXpb8FsFDjKLEDYE/aSI6IfSY/X4bPAV+X3
	 ImINBabcxIlx1+rJNZeS+9CsAZn0cjOFonBQF6XmTBtl6fd6NnFPWL/oYlcw8UWA6gGlp
	 lC0AtpACmOFmtx/KGfyhJ6IvFJsAHO/wWSy/Vj2DD9eQvOtSluBZnrgnmr7srgcnnn/qP
	 EKZ4d/MiIEl7P6tVFZXuYOaoh5F8TxibNwF5vV/R6CgdG6MFboKHxfteIs0ID/WMM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
	b=obmeGZskHP7weO0Wb5px1lY69ybg0JpcLYZxfiSxauC8CqxA15NXFmObbiIhTZhUWMyV
	 zghtfV1ivDzr5KAQkNtzjS/FqqixgkYATuC5oKzQnY4tIPDePRcgkfhIceG0XKggF71lU
	 3hVbiqvmLFLtjH8hSXWDpL4MYEjFMZP3Qx2eLszQV+T2S2fptl+By2jup83XSf2Suxa5J
	 RsM06Xs7yBbl6V8J53W8nqvsOEtnSMh9Cg2VITbxVk0OWVU4vNlPP7R3R2dGKnvutcTx2
	 yx6jtqFfUcfdMCD2DYPQR8q80XzaUbLUfDVo3W9r24i5bc9SLG8XlLZZTOJe/9EGidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+WzZswi;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBB3606A33D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBB3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+WzZswi
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1941440a91.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663982; x=1797268782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=J+WzZswiLi852HJj2Lxz8IRteLkOGjcuyzOl/DBbgyUiJeUobv/9I9y1ja5E9y/jLL
         XNGqW8DpKo2+OGXOiQ+VI/xWnR6PKLb0kGEBccHSbH/K8TxPH5VFe9bWuHYVi7dJgVDd
         n5Zb80opO7KG3FLL+qj895+6Q+sYBublV1s55B0HoG5vY9kob2bNyzNPn1Hs6gq1Grbs
         w5Ec9AzbReNxdrvsfRI3O1sE7RmouWHs2JKxw6y12bPGccisWBn0p8OcYxRDv60/biZl
         u+Fv85rn1FRGPBLnlZhcqzaT+v4oYGf3weiKfRIGiZDT8z1imoT4WiWa+YXSGYlhvJlc
         YPdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663982; x=1797268782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=gssyCmG88yf975QQCOjuSt5rTSJli3sdvOSLpO4/HO8XEEj0GgbqV6jJLWxE4OnyfX
         ExFXkf98krefPnGchXZe5/r68OlDwdxudJ8z0UnpMBhQiIj1lE3ZKIat/HTUzAknKrGn
         Lgnqo2lf3IWkqeCZwVtYr45zExnPu4uE9Pzr3YUslHyWar06gwxcwXWsbXk+ventEc+T
         iGDwRqqmszOogH1my+coTDuCPWbQsONWWbxo32A3vnjPLfZOZIV3E1Z1ArVXDRp/xwi/
         BvCtDYvAiVBdfkf10HtJko23bijDXG3hDROujNLvDsCa/tQGN0tJ5RHmG+//pB4bfq7/
         o9rQ==
X-Gm-Message-State: AB4q+uGuS+1t5+q4/GfjHfp+RUDQLwMnXzbVoEBtqjwZ9q2W69oQUg1F
	HxlWxtr4mvbcKGXUbzEANo7L7Qyg9NtrljOtunQUL9tXBKOMqIKb0Yes
X-Gm-Gg: AZFdTZflyGdR0snDYoBKceA0PZpF9+Roekb4x+ovPmFFVf31J27cFJCzOjbDCnyrgqC
	B+0j9GpHbMg3zcqP4NZpb2Noado6uRNEdQeTJO3QiovY7gCdlGyHtXofcNusUsqQgjCOuP4Gi36
	tNJredHcHVmFVESktAsKFf+TTBOO0FCbwg6zQ/TRktsXTSV1nFqCbuSfxVBkEeU46F/hWlTb/az
	Huqio+afOBdy2W2eHPgnFa1X0LJxurS79+c62zJH+oqFWklKuru8xQ09/atyjfFRddhmlaSnRhl
	ngicC5SB49b9QMF666FLh0vv3muQpq4osF52uI5jJ1vCOGPzA+1PhVb51viS4gVq7UTAQpBIiME
	QCPj6M4L3JJPhn2nbZPYnKudeBEIIAiTqgEEkCLuDEM5Pk+aVI5go0C4xeQ7knpaI4RBNPNbKlj
	nNXnc8HlTQ87kSR0faQ8QiX1AxMv8CLf2WhGWiWCYFQlbReE4ezmqvOgBXVlsacO3LP9zDdpmMx
	4jzs6nSAOb8yAzRMm2FHkQJdrj75BL2cqi9HxQZz4cXRoMIqPZjceCzaroLJfcaPqwZYzaI0Vq1
	Evph7KZaVwh9+O5PdoGhry8pXEpY3Lz3lJM4h6XgTXoFtsdRMR5AwMIDsYX+SLvhWW0Ez5/Pqci
	kCpjbLZcPePBbEs3YMGpomvOuqzmu4/sws496aqO1t5oHVtzBtZxmbPRKJVWWkNGW
X-Received: by 2002:a17:90b:4c81:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b5e0567a58mr10005736a91.3.1796663982358;
        Mon, 07 Dec 2026 09:19:42 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm141872a91.12.2026.12.07.09.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:41 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:19:26 +0800
Message-Id: <20261207171927.59379-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 9df933a7a2380..1d93bd6a62a01 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_domain *genpd)
 		regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
 
 	/* power up upstream GPC domain */
-	ret = pm_runtime_get_sync(domain->power_dev);
+	ret = pm_runtime_resume_and_get(domain->power_dev);
 	if (ret < 0) {
 		dev_err(bc->dev, "failed to power up peripheral domain\n");
 		goto clk_disable;
-- 
2.34.1

