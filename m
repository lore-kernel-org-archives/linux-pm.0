Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737231;
	b=BX4XvoowPfUqqAKyMzRCOkqE0e8hs7pCKq3+rSP/+x9JSYJWJXaFR26OWj9pCu6BuzvF
	 9cXT3tnWMn48PrG5hHPMoLGrqcWQFoF0OmztmlWESX6mmZSnLZGQcF38XUH/GpvS9Kx1C
	 vFQVlyInAotPCXq9SQVAbIywjnYHZAeS9CrIplZjWQNvG0IW0YME5KdTtnTvWE8U4GUNu
	 pbGNUxR+j8tWyjjR9FGpF4LpISsKf259PyAXPnQiMzioHK6P5JH3xFw6MvC2vlD+xlAxC
	 ACut0HUG4rgMJJ3fMWHuRdKn1WHW4k7unA5G8gHiT4jnwrVbR+2OfRiwCX5VCAkM14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737231;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hUmupfOv6UG/JDfo0HCOts14oo7vXzXVBqan2bfOD+g=;
	b=mEq8UAma9VVcZXbTchaf1ZaFMAYnqs9NhaeBDpjNto8lpJQxOrkEaBNDhrr7X7v7fVZw
	 t/RX0IZ1YCm0hdxzuhnitinD+0qvl0jk12/jyQ0G6T1aUcquoNtMbtX8Xp8qrhxNErvXv
	 Kk5/VVE4ma7Y8cBNSxTOTtUQYRA0g9WPuhTBdDtukjdrBrBOiYr/CcRqPxOx9CPPQqlxB
	 ELu9vPPUvpZgZakG+8Yxww/m1pzNSIAWEWJK8n8DfXj72ul4beTRPtw7pJZtYO8ZdAD+E
	 E5cW4hlwnseyBV8VAreb/9jsBxuJCVWc7IFCjQUuoF3QTIR2ARr9UczMpqdHdcGhr0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap+0pSOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040A7606A31D;
	Tue,  8 Dec 2026 13:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap+0pSOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07521F00A12;
	Tue,  8 Dec 2026 13:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737230;
	bh=hUmupfOv6UG/JDfo0HCOts14oo7vXzXVBqan2bfOD+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ap+0pSOaFM3E3QcsebQT24OTfNLe7pYO5JvkZF+dK4uAEwkKisTZ1i5Ao9qwr0C0N
	 0r3FpEFRgaXW/5tS0i0lrjGoAM43Bo99KFqXSg5W0eRDFPg22TWnS6Ojyg171Y2+G1
	 zLzss77QnchH4viGtb6VqdYKA0q8nGsCmnlUexr5OQDj/ioxKQxYoNmTYf/8qde5TB
	 jLknHZwo2OxY3Aie5CgcS2VmkYh/OQMuR2QJ9hO6kPMQpbboa7PYmUjOrhRJzT0aeK
	 oYNSAQ1YP6cXy5D6ud2FsKs/SQhEOTaIZqdaYMUGFjR71HaWpWuPy0TAJt/wA0AIrT
	 n9pdRvJa1pF+g==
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
Subject: [PATCH v2 2/7] thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy calibration
Date: Tue,  8 Dec 2026 13:39:03 +0000
Message-ID: <20261208134006.225299-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208134006.225299-1-lee@kernel.org>
References: <20261208134006.225299-1-lee@kernel.org>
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

Propagate -EPROBE_DEFER from tsens_calibrate_common() so an 11-sensor
device using nvmem cells defers cleanly when the nvmem provider is not
yet ready, and reject legacy calibration in calibrate_v1() when
priv->num_sensors exceeds ARRAY_SIZE(p1).

Fixes: e8c24c6f5d1c ("drivers: thermal: tsens: Add generic support for TSENS v1 IP")
Closes: https://sashiko.dev/#/bug/linux-cb651f32-9e59-4f52-9175-a61de369ed59
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/qcom/tsens-v1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v1.c b/drivers/thermal/qcom/tsens-v1.c
index 7bda8e6087c4..12fe0fbefad4 100644
--- a/drivers/thermal/qcom/tsens-v1.c
+++ b/drivers/thermal/qcom/tsens-v1.c
@@ -49,8 +49,11 @@ static int calibrate_v1(struct tsens_priv *priv)
 	int mode, ret;
 
 	ret = tsens_calibrate_common(priv);
-	if (!ret)
-		return 0;
+	if (!ret || ret == -EPROBE_DEFER)
+		return ret;
+
+	if (priv->num_sensors > ARRAY_SIZE(p1))
+		return -EINVAL;
 
 	qfprom_cdata = (u32 *)qfprom_read(priv->dev, "calib");
 	if (IS_ERR(qfprom_cdata))
-- 
2.56.1.987.g2ec0ab4260-goog

