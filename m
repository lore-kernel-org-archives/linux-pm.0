Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524845;
	b=cGROTcEhnjFHlZkRff+xYMD88LgUxluXLL6GZ/Qgo9zrU14yTVul4CZXc5mf+kmFWdWt
	 DHicebPpvbDj73MKamMBcgwTdrA5wmewBlvfZaxsmylADclBFG2ve+lgwT46i1NFb8kxY
	 Ml8+wxJl7BvkrZxF2bYUcXFjvCJjn9xAkB7kfLkN1owzknM5bP9FvzjHPyPAij9bn6ZMF
	 VF8IskZ2u289CfblVcGusUCMkAj36zkGLdAUfoQiS2/ZtXhvuJBfdb5oQTgPldnWJL8PC
	 +AeECAHb27ADbe9MzvzDAC+HhwHX2QVsT3Me5Fr04Xguu9apMGRcTXvcDDjIFbMTfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZvoGBaZP2CJzRHgbBsK9dyad4UgG8z8XS5cMYl3OuQY=;
	b=kEQeS/ctRHj5+OvRdyzTCkfsXWqcbPYeKkAcOcclO7X6PvYh5mxuhmv0xkHGFnwAKJlG
	 Ak8UN0SQJDTzxh9zZL7QXOrPu1tK+xpJ+vKcFR7b7e2B/XKQkMadbv8wuhVwXDFZZaNpa
	 pFymI8MeE1hMzcmEXNzgdftt1mtAPcZS4sIMyQx0KcW+gNO/7tRZXp7x7/BUmHb6kcxv6
	 9ZXjyfszFqgXwFeGA2IHy8fqKGIbt3ifehNnSp34DN86+Sj41/RMOI/1X4aPtjCRrcWzU
	 u74VIb8JXTNxBHRKvEYWZc3ZbhxrKsmoHnpim+wnQ7yDV2gc0hsl+j1RlIxV4XqFpXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtZHyaoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68844606A332;
	Thu, 17 Dec 2026 16:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtZHyaoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7DC1F000D9;
	Thu, 17 Dec 2026 16:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524845;
	bh=ZvoGBaZP2CJzRHgbBsK9dyad4UgG8z8XS5cMYl3OuQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OtZHyaoQ1N4ErRXlsowSZ0oFrb+5ZrIaF6j0rUXJNIcWK0x6n6Wv0ETS2a0ymGbz3
	 P54+MxLsNlOu2kZwuj+5eOo2TAnXksUUDkwAV02aC/f351wqr6acLJO7LIgqbqa95G
	 1MbRz4dxP/3gyFVV4Q8Xlh0QszsKeI0MTtLiHClWRjujI/bNF5U1k5i9o8zISsn0s+
	 TpmJfUPPZuMvaDreSkyQaxFUm5cPNI72CEUwlWHyqpc7b3xP6i38mXZ8s9fOxxUBgd
	 4JtmWEkoEgGCwEgA+M5lx0mRkizbVds9dBf9CMQUu3FtJtnffehTshA36Z8+l0Wwen
	 fQtBKCt83w1UQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] thermal/drivers/rcar: Disable delayed work and free IRQs on remove
Date: Thu, 17 Dec 2026 16:25:33 +0000
Message-ID: <20261217162622.3203486-5-lee@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rcar_thermal_probe() requests shared IRQs via devm_request_irq() before
allocating per-sensor driver data, so devres frees those IRQs only after
rcar_thermal_remove() has already torn down thermal zones, runtime PM,
and per-sensor state.  Furthermore, calling cancel_delayed_work_sync()
while the IRQ handler is still registered allows a racing interrupt to
re-queue priv->work, and an in-flight rcar_thermal_work() can re-enable
hardware interrupts after an earlier rcar_thermal_irq_disable().

Record the requested IRQ numbers in struct rcar_thermal_common.  In
rcar_thermal_remove(), first call disable_delayed_work_sync() on every
sensor's delayed work (draining any running worker and preventing the
IRQ handler from re-queueing it), then permanently disable each
sensor's hardware interrupts with rcar_thermal_irq_disable(), and then
free the shared IRQs via devm_free_irq() before unregistering the
thermal zones and tearing down runtime PM.

Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
Cc: stable@vger.kernel.org
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Call disable_delayed_work_sync() first, then disable hardware
   interrupts and free shared IRQs via devm_free_irq() per Niklas
   Soderlund; add Suggested-by
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/renesas/rcar_thermal.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..f4e93052d81a 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -39,11 +39,15 @@
 /* THSSR */
 #define CTEMP	0x3f
 
+#define RCAR_THERMAL_MAX_IRQS	2
+
 struct rcar_thermal_common {
 	void __iomem *base;
 	struct device *dev;
 	struct list_head head;
 	spinlock_t lock;
+	int irqs[RCAR_THERMAL_MAX_IRQS];
+	unsigned int nirqs;
 };
 
 struct rcar_thermal_chip {
@@ -378,8 +382,14 @@ static void rcar_thermal_remove(struct platform_device *pdev)
 	struct rcar_thermal_priv *priv;
 
 	rcar_thermal_for_each_priv(priv, common) {
+		disable_delayed_work_sync(&priv->work);
 		rcar_thermal_irq_disable(priv);
-		cancel_delayed_work_sync(&priv->work);
+	}
+
+	for (unsigned int i = 0; i < common->nirqs; i++)
+		devm_free_irq(dev, common->irqs[i], common);
+
+	rcar_thermal_for_each_priv(priv, common) {
 		if (priv->chip->use_of_thermal)
 			thermal_remove_hwmon_sysfs(priv->zone);
 		else
@@ -444,10 +454,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 			idle = 0; /* polling delay is not needed */
 		}
 
+		if (common->nirqs >= RCAR_THERMAL_MAX_IRQS) {
+			ret = -EINVAL;
+			goto error_unregister;
+		}
+
 		ret = devm_request_irq(dev, irq, rcar_thermal_irq,
 				       IRQF_SHARED, dev_name(dev), common);
 		if (ret)
 			goto error_unregister;
+		common->irqs[common->nirqs++] = irq;
 
 		/* update ENR bits */
 		if (chip->irq_per_ch)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

