Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635548;
	b=Rs+jMXSpAR3FHEqQfsahR7NIMdoQVQ0O8nBj9BZc67f9M7ud3RnyN4UG6TuurNJOHFKu
	 uhV/NBc7JOdFSnYNC1sUHOBWqvWHKUWi/g4D5VSBgu4gmQBvW/ksAt6TVGmtXwfhENYMF
	 Ruy8HhD/0Ms7lasZFFjx+mLNfR1xoeyVKGzRlzgRYDuu/yvTeFtQrnNL5dHKdmzT7uH2s
	 tGkKLBUs4h8pLF4pFOHAoIifOuu0LW9JASNyj1+nt/R5iEuQQtyExqviNZrHrRiYOoiWT
	 iO03HblnUKn7YTiQmaW4Dar+XmzeqUlEffd15NE6P415uNtWhbK1BSSrs0NuAsnMUQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635548;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/WLk3ONd0G6CBl1SHGgNpaShNPCjTbBjzYDdFkE1hn0=;
	b=fLM5r/aoH2w/yM1BpBo7tl/htGGZ6EEDQz/R5Hh4pp5KbeEgL/7njSucexqO9qgfUUPb
	 RFIloCErWkDfc5OoAWRMRU3NOWAUFJNXMGZzgdvRC+f5izIP3Do1RZKkYixh9s0buAATx
	 zT2Gr5uiWM50LS2JlSWvjSfmNbJGslhgF/7qpAO7uiZl0LLcaxt46Wy+9OlCpumSW824i
	 vMveZm84cghqdQluXrC56yPP3IJhNDNzYHarKQ/ueTEW/M59SK56Ngp/3wU9ciG8ecf5r
	 szc4xLVzdhrflP1W9xjaGSbSn3P5oFeGuIchg1YsMsFvqMgXQprQtZ15JGNym0WG/Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+YjT5l5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4540F606A68E;
	Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+YjT5l5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635548;
	b=rk/NP/Cw2heGyLEvEYJsi3XnGtfRg7plQpmFABQcByx+H9fbcm9VZMeQtok6QCPui3LQ
	 bPqOVVEktS4oxO1JYQ5UFlqjKNXbAhScCFKGzrCjyhzSbXDaf7kotOz+50sU+OW2tGINj
	 BHuCN2r4JzxJv/iihiMKKk7q+3Au0e/cujZi8dQz6Ym3yHmzMYxjnx8+QFY1xaF7dIVFF
	 PnR/tZSRRmGWqnve4E1IcbOFrt+ESPo7xzBEajkEX20zR7HWa8qBTLkdEEgwYgqked22B
	 9AU/m5hUQR9tI2Y2R6g1i+9Via3GcBXPzHd8XnxHPS1ukTv5TQ582541NyMYGBm7H/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/WLk3ONd0G6CBl1SHGgNpaShNPCjTbBjzYDdFkE1hn0=;
	b=Ag+yCAbwRM2BBxvwiCtWHJpqVbn7NkwFis5Vy3OdWsak4+AA/lxkNE5r3YSvpHh5p7S6
	 h+UbpQIkqJ6QsZi5W7+QW242tW2J0kVIcb4z9Qv5ymzAhjnd3vUBsG8j3S/5B47MZFD0I
	 JkVB2T1O3RhrjZkp1HZpLDJwlDDs1iRUUOXsUhkC7qn2yY6NLwjMnG+eA0wcasyQgP8JJ
	 Yly5H/Su4uTiCi+h9Dmlr8fE1jrqdFHZRneuZDza+n+l0208YGjJNoI/opoDdP+viLdoz
	 62PLj6hWfsqwA18FYSUpiKGaXZDX8FaPRYG+eF3NalSJ/K3A5YGa8tfVXB1Z8BV2PKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F16861F0182C;
	Fri, 18 Dec 2026 23:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635548;
	bh=/WLk3ONd0G6CBl1SHGgNpaShNPCjTbBjzYDdFkE1hn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e+YjT5l5GGkyPWmOYCViht8M6QzcVXQtDS1QT9t7FeglhBq+YnSzWWdZgu7aW2xHJ
	 tDqlZxL3Cw3AI5yUNpbC9lw/tGGPx8FjvaHoHUnn6HjVv0Od5hfYXgbrHrNwE/zoMY
	 Vb22X0HkUNmFn6l+OMvUoHbrV6LNAot11AI3jkc6FkXwSFnTJ8pz2qe+AKVwy3rkU1
	 YX69EKSZDQhG/+JtdOLEsQl/gsZsNen9Ds99sSVolS0mnt3mPzQ95SPBwHh42e6lyK
	 f7o9hYlPc/KQVHQtg+aU6T8AODYXmCSrRytoJQsw/5PQtjFUOIuCdFyd7l6caYFGm9
	 iYn0ADlNJXjZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1AAF5558D;
	Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:50 +0200
Subject: [PATCH v16 24/70] pmdomain: qcom: cpr-common: look the frequency
 up in the consumer's speed bin
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-24-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8vd9lwMdtsHcTPHaayDFX+UxBcde7y9vsUETTSbh7W0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2w3xyBpyL8ysLIfOIS/CGXLBNEZCJnetroS
 qw/tsE151OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9sAAKCRCLPIo+Aiko
 1TjaCACJtEdLV0g2J0cMufe4u0CLYnyB2uBV9wR9WeSQ4b1cC2yt2Zk8CU0gsK1el88yoUp8vw2
 cSmQPMYmKviX5o+RyuwolOihc9HNHS6RKvVnMN6zZt4iu+3Bg1l/e7BsOSo1aB+iX8okgP4ypl4
 9u9s+IY67MeGfOdvXuqX7TmbFdI7uyU+cnfcGSm6sVDzX7gi3hi6kNbXCLNdKQrCS5wG3WUtOPQ
 bNH45SZ+aHD23ez4hVmbspFOFzTn7OjJUMXbMOdpJKg/FKlwDuiwTuWnTB2k5G0FKfZfUIF7NX5
 pxrGKtRj6dTshxwSjqkTECARXbfKJKM2UOQHdWkm4c/LsWTI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

cpr_get_opp_hz_for_req() returns the rate of the first consumer OPP node
requiring a given CPR level. With per-speed-bin CPU OPP tables, the same
level can be required by OPPs of several bins at different rates, and
the first node found may belong to a bin this part doesn't have. The
corner then gets the wrong frequency and its interpolated voltage is
wrong.

Only accept the node the consumer actually kept for this part, when the
consumer's OPP table has been populated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 35724815147f..af8d15355ece 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -234,6 +234,7 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
 		dev_pm_opp_of_get_opp_desc_node(cpu_dev);
+	bool filter;
 
 	if (!desc_np)
 		return 0;
@@ -242,16 +243,36 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	if (!ref_np)
 		return 0;
 
+	filter = dev_pm_opp_get_opp_count(cpu_dev) > 0;
+
 	for_each_available_child_of_node_scoped(desc_np, child_np) {
 		struct device_node *child_req_np __free(device_node) =
 			of_parse_phandle(child_np, "required-opps", 0);
+		struct device_node *opp_np;
+		struct dev_pm_opp *opp;
+		u64 rate = 0;
 
-		if (child_req_np == ref_np) {
-			u64 rate = 0;
+		if (child_req_np != ref_np)
+			continue;
 
-			of_property_read_u64(child_np, "opp-hz", &rate);
+		of_property_read_u64(child_np, "opp-hz", &rate);
+		if (!filter)
+			return rate;
+
+		/*
+		 * Speed bins may map different frequencies to the same level,
+		 * or the same frequency to different levels: only the OPP the
+		 * consumer kept for this part counts.
+		 */
+		opp = dev_pm_opp_find_freq_exact(cpu_dev, rate, true);
+		if (IS_ERR(opp))
+			continue;
+
+		opp_np = dev_pm_opp_get_of_node(opp);
+		dev_pm_opp_put(opp);
+		of_node_put(opp_np);
+		if (opp_np == child_np)
 			return rate;
-		}
 	}
 
 	return 0;

-- 
2.47.3


