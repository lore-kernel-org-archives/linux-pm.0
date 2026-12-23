Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030820;
	b=Qw6gqHRt/ScfcnVQJ+YCf1ys+qMNKlmzg1bNvOa5vr+RF1ElZTc0VZobJUbb0nSZ2oMB
	 UZudxmzOJRzBPDkfBgITNeHoRMclrqfeDgYhHtHiM+apirqu9QpXvO1zLSZgOwGTXVhA1
	 UVThdJwFMTfeAt+3/fCinSvduMuwCSmPes7lVzEql4V3e14tE7Sc0b9HDT++IxO5PkUZg
	 fVSgvIUqp3T+lOmg2RHQi96YTKx/K9EnIf6vAcVLHLHOVaJe8NLa0AOa9ulaN0Ohc3JoL
	 tb5cxpWQn0DJY1am+QPCzMHplwmqn80gTj5sxoPQ13alP6QcVeG6V73ZTOKsgUsU1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jwZkZW+iqSue7zEFfEibNyfPw5htDruT839EL+8kwRQ=;
	b=lwwRFZLm8Mc/teWdW7Zc7vykj7D7XR1yHFyU8gjLjvhN9njpSFBTvwHqRmZf6dcOiQI+
	 ggFshIbDLWYg1aa4jgPCAJzgDnlYvlLwpXxL2NZhr3NsYmcCH5AwSCqP9zMXii1ku/10f
	 IcWG59K8acTtYJtA0OH3CTOVpn7FJooz+Lu95th0IFZYs9S2ZvrPvacEtWnhJSic3pcLD
	 8wWZKQiKJnD2ltblSXukJyYty2adauZPAaxGj+ZV/0HDchQMSL9rxWJu1kdY6S87zO30g
	 +qnOu+CxomeEBIKrjyRR4dxyXdwriFlF0kJLLgt3dNrMA47jAD9ZCaNbzIBYXFz91cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OS/1VUUO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47401606A333;
	Wed, 23 Dec 2026 13:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS/1VUUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DADA41F000DA;
	Wed, 23 Dec 2026 13:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030819;
	bh=jwZkZW+iqSue7zEFfEibNyfPw5htDruT839EL+8kwRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OS/1VUUOK8trTMe5fZ/RPaxTZ7P4/3rHopZb6NVDml1lvQcVRHAX7UxK7c052FBAN
	 mThE3uwU94QJ4DURulZVioM/2OrkBxWCfTqxIneadGJe4IPArr3My3pGnyiu3mb5Bg
	 gox610SQA1rmm5epk+fPyl2HLNYLK1di2xz/M/IPhmBGkeGaKJ03eLp9IfLCp3c7hZ
	 GApbv5eAn6p/2csHqv3VbpArlvfzuGjwz/m0Ncr+RmstW8GWbWEO5NEktBOu8GgpDD
	 ZtWuWLpwokm+q3qqaAoQy7dFirj2qUiU0NuVFF+l6XiHuk2WVvqmizxMhdtknDzZfa
	 b4Dq8wTv8gvZQ==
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
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	Shawn Guo <shawn.guo@linaro.org>,
	=?UTF-8?q?Matti=20Lehtim=C3=A4ki?= <matti.lehtimaki@gmail.com>,
	Luca Weiss <luca@lucaweiss.eu>,
	Stephan Gerhold <stephan.gerhold@kernkonzept.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 3/5] thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
Date: Wed, 23 Dec 2026 12:58:28 +0000
Message-ID: <20261223125922.157209-4-lee@kernel.org>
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

tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
which may be smaller than the SoC default when #qcom,sensors is set in
Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
8952, and 8956 index priv->sensor[] with hardcoded constants up to the
SoC maximum, writing past the end of the heap allocation when fewer
sensors are configured.

Replace the hardcoded assignments with static lookup tables and bound
each loop by priv->num_sensors.

Fixes: a7d3006be5ca ("thermal/drivers/tsens: Sort out msm8976 vs msm8956 data")
Fixes: 5aec3b035e0c ("thermal/drivers/tsens: fix slope values for msm8939")
Fixes: 598e1afca47f ("thermal/drivers/qcom/tsens-v0_1: Add support for MSM8226")
Fixes: b6f739da0070 ("thermal/drivers/qcom/tsens-v0_1: Add mdm9607 correction offsets")
Fixes: 4af164c1c118 ("thermal/drivers/qcom/tsens-v0_1: Add MSM8909 data")
Fixes: 8951eb8a781e ("thermal/qcom/tsens: Add support for MSM8952 tsens")
Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/qcom/tsens-v0_1.c | 64 ++++++++++++-------------------
 drivers/thermal/qcom/tsens-v1.c   | 46 +++++++---------------
 2 files changed, 37 insertions(+), 73 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
index a13897632b91..bcd3c0bf49dd 100644
--- a/drivers/thermal/qcom/tsens-v0_1.c
+++ b/drivers/thermal/qcom/tsens-v0_1.c
@@ -209,70 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
 
 static int init_8226(struct tsens_priv *priv)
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
 
 static int init_8909(struct tsens_priv *priv)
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
 
 static int init_8939(struct tsens_priv *priv)
 {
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
+	static const u32 slopes[] = {
+		2911, 2789, 2906, 2763, 2922, 2867, 2833, 2838, 2840,
+	};
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(slopes); i++)
+		priv->sensor[i].slope = slopes[i];
 
 	return init_common(priv);
 }
 
 static int init_9607(struct tsens_priv *priv)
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
index 4a193dc0b457..16afa0a391ba 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -150,45 +150,25 @@ static const struct reg_field tsens_v1_regfields[MAX_REGFIELDS] = {
 
 static int init_8952(struct tsens_priv *priv)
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
 
 static int init_8956(struct tsens_priv *priv)
 {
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
+	static const u32 slopes[] = {
+		3313, 3275, 3320, 3246, 3279, 3257, 3234, 3269, 3255, 3239, 3286,
+	};
+
+	for (unsigned int i = 0; i < priv->num_sensors && i < ARRAY_SIZE(slopes); i++)
+		priv->sensor[i].slope = slopes[i];
 
 	return init_common(priv);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

