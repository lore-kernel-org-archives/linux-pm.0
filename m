Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327765;
	b=DISiAl4WAVz7xO0H7vtcJSSJ1RjsnQaQkptP4viHS+DIh5bLCkyYp611xM0YTY4ytpKD
	 nouP6vfmjZyMim8tex33q/11ZM/ftz46BVDdKOzEExRZR8LRX9dd49oyPVXNnqNKHw5OW
	 XWeaWrCpnRRXBaZBHlHucjsuHS+7vVCeBnbMHygjsSn36ZauOpQUMKnRyKkxUHhxqpgZV
	 P+IsjEJKnjIWpPOj/BK002Z8EKVVqf5cZv7SGR0hDBIr2PzMyKuGC2TSWyLH2CQR8n/fv
	 qC+unKfOWBAmLOiXfQYwLeefI1GMI5jOjVsDOx6q4Ycu41gaSQFAzkBsW/TgoU1OKpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jDRhEfmitS1tnHk7zz4QzNQtzM33UcIiTUi6dgrwtVI=;
	b=ho4jWkvw82ACfLWpm4gg4TanDuh0LP3AsqFWcSl2ViWMAj7Y6PfbPDNVmQFB/tmCiOM5
	 ynybYuGFGK53AE9fNHzUkC2cXuOCtqBtezXe549iD58ys6lglBvPvrBFhRsMzadWprSPy
	 uk+BlsEXa9WtxzMlCJbi4dzpyGBAMKFpeXBvm13I8ElDhCtx5ipxVDKxLZ2/vim1wIMDf
	 ruGKhh+Y07jWHHKEe92J8vleEGfx+7rdWF7odcewiL1wWGEWJ9y+5Ka/y2TLC1qs2gbyG
	 VaSAWy3dPtXjJq5PvLhBLo1EhM+dGes6HyPGD58rsCdhcY9hoWR1W8NVDwfEZeU4GJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLTZSb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC63606A322;
	Thu,  3 Dec 2026 19:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTLTZSb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BEB1F00A02;
	Thu,  3 Dec 2026 19:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327765;
	bh=jDRhEfmitS1tnHk7zz4QzNQtzM33UcIiTUi6dgrwtVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTLTZSb39YyzcN4Z/WdRKPodv97RlxeSgQ76wVZatrMNhtux8AY/GAYmH/PuDmWAn
	 9ftDLqz9h1KOrdQIr6y+YQjZlXFOnxShD277aWUkIXBqKOBy4ej4N52/FyKyUdh99I
	 aZkjEf3H7+bon4ItTJi0l6A7W73MaHAvUdFW2Xh5R1aI44SNKal07Sw78w6Iq9h1Cp
	 GhfIY69VYqmr4MNwM+8t4S2wExOpmj/1xIPAiBmBn8FOmmg3vgmYZNHPxU0NRCKu2x
	 DvZt/WOsPEIK7lm0dFgGG4rQfIzK7sLIeffWPJNQYc+sWC7GaVpReCXz+re43P/fGT
	 jjeDJ4QGvkrpA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy calibration
Date: Thu,  3 Dec 2026 19:54:15 +0000
Message-ID: <20261203195529.3063246-5-lee@kernel.org>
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

data_tsens_v1 allows up to 11 sensors via tsens_v1_feat.max_sensors,
whereas calibrate_v1() passes 10-element stack arrays p1[10] and p2[10]
and the 10-entry tsens_qcs404_nvmem table to
tsens_read_calibration_legacy() and compute_intercept_slope().  With 11
sensors configured, both read past tsens_qcs404_nvmem.sp and overflow
p1 and p2 on the stack.

Reject legacy calibration in calibrate_v1() when priv->num_sensors
exceeds ARRAY_SIZE(p1).

Fixes: e8c24c6f5d1c ("drivers: thermal: tsens: Add generic support for TSENS v1 IP")
Closes: https://sashiko.dev/#/bug/linux-cb651f32-9e59-4f52-9175-a61de369ed59
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.911.g883d8bcb20-goog

