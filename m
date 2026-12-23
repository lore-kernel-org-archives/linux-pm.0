Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013819;
	b=BE0CwZ7Ov3zd9nVGPa2y3qu0E4lG0CVwcBQFqiKkm8827gPwUffjPG1gZRLXc2jKYkMR
	 08S9qjgHQ4w9xAbP26CRro2HzmeO2ttXdmC4CmQGshdVqbTr0SNZw3bANt3TNTxeRp0GY
	 ZlA1A6t5uR90P8/uyMEGgGM1GBJwQp8qpq2ykxsWyXpOBLlOYX98a3plGfISkJay4R6MP
	 uFfkuiXsbrrJFIThQ7loXxhniqBeVFcJeXxAYZO3n9Ii2CHWOqmQspiiY57VJlihjH9/G
	 76y+fb7b7VKEXvnhKeEf5cx7xHUbYiq7YCr23JyusPUQbIiL2QaC0/cvwEVjmULIPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
	b=qX60ahUfa1GnwSUqYHRSdIqmf7LCC0wg4dDGy30meB4Ed85/J+xf0wlr0TS/qBeaX5Va
	 ijiF/AbVxf1U+vzvs9lfbm6XcP0hMr/KlSRkxWjGvMyErDzhLRBHyvimnYV7Uy4iqu4Hy
	 CLTbeebKXzDbWIwik0sgSTmds/aCUQx9q7UYXtxHRJnAK/Ckn7BX2GMIsePVNsLoeV3nK
	 TJqsVLEONyKAtSrdgt+j/LTSugsoiq5z/I7G6/Dz4B0e1sUFUtRs4Dm5qbPLTAB2BIzO+
	 A1/76/ERAFDhxV9MyGaeyknRuyPJKsTGDm8UP/0PFUthDNBGvDe5asi9Qa8lCsnoPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtMU0uBo;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B961606A33C
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B961606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtMU0uBo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1075389f8f.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013817; x=1798618617; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
        b=PtMU0uBominJjwoTyOaOCq33mAE6+iDvYFQVdIl/plze1in7S9lOXgK55etYo3QJIo
         BoRzKIY2yrc/EOYyXgKvXsIR0rDSaqi4ZG/GLLX94EwDnmKBwhQoOA8rPlLNHhxrYMVT
         lkiZHpDDO4AV7XCfkg8JB8zSX48gy+TphTcdiC9dtHvijXbtFG2MWTIPYF7h7caHZbUf
         824Fp5Oua2zT+9G9qhv1x3ZDwpkDywZwpgOGoLAUB7uBc4d1IL+L6RPD+yr+sR8gX8gn
         gWPVN646z5pYqpIltfsz+Etd2PTgQi0aPU0Z3LX1QDi0dTeWIvC/xjkufGtZfkGtrtHr
         IzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013817; x=1798618617;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
        b=egyBgmn+suGSWmfKQQoqKNzCfn4/5La8fAQ4eiRC2B2NuEw/RbxK+tnDIAKqElK9f5
         QadO4N67O42GdA+jM41vrZqILCL5ojVrcwU5QwXegkMndBVPbG9JHEc0ZJZvzzDQGXfK
         moBKpw2fTPIsZZ75qiU1lDo3jOVx7R55ZWslR49pV4CrPOlv63QjYmuEyyCmSN+QMhU1
         Unnjj5w+qF9iqSmLcVnI5h7XBzFQSqlMVJdEqnLJa3b+99j2O/UX5mEIE0gs0300Hnfb
         X9bxgCLHwmxQ5sOXnB+LPeQhQ77PSjDINKwS+8C7ZoH9IG8MuJbi37v/OYdMkzzeD0y/
         D/fg==
X-Forwarded-Encrypted: i=1; AL+hErGhrebmeaTmnxjnOeMiVUdIqdPIENrROpTMa86sAYT0ELbsNXh3V+kACg8rtfqCyUfPxKpPgdoOFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwfUI9N4h0W2cWvGAcC/r062von9ZDq6TGSFeZgY6F/47uu/QB
	0eXUas8nWocZaYR22p5MHevtFaB33wTrRxkLRLEl33J0PFPdAtz1/+Hh
X-Gm-Gg: AZFdTZfEzMg3jjqvQib5t9bJGolh0rlWDLa82d8V+uO1bW63m1hg48gcUZXapee1otQ
	YOGGjOkPlraKNZYkqqdUBqRLDAeOOLK7CPC8c+3KZxcXM8ltEZBCNpE0Yt3dg9BKwHLkR4ilA9j
	XPGp40uNi52EgPnh7mEHvvmRPMxu69/wyJfEhUR7k8o1IEUl8qsFLcV4IWSIDGGL7Cx1SFcyYj+
	9BPvQjvW7wFEdUfrN4bwc+34e2X07EOBnnP7jyT2zjS92FtoLYFswN7+T3PatBmMWQhWfueVvBq
	MFxTyxUTnjLZMB9Yxbu08uQ1daQWbI+YZiClF+ZlkYl9R+1VRO6107pmtlOmRW0vF9g+QswLiaX
	lPAmC9bQLDReE6hNHA02ZigmRBV4i3kW6c7m8uTFCukS61etAFiFeSAFUD0RWt2qr/Ub9CLYmM7
	fwg01tAZ/HZ9q9M/j9tQR+0+siXRd9mM4vSx/74E1zdh6UDEzD3tnkKEdKmMsE32nPR2Dbz3doq
	ZykFqY/IwXnbHeMVux1bNSfbDXnEtlhIDe6fnY2vwTs72YQYzJUXTYMEjtzzfCIDL577ckp7uBl
	cZ41w7ll633del9vbVa7Vq3G20UFd/imfBmUdIHeZaSk+WyUb9ZC2QI1xq6StnAy16RsFRviTyi
	eOz0ugf4M4gSSmdcqCLIM0GTpOBDBR5buU/L7tltmfMZSRiNl8+Vm4GlhJhicG7bRuieJS6zpi0
	sO1l976+KJUxilJRlNJwVkRSVe6DwQiEtWcnPDwXyum4lS
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr6934139f8f.18.1798013816779;
        Wed, 23 Dec 2026 00:16:56 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:56 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381207.356402.12700758006454351619@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
host mode works. Add a quirk selected by the board-specific
"oneplus,salami-pmic-glink" compatible that sends property 17 when the
service comes up, tracks BC_OTG_ENABLE/DISABLE notifications and replays
the last requested VBUS state after service_up, so an early notification
is not lost. Use READ_ONCE/WRITE_ONCE for the shared state.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 80 ++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 9015e73..19092f8 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -89,6 +89,17 @@ enum qcom_battmgr_variant {
 #define USB_MOISTURE_DET_STS		9
 #define USB_TEMP			10
 
+/*
+ * OnePlus/OPLUS SM8550 charger firmware expects these vendor USB properties
+ * before OTG host mode (VBUS output) can work.
+ */
+#define USB_OTG_AP_ENABLE		17
+#define USB_OTG_VBUS_REGULATOR_ENABLE	24
+
+/* OPLUS charger notifications (values from oplus_battery_sm8550.h). */
+#define NOTIF_OTG_ENABLE		0x50
+#define NOTIF_OTG_DISABLE		0x51
+
 #define BATTMGR_WLS_PROPERTY_GET	0x34
 #define BATTMGR_WLS_PROPERTY_SET	0x35
 #define WLS_ONLINE			0
@@ -336,6 +347,11 @@ struct qcom_battmgr {
 
 	struct work_struct enable_work;
 
+	/* OPLUS OTG VBUS state requested by the charger firmware (BC_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	bool oplus_otg;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct qcom_battmgr *battmgr,
 	case NOTIF_WLS_PROPERTY:
 		power_supply_changed(battmgr->wls_psy);
 		break;
+	case NOTIF_OTG_ENABLE:
+		WRITE_ONCE(battmgr->otg_enable, true);
+		schedule_work(&battmgr->otg_work);
+		break;
+	case NOTIF_OTG_DISABLE:
+		WRITE_ONCE(battmgr->otg_enable, false);
+		schedule_work(&battmgr->otg_work);
+		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
 		break;
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }
 
+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, otg_work);
+	bool enable = READ_ONCE(battmgr->otg_enable);
+	int ret;
+
+	if (!battmgr->oplus_otg || !READ_ONCE(battmgr->service_up))
+		return;
+
+	mutex_lock(&battmgr->lock);
+	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+					    USB_OTG_VBUS_REGULATOR_ENABLE,
+					    enable ? 1 : 0);
+	mutex_unlock(&battmgr->lock);
+	if (ret)
+		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
+			 enable ? "enable" : "disable", ret);
+}
+
 static void qcom_battmgr_enable_worker(struct work_struct *work)
 {
 	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, enable_work);
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct work_struct *work)
 	mutex_unlock(&battmgr->lock);
 	if (ret)
 		dev_err(battmgr->dev, "failed to request power notifications\n");
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * OPLUS firmware requires the AP-side OTG enable property before
+		 * it reports an attached OTG adapter through UCSI.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 1);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
+
+		/*
+		 * A BC_OTG_ENABLE/DISABLE notification may have arrived before
+		 * the service was up; replay the last requested VBUS state.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_VBUS_REGULATOR_ENABLE,
+						    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n", ret);
+	}
 }
 
 static void qcom_battmgr_release_client(void *data)
@@ -1761,6 +1829,7 @@ static void qcom_battmgr_release_client(void *data)
 	struct qcom_battmgr *battmgr = data;
 
 	disable_work_sync(&battmgr->enable_work);
+	disable_work_sync(&battmgr->otg_work);
 
 	mutex_lock(&battmgr->lock);
 	battmgr->client_gone = true;
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void *priv, int state)
 	struct qcom_battmgr *battmgr = priv;
 
 	if (state == SERVREG_SERVICE_STATE_UP) {
-		battmgr->service_up = true;
+		WRITE_ONCE(battmgr->service_up, true);
 		schedule_work(&battmgr->enable_work);
 	} else {
-		battmgr->service_up = false;
+		WRITE_ONCE(battmgr->service_up, false);
 	}
 }
 
@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	battmgr->dev = dev;
+	/*
+	 * OPLUS quirk (board-specific compatible): the charger firmware requires
+	 * USB properties 17/24 for OTG host mode to work.
+	 */
+	battmgr->oplus_otg = device_is_compatible(dev->parent,
+						  "oneplus,salami-pmic-glink");
 
 	psy_cfg.drv_data = battmgr;
 	psy_cfg.fwnode = dev_fwnode(&adev->dev);
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;
 
 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);
 
-- 
2.56.1
