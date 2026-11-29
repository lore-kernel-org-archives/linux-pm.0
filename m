Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937350;
	b=41JC00Axx9QZiafOAhHKWkjw9b7trEgFlECAHben5r44ZPlpShoH36DD0hrBghhm5j2W
	 +gJgETXEY9UPNEtnsi+JxO0eONB4gqI1aUdQzvGG98rQU8RcEhYSVKRpYp4K1XcfPJFac
	 5c4R5nWPu6ZdWZNX0VtFIgS2zcI8AD8gGCcs9g/mc8UI8fnOivFQai5fEwikUEhy+30Iv
	 N0KUzkrHfwzjubNeTEZD3CYqk8pSDh7uUgV34hYH1hOP64LdiBAAszZuHF79chS/apan/
	 FOe6zKQGHMCsUFGtOfCUE7/gZPXy2xuf5Bmb40KynRt3+UiZkkDZBcAPQbXcXoeU5zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937350;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6x8tbKMBNSALg+OWyaViGbHL5N08tv42OW/1fUjqVGw=;
	b=wYhFQDR3FIDeLs+ylnEGM1WK+L4H8O6R/RTjD/+u9fMvTGwWkLNQZxRJf7rYR9tBOWa+
	 llAb9mDmlXqBXN2GRoBByAPK2B52zSWQyi8trczvM3MrYWXzc5zs/icNJBERF9aZxl3P9
	 A0/IdDi1aEUThfpezOP51Lv5xE5K+X+e8zi3/wVVuwO5Ly9kmK2SLMq+vAh+B6DKpgdsA
	 HCyxlDKlxoOvC2qhCHuozjPmoNd8XJn+1x8wSZvTKBudaO4DkoGRtt67eXEkWroaIMZ6F
	 78Y4+ODVAatMmI55iTniyvRZyKNrJyGLOTzaOES2qsku1DHbad5iblQD9wBrtrV7CtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuoqScgC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCC6606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 07:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuoqScgC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937350;
	b=LRgTs+TXN+r7wD+188YVXxdhmF9bGecAUBPF+ayVRCLjYNGlgKRgX9QnaegJ5xIkHM/w
	 c3qZetBCs9ncSSRLP5tnWhf0Zq8cOhwsKTIC0nLMmUWBKkyKAQ/zwbFhN8hlyEBBzytTO
	 cQ1j3N9DoXSkK7Se3vEXQ+UfLb8J5lIhEmXsuGDgeoqx8ievkP9/LmLopySg54gRNyPPd
	 cKtO0wVymfxTPuG4h31HrfxjdeA4ScriJoVmFeU1/N1vVDkxkSY0SaTHHizp7PzJU6GmE
	 HKQod69NFPhi/pv4CIctOSwH7z3V/KjpBcQjbmGOy0UgmbNv+VvYhi0Bw61UJSRW5cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937350;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6x8tbKMBNSALg+OWyaViGbHL5N08tv42OW/1fUjqVGw=;
	b=hoJXyFTeBb3m+Ah2j1WVYjO223bAHlDNSalnF/Fy9L4vL+Fgx1o5R1P/F+beVjZfXHtA
	 TLZ+D2BDEUbS95LdfVILypmILDTLgSc/ioy4+TzlsQoVxEJwhxjppXiXsp+4XPwZVm0an
	 vqWCO8b9XX8YGVxJdr4s0ocGffIsjYv07jA9lS4upZnu0NagHY5QIB6poqd77+e0SUzjl
	 E0eOLlE99/MPyiCLbHzSPJ25bIk5DId7G3SnvirsC8PXi4aqXdcE+2fAvS52ODNJXFzxV
	 YyCZGVkmoerTvN3iCQFJZA6BjadzOi4JyO8jIVdbhocDZErSF9cy7jwgQh1U+GxLbTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E23C81F00899;
	Sun, 29 Nov 2026 07:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937350;
	bh=6x8tbKMBNSALg+OWyaViGbHL5N08tv42OW/1fUjqVGw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HuoqScgCitKV20yQ19Xm/0m4ivk1OUM4X0+r90+T9eUZZemjyIB4s6oFAUBGjoq5P
	 BVmQaZGeQ9pRUJZHaY+yDzRVhl0Nl6KqSWU5u5VAkRphuyAIayMhPs5NFC/yU7fiHG
	 wvELg8Wkrkq4O/wpxcZSv34eDG0lYhxsfGcHYchVGNI0m9yUmBNvi/61WUap1G8gvl
	 7f1EWfOkju6GOJhasbh0LdJoupvtZzLQP2g9YS3JpmTqgaQ4kIHL2BczTHD2tc+28J
	 GOJtnB7oDEjR5ij7E+zeRHnuyRTQ2FqLEbXhcbHx8yIZ2Hl08IxnOUOA7TpVRm+Tks
	 KItIMaYZPm0og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 708F14E390;
	Sun, 29 Nov 2026 07:29:02 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:58 +0400
Subject: [PATCH] power: reset: ocelot: Use
 devm_register_sys_off_handler(RESTART)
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
Message-Id: <20261129-s2p-d73-v1-1-310b3713d28e@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRkjZ1FbFQHYwF0kEkjbsrl
 l/yvxeBMRAy1FmEgCcxrUuCzDPop24ZUZBPBlUoLaWygtUmvCmFs8ZZ7SurTQWp3gIOdH1PTfu
 bDzdjv79zuO8HzhyI2WsAAAA=
X-Change-ID: 20261129-s2p-d73-b97b96d49674
To: Sebastian Reichel <sre@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937339; l=2659;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Y+TOvPu991OAVpfzHokWVN51AyRh03sPrto/pOB1xLk=;
 b=mtHI1JsEdfSl//XNbpibeF8WqsvFySGQihk4LwsNllUrb3zEpHTKvKLkf/GSZXeDgXLOwxWn0
 /J70soQaf77Dveq+PJFMTNlXMM17qoLY9pMLoy3hm7q2AulkBow10FI
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The driver registers its restart handler with register_restart_handler()
but never unregisters it: there is no remove callback and the notifier
block lives in the devm-allocated context. The driver does not set
suppress_bind_attrs, so after an unbind through sysfs the freed notifier
stays on the restart chain and the next reboot calls into freed memory.

Use the device-managed registration, which drops the handler when the
driver is unbound. The priority of 192 is kept.

Fixes: 6ab739bc1d00 ("power: reset: Add a driver for the Microsemi Ocelot reset")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/power/reset/ocelot-reset.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/power/reset/ocelot-reset.c b/drivers/power/reset/ocelot-reset.c
index 0acfa63b6b5d..f930651b6f35 100644
--- a/drivers/power/reset/ocelot-reset.c
+++ b/drivers/power/reset/ocelot-reset.c
@@ -25,7 +25,6 @@ struct ocelot_reset_context {
 	void __iomem *base;
 	struct regmap *cpu_ctrl;
 	const struct reset_props *props;
-	struct notifier_block restart_handler;
 };
 
 #define BIT_OFF_INVALID				32
@@ -38,12 +37,9 @@ struct ocelot_reset_context {
 #define IF_SI_OWNER_SIBM			1
 #define IF_SI_OWNER_SIMC			2
 
-static int ocelot_restart_handle(struct notifier_block *this,
-				 unsigned long mode, void *cmd)
+static int ocelot_restart_handle(struct sys_off_data *data)
 {
-	struct ocelot_reset_context *ctx = container_of(this, struct
-							ocelot_reset_context,
-							restart_handler);
+	struct ocelot_reset_context *ctx = data->cb_data;
 	u32 if_si_owner_bit = ctx->props->if_si_owner_bit;
 
 	/* Make sure the core is not protected from reset */
@@ -87,11 +83,10 @@ static int ocelot_reset_probe(struct platform_device *pdev)
 		return PTR_ERR(ctx->cpu_ctrl);
 	}
 
-	ctx->restart_handler.notifier_call = ocelot_restart_handle;
-	ctx->restart_handler.priority = 192;
-	err = register_restart_handler(&ctx->restart_handler);
+	err = devm_register_sys_off_handler(dev, SYS_OFF_MODE_RESTART, 192,
+					    ocelot_restart_handle, ctx);
 	if (err)
-		dev_err(dev, "can't register restart notifier (err=%d)\n", err);
+		dev_err(dev, "can't register restart handler (err=%d)\n", err);
 
 	return err;
 }

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d73-b97b96d49674

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


