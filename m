Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030805;
	b=TwBgT3eoXQ9nAfhs34+EHXPfEab8/CmKRCBKNdrBW7xv8v6rZIO9aO9+vGaN+M0v1TeD
	 KGzxtmmXl1l6RPNk6Agq3oMRU9j0busCdeiMUY9aiVsBSPLP/mky5A8OW5k+2YqkHozcK
	 YKyNlUGRCZeA2kcEs0MbOABaCaT/pCqx2xgIqhkSR4Ie0TdDUr4zUgNLxuSNfooRXcWQc
	 TU1yyk8bOf+k1OHsardomnyQdQO2itwTN3bnn05sbJPzQTeUxJgKbb27Um9JfaMr0TgGu
	 EzPtYLwtAUkVPVW+WMtL4UItXj3tfYEO+th33N0yJbxfMzvG5f5iBuJk03og1/ApLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JwZQDL0yLMEswyXoca+qAv9NE/odbojICxbauN98zpo=;
	b=eCv78mKe7quFKa3AW1fDgESH7Unjza1vKxgai1ahwdTubziAemSBoojC+ke3GFoAxoZj
	 Sx53YUK3ZnbONfp/L9RnO9cb40opHX/+NqbtBOYXnrrcRyAaJ9cBnA8Rs86jIq0v59TBb
	 6d/6kzv+ifs7ioEydZ14w+h4Yst0WvTttkMqwgq2zRGCLvDyrOJHyCqYO+0fbKPCfFGz/
	 BdXlozRWmiqsSSu+pUoQW5YZYLMKzlSURhR7aLWLTRZ2eG+YZAXFNKvVNjrLeNw2i4Fzi
	 WVJb3GJvbvfKzxPZSf9KdD1rdsCgdruFQZRpv1/IuMDYRJ4nKXmeoyOF377OZelxvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKItcepv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24898606A33A;
	Wed, 23 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKItcepv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBEC1F000D9;
	Wed, 23 Dec 2026 13:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030805;
	bh=JwZQDL0yLMEswyXoca+qAv9NE/odbojICxbauN98zpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKItcepvUANtWMNN0vhw1CCxbWwEFKlMRZ+muEMad/3gFvEn6mQA0eUSstNHidXGo
	 gLyFHtxL0VxpQQkMkd2vfdrM3zDRPnUrrdt11UwcdPkSY6vnvISA8B8ius5oikUyxE
	 47+J1NezzHCWg113uhmgs1kLFFT+kwId1g9kuJ841bwfpp5WI3BUewJKBrUT7VCjOD
	 AQsaywmDVh/vXwWRsm/4tVsKeAD6A4GsNYIfqoUJwFo3/LfG5AJE2uTGr1QTbL2ru3
	 9iI3JTjfaZLJVHDGFdfUGPZGZ9+TjUnZSLsk9e0FldtjwI8uXx4//8r8He9lYtpepD
	 SMxq6E4YY4fuQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Muzaffer Kadir <muzafferkadir@mainlining.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 2/5] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Wed, 23 Dec 2026 12:58:27 +0000
Message-ID: <20261223125922.157209-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223125922.157209-1-lee@kernel.org>
References: <20261223125922.157209-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Collect Tested-by tag from Julius Bairaktaris

 drivers/thermal/qcom/tsens-v0_1.c | 9 +++++----
 drivers/thermal/qcom/tsens-v1.c   | 7 ++++---
 drivers/thermal/qcom/tsens-v2.c   | 2 +-
 drivers/thermal/qcom/tsens.c      | 2 +-
 4 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
index 32d2d3e33287..a13897632b91 100644
--- a/drivers/thermal/qcom/tsens-v0_1.c
+++ b/drivers/thermal/qcom/tsens-v0_1.c
@@ -207,7 +207,7 @@ static int calibrate_8974(struct tsens_priv *priv)
 	return 0;
 }
 
-static int __init init_8226(struct tsens_priv *priv)
+static int init_8226(struct tsens_priv *priv)
 {
 	priv->sensor[0].slope = 2901;
 	priv->sensor[1].slope = 2846;
@@ -219,7 +219,7 @@ static int __init init_8226(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8909(struct tsens_priv *priv)
+static int init_8909(struct tsens_priv *priv)
 {
 	int i;
 
@@ -240,7 +240,8 @@ static int __init init_8909(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8939(struct tsens_priv *priv) {
+static int init_8939(struct tsens_priv *priv)
+{
 	priv->sensor[0].slope = 2911;
 	priv->sensor[1].slope = 2789;
 	priv->sensor[2].slope = 2906;
@@ -255,7 +256,7 @@ static int __init init_8939(struct tsens_priv *priv) {
 	return init_common(priv);
 }
 
-static int __init init_9607(struct tsens_priv *priv)
+static int init_9607(struct tsens_priv *priv)
 {
 	int i;
 
diff --git a/drivers/thermal/qcom/tsens-v1.c b/drivers/thermal/qcom/tsens-v1.c
index 3c92ba5f541a..4a193dc0b457 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -148,7 +148,7 @@ static const struct reg_field tsens_v1_regfields[MAX_REGFIELDS] = {
 	[TRDY] = REG_FIELD(TM_TRDY_OFF, 0, 0),
 };
 
-static int __init init_8952(struct tsens_priv *priv)
+static int init_8952(struct tsens_priv *priv)
 {
 	priv->sensor[0].p1_calib_offset = 2;
 	priv->sensor[0].p2_calib_offset = -1;
@@ -176,7 +176,8 @@ static int __init init_8952(struct tsens_priv *priv)
 	return init_common(priv);
 }
 
-static int __init init_8956(struct tsens_priv *priv) {
+static int init_8956(struct tsens_priv *priv)
+{
 	priv->sensor[0].slope = 3313;
 	priv->sensor[1].slope = 3275;
 	priv->sensor[2].slope = 3320;
@@ -192,7 +193,7 @@ static int __init init_8956(struct tsens_priv *priv) {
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
index 2e995e68eb2e..c32fb663d270 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -942,7 +942,7 @@ static const struct regmap_config tsens_srot_config = {
 	.reg_stride	= 4,
 };
 
-int __init init_common(struct tsens_priv *priv)
+int init_common(struct tsens_priv *priv)
 {
 	void __iomem *tm_base, *srot_base;
 	struct device *dev = priv->dev;
-- 
2.98.0.rc2.307.g244b56dba8-goog

