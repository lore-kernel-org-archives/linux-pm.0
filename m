Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737269;
	b=qHlY+9Iuf3ZhS0GTHhZUnrWguzyYLYh2HUb8j3dU88W6iURfQyShNQ3AtznJVn1RYFDg
	 A9ymyitM6C/CrfgzROWfPy/NZw3pMQhZn0JDspIW14yN+1SaxvzD6m2BwZwQ9eOoT8UTh
	 C8iR/40SAAz2zrVGjYASHgpx62OsMi0Hhh2loeasacZSfLgiFZVxJqPTRLnmT8On9Jjos
	 qFC1dhvn2Cp6QY8Fp+Qs98CsH+/mRx4XsvD8qF80csMTVaRXKzAy+Oa78sWTFL+mbVBtz
	 vggm0UXH9IQ1Qf8gJXOHh5l7Q9npHbWEyx0glzflf/a69hFERq4ipFaDRfxjx9QRXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vDIOkTUTf417UJcuxLw0E82u7/eanfdzUzjzhJndEU8=;
	b=C1zoNoQZvEbM83b5y6KipnwbXSrua5Vrp90LEiXlhIFc527FEKHxyY4ImquTWsB80IA2
	 CrOYKeo95LAAL/rJ+wejSPApfqd+iGWHD+FyCQL/BPJNsCC1x4Xah3UNiITQaXbAsDMhA
	 Q4I71iVYr88AmBQKT5MwGs0WU+jjX28vlh8f+RzEd66hP4sphM2DwC4kvNC91wt+/Cu5C
	 gnbskTrP3u0dtTR+z+qhuM4ALzBUQDXA9TLrVQXkjjrmiUyoJ/Z2yL8ayTMQWsgD66nfi
	 JRAmWnGRCkhVvd2Oupo8q81SNEYRANkgewXKhP6ZMY5qGQq+kwqVssypzXYXi5r335w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmHMpu5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD40606A31D;
	Tue,  8 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmHMpu5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DEA1F0092B;
	Tue,  8 Dec 2026 13:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737269;
	bh=vDIOkTUTf417UJcuxLw0E82u7/eanfdzUzjzhJndEU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nmHMpu5n0uRNP77Av6a8fKv6Sbg2vkIhBJg90qwQ1cBUJeWobfLT9IqcgL0E1a14l
	 J+jWk7o8cyK5A6ddS90wy8hc9rxUCQo8FDxOkQJTtFXW38i0rW3iuvOJj/coyZXHMC
	 Mmhiw9xqrTeXlv1UcG+BlUAZXPnV23JDvFfpEzOxPaIqu3yHysBGIXuaZg0dSah8zw
	 i2jV3zo0u9/BvmiXkOHuRuvljIn6TFKNpApL66G/dovxQsW1NzU7u6whrtV9maUksn
	 Ad6r8tVmLjizuIfdRPxzo675JQB87LtMQJMpBxlqYFG5x9iyuj9uB2aobW/NRy33iV
	 Cc8fcwqNOTOhQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Muzaffer Kadir <muzafferkadir@mainlining.org>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 4/7] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Tue,  8 Dec 2026 13:39:05 +0000
Message-ID: <20261208134006.225299-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208134006.225299-1-lee@kernel.org>
References: <20261208134006.225299-1-lee@kernel.org>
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

The TSENS ops init callbacks (init_common and the per-SoC init helpers)
are annotated with __init even though they are stored in const struct
tsens_ops tables and invoked from non-__init tsens_probe().  When built
into the kernel, deferred probe or driver rebind after free_initmem()
jumps into freed init text.

Remove __init from all nine init callbacks.

Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
Closes: https://sashiko.dev/#/bug/linux-efcbd818-b857-4c2b-831f-3fe62a3050ee
Cc: stable@vger.kernel.org
Tested-by: Julius Bairaktaris <julius@bairaktaris.de> # IPQ8074, backported to 7.3
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Tested-by tag from Julius Bairaktaris

 drivers/thermal/qcom/tsens-v0_1.c | 8 ++++----
 drivers/thermal/qcom/tsens-v1.c   | 6 +++---
 drivers/thermal/qcom/tsens-v2.c   | 2 +-
 drivers/thermal/qcom/tsens.c      | 2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
index 468da9e513e2..bcd3c0bf49dd 100644
--- a/drivers/thermal/qcom/tsens-v0_1.c
+++ b/drivers/thermal/qcom/tsens-v0_1.c
@@ -207,7 +207,7 @@ static int calibrate_8974(struct tsens_priv *priv)
 	return 0;
 }
 
-static int __init init_8226(struct tsens_priv *priv)
+static int init_8226(struct tsens_priv *priv)
 {
 	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };
 
@@ -217,7 +217,7 @@ static int __init init_8226(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8909(struct tsens_priv *priv)
+static int init_8909(struct tsens_priv *priv)
 {
 	static const int p1_offsets[] = { 0, -10, 0, -9, -8 };
 	static const int p2_offsets[] = { 0, -6, 0, -9, -10 };
@@ -233,7 +233,7 @@ static int __init init_8909(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8939(struct tsens_priv *priv)
+static int init_8939(struct tsens_priv *priv)
 {
 	static const u32 slopes[] = {
 		2911, 2789, 2906, 2763, 2922, 2867, 2833, 2838, 2840,
@@ -245,7 +245,7 @@ static int __init init_8939(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_9607(struct tsens_priv *priv)
+static int init_9607(struct tsens_priv *priv)
 {
 	static const int p1_offsets[] = { 1, -4, 4, -3, -4 };
 	static const int p2_offsets[] = { 1, -2, 8, -5, -4 };
diff --git a/drivers/thermal/qcom/tsens-v1.c b/drivers/thermal/qcom/tsens-v1.c
index a43ccc4bda86..14c6c6c2c0d6 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -148,7 +148,7 @@ static const struct reg_field tsens_v1_regfields[MAX_REGFIELDS] = {
 	[TRDY] = REG_FIELD(TM_TRDY_OFF, 0, 0),
 };
 
-static int __init init_8952(struct tsens_priv *priv)
+static int init_8952(struct tsens_priv *priv)
 {
 	static const int p1_offsets[] = { 2, -4, 4, 1, 2, -1, 0, 3, 2, 0, -3 };
 	static const int p2_offsets[] = { -1, -4, 5, 1, 3, -1, -1, 4, 4, 0, -2 };
@@ -161,7 +161,7 @@ static int __init init_8952(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8956(struct tsens_priv *priv)
+static int init_8956(struct tsens_priv *priv)
 {
 	static const u32 slopes[] = {
 		3313, 3275, 3320, 3246, 3279, 3257, 3234, 3269, 3255, 3239, 3286,
@@ -173,7 +173,7 @@ static int __init init_8956(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_tsens_v1_no_rpm(struct tsens_priv *priv)
+static int init_tsens_v1_no_rpm(struct tsens_priv *priv)
 {
 	int i, ret;
 	u32 mask = 0;
diff --git a/drivers/thermal/qcom/tsens-v2.c b/drivers/thermal/qcom/tsens-v2.c
index 843dd29fad2e..22284973bb61 100644
--- a/drivers/thermal/qcom/tsens-v2.c
+++ b/drivers/thermal/qcom/tsens-v2.c
@@ -220,7 +220,7 @@ static int tsens_v2_calibration(struct tsens_priv *priv)
 	return 0;
 }
 
-static int __init init_tsens_v2_no_rpm(struct tsens_priv *priv)
+static int init_tsens_v2_no_rpm(struct tsens_priv *priv)
 {
 	struct device *dev = priv->dev;
 	int i, ret;
diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index ff7c573c6a21..6ea0581e9161 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -929,7 +929,7 @@ static const struct regmap_config tsens_srot_config = {
 	.reg_stride	= 4,
 };
 
-int __init init_common(struct tsens_priv *priv)
+int init_common(struct tsens_priv *priv)
 {
 	void __iomem *tm_base, *srot_base;
 	struct device *dev = priv->dev;
-- 
2.56.1.987.g2ec0ab4260-goog

