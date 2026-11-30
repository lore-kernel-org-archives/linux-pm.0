Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079429;
	b=2edT2hB8CMuo04R8iLZ5kD0inohuWuJZtcCx1rIXxXCR0B+tyWygnLU1AdtWwTkDtmN3
	 4aXnLQ1eTUpP2K9s4hcjGru9f3IQaYKJhG2P2cCo3DegD/fyY1+CumeyzeTVBdSAATp6N
	 WdutMcFUKcXaw1HjunooVx7W9QuH5912d8FzjKErCwgwZxAZpzouf3EWnXPUzRRi+Vand
	 OJ+CwURWNZUbpdgDEoWKCOVtQuj6iJvdFOgwBCVEYOgJK6vYHnKMzOkdiEI7GXmNig3BB
	 p+6lv1U9gC2N834UIfITybL1k3LTRP8Oj5rauPRmgmYK7tKOIWhWv+HCot1lRLUgsKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079429;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nAPWRPaPxJqekdUP2p2IXMgu7q6kenOIc3nDtqDpsCw=;
	b=nJDuMpRmUHGSPeEpwfjYK0oCpi2KT5sLIqvDaQVYKkECO2BP3L/D0CaNEXEA5jUBnfhG
	 pq33yBlU5WAl35SLylbFk+YQvxNmy4bPW1zTuAzRt4ntiOVWwu41hQATcjgHgYh+jmENy
	 s22eow1VqP9kvcmtUEbgmdL2DMvda8EDvqCzaKYv1vFGgyd83HKnI7W86sbdbqePcurPX
	 M3AHLU1Gq+JGg0L4LZh8pAbpNfrRG1vJfHDB6h0lisQTcXX8wmKwlBFtElk/7aZYnwLjo
	 q3J5nKqXS++G39DBq39qZ9TgK39xFm1TNKX/icTn8TBZ1ZiqxIEJNnxNjIFnvX4T1HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI3OcJlJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FFA606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI3OcJlJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079428;
	b=mKVMn0XfrDahI/ub7g/Mwrx4NKIY5bu19Akx4e6bmjeQmTZhpyc+H+UrMm7qBhxO3Vkb
	 HVL0Js8ZzT/mh3c7gk/jWiwfd6gK3mWSxrn8TIQd5XwBO/pQRkOF9+K1IoReZaiIETKt1
	 jum9ugu5hmthU4pCEXT7vZzFKuuEYoZmDMZrgdODCkhudnPcHxNaNBXqoOUw+nq6Xangl
	 4WgY96kkOBDpMVoqdYOeqrURgwxPGqtwb1QzR2Yb/ALWUKAL+vONm3+Ou/z+feKqLavPl
	 ipTND6YUkWEwhPcCUBZgqyumGC4FPRdBQZ7qNciyNH+GvE2PW/tnboD4FFba1d39lbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nAPWRPaPxJqekdUP2p2IXMgu7q6kenOIc3nDtqDpsCw=;
	b=1coIB6lm2pX1R76uShPvEvo9m8Do/SIMQntU15FA7C0XrDNx23smZVqd62Tp0vO3Hszg
	 JyUPolLfwa8uWEp+sHyHteb0nZac9b6n23v03DpZJfhQFz/uRAMWWDm8L+5ZrR8I10vcF
	 qhSr8kbQe31qmO8yoyE5z3JU0vIU94U5s+iPkSOS6sIQcW/yiUEVdyuTfr+r25yH/bCAu
	 roxZsAtlCLQyQH+rKo3m2t4bxqiM8yF8BHIcF0SKAdSUAM8aR/6YiEp6Y7xgofFOHejZF
	 GKXh183wfxrJmWWjMplVdhFGgtixpgI09Mq7jhkq2/8GTSeqaX/soCN+WxivPrTxIDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 816221F000C1;
	Mon, 30 Nov 2026 22:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079428;
	bh=nAPWRPaPxJqekdUP2p2IXMgu7q6kenOIc3nDtqDpsCw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GI3OcJlJmgsPJNnpZvhZcYrDHEt5rvthilBx+hLLYndC2FLdtOJh8zC55nfDBl9H1
	 FYZ7/naHZ87Sm9wSTi+pgDZYNnatBBhGyxN3GE06QgWgBC1XrwZg8T2GCFPYJt+2cO
	 eAOv3sWlOFqUowohK/lQZfFA9re3osGPfT2LnhTLtB7UWjwg65J3wgQXKhZCe620aN
	 g11x+17m3jtUo6nka5V7R09m8kRH59Fg32x7cxpA+k2K8zOE+PRzglQ/9rLzyNIhzP
	 TAcYWn+jyIK9uTN0WPFL7iwhrgTvsrep8gQZEE9/NN7oG49sY0nH0olPLPEY4fL0KJ
	 L0TkOnQ62EiKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0EFA54EACE;
	Mon, 30 Nov 2026 22:57:05 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:57:02 +0400
Subject: [PATCH] thermal/drivers/stm32: Turn the sensor off after the zone
 is unregistered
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
Message-Id: <20261201-s2p-d100-v1-1-de2b3253b738@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBMcicCuEi3KxpoWJk5FEN09q
 +UH/3sXCCUmgaa4INHBwmvIwLIAN/dhIsVjNhhtakRjlZioRtRa+dr3A9rKWUeQ85jI8/ldtd1
 v2YeF3Pbu4b4fTtwj5GwAAAA=
X-Change-ID: 20261129-s2p-d100-f6fab194c9ce
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 David HERNANDEZ SANCHEZ <david.hernandezsanchez@st.com>, 
 Eduardo Valentin <edubezval@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079424; l=2269;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=UUarzhKlXxo8Kzl5/CwVwG5hKVosZgMdllj+jQDohpE=;
 b=DrGDqfeVmtBOdn5uEJfvJlE3r/yZW2xx7+lsOgVsR0b/0jqcTZSh8jaWISOiWnqHdpR6Ohc/T
 y//BPCIstiFDtdP6aG6ZUjqsqcHnnquCLKBRyNKUs1+hOf5XcBBvyB4
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

remove() calls stm_thermal_sensor_off(), which powers the sensor down
and disables its clock. The threaded interrupt requested with
devm_request_threaded_irq() is only freed by devres after remove()
returns. If it runs in that window, stm_thermal_irq_handler() reads and
writes the DTS registers with the clock off and enables the sensor
interrupts again.

Also, when probe fails after the sensor was powered on, nothing turns
it off.

Register the power off as a devres action before the zone and the
interrupt, so it runs after both are released, and drop the call from
remove().

Fixes: 1d6931556073 ("thermal: add stm32 thermal driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/thermal/st/stm_thermal.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/st/stm_thermal.c b/drivers/thermal/st/stm_thermal.c
index 46d1db8618e9..77e048e006cb 100644
--- a/drivers/thermal/st/stm_thermal.c
+++ b/drivers/thermal/st/stm_thermal.c
@@ -413,6 +413,11 @@ static int stm_thermal_sensor_off(struct stm_thermal_sensor *sensor)
 	return 0;
 }
 
+static void stm_thermal_sensor_off_action(void *data)
+{
+	stm_thermal_sensor_off(data);
+}
+
 static int stm_thermal_prepare(struct stm_thermal_sensor *sensor)
 {
 	int ret;
@@ -529,6 +534,11 @@ static int stm_thermal_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev,
+				       stm_thermal_sensor_off_action, sensor);
+	if (ret)
+		return ret;
+
 	sensor->th_dev = devm_thermal_of_zone_register(&pdev->dev, 0,
 						       sensor,
 						       &stm_tz_ops);
@@ -568,7 +578,6 @@ static void stm_thermal_remove(struct platform_device *pdev)
 {
 	struct stm_thermal_sensor *sensor = platform_get_drvdata(pdev);
 
-	stm_thermal_sensor_off(sensor);
 	thermal_remove_hwmon_sysfs(sensor->th_dev);
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d100-f6fab194c9ce

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


