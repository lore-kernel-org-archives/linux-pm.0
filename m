Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635559;
	b=x1qOtGblrjIymUg8l7XZ/b1q4TLgmTut2ZDcfCwzneMLSzHmSAvgMdv8hE5Ykkwu57wp
	 qHIA8fUNn5MeKvsz177z5Jyz654eH2Rr3t5Q34wRuW74ym8VCSoNHkUE7KAJYNc4AUQUd
	 O728t/TGNQcBvjLsxGB4v5cU5Nyw6+4wsUY3kAZacYWr9Jh1SYr13nuD5JxHG0acJjgdT
	 7wmb9Nj/b3Vz/rFw2bXm9JrxD9O9p2fW+1ZaK8vydtMj/qdiH2CqLi80frZKWuYFi5wFT
	 hghcTpHO4Fs4zPE8+54xA+4My0l83Dh2X1fFSuDrUHgEMnc6b9wLNpCRrdcUM2ogXRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w13baWduZsE0lsdoXZANXqZDxdiCjLFW01+yrcPoOX0=;
	b=wTc57tJNNpiGLJyUVZMzYOPo0jqwU8JgWP+p9n2o4/5UpSmlwNJk4U1O20bmYhJy6zG0
	 k2GvhYgVgmfMA6OeCAWHr/wWQX/VR9JnXmCNanI2Zryyd0UqYQrHIYWDzQCN6xhF0rB/f
	 +2uSEiZNX/pLF0qBz7rgTTyg12rAe3z7WTNSG4jEtXdYUgU9vEj/bG21GGOMIkvdMAx9n
	 4FtZzs8+4XysdwSD1C1NMOdaURxRJMmy0JaIxWGxRkZXoSzUI2hJX5XBX1Zg9pew3bBga
	 jQDfMH5ugO/O3NUdDK6/ccMivA8i9DYuTguz4jTV6hdA8sF9ehycNpsHBSPtlCO7PJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf+FRX+h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0496460A5BCD;
	Fri, 18 Dec 2026 23:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf+FRX+h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635558;
	b=kD69U5mokXa4ExQTBZB7uWpM1+eI5+wKc3PYLFPtyUbnh5TRVEVWJEis6iEuLuemNfiD
	 mbpY/yE9I7heCQHVrS14bm9jA/CyOHMZ/8aDIN+H8RNwdxII3GlfDWOqz3Bkr+ojVHa9Q
	 qLFpPwM4eefEmcsxXlyIfT8JEJ9+wqt1ik+uKrdBVPYSHdvM18VUAEbXpnfPwxyYgov5T
	 itSc8JwTWKJZ1XnEFv4OatKYRBOmTuV0wDINETNRKgDkPHNRKxuo/0sbHmVutPsLJo957
	 Cmp6P8UXX7KkykKZiyll//ODug2STjNU11CgDa0aJOcAPRWWgXWzUPG/adDqdsTS7AA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w13baWduZsE0lsdoXZANXqZDxdiCjLFW01+yrcPoOX0=;
	b=TPv9pajjaiRBAQAInqEzhHscqB6A+OANqzz4/0kn33WkWBaVYEcO+yDbBUPYVGAQB5jD
	 4YyKat2m5TSMtSARpRUfQJwNpBiQFYXrZaktI9+gGPeqK+2GMUGHQ56jvEQ9z9LShpY8/
	 ybrwxmOcPwRlhuv78zyRxARXOC7/4Zpbh+7Rexl2UeQ+sKDq2wrF4BJE6LkcNiLS1SX+D
	 jdfYYRkbvu2p6XFSMXJuAczsC+U99MLWZrXK6QDC/HXS3h2DiLaJKgf4XBbNDlss2in5s
	 YUY7oREwc7u2yZxxVQBDaokMPxY3KOu5zg4S4nDcC/CI7p1SotzUxMrnm42Y2W2b9og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E573E1F000DD;
	Fri, 18 Dec 2026 23:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635558;
	bh=w13baWduZsE0lsdoXZANXqZDxdiCjLFW01+yrcPoOX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kf+FRX+hrA/ysmn5GYtCToZ8IRUpUJ1wgN431779I9i1EeizzWB0OsLzYpQOkWONP
	 f0MblTgDBYR6JVVJ18LhZo8rVrUpPT2e5cMiKOfX61PuGybOAuiXWloU11M0TC4/TP
	 X1jb5DtAIy5FbcTyL8+qY/Nv49pPQUQm/F43xQNreMdCy+xd2yiFrQYuTl7R8YBsin
	 Jsggqe03UqGbS8K8u1DRE0EhlHSdtjHKN3oJgFsR7rPD326OKf4YOuZ2Zk+zMns1cA
	 iV1j7n4rWniBU835EFRviUynCIQOOFwbMRAMttUTZa5u1xqsI1bG99oAPu9wB5PFCQ
	 5cwLvBwdHl6kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98158555CB;
	Fri, 18 Dec 2026 23:12:23 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:06 +0200
Subject: [PATCH v16 40/70] pmdomain: qcom: cpr3-gfx: interpolate the
 MSM8996 open-loop voltages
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
Message-Id: <20261219-cpr3-gfx-v16-40-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHpuTdWUEWSvOTssEkaLAtYdDobOrYVB/S56gkGcxQk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb25y+1MhXLYtf3IkAZS0oZ0puLy631NkmbPf
 aRC6+egu12JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9uQAKCRCLPIo+Aiko
 1XVfB/0XhnztIloqsY6gvYFbZSHFc+9d02sukZ7GHxMvUqiE1AYJQA81vBj76KjSX+d9UPBipIf
 3AtEH9p/H55mtoeML7Reb+dpqjndH7DW9p3LgPLESRvOByVvUeNROapPiOILdaeL7ez57J08aLX
 HUxuZgil1qTn/+YKi20y8FeARCaq3vOhBAw4nbsBkM2YefwsZP4IbfyKPbFhWAYKc8exqWkDTw8
 1YwiTMRFb/3IdWDMxaO2NjlNX3COMxwJy05zskaWTFNZDS7HPUIpI2V/Uv0EMR/jNzpFROGIAjI
 z4BCAP4lVS0tmGGBSfsdeSPk8fH5B7yWflU7ItcL0aM68oFN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

MSM8996 and MSM8996Pro run every corner at the open-loop voltage of the
highest corner of its fuse corner, with the fuse corner limit as the
ceiling. The corners below the top of a fuse corner run too high: at
214 MHz the voltage may reach 745 mV, where the vendor kernel never
goes above 670 mV.

The vendor kernel interpolates the open-loop voltages between the fuse
corners on both, and caps each corner with its own ceiling, the same as
on MSM8998. Do the same, with the vendor ceilings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index d0322ac87121..e45c3fed4984 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -928,6 +928,17 @@ static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -70000,      0,      0,      0 },
 };
 
+/* One row per fusing revision group */
+static const int msm8996_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+};
+
+static const int msm8996pro_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000, 1065000,
+};
+
 static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -85000, -15000, -15000, -40000 },
 };
@@ -1098,6 +1109,9 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.num_corners = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.ceiling = msm8996_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996_gfx_cl_desc,
 	.aging = {
 		.sensor = {
@@ -1202,6 +1216,9 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.num_corners = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.ceiling = msm8996pro_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {

-- 
2.47.3


