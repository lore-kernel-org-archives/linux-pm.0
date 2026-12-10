Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931399;
	b=wn7rDhWDBoI34v8fZcEjSG5sNOvJqTWRI5Qmq2eAauxPwlQLEMsbuojoHZCkbUEWYLrP
	 Y1hoy6sdD/ZH/qoFsp+M8ghU07iPVSS39IGlE4KjPdI2zx6y7h7b1moRJppL812IO5Fns
	 pkqvgJuprkw5otiiMSsB/LMVWEoRtPVB3DOyZSCLvDaLmz48YsQMsSDV0NxrnlmLGEpeZ
	 rhZnaQbvyy15YqE1c+3IPm3OrACkRz80uAMMWH+F6TBaTvbQ7TPTdXMSgCA81ZgH6PvWb
	 wk0gb4otDrPq+WAtT64mI0D53oTqa7DWIUFPjMqcJzblGlNIkjkfwfpiMHVa7j8CpDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZkUtBZBDki3PCATtacgaaHSF7fI0NL59ZPuMqBvGiBw=;
	b=bbObZuD+H+yOYCDWiurqgZSm21hkkrJj5fQ3daUOFYlyeEcTs7dyQvWkGL3ABKZdc55v
	 BdrLM8UAl5KGQOSyG7SlDPkjihsEW15lo1iatxbtwBtJI6nxXdVLo/u6Y4EpaoQFMX4Rp
	 oIqhg0fjnqzBnqoZTDVyoGhv47emT81mUfTsm0EuwX8MQS9Qw2WvjtsWxPQdd3qjcHWls
	 7lShgGiJ72PXXkGSRfm8unRlN8XgLH0VQ164bYu0adnCRYpxzVh5is2AfeZr75QaN9GLo
	 jlSFF7AucWPLZzXzIpOjGPQqvkuOksbYwPfPu3y+QatLr5Q8XhEqtxa73Gvijw2Ir8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytt97ut8;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FFF606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ytt97ut8
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70bf1671c21so137049eaf.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931398; x=1797536198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZkUtBZBDki3PCATtacgaaHSF7fI0NL59ZPuMqBvGiBw=;
        b=Ytt97ut8xXBguf/q6Sk0dnyMex1/x7Tlt+p+pRqdLFUEaMkSb1SDmhkqwW937W+DIo
         5hs9S6iv2tfXcY/LpB6goPr7ilC3ey2dlGzH/9l+M51RO/W1Ib+2SQ1wHLd+C01j2ZWS
         OnEHKFoTRO4WU0xRu+/8Glkw7qVu3jNxVufbUjkzp5X4rgvBGhF01v641e7vgsA3jqKM
         GEhYe9p3BXSucIPWF4b1XQ0uezPTHcNUTjx0dQxKoDIKAGGV0mokNuEjiiuW24TE+wy3
         3ont/EzHj1FIMYcny18PCv96FNSS6OxfrFIMuLcBCtU3lSi5yPjBVe0+e/wyb4bHH4PR
         zbdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931398; x=1797536198;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkUtBZBDki3PCATtacgaaHSF7fI0NL59ZPuMqBvGiBw=;
        b=jKXwERC/Q3n7XMk4fHnBqMSLLEdkANH8MZnFVahzByg+zTZNxyoIEvAmJIDQ9mODwH
         mWfdtU2JzX4G281bixEwcOEtB1YUGIZZN5qnbnUJgz/XT68ts0VF9dhPE3BHgfvoazsb
         mXXrDGeB5uPI/GOGukSiWMiSEKGIgDqOKZEFab9WgRbkOAjgQjNQn7I1WIdI397q5SHC
         YIRp0EVM4//0V3DIlvBTuO7DA691QqvdlC9Nrti/jIptTW9j9x+AP9n7X4CBbsK76eW0
         Mcp4SuHj06LlknMT5sXzgLPLsRYCpxZW4S/+Ndff7ekKUiFoFhkmlRORo78OiFctjwTr
         Vd0Q==
X-Gm-Message-State: APuU4Z8Xo1jaP5HefAdb9tOzdkHMNIuDtF5ayXBp3vl7OiEjB4gDLnpc
	Mn35GQuViGhoxgaWuKhsnZK93j2HKagktAxi8/fQ7u0lrUoYrIM436CfDdOWOw==
X-Gm-Gg: AZFdTZeCBsylhL4+k8mIZOKm7jk6BiGqFH6tb/MQkt1Nbm235d4Oo3POWZOWeITbpQr
	bgQgJOzPkXhbWCXy7jVxDl4jlMJydErdl9Vl6ZKa1rUiRLEnt1WG7esgt/XBStihXD/+XSV5JrF
	aPoqgUM4nqfmb/VZYCnsllM4MIlMToVxBr/Fc4R8AnB/jUBwfGEMRazb8J0GVzeXkL5bZDQuBe/
	S2axU6VLt0AoIxHOx2W98FpZx3Rr+Z2LUg940xfRjd051F/A43E3lDTp9/GxU9kQu5JIq8y3Wqx
	tuMAEHE8lElI3lsrDwHt0Af0i70ERtIWNKpmPE13bH8Wln6SbJg4PoRHTrIa6jvMbv3VSHRxwRX
	Yz0PLkAfMvyHCmD9pcviHqtgveY/U89KMxN8JI4RoSICsfuNEgVWfR3FIIDt3/yzTaROP6fThc7
	A4qOMAwddW/Y5y9OdATR0r0IyuvuCiRuZ2nLEkEL4YYVPiioPNWou+9zZQoik64Vf5+GLcrG1G9
	pcv5FQ6ME+gWT8SPiap3oIlO9WVM1QMyw707iLR3CrJI/G20Lw8/2VFMY9a77nmHaoGpLnBbL7a
	+YthUBkGCa+WgGO5SXChRrzHk29Rjg==
X-Received: by 2002:a05:6820:1608:b0:71b:7929:cb54 with SMTP id 006d021491bc7-71c4cecfef1mr11692eaf.38.1796931397911;
        Thu, 10 Dec 2026 11:36:37 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4b0ac9acsm472635eaf.10.2026.12.10.11.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:37 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-pm@vger.kernel.org
Cc: sre@kernel.org,
	xsf@rock-chips.com,
	jack@supremeoverlordjabs.co,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH V2] power: supply: sgm41542: enable charging when VBUS is attached
Date: Thu, 10 Dec 2026 13:36:35 -0600
Message-ID: <20261210193635.4120082-1-macroalpha82@gmail.com>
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

Seen on the Anbernic RG Vita Pro: 500 mA and no charge current until
"online" was written by hand, then +2.2 A into the battery.

Fixes: 5584ad5706e5 ("power: supply: sgm41542: Add SG Micro sgm41542 charger")
Co-developed-by: crackerjacques <jack@supremeoverlordjabs.co>
Signed-off-by: crackerjacques <jack@supremeoverlordjabs.co>
Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
---

Changes Since V1:
 - Updating per feedback provided by sashiko.dev and Copilot.
 - Removed irq_state from driver data, since we really don't need it.
   Instead I specified with a comment the purpose of "state" in the
   driver data.
 - Corrected the vbus_attached function to not try to enable charging
   when the charger type could not be detected.
 - Corrected update_state and IRQ functions to prevent race conditions.
---
 drivers/power/supply/sgm41542_charger.c | 123 +++++++++++++++++++-----
 1 file changed, 98 insertions(+), 25 deletions(-)

diff --git a/drivers/power/supply/sgm41542_charger.c b/drivers/power/supply/sgm41542_charger.c
index efdaa28f124e..c8fa7b8c6d74 100644
--- a/drivers/power/supply/sgm41542_charger.c
+++ b/drivers/power/supply/sgm41542_charger.c
@@ -162,7 +162,7 @@ struct sgm4154x_device {
 	struct power_supply *charger;
 	struct regmap *regmap;
 	struct sgm4154x_init_data init_data;
-	struct sgm4154x_state state;
+	struct sgm4154x_state state; /* state between IRQs */
 	struct regulator_dev *otg_rdev;
 	struct mutex lock;
 	bool watchdog_enable;
@@ -641,7 +641,6 @@ static int sgm4154x_charger_get_property(struct power_supply *psy,
 			dev_err(sgm->dev, "get state error!\n");
 			return ret;
 		}
-		sgm->state = state;
 	}
 
 	switch (psp) {
@@ -712,38 +711,93 @@ static int sgm4154x_charger_get_property(struct power_supply *psy,
 	return ret;
 }
 
-static irqreturn_t sgm4154x_irq_handler_thread(int irq, void *private)
+/*
+ * Nothing else enables charging: CHRG_EN keeps whatever was last written,
+ * across reboots too, as long as the battery powers the chip. Set the
+ * input current limit for the detected source and enable charging if the
+ * input current limit was set successfully.
+ */
+static int sgm4154x_vbus_attached(struct sgm4154x_device *sgm,
+				  const struct sgm4154x_state *state)
+{
+	int ilim, ret;
+
+	switch (state->chrg_type) {
+	case SGM4154X_OTG_MODE:
+	case SGM4154X_NOT_CHRGING:
+		return 0;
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
+	ret = sgm4154x_set_input_curr_lim(sgm, ilim);
+	if (ret) {
+		dev_err(sgm->dev, "set input current error!\n");
+		return ret;
+	}
+
+	return sgm4154x_enable_charger(sgm);
+}
+
+static int sgm4154x_update_state(struct sgm4154x_device *sgm)
 {
-	struct sgm4154x_device *sgm = private;
 	struct sgm4154x_state oldstate, state;
 	int ret;
 
-	guard(mutex)(&sgm->lock);
-
-	oldstate = sgm->state;
+	scoped_guard(mutex, &sgm->lock) {
+		oldstate = sgm->state;
 
-	ret = sgm4154x_get_state(sgm, &state);
-	if (ret) {
-		dev_err(sgm->dev, "get state error!\n");
-		return IRQ_NONE;
-	}
+		ret = sgm4154x_get_state(sgm, &state);
+		if (ret) {
+			dev_err(sgm->dev, "Get state error\n");
+			return ret;
+		}
 
-	sgm->state = state;
-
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
+		/*
+		 * Re-apply once input detection has finished as well: it changes
+		 * chrg_type and resets IINDPM to its own (often 500 mA) value.
+		 */
+		if (state.vbus_gd && (!oldstate.vbus_gd ||
+				      state.chrg_type != oldstate.chrg_type)) {
+			ret = sgm4154x_vbus_attached(sgm, &state);
+			if (ret)
+				return ret;
 		}
+
+		sgm->state = state;
+
 	}
 
-	power_supply_changed(sgm->charger);
+	/*
+	 * If any relevant fields have changed, we should trigger a
+	 * power_supply_changed update.
+	 */
+
+	if ((state.vbus_gd != oldstate.vbus_gd) ||
+	    (state.chrg_type != oldstate.chrg_type) ||
+	    (state.online != oldstate.online) ||
+	    (state.chrg_stat != oldstate.chrg_stat))
+		power_supply_changed(sgm->charger);
+
+	return 0;
+}
+
+static irqreturn_t sgm4154x_irq_handler_thread(int irq, void *private)
+{
+	struct sgm4154x_device *sgm = private;
+	int ret;
+
+	ret = sgm4154x_update_state(sgm);
+	if (ret)
+		dev_err(sgm->dev, "Unable to update state\n");
 
 	return IRQ_HANDLED;
 }
@@ -859,6 +913,21 @@ static int sgm4154x_hw_init(struct power_supply *psy)
 	 * default value of 100000.
 	 */
 	ret = sgm4154x_set_recharge_volt_ua(sgm, 200000);
+	if (ret)
+		return ret;
+
+	/* VBUS already present at probe: no attach interrupt will come */
+	scoped_guard(mutex, &sgm->lock) {
+		ret = sgm4154x_get_state(sgm, &sgm->state);
+		if (ret)
+			return dev_err_probe(sgm->dev, ret,
+					     "Failed to get charger state\n");
+		if (sgm->state.vbus_gd) {
+			ret = sgm4154x_vbus_attached(sgm, &sgm->state);
+			if (ret)
+				return ret;
+		}
+	}
 
 	return ret;
 }
@@ -1048,6 +1117,10 @@ static int sgm4154x_probe(struct i2c_client *client)
 		}
 	}
 
+	ret = sgm4154x_update_state(sgm);
+	if (ret)
+		return dev_err_probe(dev, ret, "Unable to read state\n");
+
 	ret = sgm4154x_vbus_regulator_register(sgm);
 	if (ret) {
 		return dev_err_probe(dev, ret,
-- 
2.53.0

