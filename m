Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030828;
	b=Ru8ZQH8tTYOHKFNaQwCXC6PmdlEDb0qKdmTCPOuqikEz15u+buH+SjO61VmR+4q7G8zQ
	 7AkLy8ZAAkh9s5C0IKGqkIaYdxbXWMCAqSCZ6ddenRwLOM9DQ8ikFaz0jRt7PjiTD5L20
	 h76tljL4KyLjK9HPYfSJRKtJkyTEC0KZ4JD0tTkanOoiBAkPsFQT6Go498w5DC0pPz0j2
	 38KKi7LBpYUF4j71xBdzFEAJD8AqfQf3d1Iv12KMNZBiEDbHDZmKctqE3j3rlQxabu95E
	 bgDwyJiAuySTazohJRLz0wDxL41ovxzmFuRf/6H8MSLtfdcgIx0MAFOjDhrS0FyJQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n2a6g8QoD1GNeY+6S54699S8rJPOxSj4nhA1lQJgdAQ=;
	b=1mvbbvJjsQFNpBZC+BwsjaianrAS0rfwVpTHXO6dVn3fHb0yw746BLYZCk9hdFQ4sFjL
	 o1HTh1Lr+TcT8SvicbUpheWHotmeWcFFKJEAsYNnpQVBY9CCJyGuF83HVfc3Bwbz54Uwc
	 wS+noEseYdwMNGWTreqEy47yBqCUdHE/SiIp+rcCxEV//cE4Y+YFhgt7XVChnYTg5DevR
	 Wspu8FvYFUI49i4PGtJiKPqrRkznSpXmtY1yeP2pH2jAlTk3CfaXy7MengVVkuVoU4EXK
	 IMP9atpQp+nFn4xms7JIy49yUK/U8h0nqm6NoaevrAcGD4pnvRhFGp/0eV6Y/46Wg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNEXbu4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B9D606A68C;
	Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNEXbu4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A691F000E7;
	Wed, 23 Dec 2026 13:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030827;
	bh=n2a6g8QoD1GNeY+6S54699S8rJPOxSj4nhA1lQJgdAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lNEXbu4xKlvE5VmsoVmj+X+lJzIz865G82HJ9kh/FpYAHFhyXCeeFToXNqlbufZ8D
	 BL65Aozt6xgEMBX3OAIXeJ9Us92+3M2rcoMcwh8ezImNt/+aIU9oXnXlIpuUirYhhX
	 6TfX1NE8mtLEcS32asyu/Mv4ZmxHgRZrf60yuGsp56UBGG2OJ2hUByiPKlam4sh7gf
	 G5oFqMCYeQVIVikFomYQV0UyvEFvCvk2LaOUf3baAnwmBNQM2u/EINFF/dAkL0OgLT
	 jH9NCNeOmbxVIqWyDVUlF5jit5aPEe3PTOYst8p3zAcesj3fb3h6k1MGoJAwYFksri
	 OaoPf35TvFy1w==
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
Subject: [PATCH v4 4/5] thermal/drivers/rcar: Disable delayed work and free IRQs on remove
Date: Wed, 23 Dec 2026 12:58:29 +0000
Message-ID: <20261223125922.157209-5-lee@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rcar_thermal_probe() requests shared IRQs via devm_request_irq() before
allocating per-sensor driver data, so devres frees those IRQs only after
rcar_thermal_remove() has already torn down thermal zones, disabled
runtime PM, and released per-sensor state.  A shared interrupt arriving
during or after remove can therefore invoke rcar_thermal_irq() against
clock-gated registers or torn-down state.  Furthermore, calling
cancel_delayed_work_sync() while the IRQ handler is still registered
allows a racing interrupt to re-queue priv->work, and an in-flight
rcar_thermal_work() can re-enable hardware interrupts after an earlier
rcar_thermal_irq_disable().

Switch to non-devm request_irq() and free_irq() and record the requested
IRQ numbers in struct rcar_thermal_common.  In rcar_thermal_remove()
(which is also used as the probe error unwind), first call
disable_delayed_work_sync() on every registered sensor's delayed work,
then disable each sensor's hardware interrupts with
rcar_thermal_irq_disable(), and then free all requested shared IRQs via
free_irq() before unregistering the thermal zones and tearing down
runtime PM.

Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
Cc: stable@vger.kernel.org
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Switch from devm_request_irq()/devm_free_irq() to plain
   request_irq()/free_irq() and cap the probe loop with
   min(chip->nirqs, RCAR_THERMAL_MAX_IRQS) per Niklas Söderlund
 - Rebase onto latest linux-next

v2 => v3:
 - Call disable_delayed_work_sync() first, then disable hardware
   interrupts and free shared IRQs via devm_free_irq() per Niklas
   Söderlund; add Suggested-by
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto thermal/linux-next (no functional change)

 drivers/thermal/renesas/rcar_thermal.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..014f991b7e0b 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -10,6 +10,7 @@
 #include <linux/irq.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -39,11 +40,15 @@
 /* THSSR */
 #define CTEMP	0x3f
 
+#define RCAR_THERMAL_MAX_IRQS	2U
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
@@ -378,8 +383,14 @@ static void rcar_thermal_remove(struct platform_device *pdev)
 	struct rcar_thermal_priv *priv;
 
 	rcar_thermal_for_each_priv(priv, common) {
+		disable_delayed_work_sync(&priv->work);
 		rcar_thermal_irq_disable(priv);
-		cancel_delayed_work_sync(&priv->work);
+	}
+
+	for (unsigned int i = 0; i < common->nirqs; i++)
+		free_irq(common->irqs[i], common);
+
+	rcar_thermal_for_each_priv(priv, common) {
 		if (priv->chip->use_of_thermal)
 			thermal_remove_hwmon_sysfs(priv->zone);
 		else
@@ -416,7 +427,7 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 	pm_runtime_enable(dev);
 	pm_runtime_get_sync(dev);
 
-	for (i = 0; i < chip->nirqs; i++) {
+	for (i = 0; i < min(chip->nirqs, RCAR_THERMAL_MAX_IRQS); i++) {
 		int irq;
 
 		ret = platform_get_irq_optional(pdev, i);
@@ -444,10 +455,11 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 			idle = 0; /* polling delay is not needed */
 		}
 
-		ret = devm_request_irq(dev, irq, rcar_thermal_irq,
-				       IRQF_SHARED, dev_name(dev), common);
+		ret = request_irq(irq, rcar_thermal_irq,
+				  IRQF_SHARED, dev_name(dev), common);
 		if (ret)
 			goto error_unregister;
+		common->irqs[common->nirqs++] = irq;
 
 		/* update ENR bits */
 		if (chip->irq_per_ch)
-- 
2.98.0.rc2.307.g244b56dba8-goog

