Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737277;
	b=xokG6MYpuAatOicNNOttnunwHArYXLhPKCzkwN3MXN2srPWBql2e+CW+kQcyayG7YvAL
	 kSL9/Sb53uh5VLUnZTESdROakQkIRThIB8KaC+ouxQoiRiiTjdspl1xBaCB/6B5IsvhWf
	 /iO7Z0D57D4bKGdJUMdWa2LMlO8rJLpLfbrKp8nIMcqfUUWroaS2ovXHbz9aGWJ52273u
	 ou6x82/tazVQAgak/2KRzLfOVQuJd9t6mFYJQI1BRU/Q2WxBSbPjNKsBz9svNgIkO7OUD
	 MjUC+a//ugaGb/Igggl3H/XsgmYBRMPYZd1+pCYcnBAJnPZARh0CJV1yiQwNzPsiEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MWL0PihCronPluvG51BWn4vhoSLW0BTE8ogrfP5ciAE=;
	b=HwIGnbD/1PQXXiZv8rd4wWKbYRZzSnrRi43oY5a759Uc2Crbr5LHUlmQSi5VJ0odfJtg
	 c6AeeES8+kmcYBVOHLgu+IWkvdZajvVW0U7MIk0q2ehLzz3o6k/PiDWpBd1JUjXrr3A6l
	 A6MVjC9vbFpGUMeHA2SspgfliSLYxvZ4vzHCcLeTJgwg3n+9Ju/37lqKl6kinEV4Deakd
	 XCoiG0f1DuZhl3I1wT5/zV5ka6tZBovqefRF9XKw9PSJsFg6DgceCKkmv2Xpj9u+Wqnnp
	 spYPONBCJxQMKghwWCNCPjLoCEiADx3KRQgQhWRtcEC9QjVesYTOxzLblDIdf1tb8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Ia4TKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76705606A32D;
	Tue,  8 Dec 2026 13:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Ia4TKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4F31F00A14;
	Tue,  8 Dec 2026 13:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737277;
	bh=MWL0PihCronPluvG51BWn4vhoSLW0BTE8ogrfP5ciAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5Ia4TKhv6S6PChhn+xYsSOfIVs4BDCvwZLRKY/9h/PA40iaAKpwtl6dcg2aLhEt1
	 NZt1RJe/fUWsqKF4vAkARoTuQjbNe4ahoHdanXn1pfJMq8x3iu1l0ylboJEO7WECHb
	 7YZAAHdb1Gx+q/wbmdqU42ylvVI4G0iNtGe/B9cJYCOwaEkS9+FXQrXZqTMPx3slfj
	 mIgzodD/uPwp9awF8UZYpwfBxFzIHfFV1Ybd4mvUDBjN5p1lAZzzgt5YoG/veV7Qu2
	 3RW/q2HDzWaq8nEtqcPdXdvfU9NkRyCheDC9/Yug9AKlv4Kum0TjAyhe/6GyQEBPg9
	 +8Qx8TAl6mD3Q==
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
Subject: [PATCH v2 5/7] thermal/drivers/rcar: Free IRQs before cancelling delayed work on remove
Date: Tue,  8 Dec 2026 13:39:06 +0000
Message-ID: <20261208134006.225299-6-lee@kernel.org>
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

rcar_thermal_probe() requests shared IRQs via devm_request_irq(), so
rcar_thermal_irq() remains active during rcar_thermal_remove() until
devres teardown runs after the remove callback returns.  Because
rcar_thermal_irq() drops common->lock before queueing priv->work, an
in-flight interrupt can re-queue the delayed work after
cancel_delayed_work_sync() has returned, triggering a use-after-free
after devres frees priv.

Record the requested IRQ numbers in struct rcar_thermal_common and
explicitly release them with devm_free_irq() in rcar_thermal_remove()
before cancelling delayed work, disabling hardware interrupts, and
dropping runtime PM.

Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/renesas/rcar_thermal.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..3e02b16084b4 100644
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
@@ -377,9 +381,15 @@ static void rcar_thermal_remove(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct rcar_thermal_priv *priv;
 
-	rcar_thermal_for_each_priv(priv, common) {
+	rcar_thermal_for_each_priv(priv, common)
 		rcar_thermal_irq_disable(priv);
+
+	for (unsigned int i = 0; i < common->nirqs; i++)
+		devm_free_irq(dev, common->irqs[i], common);
+
+	rcar_thermal_for_each_priv(priv, common) {
 		cancel_delayed_work_sync(&priv->work);
+		rcar_thermal_irq_disable(priv);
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
2.56.1.987.g2ec0ab4260-goog

