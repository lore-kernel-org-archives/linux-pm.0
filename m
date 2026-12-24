Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082932;
	b=hQA4sYkIIjQp3taN32uHg1u0K4yu96ZhJ8VVllkEUdEJBEMbUKwOyl9NqabLmxQysB+4
	 EsRvK/wyXcf8BRRaiyjKplD+0qVW03kOHaunwAlc/WEouXnbFTffLM0A+Ysds6cyrx8uZ
	 iOQy/4VPtoQzu8xM67Co5yRDS2523l1W3ezj5lIHpLR9eZFHT2XaHxBGaJpomU7KGhs1a
	 jzE9ggV3/ihivCrES2+b630m0rp0tv+tneFWsU4xbKPwGDKoZJGsJV7LNnyuTKjsGDEKP
	 r5M5Yg/clTetz1HCz8bte1xZVw7viOHV77I84l80pkvYzm9gdkuNwzHV0i38bxe/uSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082932;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhQ9iHTBoIMiSoQKkn5SLUG7VX1NV3SYwHrVJrZZaF4=;
	b=HIN3+KakGB+dyP8RguwpM6nbKBCyLmlXxqgBE74/lj1FKIXvKyhVZWNFTST2HByEs6QY
	 E00dcNYXIPUaYigyqSP6mdTVTGRp415XF2+l4tBGlDQXDSzar02yhn2uN88mV0L8MJKB0
	 xy90km+D3R0jdM+XEFJS5JyT5Pp92lL6gqOZTop5mmT/BNagzKJSE3C7XIjXm5q29nHGV
	 b4xH/97nSHgg/smXEZuOOqyfBevLfJI0C15qYOLAowPYwhE55wqlJ7MLIVIfFFg55Tyz5
	 BqQgt3TPU0gy/AKQhOwqA/4eZYezVh+actxi5tT/xpQAcBbQcE+kApjWb82mLRyTD+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9x14lQO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8034606A31A;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9x14lQO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082932;
	b=sWgj1gyFIsByATuP7Xu5vM1uvzBIpiHu9Nt+1xVxrhILKcNCJv449Dylqj6NdU0KGS+7
	 7D7R06A+sZi4/DI6HVbeX7kQCHkiE2kXh6yaX785r5u3qgxhMUUvgPIZ9AeISNFu6HvUe
	 GqzUHL2KW1vIPV2v6sBNF6QP/PNjWCh5go4YBcdAFIhRYFDLnqrQlpVZVxXWVWtF7UsXd
	 BFrGQxRck3fM8u1Oiu7Vi/h063zcznM5e/HqdG5gdOjyyfV18eXwBHpHjAYrXaa2iTMHU
	 ZTfOrjhUwdGA7XEe9HXYu6FcXNDk+UhMwynuUS3wzJtdg/GQ6cUI1qbcDpmpvvEU8hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082932;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhQ9iHTBoIMiSoQKkn5SLUG7VX1NV3SYwHrVJrZZaF4=;
	b=GOXm6GQw1uU3NIy2IyHJuuY4SREIzTEzq5c7Ti3taXBEX+fuY+kmdTcNPd3fmlLKgr9w
	 nNNeeUmrWmaKN9goIRjC5CmNdceFfl5TEAqc0n8PoR3862KnDlMgHHJgGrzSJNXvp1JR5
	 05Ys2Slm9f71jPT3lERgVzgrpfpiDafI8I7LVyluDlsPysMX4Cftf7bseLoJDP5yp9EsC
	 YnLsl2HDmAzsu2Z+ZkmBsEEnX/UMxyoeJrt7dzgL7LaEhFH7lwerWvqPJo4HubmvaP9aG
	 zcsYgxk14RSPgL+Y+3uJuJXWK0Q4sZjADxSLrXNdwIoEsndTfRi0Fh+Mw7lBSNqkGsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B31F1F000DA;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082932;
	bh=GhQ9iHTBoIMiSoQKkn5SLUG7VX1NV3SYwHrVJrZZaF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m9x14lQOaDwI52hv34U00Wdm0Q29gufUv949K70B7e7aFyHxdjmtIrY4IRl5adpA6
	 QFs1y7bY+oSYSd8RCjmrrLPOQ1T7cyDe1pn0eFRUL8X6+ZvFXXZhQQ0GUxcucx4Cke
	 HbR7oV2oc2pEkK225LcIr5I8ME8cQaoxfzk7I1i3nmEXopSxJTsgLYXDy+Tu+eIU+A
	 eKLbsDjbMdm7svtBrpClDT6bAbPfOYdIwRmtSCCWNuf/9k8Bdr9NAgTVPpEg6JIUDZ
	 IPawFwn//z5iOjZAI+RVEY4F7I6WQPJGvgkSMYRjG8QzNzg1YLowNJ0DMJF1LZxrS4
	 7Xsld3vUhPpbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E0F8572F8;
	Thu, 24 Dec 2026 03:28:51 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:49 +0000
Subject: [PATCH v2 1/6] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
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
Message-Id: <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=1857;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=lv1ElXry4FWpIFr5LEK1bQhBr/aSLOPEVRRiMi+v8FE=;
 b=fpNtHYgTA8Tf7q8+b1KzGVg40AUTOmGXRfiqpMJ36vycLBtcxzH5F4PJSGOrOsN7mlBW/+/pu
 zJEyolVyC1iDxVx7ppAzOLxABJz2Vx7eOaML8zV4/Npqhe52zZChwok
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The platform driver serves gauges that a multi-function device registers
as a cell, such as the MAX77705's. Such a cell may have no interrupt,
and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
But max17042_platform_probe() uses platform_get_irq(), which logs an
error and returns -ENXIO when there is no interrupt, and
max17042_probe() then passes that negative number to
devm_request_threaded_irq():

  max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not found
  max17042 max77705-battery.0.auto: Failed to get IRQ

This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
registered by simple-mfd-i2c without an interrupt. The gauge then works
without alerts, as it should, after two misleading errors.

Use platform_get_irq_optional() and treat -ENXIO, which it returns
when there is no interrupt, as no interrupt. Any other error is a real
failure and fails the probe.

Fixes: 0cd4f1f77ad4 ("power: supply: max17042: add platform driver variant")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index e965659cd49a..7104b61a53aa 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -1608,7 +1608,11 @@ static int max17042_platform_probe(struct platform_device *pdev)
 	device_set_of_node_from_dev(dev, dev->parent);
 
 	id = platform_get_device_id(pdev);
-	irq = platform_get_irq(pdev, 0);
+	irq = platform_get_irq_optional(pdev, 0);
+	if (irq == -ENXIO)
+		irq = 0;
+	else if (irq < 0)
+		return dev_err_probe(dev, irq, "failed to get the IRQ\n");
 
 	return max17042_probe(i2c, dev, irq, id->driver_data);
 }

-- 
2.56.1


