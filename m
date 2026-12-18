Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635549;
	b=n1L4qkOw2j5D2MmpusJBbHvHsUTs67DpvhtHU94xIkcn2yhinjcG9YnCmFclqD7IMQDX
	 IopRLIsrUiH/A21cQ+gCOW3rspKHzwbs76MoQOzvcN+0eNKfQ83PzKhC2w4h3gopx1dD4
	 c1SK0RYujbpqH1Xn2jYGP+n6yrLVYCyjAGqp8CHwtSMnmhjQsLVKIkolA/UHIDuAbCgf0
	 VoPbzqbraIqc0adqcEBTMhjRmDmqAs8j5iInE148IEkYDTNLhjn3+I2/f7KLPXAhcPUIa
	 CYldkRPpNAJ6ahn96Rialmiz7QP3ySkkjyiADUU3zTnIWp9il8Q9OkXxGJV3PS0XoQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635549;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jUSoDBIywfD0yzxcdEXYsFI6osIxOEJu5AAgZZI+hmY=;
	b=hshT6vVrZ8b0CbKN2QgEhoNDWUZLyK8wdtPCq7a6ry+ec4VBWkLRrVbThHD+tTvWUHdI
	 hJBLOLaU1pDoZC5hHdPP96IjcALHNSBxClS17a6yq4YzqAvxpANfMS78MqS+5av3Q9DCz
	 8nnPo/eCILX8ffDk9beHcLkuFZtJ5UKP1mT+eAIYLiJWwWbsfKzKLvQVl4v4y4DVWzErN
	 5uguxln2lMrh/5u1AsP6V/O7v/mI4KBRLIKLH3H3av+5p1vYhMcC+haw3scgkLXE89Nxw
	 WuWqI11KpVNfm8njZQW2ADruTjuohsi1CV9V1iFkKeBRvSP2y+AjrjOZCLfyQ+xgq9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f39nhIq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A64606A6B6;
	Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f39nhIq1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635549;
	b=u7P623x1cIonr57UkR7R7iIQX44JMn9terwrrSnciU4x/Fzsc+zae6YCdSPmB8pK9qif
	 Y0tLOVGpCHixOFqDeUmeMYhP4Xihah1B2IvFUcD4t2YlmgzKitG6D9W0jzHTGgyRjdAb9
	 THK0n4mTNS8mL2N8fyvAwW1qBtw958YNozuy4ye7T5R7IQbrXoR3Gs11WUpDEd5Zj9wts
	 2/5zGrzJRNx78jONtfuF3hy49oMrLNV30IqPPStO5KxdfYjq2+NHs/cJMGxfXxsKzntPm
	 4ufnbYplGXsD2OHlBs9rYI8HpZn2hqaQqaiICtb3fNoIj6qpHRS4gOTFAljN++sabZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635549;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jUSoDBIywfD0yzxcdEXYsFI6osIxOEJu5AAgZZI+hmY=;
	b=2WjahDssVviwmV3gs8wdbNysPky+YYDI3jI/Zub5lRlxNHIwBG8ALH2VJzE9r8C+xJLb
	 O72sD/wOKdpGiKZSdw+oeGDZba6Bon63Yhqd9fbx+2TJWS0VEjfYxLtAu8YNzc7Es0mG8
	 SsgjhWMj92qg/0w+HwMhvGARvDKUEOfY6hQyGsvpQBHCOriL++4beDiRCz2HPaUJw6Wcg
	 xEXMdgRpfdgDjY4E0yGdi31phnDxzMwol4eJx4X50eEhOVLX8qXeWOfsvuX5wCto9JHFQ
	 UWPVk0um48Wi3YSIW9xifYUxdNBueWpQzUqamk3tTRYmIvSD/079jPd4F+HvATMAzmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F7511F01575;
	Fri, 18 Dec 2026 23:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635549;
	bh=jUSoDBIywfD0yzxcdEXYsFI6osIxOEJu5AAgZZI+hmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f39nhIq1j/Tk7q/rYf6eQUs+EbpnmV3FbFpYpbEGTLnTtCZEQ3Mr35Q0BGfY13SiY
	 gncDqycpg2DeuITpjCuiKuvYtgqvkYH3VuOUs+c04U5+TFuTVWIRT7+DtaonI1tInb
	 ej2TAcNWrX3C8m3581vbaxosmNecgFy1XbhvUnlUGdaCTdflxSQn0YGoGZGDRyibhL
	 myrOOahtOJMfcmf6xSJgkARXNJfPixJod5XZrEgEuNQ65/KWTZ6G8nZHtZThnj1Jau
	 w6bna453Idl/+5VveRYvvs0Q3BaCnXEzQZj7PgeumROx8imoK7kOJGEjI2Mz+sskYA
	 1KbOYzbimQeUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A2DB55589;
	Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:49 +0200
Subject: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
Message-Id: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Tjk4bgRhm1fEU1XqZtkHhEiBKhgTbEk4i3DxqdrF6c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2vGMYeoktaXcsPt6ezofzZqMnG8pxjiF654
 DO9Mrr671iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9rwAKCRCLPIo+Aiko
 1e/7B/9+wCEnlkeU9vLUbu9SVexjJ90HcxD15vXEzaS6FPcdM7dwMrDVEUQ2eyBRjSfy9tv1v4J
 XaMp5mM/SUIl1I9RudNqsUd3SLBW6nKImSMxO6H/OSsCQk0U3V6a1bQ0XWYNVL+v/FUDWA5QpzA
 4jyaPfAWHB8PJZw0QLEaFyny0D+rxMdF0ZANslB7oG8ILLRVCwmM+R11LPoe8pPpQz1zZaCF4/W
 Y5Vog/uTNfzV4efWlZmp1n2r4cgy1OwX7coDzpubO0wLLNa+z5gF71XzKcXq2qeNJl4eoCQP6Tv
 Vz9SUv6RXrXPImfjp24x8IP8kUCWmDzSnrW67HfXTnu/vYqI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
fuses its open-loop voltages. Skip reading the quotient when the caller
gives no cell name for it, so such rails can use
cpr_populate_fuse_common() without declaring nonexistent nvmem cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 658c4ab38c51..35724815147f 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -147,13 +147,16 @@ int cpr_populate_fuse_common(struct device *dev,
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
-	ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_corner->quot);
-	if (ret)
-		return ret;
+	if (cpr_fuse->quotient) {
+		ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient,
+						      &fuse_corner->quot);
+		if (ret)
+			return ret;
 
-	fuse_corner->quot *= fdata->quot_scale;
-	fuse_corner->quot += fdata->quot_offset;
-	fuse_corner->quot += fdata->quot_adjust;
+		fuse_corner->quot *= fdata->quot_scale;
+		fuse_corner->quot += fdata->quot_offset;
+		fuse_corner->quot += fdata->quot_adjust;
+	}
 
 	return 0;
 }

-- 
2.47.3


