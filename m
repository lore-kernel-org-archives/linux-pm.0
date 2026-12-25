Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180976;
	b=0cGcSdqHhVIPUBEXv8YVE9XXH7PyD/Dp+5LFQEiLwIdA/ijcZwyD9u4yxABjE/0BwehO
	 7ApcnJ9qXyN9GgWFFLQbUsUvBEk9Q9sAAAt90W/BDnNmjAR8B5MaH9uacPlDoiyX3EDoj
	 BPpslZEar3WkH4mIiLPhDd/SkyTcDtTnusi8Z+CBGbt89N13x5jpaFh8sTtYlZCdjmIh0
	 E5UCokOjR2/OyYuKjo+YMfY5neJ0yBZO+T5FoTGGCwigpFdsjKEr8TqZA/R1n0+ux/Ip2
	 iDaP3pJap1mouwoVtnw1rT3GIcQ/7sP829rCCpUpuxbUhdK4+ewyfb1PdqbsqvFsRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
	b=ZktGxt25Oegga8f9xBRiyUm2s1HLsFn54UYlq+hbMcMgBLQHL3oglX/8+SM4mWItwqRQ
	 urfqiC79cnzmenOG0MEXR/J8QX+Xtmz5XoCAKvsDp/LV7XXyjjM1I551CJ2ILXWgKdM5w
	 O7OQgeOsNtP0Wfce7f51tijQcD4bpnH/eUMnuz7ubRq8okf2SkPC151gjJ9/5HXmjVYnF
	 +USWuiP94WXhtXf94nwVqdSssdDOWSOQUfaj+Dipzf1EwKi4ery+4jyWbNfjmSLuAtKsP
	 mE28BM4rV8phs2kFg2T4sbqvdEv9CnDGBSkPiAmUGbOOxIZcB++ekdebCQKgHS+yK9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XskLYMEO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F77606A31F
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 06:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XskLYMEO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so4215375eec.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 22:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180975; x=1798785775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
        b=XskLYMEORwY0UgQIJKxG7pI3Z4GEHEX8xKUH2N9OdWUXZN1muF/p5yhFCThwkNaUdN
         BtCvTKVYhmKbAKfQ5idN8uyc+DRln8i8V9cw6jZnppkrGER4NVxusFrWs0fuzrIND80Q
         onBcyOi+rQesB0Rh0TjDgwJswbV/Hzu6EfSW6O2s8OFpU5yOFkjbDI6QoxqBCLs0CmTR
         T64KCDdDJf81sny6ycrLoHcx7tonKtMSo//zn9Ofzvctaqzpwk53o2ly5wDHHgi+/23Z
         VHObBJ7ykOncFJT/i6izmmWseG7FmljW5YzX+B7PNxid80hDFIiobbdFtVxnMkaEQK+D
         ImtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180975; x=1798785775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
        b=mW1jVrP2keStXPHpQc/Sa2AlycAoK8igVwRefExiEyM6fs/hMWPdt9rFtlyzAEdJDL
         /7BDOhmckd40dstTCNfIwHP6xvPIxqcH77SgbTPaUn57omGlupulFDSwamSafhsGfrx4
         AM0ht5oSE5zIXzx1qYYpMDxMAwUXX82Z/ckZorsTLQ5VwqYxXjzPbd1j8yDRR5gNRV4q
         coB7j5PijvVIIvuINx98A2bvCX/YMLLvVDEPXOvZHP1ziWBtJ8DVuanQQr0eMTSMmr7P
         VRXLlE9yfx895zZgbwgcDbm6G7WLzUqNRxUlgAY8MkKa6pK4uhvuEdp7NN2rlAtnzVud
         I0MQ==
X-Forwarded-Encrypted: i=1; AL+hErF6NqedAFh+rVFGO3W5EC3NZIHMJ0JEBZX/+OtPzl/4yqXcO7MoKRTMlIMzjbKAfEEkpi1OhrC0Dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI0h9krqTyF4nCfvFukAiIOOjQSF/svgeDUQlXQ+EGYgE7VeuI
	FQ5ba+xEXQoIHkaNMzsy9z+/47yFRFOtdc9sDGtN5dy8yVlaIVs1wlVu
X-Gm-Gg: AZFdTZfPE58uO1lWWcPRk8SGExojCHCiWD+QB7A+nQ5YOvMpxcitYzrAQGkvvoPBKhi
	XqUOgkEZKrLjjqhp2gx9AdZzxd/6l55qPtvLS4BWJHJcyKVJzuRSy+gS8UTP/7XO1svnuiuKguh
	3G6OE/2r6jXI6EyykQMb/o75DRUOsczzbabhpgOGLqqj9geYPUg/EnKS8dETe3ZJX2bVJRr9jAC
	kZ1zYwFMvqwa2oEg5+sthPQEBODXOjgaSBcjcp+gDwp7QqCVXQjz9tVl/zBwhN6Dj+MqKAq8P27
	l7cHmivPg41hYigMHQDfRnuho4a1v9+JHMDAU9XXg+Nhwn88uVdTHIWoHF7Lw52uUCZFRiHI1pu
	qT5Hlzkeo/q60fJ8fL5CngnhRugN9jG/w7JMizR8W9dOvtLJ7pNBIlEDs1KhrMfKPPODAsclkXR
	48Sbfgruv5+IgaXBBisYRvBV/Y5AOtUFiSc3QvXbgzEk6GdFiPAHtPRbPtdgrCtjnfI09E5Yaa0
	L4mEg761OT4eDaRdbfRq/VsSfvEc/Pkz1XgzryKQA2IAkbZiIp0g6D1lALt3QNa1/2iJW+0XMiH
	AEDg4t5MbjALJIu2k8xpw8GWAxtulZsQb6xgM25o9zMVFRM=
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15134119eec.25.1798180974751;
        Thu, 24 Dec 2026 22:42:54 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm23124141eec.25.2026.12.24.22.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:42:54 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] thermal/drivers/imx91: resume device before devm clock teardown
Date: Fri, 25 Dec 2026 13:42:46 +0700
Message-Id: <20261225064246.147738-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

imx91_tmu_probe() enables tmu->clk with devm_clk_get_enabled(), while
imx91_tmu_runtime_suspend() disables and unprepares it. On unbind, the
device is runtime suspended before imx91_tmu_action_remove() and the
devm clock cleanup run, writing TMU registers with the clock off and
disabling an already-disabled clock.

Replace devm_pm_runtime_enable() with pm_runtime_enable() and a single
devm action that resumes the device, disables runtime PM, and then drops
the usage count with pm_runtime_put_noidle(), so the clock stays enabled
for the remaining devm teardown.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Hold the runtime PM reference across pm_runtime_disable() in a single
  devm action (replacing devm_pm_runtime_enable()) so teardown cannot
  re-suspend the device before clock cleanup (Sashiko review of v1).
- Link to v1: https://lore.kernel.org/r/20261224170934.1874273-1-congnt264@gmail.com

 drivers/thermal/imx91_thermal.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..834f4cc739e7 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -172,6 +172,19 @@ static void imx91_tmu_action_remove(void *data)
 	imx91_tmu_enable(tmu, false);
 }
 
+static void imx91_tmu_pm_runtime_disable(void *data)
+{
+	struct device *dev = data;
+	int ret;
+
+	ret = pm_runtime_get_sync(dev);
+	if (ret < 0)
+		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_disable(dev);
+	pm_runtime_put_noidle(dev);
+}
+
 static irqreturn_t imx91_tmu_alarm_irq(int irq, void *data)
 {
 	struct imx91_tmu *tmu = data;
@@ -311,7 +324,8 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 
 	pm_runtime_set_active(dev);
 	pm_runtime_get_noresume(dev);
-	ret = devm_pm_runtime_enable(dev);
+	pm_runtime_enable(dev);
+	ret = devm_add_action_or_reset(dev, imx91_tmu_pm_runtime_disable, dev);
 	if (ret)
 		return ret;
 
-- 
2.25.1

