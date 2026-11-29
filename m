Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937480;
	b=M72HKvV6itwihetLOfqnszSho1o3rP3henfrHf3mBZxfsIiZUpY9f/OQkDxj3cTZekOg
	 y+wfdqzCZK5IZS02Ck2h5zRR2RWrdv7Ff/KA+0si5xRI+UL3bH1yhOdMoXFooo57KgR5T
	 lKjGaNxo1xlt0RIaktmQapsSnQd67vetAmHNBSweHwwe33H5aR6ZnESme2w24/bDaYKhA
	 8N2dV9PW03hiwcLzyWL7GVVR3PmDu5Zo74hwUy9Q3584EMXHdcJj1XNWxf0WS2z/x8QZv
	 lqB0OPI8toz+jCugO2AADjQoJ9dm+9PonHoL0PZIYjmiHOBKoZgTqAqxP7tAfSY5A6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=db7GIFRQeQ382RLlFp+wsrlsbwrctsi8R1Fo53YnggA=;
	b=RUYPAKu+IQGxnSIaV9c1XG03we5hWgMICbMhUIMUWr/3rcSLkJVqG0z94F6/WUnF49Qb
	 ZnWgHhR63ydYmI7M0gLEWD0IjHnJ3Yyoiid3tZ0vdlFSYPHiQnPwaFproX+TK+9V4Agph
	 noWRq+Czg1Od1OKk88Xiwhb/3Fhc8EN8JSudEouP7ICIebtpKr5eKIWxXbYaVIDVtGllT
	 TEOakJExB72wqmAFdsoZ5fS6oV6+aSlZbVdMd6pTuxlhKeiweQfkPcRQF5FCApvRA7yWQ
	 rVTU8C17HnHupN0xlRbmyPuG9eCmXGjX5Zjn3iH/bljgn6uxliLi7xvzmma1JS797Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgT+1G1Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0872F606A31C;
	Sun, 29 Nov 2026 07:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgT+1G1Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937479;
	b=IDYxiElS0mDY8wys/iJofEhJE+tjrGmOzi/czXZxEObH9kkF2cjpQiMpUm4vO3AeWEs0
	 nrufK7BwKYMoMbspn/QmkT6VgfC06pm01ZWv/YDO49mEIMFArwtoX62BzcE0LeEIC5xiZ
	 RqTT6bAMue9gi26u8KLK/SrO2E6T4PRdSX3YtFOBnGR5dPsIN0DmF4N69XZsP++Fg7g/s
	 l/pMDZ2ka6SwregM5FEqpamrRc6EVOeMO/m8mQVPA1KioEn/OdzKaLbmcqJI0DKzF8yaA
	 w6E6T89mEPo1gJ6ktmtOfjJwaQz7rm9IBdzaujoOsMviVVwdQs9U4h365MAFvwQPOLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=db7GIFRQeQ382RLlFp+wsrlsbwrctsi8R1Fo53YnggA=;
	b=IwAJ/sOv3/3OM5g2lztKZWeZucD0d+7vU7/3p/5Ows62MAflpdNtHDjOybZbaDHWtuM+
	 5ZN3ErGx8IsdheDMu3rdMoqT3QDs2jx+kJ03C7amfhlgFx+11chnnPazD5/yXZ+UkHKsi
	 TpC7E7AcF3XeaJbI1K8sU49WCKOsRkcmPlUC6S8zwEZNekFcTabD/Cdy8qGC2m7X4/klr
	 P0gJqY6qOKEvgCclBCpgkRlcS3eLsXar+krCMQskKNAy03/11Ib9snNSvgWYYXjyWcqJr
	 Hy85/m7D2ZoCBidrYGPGtiTTbQ6KTYBUXOG++U92HpEfpF5XUbhcJb7zQtOs3w6T3eQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C8BD1F0089B;
	Sun, 29 Nov 2026 07:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937479;
	bh=db7GIFRQeQ382RLlFp+wsrlsbwrctsi8R1Fo53YnggA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QgT+1G1ZqbegXQhiNEsA3BJN45fuI8L3A6qqpZfCyCYub6GdjWJ7hn7465bboXkV6
	 e/nBvuUC3n9fGhPpSsWGHNZjN2g2LImpczLsg5IdXY/RD46ZTT0NcpQTEM+x5K6kiF
	 5bQcwO2e/IyfiDlsfXMzr0NyjvCpFZGTPDq3NnyRjur1rBpyFrJwUt3B7o+U2kF0TY
	 FMKGqBx/76GlcpNJWplQY9eUkWCKLP/dh/X24RRTTpXNujgfmd1AnAkznb9iUoHSNx
	 KOYbCmGQHspgK7WBoYh6zVIQFDXtDy1ANMAuMWQbWTltm/M555go0Fj4H3DBPMf0LA
	 7vK64nbipuRDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29D224E388;
	Sun, 29 Nov 2026 07:31:15 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:13 +0400
Subject: [PATCH] thermal/drivers/imx8mm: Keep the clock on until the zones
 are unregistered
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
Message-Id: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRIaSuIhbVDsYC6SAScXfF8
 kv+9y4QCkwCdXJBoIOFlzlCpwm40c4DKfbRgBmWWqNRgqvyplLWVZgba6nwBLFeA/V8fk9N+1v
 2biK3vXO47wdh4z0dawAAAA==
X-Change-ID: 20261129-s2p-d97-ac7239aae4de
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Anson Huang <Anson.Huang@nxp.com>
Cc: linux-pm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937473; l=3030;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=KMNAou5k3LyDCWhxjkTSbKxr+eotD9mG4etxL2ju1wc=;
 b=xyrBSyJVjh4pnEylevSl1fBx/bXZGjtZOc2FT+LusuYRaTODZX6C0bJLXSqDlMcyjZn8064qR
 +KBHjbMaJg9BZ4fAfn/dWtFNwHWkMYG9jhQdQCXfkoRKr9VeauvnN10
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The thermal zones are registered with devm_thermal_of_zone_register(),
but the TMU clock is enabled by hand and disabled in remove(). devres
unregisters the zones only after remove() has returned, so in that
window the polling work or a sysfs read of the temperature can still
call tmu_get_temp() and read TRITSR with the clock gated. The same
happens on the probe error path after the zones are registered.

Get the clock with devm_clk_get_enabled(). It is acquired before the
zones, so devres disables it after they are gone, and the manual
disables in remove() and on the error path can go.

Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monitoring unit")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/thermal/imx8mm_thermal.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/thermal/imx8mm_thermal.c b/drivers/thermal/imx8mm_thermal.c
index 8cf9d554a218..a2fed7076b4a 100644
--- a/drivers/thermal/imx8mm_thermal.c
+++ b/drivers/thermal/imx8mm_thermal.c
@@ -310,17 +310,11 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 	if (IS_ERR(tmu->base))
 		return PTR_ERR(tmu->base);
 
-	tmu->clk = devm_clk_get(&pdev->dev, NULL);
+	tmu->clk = devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(tmu->clk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(tmu->clk),
 				     "failed to get tmu clock\n");
 
-	ret = clk_prepare_enable(tmu->clk);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to enable tmu clock: %d\n", ret);
-		return ret;
-	}
-
 	/* disable the monitor during initialization */
 	imx8mm_tmu_enable(tmu, false);
 
@@ -335,7 +329,7 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev,
 				"failed to register thermal zone sensor[%d]: %d\n",
 				i, ret);
-			goto disable_clk;
+			return ret;
 		}
 		tmu->sensors[i].hw_id = i;
 
@@ -346,7 +340,7 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 
 	ret = imx8mm_tmu_probe_set_calib(pdev, tmu);
 	if (ret)
-		goto disable_clk;
+		return ret;
 
 	/* enable all the probes for V2 TMU */
 	if (tmu->socdata->version == TMU_VER2)
@@ -356,10 +350,6 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 	imx8mm_tmu_enable(tmu, true);
 
 	return 0;
-
-disable_clk:
-	clk_disable_unprepare(tmu->clk);
-	return ret;
 }
 
 static void imx8mm_tmu_remove(struct platform_device *pdev)
@@ -369,7 +359,6 @@ static void imx8mm_tmu_remove(struct platform_device *pdev)
 	/* disable TMU */
 	imx8mm_tmu_enable(tmu, false);
 
-	clk_disable_unprepare(tmu->clk);
 	platform_set_drvdata(pdev, NULL);
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d97-ac7239aae4de

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


