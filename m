Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327777;
	b=cJDCYxXtkk2hGrzV7AoXYv9zK+c0WdnNs2OKznMLx6N2AirBIoRnndndY+F93lSDdSse
	 w4m6hxb48FFLEwG9vxvGNk6MLokRQF75CbrkG8gwJCYHj1m8odeox9ng+3HXnCVj7rWLC
	 VBwwKqw9+ztEO58LxYPS6gK3GxPQqtqnuw3yGZ5tkXxKV6iwJ1Zoc1wy+L6gOBku8MLWQ
	 quWSS6aEhAHwzE+9UuGcMJ3MsT26auyyawdnwdkcs3d44lHa6CgPx8xLCndtT2KNkShL3
	 UbGhsYE3Dzz/P6vYYYf22bfPwpnlzUTCXn6u9ZODQCNqWFq/EUSCp5TJo1ZQJC1HatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5jGS2JWpBEm+ObEdGGaiQPCA9otU8dFI4MxIGU+39o4=;
	b=saO+7aEuzn0al0MXUpSQe+bygoNqVCLc90KAsm2V/nNQGezAlI7YO/CDTn/AR+FtEBQl
	 cs+8pQkF7ESh+ZVD/c4zq9oV5oxYvaxrSOQOqueIXHcFesnwVqLJuTRGaQPFORdxYaeZP
	 dfQqInawku5zFXbzDxqA8bO+O2Xpb8fn5CRke9RdlCbaghWAyzCYmbm5Rwo026NWbaCg6
	 BHLtQnSBz69Qc/bm3/48UyqaAmmy9LPchICj/gW4uWcDpeYEuQZZX81aavzyqrlCR0UID
	 Nrdb0hRitBDTf6uZskd6onYZ/Vhvd9o8HEhIMwPECvmRMYHmbdN9wKxfdRn5FEQ6J5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMSN29DI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B878606A322;
	Thu,  3 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMSN29DI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDE21F000CE;
	Thu,  3 Dec 2026 19:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327777;
	bh=5jGS2JWpBEm+ObEdGGaiQPCA9otU8dFI4MxIGU+39o4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DMSN29DIDrJ3g7dsc7M+VuA7Br0Mict99bVfhqPJxp6jR64jPkFEA+3kWOdc39YEL
	 BJnUEDXuViEZ9sG3Px/etx+tgxiWfr/5b9HhbLa+ttHrHbou/2Xe3iAZd3g34/iuup
	 0xE7Gd3USeKCLVsj5qquOcJKyY0O3W39CR2ILZbcqcbo0xa+BR/0NlMI8aZx1VIxzv
	 Yt6iGOqsuqUrQqFMZ/ULNB6JsDWeyYQUx69ad4SYb6ZzDbejzPrGHro0AiJbInT1Yf
	 nvCTFvmW7ytFSAzOXuhYwdmN4B+rCnyXjqdmCNfH5MZp7FBM5nOcjg4EeK9+viLeFD
	 RAVqmObVBNA1Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
Date: Thu,  3 Dec 2026 19:54:16 +0000
Message-ID: <20261203195529.3063246-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203195529.3063246-1-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org>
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

tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
which may be smaller than the SoC default when #qcom,sensors is set in
Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
8952, and 8956 index priv->sensor[] with hardcoded constants up to the
SoC maximum, writing past the end of the heap allocation when fewer
sensors are configured.

Replace the hardcoded assignments with static lookup tables and bound
each loop by priv->num_sensors.

Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come from DT")
Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/thermal/qcom/tsens-v0_1.c | 67 ++++++++++++-------------------
 drivers/thermal/qcom/tsens-v1.c   | 49 +++++++---------------
 2 files changed, 41 insertions(+), 75 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
index 32d2d3e33287..468da9e513e2 100644
--- a/drivers/thermal/qcom/tsens-v0_1.c
+++ b/drivers/thermal/qcom/tsens-v0_1.c
@@ -209,69 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
 
 static int __init init_8226(struct tsens_priv *priv)
 {
-	priv->sensor[0].slope = 2901;
-	priv->sensor[1].slope = 2846;
-	priv->sensor[2].slope = 3038;
-	priv->sensor[3].slope = 2955;
-	priv->sensor[4].slope = 2901;
-	priv->sensor[5].slope = 2846;
+	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(slopes); i++)
+		priv->sensor[i].slope = slopes[i];
 
 	return init_common(priv);
 }
 
 static int __init init_8909(struct tsens_priv *priv)
 {
-	int i;
+	static const int p1_offsets[] = { 0, -10, 0, -9, -8 };
+	static const int p2_offsets[] = { 0, -6, 0, -9, -10 };
 
-	for (i = 0; i < priv->num_sensors; ++i)
+	for (unsigned int i = 0; i < priv->num_sensors; ++i)
 		priv->sensor[i].slope = 3000;
 
-	priv->sensor[0].p1_calib_offset = 0;
-	priv->sensor[0].p2_calib_offset = 0;
-	priv->sensor[1].p1_calib_offset = -10;
-	priv->sensor[1].p2_calib_offset = -6;
-	priv->sensor[2].p1_calib_offset = 0;
-	priv->sensor[2].p2_calib_offset = 0;
-	priv->sensor[3].p1_calib_offset = -9;
-	priv->sensor[3].p2_calib_offset = -9;
-	priv->sensor[4].p1_calib_offset = -8;
-	priv->sensor[4].p2_calib_offset = -10;
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(p1_offsets); i++) {
+		priv->sensor[i].p1_calib_offset = p1_offsets[i];
+		priv->sensor[i].p2_calib_offset = p2_offsets[i];
+	}
 
 	return init_common(priv);
 }
 
-static int __init init_8939(struct tsens_priv *priv) {
-	priv->sensor[0].slope = 2911;
-	priv->sensor[1].slope = 2789;
-	priv->sensor[2].slope = 2906;
-	priv->sensor[3].slope = 2763;
-	priv->sensor[4].slope = 2922;
-	priv->sensor[5].slope = 2867;
-	priv->sensor[6].slope = 2833;
-	priv->sensor[7].slope = 2838;
-	priv->sensor[8].slope = 2840;
-	/* priv->sensor[9].slope = 2852; */
+static int __init init_8939(struct tsens_priv *priv)
+{
+	static const u32 slopes[] = {
+		2911, 2789, 2906, 2763, 2922, 2867, 2833, 2838, 2840,
+	};
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(slopes); i++)
+		priv->sensor[i].slope = slopes[i];
 
 	return init_common(priv);
 }
 
 static int __init init_9607(struct tsens_priv *priv)
 {
-	int i;
+	static const int p1_offsets[] = { 1, -4, 4, -3, -4 };
+	static const int p2_offsets[] = { 1, -2, 8, -5, -4 };
 
-	for (i = 0; i < priv->num_sensors; ++i)
+	for (unsigned int i = 0; i < priv->num_sensors; ++i)
 		priv->sensor[i].slope = 3000;
 
-	priv->sensor[0].p1_calib_offset = 1;
-	priv->sensor[0].p2_calib_offset = 1;
-	priv->sensor[1].p1_calib_offset = -4;
-	priv->sensor[1].p2_calib_offset = -2;
-	priv->sensor[2].p1_calib_offset = 4;
-	priv->sensor[2].p2_calib_offset = 8;
-	priv->sensor[3].p1_calib_offset = -3;
-	priv->sensor[3].p2_calib_offset = -5;
-	priv->sensor[4].p1_calib_offset = -4;
-	priv->sensor[4].p2_calib_offset = -4;
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(p1_offsets); i++) {
+		priv->sensor[i].p1_calib_offset = p1_offsets[i];
+		priv->sensor[i].p2_calib_offset = p2_offsets[i];
+	}
 
 	return init_common(priv);
 }
diff --git a/drivers/thermal/qcom/tsens-v1.c b/drivers/thermal/qcom/tsens-v1.c
index 12fe0fbefad4..a43ccc4bda86 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -150,44 +150,25 @@ static const struct reg_field tsens_v1_regfields[MAX_REGFIELDS] = {
 
 static int __init init_8952(struct tsens_priv *priv)
 {
-	priv->sensor[0].p1_calib_offset = 2;
-	priv->sensor[0].p2_calib_offset = -1;
-	priv->sensor[1].p1_calib_offset = -4;
-	priv->sensor[1].p2_calib_offset = -4;
-	priv->sensor[2].p1_calib_offset = 4;
-	priv->sensor[2].p2_calib_offset = 5;
-	priv->sensor[3].p1_calib_offset = 1;
-	priv->sensor[3].p2_calib_offset = 1;
-	priv->sensor[4].p1_calib_offset = 2;
-	priv->sensor[4].p2_calib_offset = 3;
-	priv->sensor[5].p1_calib_offset = -1;
-	priv->sensor[5].p2_calib_offset = -1;
-	priv->sensor[6].p1_calib_offset = 0;
-	priv->sensor[6].p2_calib_offset = -1;
-	priv->sensor[7].p1_calib_offset = 3;
-	priv->sensor[7].p2_calib_offset = 4;
-	priv->sensor[8].p1_calib_offset = 2;
-	priv->sensor[8].p2_calib_offset = 4;
-	priv->sensor[9].p1_calib_offset = 0;
-	priv->sensor[9].p2_calib_offset = 0;
-	priv->sensor[10].p1_calib_offset = -3;
-	priv->sensor[10].p2_calib_offset = -2;
+	static const int p1_offsets[] = { 2, -4, 4, 1, 2, -1, 0, 3, 2, 0, -3 };
+	static const int p2_offsets[] = { -1, -4, 5, 1, 3, -1, -1, 4, 4, 0, -2 };
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(p1_offsets); i++) {
+		priv->sensor[i].p1_calib_offset = p1_offsets[i];
+		priv->sensor[i].p2_calib_offset = p2_offsets[i];
+	}
 
 	return init_common(priv);
 }
 
-static int __init init_8956(struct tsens_priv *priv) {
-	priv->sensor[0].slope = 3313;
-	priv->sensor[1].slope = 3275;
-	priv->sensor[2].slope = 3320;
-	priv->sensor[3].slope = 3246;
-	priv->sensor[4].slope = 3279;
-	priv->sensor[5].slope = 3257;
-	priv->sensor[6].slope = 3234;
-	priv->sensor[7].slope = 3269;
-	priv->sensor[8].slope = 3255;
-	priv->sensor[9].slope = 3239;
-	priv->sensor[10].slope = 3286;
+static int __init init_8956(struct tsens_priv *priv)
+{
+	static const u32 slopes[] = {
+		3313, 3275, 3320, 3246, 3279, 3257, 3234, 3269, 3255, 3239, 3286,
+	};
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(slopes); i++)
+		priv->sensor[i].slope = slopes[i];
 
 	return init_common(priv);
 }
-- 
2.56.1.911.g883d8bcb20-goog

