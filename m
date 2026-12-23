Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030779;
	b=4Jja2bGXYT16nil06C2xyX5d+WBrn8euy7M1SPcsmLXpz2kWpr8lc/UqIZEpuM3KqE5C
	 bYBYAzTYREvMfFsLwn9XgID1YWFgaYfS0yVyXdBpVMXibWzJQoloJwMxE5Xhcql3MwCBE
	 6uxb8pQuOwa0v5ySe9z1fbdTVbdZIOywIX0QOj7/7NY6sK7Y/Jj5M0UuYd77rZJolGpWr
	 ETZHa107LG4+M86OHu3aMm/nq9IkRRR0M0Mbh43PR3Uy7kjOGcv/IK2H50GbSpuurhBMo
	 PBulBdwWVsNJmQMEUetanvogfbRfytbZRZy7Xn+srl2gLiv4Mh+yncNJTz80tY0rlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o7d5xhKS2J9umxMXfz+anqXN7oA3d6P5LEO8dM34QpY=;
	b=kjpHOE3ZOz5r9PFbTeYkAUJdyq971+m8qVB1k3d8ou6yKxXa95nfJPgWGL0Dkyy8uQ4A
	 HX2vJfDmN+qgo/9tKZZJOa7dciOUSzMm7wpTjGfOXO/e52beQKJHLdnqPeftR2WKklVlw
	 BYJ+/LQJ4blwZzfjaRoo7RDWA34q0yndEo3dOXjGNJ7oOzAt66UzpX8OxQ8IF1kPtzleS
	 DEs3j6R3+vcwEoX7MoczP5JK0+sFrGtCxXfAmgd6YvYKrQNkS/sYVq1UmB4CNMLqdYzVu
	 uchAR35G5cvt3ocJUZ5u46ET/UBE1Ywfijx1yR2OCR2f8pH4sD/+2pBFyVEluOhfaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY+Fuc8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3801F606A33D;
	Wed, 23 Dec 2026 12:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY+Fuc8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1BC1F000DE;
	Wed, 23 Dec 2026 12:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030778;
	bh=o7d5xhKS2J9umxMXfz+anqXN7oA3d6P5LEO8dM34QpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aY+Fuc8cZ6gNlFcPmnhk4o8tzJiGYiTbqJyn06LIyDwP6Rj4pgwnEoHVz3Pqn+6p8
	 4kcpI/G0Devp+KCYlr53TtauettLckNNYoHbmFJWKLadbJwi+BHh/Is12SgcJTGsFr
	 o5OYXpZm8xiIkFf7FXl94apjI/sbLgNQZ4hwwrY39eeTPkIP5KNsDfCLJ/oetGH1Y5
	 h8P6VgypVb45KUUmQ3OvPly3USAKkJemVCVkhvaSDo/VjlUzphM67VvEQxLzKfJCYL
	 3+3FlZ/i7OjkRgKbRIYG7zGaOL2zIaCvth+6bpaXxLU7x0yNYfinGQ5rVGHUdkTgHp
	 PfheYN7YKirjA==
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
Subject: [PATCH v4 1/5] thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy calibration
Date: Wed, 23 Dec 2026 12:58:26 +0000
Message-ID: <20261223125922.157209-2-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc2.307.g244b56dba8-goog

