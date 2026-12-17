Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524799;
	b=qOZlyOLjtnOD0S5q1rophAxJ25lCVgu6HTTFACIW+tgbx5dXxoOYn3cRldhY6UGhZQCQ
	 TnNyJEsS9lLZeHNcziysIT9MAlg6aB030N9CVcnXnJtMfPlgekJtmB0mha9lMGn5CpIZ7
	 7YqhhARd/6is7iWDFCiiyLwuPdut4uN+JpHmAjBcFAHCanj4ex50saX9AVJjgMITAgsIJ
	 g5fBOZrxw1JkXuqPiHRyIeMuBdTtj6CMpGNRczCc3srH16QNuJXt85We2HorT2VpRBkQ7
	 AC0bfcf5f9T24LINIMjMiTxya75oKnTJuZMdHiqb7ThPH8anm6Wxd8G56R9hKr4qN+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VJzshgiKmYkAC6Gcp+FLFhgIbi02MRAr+Ig8LI9Lbu0=;
	b=hXm+R6xUtkcC68MzFUkk0g6lFjcDudTmP1NbLdftycvJg7eG3Uahe+f7XDDk6DWXIgWs
	 zwvUogpMGyxPKdB3NDg2RR1lqqHTyfUydgP7babvqJlNP9u5Ylz7XrlKLQg65KWVbaIa4
	 NXzO/iyPImlx+JO35pe+kMKSH71BducHrdT81ypkkjU28MC8UaWyKsKyj8XqEgKjXZcrv
	 8UuxMAg5rYzeeCOfwy9fflm1E782CCpN4xcP/jQ26ekvc4AlimHxxeBlWgcf9aSBlOMEb
	 ovAXIqLKMr8RZzITlfuVXiuS/WlNgs0/FkaNrxMg21skfmnAh4yKM0scXIkH80HjN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpELuCDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E54606A32C;
	Thu, 17 Dec 2026 16:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpELuCDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA341F000E7;
	Thu, 17 Dec 2026 16:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524798;
	bh=VJzshgiKmYkAC6Gcp+FLFhgIbi02MRAr+Ig8LI9Lbu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UpELuCDn41Et6a11xv9SmUs9nfbSpNV7RhaEUjfU7ETTqhfM7I7u+h1njU7x7BDmu
	 tA3WWX970gvxn3b/aNwSaBLMH8kto3kcFGCw00MEwYUo7x6sfVRF9GeVnWW/AFB2QM
	 CQDr9i+PbrDp82dvfONmi3QNH3VwacFdfKrf/KIVFAd8I2T62tGVhAjBxxIW5ov6ak
	 j/JvwKT8IXxl0NbUz/D4CVJaYZR8h6HtWJNcGCkTQ/eUVeKQXgiwLsla9rBVsnn6as
	 093gEPXUcNqfKaCzltLCnYtxoB2NzgQ18XKGpTdD8JRIBxTBWsXfwcuJljyERzlQAM
	 4tcw8cGcqbsQg==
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
	Eduardo Valentin <edubezval@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy calibration
Date: Thu, 17 Dec 2026 16:25:30 +0000
Message-ID: <20261217162622.3203486-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217162622.3203486-1-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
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

data_tsens_v1 allows up to 11 sensors via tsens_v1_feat.max_sensors,
whereas calibrate_v1() passes 10-element stack arrays p1[10] and p2[10]
and the 10-entry tsens_qcs404_nvmem table to
tsens_read_calibration_legacy() and compute_intercept_slope().  With 11
sensors configured, both read past tsens_qcs404_nvmem.sp and overflow
p1 and p2 on the stack.

Only fall back to legacy calibration when tsens_calibrate_common()
returns -ENOENT (propagating 0, -EPROBE_DEFER, and other nvmem
errors), and reject legacy calibration in calibrate_v1() when
priv->num_sensors exceeds ARRAY_SIZE(p1).

Fixes: e8c24c6f5d1c ("drivers: thermal: tsens: Add generic support for TSENS v1 IP")
Closes: https://sashiko.dev/#/bug/linux-cb651f32-9e59-4f52-9175-a61de369ed59
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Only fall back to legacy calibration when tsens_calibrate_common()
   returns -ENOENT (propagating 0, -EPROBE_DEFER, and other errors)
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/qcom/tsens-v1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v1.c b/drivers/thermal/qcom/tsens-v1.c
index 7bda8e6087c4..3c92ba5f541a 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -49,8 +49,11 @@ static int calibrate_v1(struct tsens_priv *priv)
 	int mode, ret;
 
 	ret = tsens_calibrate_common(priv);
-	if (!ret)
-		return 0;
+	if (ret != -ENOENT)
+		return ret;
+
+	if (priv->num_sensors > ARRAY_SIZE(p1))
+		return -EINVAL;
 
 	qfprom_cdata = (u32 *)qfprom_read(priv->dev, "calib");
 	if (IS_ERR(qfprom_cdata))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

