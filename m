Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635557;
	b=ct3CwRxBOlnX2NPJpuh+jflUN7CGIsc4W5pUWqxoUDkBEl3efOJYowqMVv/7+QrtWytq
	 sejpyo7mysk15NLWPeloQMd7INchrwvcWvCm7r/g+LODq/2e9ZifEP568GxcMBrfB/8hk
	 qGVKrQBwVLWwk3RAfRvdlYug3o5J521K1RkDVMuaxA7AwpYuCDyWMO3WKyonbtHUbyC+f
	 i3hNk/wQ1xLmeJAtXKjOAHPZveIoDkcmi/ZbgmOrg/pK474q+fi7wl6rtg7yUrCBsHWUT
	 mTNns//CpWIOFyhFEu/mJ6BZJ/3jdIIfxD1EenTXAfU3v2L3NIodQl8IBhwC5m6mPcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/7uCWr/hQaesviyES+yn9tbnZEKx3V+5Drbumlv3y2g=;
	b=QY6JDhVjRXyPbmKpLHQZ+KyWwDA3qFdFsZcZmDQ/6KQJW/shrtcop8rXI2CA55BGzwVz
	 ABDvDFDGmncEJ/DJYjbYdvaVna1ECz7/qkO0bgDJiZiyrJEFOedi2XO4moiougDHXuGEh
	 Y6wCE0zNNsF2vrarlSKt3QC38lvZByFo/cnaCGE9Bj5v2wmSMtb6mLww4qrl5lv4QoTyn
	 6DO1VgxOOdQ4zJK9Hj/81q7TguIj7y3p9EEkFZQypUePcVoVzgG291luFank2+0rp4d3g
	 GSRUoZ69PHOz9cTFbkfeMrL/bP/csu8pgIL+DyjcIgrS3+t6g2G3Yq6ZBKDHrnlm1Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmDBvR6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB64606A682;
	Fri, 18 Dec 2026 23:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmDBvR6x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635557;
	b=oUgDXpRZ7tL2WBVVxO5Gl2VX0ye+62PBZEWH5dNzPaPjv24n4DDI9huDPPfpidxshYJh
	 c+8wB3ZamRrnD3m1B1ZcrOm8iBgMz9HNX7RgFNCHQ4p8JG3EGN5MoaP/fn7TihzYOLba7
	 iHCLC7kPWYTr9OwcDw1vh17HkPcSsQjmuv9ku/J5oMo4jmyE2ApGulziY+jCbmQasZ/E4
	 aM3pL+Dwdq1XYdS8kqxjwrFSKrwQEJhclWpuz3dzfV2yWKhzx4hspMK4+t4CoGftH/DFY
	 i1YcpDeBNQrAbJVH9oOj24vzBcGwmsgYM4zJ+r6pwrm3G0HDkXJAbDx3iEwOe5nML+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/7uCWr/hQaesviyES+yn9tbnZEKx3V+5Drbumlv3y2g=;
	b=WLwzXIkdOdGEwEwzwyQh0gEB13EwXW0jdC+fH/PzI6v7MWMYAZ6mj7YfJtaZSzNEEHY6
	 vbLY+dfyjohSGcRr6fnFwa/2tDLM4Q/Iq5SelAabBin594vchoAwnDTNV/DG0+x3TTyCR
	 ajWNKQUeJoANqf2BgmLOwj26srOu4YhsL7Zip1++KNlUdwuT58PCvkUy6Jf1jQuwhIamW
	 klNtEIemJEY0T3znipN7ncQstJvUYhRIBDQVO9ZhhV4mGk6YDFSama4PofFOV3yP5svpH
	 xyDjBZsHcTquVEyx1OziuAaxLvphc7QxW9RmonV9+rDMYm7+1NUeQxLPe15ak6vfrIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2635B1F0181E;
	Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635556;
	bh=/7uCWr/hQaesviyES+yn9tbnZEKx3V+5Drbumlv3y2g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MmDBvR6xPH1HjiL6bRf3MbiVUvLcFTpmQ4pazGfchsmL+m+ia1sSgmgjjwAmYQ8dl
	 IoQYb/rGEwQEOnWACKeIy4QqmqFjujO35T08tcAFV/2+eA9xauqColTmPWZO3UUrSj
	 SOOhbKGYcLNK7OMm30gliWNXjMB9DbDqwlT+lwP/2VPh96MW+/i1BMPOip3PejeDgB
	 QYHWAHU1uq+AP8x5+InLjDo2iRX7xmJ7d4xnBXKfdrOaNWN8+wduKruqVpqNIRXEY7
	 8q2Je8Cd4BtKYmL53PTypV2O679Smx7DLzHZv5f9i/KKiud100f9Dg2gL0C6k0RKyY
	 vTyXjOy8WCnNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C6CD55594;
	Fri, 18 Dec 2026 23:12:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:52 +0200
Subject: [PATCH v16 26/70] pmdomain: qcom: cpr-common: keep the fused
 voltage before rounding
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
Message-Id: <20261219-cpr3-gfx-v16-26-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2735;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AI5rgSC1F9rlQRClmh0Fk89lsi1NeOSiPw8ECAaKWRg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2x/Jhe3BRh9Xrwp9zhfIUH5hqicVQwmI54x
 iQx4pQFvBWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9sQAKCRCLPIo+Aiko
 1dUmB/49CzyzDwHwj+Tq/lTDThi4Gfg9gA+r/fXSOGP/sgtkjrOY7FtG5uTCAErz0UJqMpD57Jq
 pSKU6TTxwLNVVELFdj8Qsd7dobHyHRb6OxOGufvhIPugBfwU6vYPbZaVzMZ3mAUnDXpGVWqckZR
 I1RXg3Mdd/8dgnfPKFuHp/1sIM6pIsXeKDA/vIEt9qyjvWopsjjYoMKPebvDUlK3TYeMZI0Yu/0
 6XV2rI2f/0cLcmaQXF0MsBu1oJLy3q3DeCoVFFJcYtSprLL0mpY3wtTBV1lEEH6H8+jRX1HnEMS
 xq2vRTo1ULd4gXkbyC/dSaPknpn5Tj183iYqDJXSYJt6chE1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The vendor CPR drivers interpolate the open-loop voltage of each corner
between the fused voltages as read, and only round the result to a
regulator step and clamp it to the corner's limits. cpr-common rounds
and clamps the fused voltages first, so interpolated corners can end up
a step higher than the vendor driver would put them.

Keep the fused value, with its fixed adjustment, in fused_uV next to the
rounded and clamped uV, for the drivers that interpolate.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +++++-----
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 59831c56abaf..ab29aec1b1e1 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int adj, int step_volt, const char *init_v_efuse,
+			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -68,9 +68,7 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	uV = ref_uV + steps * step_size_uV;
 
 	/* Apply open-loop fixed adjustments to fused values */
-	uV += adj;
-
-	return DIV_ROUND_UP(uV, step_volt) * step_volt;
+	return uV + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
@@ -130,7 +128,7 @@ int cpr_populate_fuse_common(struct device *dev,
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
 			      fdata->ref_uV, fdata->volt_oloop_adjust,
-			      step_volt, cpr_fuse->init_voltage, dev);
+			      cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
@@ -144,6 +142,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	fuse_corner->min_uV = fdata->min_uV;
 	fuse_corner->max_uV = fdata->max_uV;
+	fuse_corner->fused_uV = uV;
+	uV = roundup(uV, step_volt);
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index c512ec4aacee..1f4268b8baf6 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -43,6 +43,8 @@ struct fuse_corner {
 	int min_uV;
 	int max_uV;
 	int uV;
+	/* fused open-loop voltage before rounding and clamping */
+	int fused_uV;
 	int quot;
 	int step_quot;
 	const struct reg_sequence *accs;

-- 
2.47.3


