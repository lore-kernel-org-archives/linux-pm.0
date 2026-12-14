Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290673;
	b=krKLQBFe1zXGHgFgTUWfKkTpAdNz9SRnFlpb+wYyLrDKXfpbqAW1K5sx6wN29g4Ni7lK
	 7dr/r6SYXbQYMnnT1b3NDmMA3Yk8ZdpEfFF/xt+awDlJkxW0qczj/ojWZon3eIVeGYOjb
	 WiAQWiII/P+OE1uBsMGebPYc+JbrJIT5ENw4K27B85nkndSKoc8x4O5kNtIJmnorBjzY0
	 WM2C0PxUYvMSSkpbEK0THWy72jpFOc5KsYqjg7LaW0fxx0cXHTQKmaIsjRywTH8IZmK1p
	 xZ2e2jLjIDnM0hBgOLWwPphG+7HVYRmAhxLoXjkXg4ewpYxIeXvWfNHLFBBVYIzmuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oLLMr70cRqU+nrzWFckaogauQVczaKFL3A+gdephJdk=;
	b=0gADrdhSd7PVWRrfcN78+haSQvceU18PLMo+8zP7PwBRU3BphAN+D5EU8lgHRSVLl1rW
	 YMFqT+ACAiqYX1g/gXS1tvHNWvu5pkNHjzNlHj2GoZVdDz7/2PRxszwmVjjldLVtp2gwU
	 22BfvVdbs/2T0lywbvPKcaHgoBzrq+tt+81Ky+I/81cSHsJF5O9qBKzsmHRH9ZMPqmcrY
	 hgsO5bCvmy7lT232AV/671NRMbcHVWtKm4mbpgw7aaXYCqYwJSIZ5Z217lDEkJlaYjdv/
	 o4FdIZJGamKUDsMT7bdjARtKdcjXr9TEZcnWjfDTAfSFXyxzn7J4Mue0GnKytOaZ4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VMShBc13;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E47606A31F
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 23:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VMShBc13
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf160dso138965c88.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 15:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797290672; x=1797895472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLLMr70cRqU+nrzWFckaogauQVczaKFL3A+gdephJdk=;
        b=VMShBc13kwYA/wkjvuS37XdslBPcddZzRntqwVGynjYZwga+PBLzMRRnPlkja0BIgE
         GgKxEQgmpAuLx4YPbMJWRYb/LBRG1FQ3ogK0yK80gvVqCTNEbpvaaOCiiu9RAiHewS+I
         vwS6UOs9frsPezkx6cWIsfWyDbLkYlf4YJEUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290672; x=1797895472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLLMr70cRqU+nrzWFckaogauQVczaKFL3A+gdephJdk=;
        b=b6yY0PG8p4zvDeuRM9QQSm2n1afLsE8mttCzAUe+8bF06P3hqCBbzofEV6TRHamO0+
         EuWHAeOjGaLnDtXQL5yOYdYpQNAbLToawZVcm9GiWw3+EVjaTPTYI6EVAIGsTi/poneT
         vOHSFnBuWTiywHQJ/EJ9sR+Ec5pOuuKx4oi/+V/OELv0+cnIKEhCwdfw4zxXZMFu030u
         PIASZSo11vhkkB6dJ15wmnJByM5TPDxqkQ6aAVXRRdx8wt+Mtk1dUBrxie7YC7iv4ttw
         JyUOLFf77IqasuUn4uhm6AXIcOuGxFks5IDmc3S0uuZSQlOGq0ZwZtakVlw+jgmsMhOp
         V+qA==
X-Forwarded-Encrypted: i=1; AL+hErFt+NvL2QGa06RBNak6TqDj5o0Hp10bzB6QF19Bxy+qbt6W2IaViHdD5HvPBYssHmpBOGSzb63P/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sz/wSYHDZ4UEHmBAlYNLH8mTUydcVS+Yasgl6jvf6xiQkIyLH
	m0DwqCTgsggoeo7aXSkQhDe8vnPM8C+J0kwc936r10HI1kB6/zB0MiSMiQ/9UrkX4A==
X-Gm-Gg: AZFdTZcyD14WBcpOKMEk+VSIM4xgwDDhlTY/MJPGdRYQVwpaHy7HbvhtSJFdAa9PYWm
	NR8UQ+jAJFpjOIsiycEcVuXIiEiRpbraRyxrbSI1IfUs18hQbjPlwjlWryRcwI+IJrStTiQqjBJ
	wxYQHpMPj8pnrWIZb0mLL0BmbhxCq0cHAWRd1lHT8jYhXg9rM7WqZW7uEvYwqjUwdAe75eC9k0Q
	SDwdJBxjapWYtjoB6x/FH3fChg4TMtVja4r01SWSR3m4FOp1SgvBDa+qsf+4DjNqq4RTfIomJyH
	BClK3qpXVKFybiHD9sm5S7oq8MHmxeXN0HKOEm2Q3jsSGEA7Qc6Eo2AycK7+X6Y2g2NSu4IkYBZ
	ucRdOaVXZdhYrTgNBoAzqib3TAomUHLECgCfOBQBW709U4MI0HBLvHQeNF7sJbXafVMA+3p8vUr
	A2v/XpBE4ADMcKoqGFbL7nlOk4PvKhP2jOimVXYobciAACvlVb2vEULHdiRN4/TKX7/OSTtZHS0
	NOuNjxo+eP2XYoncN+5DxB8zcMc+VdUoINWO7GB1orblD7MWwDl218wTjp1j8pLoRtyEh2e+EKW
	WUxBS2SXH93B58Z70iGqg569f8blxIcfYV3cSQ9Aah2RLdMPQXH/c8h7EDfp4jv2SqM7
X-Received: by 2002:a05:7023:c9c3:20b0:147:8a40:cdf3 with SMTP id a92af1059eb24-1b625341a2fmr5517968c88.24.1797290671467;
        Mon, 14 Dec 2026 15:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d528:72ae:c426:ab02])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841d92absm110421c88.13.2026.12.14.15.24.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:24:30 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Felipe Balbi <balbi@ti.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-pm@vger.kernel.org,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	linux-phy@lists.infradead.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH] phy: core: Latch runtime PM enablement state in phy_create()
Date: Mon, 14 Dec 2026 15:19:59 -0800
Message-ID: <20261214151958.1.I3e7f9cbe155e0c9ff31db4f55e2ce746d081e855@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

phy_create() enables runtime PM on &phy->dev only when its parent
provider already enabled runtime PM. However, the phy_pm_runtime_*()
helpers re-check pm_runtime_enabled(&phy->dev) on every call. This
conflates "runtime PM was never enabled for this PHY" with "runtime PM
is temporarily disabled".

System PM disables runtime PM for all devices in the "late" phase,
before the "noirq" phase in which many consumers (such as PCIe host
controllers) manage their PHYs. While disabled, phy_pm_runtime_*() skip
refcounting, desyncing PHY state from runtime PM usage_count.

This can go unnoticed because strictly symmetric phy_power_off()/on()
pairs inside noirq maintain balance; however, asymmetry across the
disabled window may leak RPM usage_count, keeping the PHY provider and
its power domains active.

Asymmetry occurs especially with:

* pm_runtime_force_{suspend,resume}(): a consumer entering
  suspend_noirq() still RPM_ACTIVE with

     pm_runtime_need_not_resume() == true

  (i.e., "not in use" but "not RPM_SUSPENDED yet" -- this is a
  relatively narrow race) calls phy_power_off() while RPM is disabled,
  then skips phy_power_on() on resume.

* DPM_FLAG_MAY_SKIP_RESUME: suspend_noirq() powers off the PHY while RPM
  is disabled, but resume is deferred until an RPM-enabled context.

To prevent imbalance, record a persistent choice about whether the PHY
provider opted into runtime PM management.

This change is safe even for RPM-disabled scenarios because:

* If the PHY is RPM_ACTIVE while RPM is disabled, pm_runtime_get_sync()
  still succeeds ("already RPM_ACTIVE"), and everything works as it
  previously did.

* If the PHY is in any other state with RPM disabled, it is not safe to
  run PHY APIs anyway; they will rightly fail with -EACCES.

Additional notes:

This may go unnoticed on some PHY drivers (e.g., phy-cadence-sierra,
phy-mtk-pcie-sphy, phy-stm32-combophy) because they enable runtime PM
*after* phy_create(), and so the PHY framework never tries to manage RPM
at all. One can instead manage PHY PM with fw_devlink=rpm (which does
not have this problem), so some systems may have purposely or
accidentally opted out of the PHY runtime PM model.

It's also possible this has gone unnoticed simply because "asymmetry
under RPM-disabled" is rare, and the resulting persistent runtime PM
usage_count leak only manifests as wasted power.

Fixes: ff764963479a ("drivers: phy: add generic PHY framework")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 drivers/phy/phy-core.c  | 12 +++++++-----
 include/linux/phy/phy.h |  2 ++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..287894870ebb 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -158,7 +158,7 @@ int phy_pm_runtime_get(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	ret = pm_runtime_get(&phy->dev);
@@ -176,7 +176,7 @@ int phy_pm_runtime_get_sync(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	ret = pm_runtime_get_sync(&phy->dev);
@@ -192,7 +192,7 @@ void phy_pm_runtime_put(struct phy *phy)
 	if (!phy)
 		return;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return;
 
 	pm_runtime_put(&phy->dev);
@@ -204,7 +204,7 @@ int phy_pm_runtime_put_sync(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	return pm_runtime_put_sync(&phy->dev);
@@ -1142,6 +1142,7 @@ struct phy *phy_create(struct device *dev, struct device_node *node,
 	if (pm_runtime_enabled(dev)) {
 		pm_runtime_enable(&phy->dev);
 		pm_runtime_no_callbacks(&phy->dev);
+		phy->rpm_enabled = true;
 	}
 
 	phy->debugfs = debugfs_create_dir(dev_name(&phy->dev), phy_debugfs_root);
@@ -1198,7 +1199,8 @@ EXPORT_SYMBOL_GPL(devm_phy_create);
  */
 void phy_destroy(struct phy *phy)
 {
-	pm_runtime_disable(&phy->dev);
+	if (phy->rpm_enabled)
+		pm_runtime_disable(&phy->dev);
 	device_unregister(&phy->dev);
 }
 EXPORT_SYMBOL_GPL(phy_destroy);
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index c480d6cb42c5..eeb578837b93 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -165,6 +165,7 @@ struct phy_attrs {
  * struct phy - represents the phy device
  * @dev: phy device
  * @id: id of the phy device
+ * @rpm_enabled: whether runtime PM is managed for @dev
  * @ops: function pointers for performing phy operations
  * @mutex: mutex to protect phy_ops
  * @lockdep_key: lockdep information for this mutex
@@ -177,6 +178,7 @@ struct phy_attrs {
 struct phy {
 	struct device		dev;
 	int			id;
+	bool			rpm_enabled;
 	const struct phy_ops	*ops;
 	struct mutex		mutex;
 	struct lock_class_key	lockdep_key;
-- 
2.56.1.987.g2ec0ab4260-goog

