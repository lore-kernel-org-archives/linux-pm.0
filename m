Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314416;
	b=kRLIV8CxkH6vhqqfyy+0BonviU+D+M45j6SXxgcnoTN9v4nSLU9LDJKsm5pAcQC8BrDV
	 RNczdgXRRsMKikvh8VEkb0yvPye8iIuqVUn03wyq8FvwHGb4BMpK7ddwYeu0Q54E66hBd
	 xKpwFHtUg2WQdjRRohd0m9eC+qXmyqr9GHRO0QMg6OtvLvSygtjcj3Hz2EptSlF00F07Q
	 Gj8lFvshUxTXFPn8yeLzEMeEFu5YA+vkEmOPrL6dTKvWx1buTg1JWVoak+zSW7EaFO4Wi
	 8hrENRDry9+KVTXZROsJXCVMqU6qUjQvWltFJ9RQJJ717sBZx55ybxMhl4UmnWX7ibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0DDVXzWx/+CarxL8pJ/k6J9In4DCAyMzAFPLAxo3Vd8=;
	b=n8cpqH9UHsV6KsuU98GKE3Xo92+XpDh/3e9dxvdtwCJlyrc8qzb+Ym1uFeXw79trUqTE
	 mDVSU2eOYos+UN9U6I+TLQb0WTbHK0o5r+T/cABa4Gk2kUWeXG3XDvo9UBd5cyuWtoZ83
	 wqcIasqJ7wzkmI49HM376E7ZRiR6HEpJ/wMCRT8f8vEawNFaUJudZ5Oy0E1P5/E97ejpN
	 dZn5n4UVQ6I0Sx+lwZJWzJx61sodMvgMduOzNnmRQNZl2TcQnOINRU+03DcdUQKuAI7+4
	 m6DyqHh/UF3XUwJuyrzUY+mKo60OOkpZiFSVRv7uk+pgTYoVhkGpUzhNXmI3vtRsxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6lg1AFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047BB606A32C;
	Thu,  3 Dec 2026 16:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6lg1AFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305761F0089C;
	Thu,  3 Dec 2026 16:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314415;
	bh=0DDVXzWx/+CarxL8pJ/k6J9In4DCAyMzAFPLAxo3Vd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6lg1AFiCD9EaldN3rG/4z74xAgabMzPhpjcb/j4BTrKzIP3ZFj6piwRnlPmAxkV1
	 bqb0YjUQns09uVYrDB4SVW/9Y0l7rKzqPE2GDg3RAFXhJuQoWe8CV5prpOyu9nvQJe
	 TqRCOcrgqIhGkrgbyQ7lN0nlGgdm0Y6TZ1uBybzF9yqTNeXXb3L+V8bB2+AgcSGucY
	 mvTwBMNO8o3uVF1ZwdM8TClvopdtvBdVGens6LvjOasdE9ADK5xPG+/OiUdXFzk1Qk
	 xyLyeLY20odkuptnkMyjRC995qWV+0n+OR38UScDgvfijkUdyc1ZRmS79TxlWA6pTG
	 hk2E0lEe+wUew==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Anish Kumar <yesanishhere@gmail.com>,
	Anton Vorontsov <cbouatmailru@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 02/10] power: supply: generic-adc-battery: Initialise bat_work before registering supply
Date: Thu,  3 Dec 2026 16:12:23 +0000
Message-ID: <20261203161316.319090-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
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

gab_probe() registers the power supply via devm_power_supply_register()
before initialising adc_bat->bat_work via devm_delayed_work_autocancel().
A concurrent supplier notification can invoke gab_ext_power_changed()
and schedule the uninitialised delayed work before initialisation runs.

Acquire the optional charged GPIO and initialise bat_work with
INIT_DELAYED_WORK() before registering the power supply, guard against a
NULL adc_bat->psy in gab_work() during the registration window, and
register a devm cleanup action calling disable_delayed_work_sync()
immediately after registration so that devres LIFO teardown disables the
work before unregistering the power supply and releasing the GPIO.

Fixes: e60fea794e6e ("power: battery: Generic battery driver using IIO")
Closes: https://sashiko.dev/#/bug/linux-189bc20e-3b41-4fbd-bae8-c44aafba891a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/generic-adc-battery.c | 40 ++++++++++++++++------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/drivers/power/supply/generic-adc-battery.c b/drivers/power/supply/generic-adc-battery.c
index 7a1f8188bd27..0e4d1a3baf6c 100644
--- a/drivers/power/supply/generic-adc-battery.c
+++ b/drivers/power/supply/generic-adc-battery.c
@@ -18,7 +18,7 @@
 #include <linux/iio/consumer.h>
 #include <linux/iio/types.h>
 #include <linux/of.h>
-#include <linux/devm-helpers.h>
+#include <linux/workqueue.h>
 
 #define JITTER_DEFAULT 10 /* hope 10ms is enough */
 
@@ -129,13 +129,18 @@ static void gab_work(struct work_struct *work)
 {
 	struct gab *adc_bat;
 	struct delayed_work *delayed_work;
+	struct power_supply *psy;
 	int status;
 
 	delayed_work = to_delayed_work(work);
 	adc_bat = container_of(delayed_work, struct gab, bat_work);
+	psy = READ_ONCE(adc_bat->psy);
+	if (!psy)
+		return;
+
 	status = adc_bat->status;
 
-	if (power_supply_am_i_supplied(adc_bat->psy) <= 0)
+	if (power_supply_am_i_supplied(psy) <= 0)
 		adc_bat->status =  POWER_SUPPLY_STATUS_DISCHARGING;
 	else if (gab_charge_finished(adc_bat))
 		adc_bat->status = POWER_SUPPLY_STATUS_NOT_CHARGING;
@@ -143,7 +148,14 @@ static void gab_work(struct work_struct *work)
 		adc_bat->status = POWER_SUPPLY_STATUS_CHARGING;
 
 	if (status != adc_bat->status)
-		power_supply_changed(adc_bat->psy);
+		power_supply_changed(psy);
+}
+
+static void gab_disable_work(void *data)
+{
+	struct gab *adc_bat = data;
+
+	disable_delayed_work_sync(&adc_bat->bat_work);
 }
 
 static irqreturn_t gab_charged(int irq, void *dev_id)
@@ -159,6 +171,7 @@ static irqreturn_t gab_charged(int irq, void *dev_id)
 static int gab_probe(struct platform_device *pdev)
 {
 	struct gab *adc_bat;
+	struct power_supply *psy;
 	struct power_supply_desc *psy_desc;
 	struct power_supply_config psy_cfg = {};
 	enum power_supply_property *properties;
@@ -234,18 +247,23 @@ static int gab_probe(struct platform_device *pdev)
 	psy_desc->properties = properties;
 	psy_desc->num_properties = index;
 
-	adc_bat->psy = devm_power_supply_register(&pdev->dev, psy_desc, &psy_cfg);
-	if (IS_ERR(adc_bat->psy))
-		return dev_err_probe(&pdev->dev, PTR_ERR(adc_bat->psy), "Failed to register power-supply device\n");
-
-	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
-
 	adc_bat->charge_finished = devm_gpiod_get_optional(&pdev->dev, "charged", GPIOD_IN);
 	if (IS_ERR(adc_bat->charge_finished))
 		return dev_err_probe(&pdev->dev, PTR_ERR(adc_bat->charge_finished),
 				     "failed to get charged GPIO\n");
+
+	INIT_DELAYED_WORK(&adc_bat->bat_work, gab_work);
+
+	psy = devm_power_supply_register(&pdev->dev, psy_desc, &psy_cfg);
+	if (IS_ERR(psy))
+		return dev_err_probe(&pdev->dev, PTR_ERR(psy),
+				     "Failed to register power-supply device\n");
+	WRITE_ONCE(adc_bat->psy, psy);
+
+	ret = devm_add_action_or_reset(&pdev->dev, gab_disable_work, adc_bat);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work cleanup\n");
+
 	if (adc_bat->charge_finished) {
 		int irq;
 
-- 
2.56.1.911.g883d8bcb20-goog

