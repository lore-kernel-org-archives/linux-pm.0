Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980769;
	b=GqMvv93An4LsccaS9NycucF3TPLGINy0zuxsG1/Xn5ZiHGqn+CZqfuWgf5zv4E9yhJJj
	 sd89WHXMz0rmvUTEjEgg7GyxWdWFwe6WxIsATsAkUHO5iylZw8cx1aHVnIwpRrC8A6rg4
	 Uw12pf+Bph7I/VtZRtn0qM1uHSqshmmzax87JKMSPkkbbJIDToFE62fXHrs0qD1e/F6Re
	 fyjXpVQJ4LXk5wLB+79nCwaKUdPOib7bSf6c4NXN1iTybU+2v83L7Np0zCadZaLiC1rYz
	 JUDmWVod5s0ssAdETKGM8de1cw7wsmujdkpfIs2m6Zs50Y2sS06Z1bl/Fo+QwgRzlwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
	b=TeyMdPo2Ae0v1uuxwyg+n64+uVbI1UXVzgmjDBx/St0ZJqMRAbwouMqkRRNqZ2jlvFwF
	 KpSzs2GjzuPCepm19MTRe5gJsD+q7c/t1OIMrUjfru1cE3n1YixGGq+fsJ5lDocfaN6xu
	 PLvyFEJZWjLB0/hP9Isqmg1Q6eBr2r4MzbpNP51hUTpRjd4DNo1WTWmxGyp6vYWs3lFpT
	 bGJeZEpOSkSwpGne0DiUY31SaNdOJ+mx2KVCnfqHKaGXdZejHmn9iebty3tCuAjsVRM1t
	 ZevvrXAMJhWcfuAyKafYpplmrU5fF22UKkSoqMdLAHMOvUwaLGtM2z+6osA7XU//lPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRNuzzH;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E839A606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E839A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRNuzzH
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3acd239776cso83339661fa.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980767; x=1796585567; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=MSRNuzzH5Z12uzwBVCmGHmj0ao/X4I66rDrbWK6EY9lZL0WmrSWB5YUIrjZquvcTHB
         ZOgDuPI75VayvUn0rgwp5Dbk+Plo7I6Fi9BIj+VqEs2I4Dc3qnQF/3O/i+k6JxZUgMpt
         jwNrGltBf21Xt8Wx0WELtCK6afvILPn0sgbkszMUQwr86sfxrPNDI6kbmWVLgKTxaJ1R
         DRM3nZEPJQPv5ENh5j4s+mSL8ZCmH+yycadzpkWR7Ft6TjMTivRTcMDZCWpRW6GMgXAC
         qSXG6c4j3ktlDTAp6I6qxAZ6IhBxxulNltg5ke5nIRT9Kc+2E4Kc7vaFMPYwREHE1fxi
         0CKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980767; x=1796585567;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=LqS4+H7ciYsMrf5d7cMiR1Pnrkf0yG5XBm9D4eyq3ahldw39aUEiwH+gOboNdFjaOE
         La1kPNsFPBrbeH5XUFj05w0LSKDDBO8dEEF960MPfwUYFr7ndQPJ5reVvXquCwdSC4EY
         1AGTK4pM/PcpKMxhK1h/PN1P7Bqm0dyjKyqHB0/tXniH90WmnNw+5n7XFILgB5EOxhlR
         60QolXzFV5bE7VsaJlhjYAtlwy4jmX2ZdIgN+KcT03uhcynZAiCjicta4SvCkSY6NCyN
         dWkc0r/Qb6gosDrL8Af2F/ttnbEs3+J4t2cwkawMJY/7zuWJ3eXh0EU1I70wdB0C9Lme
         gnQA==
X-Gm-Message-State: APuU4Z/3/CnP9gww2wplaoF7NZIbtdacd1iyxsOvdV8Bi1dL+udYYrkk
	zt8ZojHolNwujEByTIOVlu2HGbcbnOm9X95GLhVc5O0dlfrjNtfnpFHULI+6/Zwn
X-Gm-Gg: AZFdTZe6nM58gg9wdU0Wttf2JbXj1n4qTfa4c4+ai8s6149Z+Ud1gPLU01OQAnEFj87
	NezXy6RqAO4jkbVtiKzxrY3aww14nvIMKdcygy+emFfbJ8q81oeudQi3o/011HnMDuJns+8toA5
	47XWxEJ4s6pxzEZCw+6wB+SF4hDWmV920QaE+XONUHDZB6sIAGt07CUvVp18b4ccx+uRqoFwcbI
	HgERh//n/7bAbio6sR88IrKbsT8Iho4o/zdXXK+B2l8ijBihKkZRCu0kMDR2guI/UDj/KJ/W+tC
	ATH0Mo6i0NplUOnppKzE5+/LXnErrA7NT6rsGaDsc2g8Ynt3Qq0vLTIAbfhw3ds43ng7GfE1Zso
	28n2G2TMJ3PZT+R6pVUhgKdHzWuC5flP8z/4f6cegi81fUumpoj+C9zk8brBQS/07QVrjTd+r3s
	kzETcMvEqU3BJV3PTYUhYUmBIK4mIimmg5oF4tMaoZ/bmi82dx1Qp/EDN9fW8N4wRjnusfC3UPj
	S4YVkhCkyqrkIMJGWV77qCMic58Lu3N0hQ4jF9devVw8wVYl8bo40oMHvccDRZOj/itHdawRuFR
	Fd5EJ0dGTU6/dHWxLcXd/MeSt7GDuA==
X-Received: by 2002:a05:6512:3983:b0:5c1:5704:e088 with SMTP id 2adb3069b0e04-5c1bc80e60dmr9769204e87.47.1795980766927;
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The MT8196 variant can fail to prepare the EB clock if its provider is
removed after lookup and no managed device link serializes removal
with probe. mtk_mfg_mt8196_init() ignores the error and reads the
revision register without acquiring a clock reference. If the read
returns, the unmatched release can trigger the clock framework's
already-disabled and already-unprepared warnings when the respective
counts are zero. Variant initialization then reports success.

Return the clock error before reading the revision register. The
existing dev_err_probe() path reports and propagates the error. After
a successful clock enable, release the temporary clock reference after the
read.

Static review verified the error
and success paths, and the driver object built with arm64 defconfig.
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 093f8fac2a2cd..a52e71b3912af 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_regulators[] = {
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;
-- 
2.34.1
