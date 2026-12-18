Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635559;
	b=G4sdkcY5CT7xKk3QoqgGHyy2aJIi4ScePHj/Nn2fPxv/PpY1JkwE5qLjBGGrNc2/Kbud
	 e9bNGQAtT/HUdTpm9mx1AcS0aaydd4tcW+tSJbQ2kao/311luFjSkW5L0EHXll/MBcsQt
	 4PnY7G0qzwZlbvKxbb5lProQYtiLC6RUvn56iENOrdoZ2zUs7rbTkfF6gUZ9Xc1oxVEno
	 HxsXm9Uggu2IlgLu7iNTnQx4SI3JGIRS/V3PVDI5ZEYQ4dSjyFiq9piwYB/rN65dx9yUd
	 OlaT6a5DAnU8zXCZ8ayzuxdvCjsZZkO3rzL1dJkR/Mr9jzPDdqU4lqXbEX7vbvK8u1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IPsFAe0COk2EtNmFWLs5QZVgljQcEU9sU8xj8SNVL70=;
	b=EFBMHLw0wno1+U2GdfAj6QW3n4rpDXCrMon4rJgKvUNwk5j9tbm4+1A4Hkf4FlPKDLu3
	 mYtk9FWsWCOVFCOt49wwXDmKz+r72ZgdILIozSDwsKqOqc6BuYTlGWNMPyqtmtIEIpaev
	 yJ3vjjpK8IWnTPZ8KaAuQ17triHt4GWDYfXyqekUULkPnn+Q624aGwBLAAm2Cl/Vyq4Ib
	 vemh92SNXNwl1pq7gxDIBQu6YWBn1rd2caMsg1jmBKO2fvt1xn997VjXURVi+NAvEBm0c
	 ljKCO6olU8o7mCwbvRQc/1TDlv0DC4+tAtPYPuDI1F0svsLVJ/NqsaayGrvjAYC9KZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE4XlXew;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0498460A5BCF;
	Fri, 18 Dec 2026 23:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE4XlXew
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635558;
	b=vXaN4P7t6E69swzTBZIj1nWDUn3OUqcTKpAKdLZXYgKH34kDoSh3WR02RbT2p5/ipmwf
	 EgtWopko4n+3PjFkn5emDMAsjbVJS2j2xWXa+fmegRndQIZGgA8t+W+AqTp3WDmy/dWsa
	 +3gE16iLJd6aDyUCo/0EyCKVJ+2YV7jxXOpgvELLr/Z8j5YDORnlMTfiAKAlxE0ZxSVJQ
	 ZKpZUvKYRF0TqkE2eEvJnhwNLDctw/cwb/nFxidk4CNMHb5+x20dD1PWwqjF10b/f9CyT
	 3H7tkPvFMei7eyB1hF7b3JmCxGPfRh1FVbYitJUwCW+G98pmMrYwnFK4kr6WLCKinlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IPsFAe0COk2EtNmFWLs5QZVgljQcEU9sU8xj8SNVL70=;
	b=ADfq6AVw6xqNH3eDVySmiQyX9udFV9sknBAbjXlZ+tgJdLQjscW8UcWMa+fmUMTz1z4y
	 CKrRKdXcFpocRe6eDbyddCr4539c9EbFNlHUY9CS+22BGHpXmDCmpwb/r6RiA2xs6CBGP
	 k5fyPBY0ycOwvRcqvK1z0H4plX9DLF4PDDciF887yeT46BgzTAlxrHoI/j+oa/rj3fvg1
	 cCB5LlzP45nSYalcp4nMf7hYb1RadtYUMfl38271nQBt8o7VCjE9J/0UQ5GrinlrLNeEi
	 lF6UpCNFib9WYTt82gcNgjoTimXO2gwu7Ewhq2o1x0UznZXoIpGPyLz4RvMEqU/7TYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6E041F031F7;
	Fri, 18 Dec 2026 23:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635558;
	bh=IPsFAe0COk2EtNmFWLs5QZVgljQcEU9sU8xj8SNVL70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eE4XlXewFmuYp6bMaetb8oHp+JadQkQ1MQS6HKTOU788joaGsNZ+CoXui7aV7Vpk1
	 TPhvf25k/MqzT1dZoQlSCzeO6SuA4EkiI0Wj4qrRndy/mLZcPjlgyYlWg/HseWL/CL
	 TizCOGLMLlCLDgyZxO0cnNvGfLgpSHJ4s3uC7iSbw4UTf6Q+FGRTdojSD1b2kktmT0
	 N0PK1wvp54ZjyytO3d6Y6SX7Fbcj6aeOtfx4AFNW8Vtd8Ciztf0ZnMaUV07FNK9qQd
	 NlyNRbmWziPp5CAbUQDPKSEOR/5PvDfBYy+XG2a14AA96w+AOlYQfV2mCiyUXh19tN
	 9qX6UM5d4hCTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 372F8555A4;
	Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:56 +0200
Subject: [PATCH v16 30/70] pmdomain: qcom: cpr-common: add the corner
 threshold restriction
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
Message-Id: <20261219-cpr3-gfx-v16-30-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2180;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pSq13Snovegijqn3/GbVqTnoHKkcMbRgSTb27uJFNZk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bq3s0q75ns1bN/T79q9H71etO61rUmL649nae1f4req
 oz9j7d2dTIaszAwcjHIiimy+BS0TI3ZlBz2YcfUephBrEwgUxi4OAVgInpn2P/pSMvlHPht/nnC
 mpd8Yvt5Ouq6PZ2e87r5bZQW2aXB7F/NzSmc0au5uqkkuXXzXHXjQhEZ4VUHgrjt5s2/kHZTTdR
 BmHlZs6qJO9Ptp/OTec5zZ95xmr+3MV3/UKFxw88VhseunHKxSHa6L1BUIzqn4ecnm6ofGiVbWH
 8xXU479CWqRH7HZSO/jy58ZrqicUX66+59L4z41W1/T+Hdw+2Mq08HXPO7pu3VNTdl8TuxsN0qq
 mvS7yyrXnhv4r3zwVcEeMK8Z3ks81ZhDZT8UJ/SrdKR12mtx+be0SXt7KVQ/Hk571qWOJZrmlkL
 1Hweiktn/WvknrAo5YvwGVXb0hcsnDPdRHs7uwq7vM0B
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The vendor drivers keep each corner's voltage range on one side of the
APM and mem-acc thresholds: a corner running at or above a threshold
gets its floor raised to it, less the hysteresis, and one below it gets
its ceiling a step under it. The CPRh and the GFX CPR3 drivers that
follow both need this.

Add the helper to cpr-common.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 17 +++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 7a44cd6ee00a..d028dadabef7 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -396,6 +396,23 @@ int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 }
 EXPORT_SYMBOL_GPL(cpr_check_vreg_constraints);
 
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step)
+{
+	if (threshold > corner->min_uV && threshold <= corner->max_uV) {
+		if (corner->uV >= threshold) {
+			corner->min_uV = max(corner->min_uV,
+					     threshold - hysteresis);
+			if (corner->min_uV > corner->uV)
+				corner->uV = corner->min_uV;
+		} else {
+			corner->max_uV = threshold;
+			corner->max_uV -= step;
+		}
+	}
+}
+EXPORT_SYMBOL_GPL(cpr_restrict_corner);
+
 static void cpr3_write(struct cpr3_loop *loop, u32 offset, u32 value)
 {
 	writel(value, loop->base + offset);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1e410803bcad..f01bf0dd8358 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -115,6 +115,8 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step);
 
 /*
  * Voltage of a fuse holding a sign-magnitude number of steps from the

-- 
2.47.3


