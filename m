Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314421;
	b=VCc8z4d8EMoAR0ytyV/2ARnnfpO5kok+Hty4lNP7AReqq5g5hTqHaGrwFekqMQKi5QTD
	 KFkOMBx1QZ0Tm38xMDJhTm5uruBnTRidcATBNP+wE97iYnUqIgJ9Py4oZeZW1lsuHD2Y5
	 O22auB3aanMxAD/eDFsqH3pUbMRX5XBrdLx5H2CD16gf+DD/UoGe3v1I98rFWjgBFHEkN
	 VyMgUeOfq6KRBZYjFexPoHTFXVcTKOdxtGa7TbGhxzJ58UJ4eL6wI10Wbzb9skSO1Pr6u
	 gsILKtWXNebPDjm+Rtntw4gfkB6f05B30VydsqaLhiihPx/0rlO7qwk9mROKd4i01fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5DXH74+PrAYmuIiBC1N5yVA0h4F6OIr1YHDOo8eG0Cc=;
	b=2GfxNep4DgcYm7CxCU7Gxc0A+bot3iDt/sfq8NFLvM9z4413JnNQA2gFvURzgZ+iK7Di
	 8uzvO0JcJULMwuesUMPfHKIqEjAtCvCDYdvn0jJMFCbb19DnSMaaOMw6JYjdH+ukmfBSE
	 a0btgZiXtmE3JcSqMMjR2Xa9V0+bk9OtC84ckDtsz78zQ7//WFXAZn0sjW/L9mqCY2wP6
	 AVAFppkpqps3uHSMljzkRWVORWzkVnN/wF9cWn/Q3/gxNyYr+w2xHNifhJlV2THbcO+7U
	 YRrjARPLGUrmFLly8/LxtVYMsQZgqWqH/9zsFUvhP+y8OSogmz+kJOsauWRc4dT49/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta+T3w6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA527606A336;
	Thu,  3 Dec 2026 16:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta+T3w6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFC41F00893;
	Thu,  3 Dec 2026 16:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314421;
	bh=5DXH74+PrAYmuIiBC1N5yVA0h4F6OIr1YHDOo8eG0Cc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ta+T3w6zzQWpwlxjByGvpxuj49WK5TF9D8ZN6RkhJNyaGc1ZO2hRc8+CJW1ga2JnV
	 +/bTQWIIaTNpyClMxZ/uO5x6570aHHJgodGyXnQ5jjB3ddBBYbnm7Ebo8LOfK/5Sb3
	 nD3+SvFAItZOpQEJXFLNBXntS1VVyshexBfG7c5VxtfkIpo0uEPVAph8wM5zBBESg2
	 P+s+Ac2siv321ObfoW0j3gPr6/IBYWv1G/x1tdD7n0D4oMC4KvnT4QuD2SMX11vdJ7
	 JoWBOKY9SPh1+id5fScbjuA1X0rgNm3mWLxFzDiTeapPPD/DOmKkdRWxd+ahmA4iZl
	 6ZofkU/0IwHRQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	"Mark A. Greer" <mgreer@animalcreek.com>,
	Anton Vorontsov <anton@enomsg.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 03/10] power: supply: bq24190: Manage teardown order with devm to prevent UAF
Date: Thu,  3 Dec 2026 16:12:24 +0000
Message-ID: <20261203161316.319090-4-lee@kernel.org>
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

bq24190_probe() registers input_current_limit_work, the threaded IRQ,
and the VBUS regulator using devm helpers while manually unregistering
bdi->charger and bdi->battery in bq24190_remove() and on probe error.
During unbind, the supplies are unregistered and runtime PM is disabled
before devres frees the IRQ and cancels delayed work, allowing
bq24190_irq_handler_thread() or bq24190_input_current_limit_work() to
call power_supply_changed() on freed supplies.

Unify all teardown under devres in strict LIFO order, drop
bq24190_remove(), register bdi->battery before bdi->charger followed
immediately by the work-disable action, and clear bdi->initialized and
drain runtime PM via pm_runtime_barrier() while disabling
input_current_limit_work before unregistering the supplies and resetting
the hardware.

Fixes: d7bf353fd0aa ("bq24190_charger: Add support for TI BQ24190 Battery Charger")
Closes: https://sashiko.dev/#/bug/linux-a308a73a-596a-4aaf-99a5-d3b422b19742
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/bq24190_charger.c | 122 +++++++++++++------------
 1 file changed, 64 insertions(+), 58 deletions(-)

diff --git a/drivers/power/supply/bq24190_charger.c b/drivers/power/supply/bq24190_charger.c
index 7a5867dd74c2..4d27d142f1c1 100644
--- a/drivers/power/supply/bq24190_charger.c
+++ b/drivers/power/supply/bq24190_charger.c
@@ -8,7 +8,6 @@
 #include <linux/module.h>
 #include <linux/interrupt.h>
 #include <linux/delay.h>
-#include <linux/devm-helpers.h>
 #include <linux/pm_runtime.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/power_supply.h>
@@ -230,6 +229,7 @@ struct bq24190_dev_info {
 	struct delayed_work		input_current_limit_work;
 	char				model_name[I2C_NAME_SIZE];
 	bool				initialized;
+	bool				hw_initialized;
 	bool				irq_event;
 	bool				otg_vbus_enabled;
 	int				charge_type;
@@ -2114,6 +2114,32 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 	},
 };
 
+static void bq24190_pm_runtime_cleanup(void *data)
+{
+	struct bq24190_dev_info *bdi = data;
+
+	if (bdi->hw_initialized) {
+		int error = pm_runtime_resume_and_get(bdi->dev);
+
+		if (error < 0)
+			dev_warn(bdi->dev, "pm_runtime_get failed: %i\n", error);
+		bq24190_register_reset(bdi);
+		if (error >= 0)
+			pm_runtime_put_sync(bdi->dev);
+	}
+	pm_runtime_dont_use_autosuspend(bdi->dev);
+	pm_runtime_disable(bdi->dev);
+}
+
+static void bq24190_disable_work(void *data)
+{
+	struct bq24190_dev_info *bdi = data;
+
+	WRITE_ONCE(bdi->initialized, false);
+	pm_runtime_barrier(bdi->dev);
+	disable_delayed_work_sync(&bdi->input_current_limit_work);
+}
+
 static int bq24190_probe(struct i2c_client *client)
 {
 	const struct i2c_device_id *id = i2c_client_get_device_id(client);
@@ -2143,10 +2169,8 @@ static int bq24190_probe(struct i2c_client *client)
 	bdi->f_reg = 0;
 	bdi->ss_reg = BQ24190_REG_SS_VBUS_STAT_MASK; /* impossible state */
 
-	ret = devm_delayed_work_autocancel(dev, &bdi->input_current_limit_work,
-					   bq24190_input_current_limit_work);
-	if (ret)
-		return ret;
+	INIT_DELAYED_WORK(&bdi->input_current_limit_work,
+			  bq24190_input_current_limit_work);
 
 	i2c_set_clientdata(client, bdi);
 
@@ -2166,10 +2190,27 @@ static int bq24190_probe(struct i2c_client *client)
 	pm_runtime_enable(dev);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_autosuspend_delay(dev, 600);
-	ret = pm_runtime_get_sync(dev);
+	ret = devm_add_action_or_reset(dev, bq24190_pm_runtime_cleanup, bdi);
+	if (ret)
+		return ret;
+
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err(dev, "pm_runtime_get failed: %i\n", ret);
-		goto out_pmrt;
+		return ret;
+	}
+
+	/* the battery class is deprecated and will be removed. */
+	/* in the interim, this property hides it.              */
+	if (!device_property_read_bool(dev, "omit-battery-class")) {
+		battery_cfg.drv_data = bdi;
+		bdi->battery = devm_power_supply_register(dev, &bq24190_battery_desc,
+							  &battery_cfg);
+		if (IS_ERR(bdi->battery)) {
+			dev_err(dev, "Can't register battery\n");
+			ret = PTR_ERR(bdi->battery);
+			goto out_pmrt;
+		}
 	}
 
 #ifdef CONFIG_SYSFS
@@ -2181,99 +2222,65 @@ static int bq24190_probe(struct i2c_client *client)
 	charger_cfg.fwnode = dev_fwnode(dev);
 	charger_cfg.supplied_to = bq24190_charger_supplied_to;
 	charger_cfg.num_supplicants = ARRAY_SIZE(bq24190_charger_supplied_to);
-	bdi->charger = power_supply_register(dev, &bq24190_charger_desc,
-						&charger_cfg);
+	bdi->charger = devm_power_supply_register(dev, &bq24190_charger_desc,
+						  &charger_cfg);
 	if (IS_ERR(bdi->charger)) {
 		dev_err(dev, "Can't register charger\n");
 		ret = PTR_ERR(bdi->charger);
 		goto out_pmrt;
 	}
 
-	/* the battery class is deprecated and will be removed. */
-	/* in the interim, this property hides it.              */
-	if (!device_property_read_bool(dev, "omit-battery-class")) {
-		battery_cfg.drv_data = bdi;
-		bdi->battery = power_supply_register(dev, &bq24190_battery_desc,
-						     &battery_cfg);
-		if (IS_ERR(bdi->battery)) {
-			dev_err(dev, "Can't register battery\n");
-			ret = PTR_ERR(bdi->battery);
-			goto out_charger;
-		}
-	}
+	ret = devm_add_action_or_reset(dev, bq24190_disable_work, bdi);
+	if (ret)
+		goto out_pmrt;
 
 	ret = bq24190_get_config(bdi);
 	if (ret < 0) {
 		dev_err(dev, "Can't get devicetree config\n");
-		goto out_charger;
+		goto out_pmrt;
 	}
 
 	ret = bq24190_hw_init(bdi);
 	if (ret < 0) {
 		dev_err(dev, "Hardware init failed\n");
-		goto out_charger;
+		goto out_pmrt;
 	}
+	bdi->hw_initialized = true;
 
 	ret = bq24190_configure_usb_otg(bdi, bdi->ss_reg);
 	if (ret < 0)
-		goto out_charger;
+		goto out_pmrt;
 
-	bdi->initialized = true;
+	WRITE_ONCE(bdi->initialized, true);
 
 	ret = devm_request_threaded_irq(dev, client->irq, NULL,
 			bq24190_irq_handler_thread,
 			IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 			"bq24190-charger", bdi);
 	if (ret < 0)
-		goto out_charger;
+		goto out_pmrt;
 
 	ret = bq24190_register_vbus_regulator(bdi);
 	if (ret < 0)
-		goto out_charger;
+		goto out_pmrt;
 
 	ret = devm_device_init_wakeup(dev);
 	if (ret < 0)
-		goto out_charger;
+		goto out_pmrt;
 
 	ret = devm_pm_set_wake_irq(dev, client->irq);
 	if (ret < 0)
-		goto out_charger;
+		goto out_pmrt;
 
 	pm_runtime_put_autosuspend(dev);
 
 	return 0;
 
-out_charger:
-	if (!IS_ERR_OR_NULL(bdi->battery))
-		power_supply_unregister(bdi->battery);
-	power_supply_unregister(bdi->charger);
-
 out_pmrt:
 	pm_runtime_put_sync(dev);
-	pm_runtime_dont_use_autosuspend(dev);
-	pm_runtime_disable(dev);
 	return ret;
 }
 
-static void bq24190_remove(struct i2c_client *client)
-{
-	struct bq24190_dev_info *bdi = i2c_get_clientdata(client);
-	int error;
-
-	error = pm_runtime_resume_and_get(bdi->dev);
-	if (error < 0)
-		dev_warn(bdi->dev, "pm_runtime_get failed: %i\n", error);
-
-	bq24190_register_reset(bdi);
-	if (bdi->battery)
-		power_supply_unregister(bdi->battery);
-	power_supply_unregister(bdi->charger);
-	if (error >= 0)
-		pm_runtime_put_sync(bdi->dev);
-	pm_runtime_dont_use_autosuspend(bdi->dev);
-	pm_runtime_disable(bdi->dev);
-}
-
 static void bq24190_shutdown(struct i2c_client *client)
 {
 	struct bq24190_dev_info *bdi = i2c_get_clientdata(client);
@@ -2287,7 +2294,7 @@ static __maybe_unused int bq24190_runtime_suspend(struct device *dev)
 	struct i2c_client *client = to_i2c_client(dev);
 	struct bq24190_dev_info *bdi = i2c_get_clientdata(client);
 
-	if (!bdi->initialized)
+	if (!READ_ONCE(bdi->initialized))
 		return 0;
 
 	dev_dbg(bdi->dev, "%s\n", __func__);
@@ -2300,7 +2307,7 @@ static __maybe_unused int bq24190_runtime_resume(struct device *dev)
 	struct i2c_client *client = to_i2c_client(dev);
 	struct bq24190_dev_info *bdi = i2c_get_clientdata(client);
 
-	if (!bdi->initialized)
+	if (!READ_ONCE(bdi->initialized))
 		return 0;
 
 	if (!bdi->irq_event) {
@@ -2379,7 +2386,6 @@ MODULE_DEVICE_TABLE(of, bq24190_of_match);
 
 static struct i2c_driver bq24190_driver = {
 	.probe		= bq24190_probe,
-	.remove		= bq24190_remove,
 	.shutdown	= bq24190_shutdown,
 	.id_table	= bq24190_i2c_ids,
 	.driver = {
-- 
2.56.1.911.g883d8bcb20-goog

