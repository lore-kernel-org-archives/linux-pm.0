Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666469;
	b=oNpuGxoM5R/SlsPe5ai5eF8WmElituJ++FQUn9jdgmqTxPxhz+mefVLqKgIwJDd1tmHf
	 hCjaAeD335N6PSeRWzeJ6UcizGox1g8TmxCYDfUT3ywqRTDwjBrQikXh9SV0S1MKk7Ch1
	 lxjbzEO9tbEnaRoSTx0llwMSslXeW2GFs0rMf+yhYHL142/9g7flIqlBVl5yHAZ7aGe4A
	 JXEaRj9Zcx6khiERMnWFxuMWlMOYRXkOFABBOrRaTjmm2vRRKuD4YgYL9JvP6t0FqEwbF
	 BlRnSsr7jyCgxqHcapHIgJWYKnEiWhwotZSHetvc2RsxMlDeZkZmeRmHw1maDoLlKSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2NSuTmR641efsFkxXbWcz2SN1Ly/WP9NDSh/A+Bvr1A=;
	b=BGjHPmNp3sjYNcCcQTzp3pb1lclem0VhjrdMFN2rezNYSfnH9a+P6TGzQ5Y3GToKqLDP
	 7VUMvymW264AgplkEYaNFlDtagZCFvLN4Z7OixrUpRHEiOXZ6cK9cRjZjJ/hAL9RCBpWM
	 dimiQyHqRBbfo9MudmE2JIWt1SMG+FWjRQySmphEfC8q6TrCLm0BjmbMw6p3N8kD+Cd3I
	 qWEZS7rk1AumVe9e8R0vn0gU1Y7UvhprD6RuMIVxK1FkJJ3ZvNAdDBIaF7oqFZNXKXG2n
	 34ReXsw9jteu8EwH+hOPMphlAt7tvp4fr8/5WwQkdOv1Dd8b+Ep7L3K6ztcKHQjVmAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntW8aJj1;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626FD606A336
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntW8aJj1
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70b875f6f13so3154515eaf.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 10:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666468; x=1797271268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2NSuTmR641efsFkxXbWcz2SN1Ly/WP9NDSh/A+Bvr1A=;
        b=ntW8aJj1cEgCQMpo8kO8dpSKG+dA598Qbp+tPz28M9PqpgGJSGWw8GF0I+hv4GYy+Z
         PrN7oSnCM2HRkuL/6ucn6q5fYl6lgK+Dti9Rte4xg72HBsBA/rLchb3hbfDHWoAwOSiS
         4xGDnYEwO+iiwXfTUcFOv0tGiA6neQIUz39G9WXXTgYdHJEJq1EnQP6OQu849IJOnIZS
         JrSoxi2916BMkPs6/Rn53BlewG2YQ7eKe7ySLIG6PoOKBRujZgFb/cCc67kVBM91KutB
         Y7SF4K4f+YjKGQjn/LZkvfhT7brznba1mHJ1I7KpmDDNHl08lW3QqfHZhpJkYxZfPJF1
         09kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666468; x=1797271268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NSuTmR641efsFkxXbWcz2SN1Ly/WP9NDSh/A+Bvr1A=;
        b=KaPRoqVAegxzayYAhl/y8tgJGwJ/qWLauBU+Upi1aSM/Ktfgb1YYZNE35IcUbkvidx
         b8tpMSCZow289apm9CKYSUMFVyi2IHlusZGDIzCAZxWeKo95wVyE+XpZTDS7MxC/9FWt
         HF/yR/BE0Y860pZj8zVIdA+1TkMZI/T98AUx8l4Y9/ZdQtutdoqGgLfNT63nQvXxheof
         tQd1tTqIaeRcouZj1wh+54ezzY5jx6JIjD7TGvqBpsD8p8COLxvFYXcKRSPZImhLpFNr
         Ac+fm+BD0dfxjQA5bRjsLjR1g6yRq69d+XUcMEhuB2u5ic23K2YuQus2hBoWwURjoe8A
         aK0Q==
X-Gm-Message-State: APuU4Z83/E5Fg5AnwlssEJGXyBVfTPrVeNet1DJ2cu81bn5Ofj719jiY
	0qn8bnZAGunUyrdDRy09VK/IK+Eq4IvM9XYbqR5+jBQmjm2LRl1BB1IgGlV+LQ==
X-Gm-Gg: AZFdTZc9xjuwzw/7GxBNGZ8YQzHG55dRLxJtUZC+Hny5StFrJxqfyL1Is7X614jlDHS
	KMKnklCEYHJ5LeZAabYL9cIIAM0Byfz9FQBwcXfA05GUgcYMKs9kEFb4OiLx+VAwo3xmxXC8thx
	5d4rU3wfUbtfd/lNOjOwH5ueR3dPgKAK/rap/YmYB+Ie9w/E6ghbxoaI7TbbwxtBenbTwF0Byvz
	BqErxfeBzQyHf7ZWMz3UxXK0BoUX18LgRN+QQGAPD8/vpYZReT8rRmuQEHo0nkGJsOUwugeq1cB
	63ofhZQudN/js9Dr/wOdfeMz7vTqSeBcW3KCkbpXddY/mFAPrDm33MYxfLeTkQ1hZ1tgDNimTqV
	y9DtlRPHbXYrPz096+ga3WJNSsQdeu7Njgnk666LAUK0uEEoK26grkxsRuaMWoYwbdU/bWAej9I
	S5xBYIU7TqgJUcnTRwSwJVU38PzXrpjME1WzUxdnavjyLqW2aVQm4A8fOF46rEtTeBF7BbZ0lwq
	rQct3tvrxtfUtEidZYLNGje+IBO0iOgH2D7Z7irEFt4MmQh0ADe+vuKELVR1pRqmF/3ssvvSH/S
	RRaZXLniNew52lnI0k45mShKnwrTyg==
X-Received: by 2002:a05:6820:625:b0:715:1fca:76b with SMTP id 006d021491bc7-71bf207bcbcmr8267326eaf.49.1796666468097;
        Mon, 07 Dec 2026 10:01:08 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm10773844a34.21.2026.12.07.10.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:01:07 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-pm@vger.kernel.org
Cc: sre@kernel.org,
	xsf@rock-chips.com,
	jack@supremeoverlordjabs.co,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH] Subject: power: supply: sgm41542: enable charging when VBUS is attached
Date: Mon,  7 Dec 2026 12:01:03 -0600
Message-ID: <20261207180103.3425398-1-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Chris Morgan <macromorgan@hotmail.com>

The driver only sets CHRG_EN when userspace writes 1 to "online". The
bit is kept across reboots for as long as the battery powers the chip,
so once it has been cleared the unit never charges again: with a
charger attached "online" reads 1 but the status stays "Not charging".

The input current limit is only written on the VBUS rising edge. Input
source detection finishes after that and resets IINDPM, e.g. to 500 mA
for a non-standard adapter, and nothing writes it back.

Set the input current limit for the detected source and enable charging
whenever VBUS comes up or the detected source type changes, and once at
probe when VBUS is already present (a unit powered on by plugging in a
charger gets no attach interrupt). The limits follow the BSP driver: a
standard USB port (SDP) keeps 500 mA, CDP gets 1.5 A, anything else the
configured input-current-limit-microamp.

Detect those transitions against the state the IRQ handler saw last,
not sgm->state: property reads refresh that too, so a read between the
change and the interrupt would hide the transition.

Seen on the Anbernic RG Vita Pro: 500 mA and no charge current until
"online" was written by hand, then +2.2 A into the battery.

Fixes: 5584ad5706e5 ("power: supply: sgm41542: Add SG Micro sgm41542 charger")
Co-developed-by: crackerjacques <jack@supremeoverlordjabs.co>
Signed-off-by: crackerjacques <jack@supremeoverlordjabs.co>
Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
---
 drivers/power/supply/sgm41542_charger.c | 66 ++++++++++++++++++++-----
 1 file changed, 53 insertions(+), 13 deletions(-)

diff --git a/drivers/power/supply/sgm41542_charger.c b/drivers/power/supply/sgm41542_charger.c
index efdaa28f124e..40c819fe9c4f 100644
--- a/drivers/power/supply/sgm41542_charger.c
+++ b/drivers/power/supply/sgm41542_charger.c
@@ -163,6 +163,8 @@ struct sgm4154x_device {
 	struct regmap *regmap;
 	struct sgm4154x_init_data init_data;
 	struct sgm4154x_state state;
+	/* last state seen by the IRQ handler; property reads update ->state */
+	struct sgm4154x_state irq_state;
 	struct regulator_dev *otg_rdev;
 	struct mutex lock;
 	bool watchdog_enable;
@@ -712,6 +714,39 @@ static int sgm4154x_charger_get_property(struct power_supply *psy,
 	return ret;
 }
 
+/*
+ * Nothing else enables charging: CHRG_EN keeps whatever was last written,
+ * across reboots too, as long as the battery powers the chip. Set the
+ * input current limit for the detected source and enable charging.
+ */
+static void sgm4154x_vbus_attached(struct sgm4154x_device *sgm,
+				   const struct sgm4154x_state *state)
+{
+	int ilim;
+
+	switch (state->chrg_type) {
+	case SGM4154X_OTG_MODE:
+		return;
+	case SGM4154X_USB_SDP:
+		ilim = SGM4154X_DEFAULT_INPUT_CUR;
+		break;
+	case SGM4154X_USB_CDP:
+		ilim = min(1500000, sgm->init_data.ilim);
+		break;
+	default:
+		/* DCP, USB PD or another non-BC1.2 source */
+		ilim = sgm->init_data.ilim;
+		break;
+	}
+
+	/*
+	 * Reading IRQ clears interrupt, so carry on even if a write fails.
+	 */
+	if (sgm4154x_set_input_curr_lim(sgm, ilim))
+		dev_err(sgm->dev, "set input current error!\n");
+	sgm4154x_enable_charger(sgm);
+}
+
 static irqreturn_t sgm4154x_irq_handler_thread(int irq, void *private)
 {
 	struct sgm4154x_device *sgm = private;
@@ -720,7 +755,7 @@ static irqreturn_t sgm4154x_irq_handler_thread(int irq, void *private)
 
 	guard(mutex)(&sgm->lock);
 
-	oldstate = sgm->state;
+	oldstate = sgm->irq_state;
 
 	ret = sgm4154x_get_state(sgm, &state);
 	if (ret) {
@@ -729,19 +764,15 @@ static irqreturn_t sgm4154x_irq_handler_thread(int irq, void *private)
 	}
 
 	sgm->state = state;
+	sgm->irq_state = state;
 
-	if (state.vbus_gd && !oldstate.vbus_gd) {
-		if (sgm->init_data.ilim >= SGM4154X_DEFAULT_INPUT_CUR) {
-			ret = sgm4154x_set_input_curr_lim(sgm, sgm->init_data.ilim);
-			if (ret) {
-				dev_err(sgm->dev, "set input current error!\n");
-				/*
-				 * Reading IRQ clears interrupt, so return handled
-				 * even if error.
-				 */
-			}
-		}
-	}
+	/*
+	 * Re-apply once input detection has finished as well: it changes
+	 * chrg_type and resets IINDPM to its own (often 500 mA) value.
+	 */
+	if (state.vbus_gd && (!oldstate.vbus_gd ||
+			      state.chrg_type != oldstate.chrg_type))
+		sgm4154x_vbus_attached(sgm, &state);
 
 	power_supply_changed(sgm->charger);
 
@@ -1031,6 +1062,15 @@ static int sgm4154x_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(sgm->charger),
 				     "Failed to register power supply\n");
 
+	/* VBUS already present at probe: no attach interrupt will come */
+	scoped_guard(mutex, &sgm->lock) {
+		if (!sgm4154x_get_state(sgm, &sgm->state)) {
+			sgm->irq_state = sgm->state;
+			if (sgm->state.vbus_gd)
+				sgm4154x_vbus_attached(sgm, &sgm->state);
+		}
+	}
+
 	if (client->irq) {
 		ret = devm_request_threaded_irq(dev, client->irq, NULL,
 						sgm4154x_irq_handler_thread,
-- 
2.53.0

