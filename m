Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012768;
	b=adBHWZkIcxgnMJ9Eo9bqc2qfwxyCY7ZF67PMqEmKL4Xyq45YONU1fRMt5j2oxBw+Au+k
	 WSJ8GFjSIWJS3xHCapnRu5ygEUC9EyCdOnRkS1TNBzUdZYluB16z942BMUR/d2j0toRKT
	 l0oHRQPgLoIbGtTA3kPRLt6LDO64Z5ioqZuk2Wtv0POxO/f/nvdpH2m+0gY5Cm9cioeqL
	 RkvKop28h+1ZYpptONmjSEwLsHrk/z6qY3WHKod7Jc3vl7zvfN6zbeh07CaQHsxEfHhNz
	 TBzVPhXCYf+gXtIRU6Ata0LCEmkFvM5tNRsSJ3QR/uIQYyvDCICm3xRQEJLYwJd555w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
	b=OeSYNY0/axITIoJBV8qAphpSGUCo8LP2/PNbXgUIu4/nasL2MPuaOLHRONh+8aDJBaWF
	 8maG8jiANtGWTkUQmR08XoKP1AN/48ppGOAxHNA5UVW1gkFpQMpCV5FZ/6g/nSgD/uWR0
	 +ZiRCL0JFqA2ZbIRaeyHvsBeGVpocrOnaRB0O+WRna9lv0l7LmjF0v1i0KwDvcNHfh1Sx
	 yY+AhWwA4soSqO1L7K0omC3Dhaf4PFTefTsM4gkhmb2SRkRgltOlmD6w3On7SvK4aZNkX
	 5CA8twbf30mxi5RKwLZFQb72uHWkSeUkudBpITBSdlULpXsdPvwsWB3bdqTSnFpDGdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0334606A681
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0334606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1774648a12.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012766; cv=none;
        d=google.com; s=arc-20260327;
        b=dI8jJlIW7tO1Ta610MuCcyfCgxSQ/RY+5KZDo6bedPx0e33G/Npd+rzhm33mN93TIG
         1MRLpXLeCG9tRAR9eXzhb0C5RK+rbI8dwh8FBLU4g/DRHPViU6BTNIRqCmQMXBMqZbbI
         rsF++QetC7+LnINIFJXR/jeGByuFdQgUanHrwQd8rxryimFK8uoJRkLIPQvcaM+zrAIq
         5AaBZv/zAvNqLPJ8C+BTDFeyMbuOwnVi8NGPmdr9a2wjB+p769c2M/M1duH/QL7+dtTc
         D95rFzORxb/l8vblPw/BfpGt51hVHQq2p0WSzH4b+AlXIgU5MwCfDfZoQEemZqyRKlMK
         kntg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        fh=UEVlIbt6oYWp5TVr74LxpkMz699spnyPdXeMobymCQI=;
        b=DRvhTcaLVh1ipmvsuyQLimGsufhWF5az5xP2zkuNv4BqlFLq8MiZhrIHo2SacMzP5v
         Z3nnVoenXieHVPOaGkrLYcKYQmTNOnkqwnILP6XM71MxVBzmjNz5q9E3UVoIVUD0wqdI
         l6d2+jLxMckoRwWK1eAEvkzUlizXuguzkwD4ykatwoBNr1db0RicZH09GcXfH0XKrKnG
         xA3cGgSYddo2r0sS05zqnIb01g8p3cFN/PkEQN2PDMvNacJKGH5weJhqKioGL6fdn3sZ
         HRJGcKy7GRmipTnjxlDpR/skkxniasp4lHy/0erHxmNt/oKbIeS7o7qw2ErU1L+kAIAn
         k8uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012766; x=1798617566; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=AuPv2HrKVe1ecZCJO2ebcm/rdOqZ70rVLnbN52HAIQsu5Aw7Q6GncbGCS6ZzD2MfpN
         3MFS5/uqB0SMoiznMmLjuYcn7QoxXBpYo1DzUrM76zIzzI5M64PHWmyqtnMUTdyYz9jw
         mza5MucYRZS0a5cF5Tl+8XOR5Vig4od7O4qyOA10fM4E/7CXiYds3AOwyaHL8+YwHCzD
         +kDiDGIO3vVYfOon8ZMg5wkM1BVxweiFUv+qWGz1CuN+flVvoJ2e/cb09b+S2neghB/u
         lgUsJ48rnNnPuskRPvuDitNSz4EDYwm15MfwBE3XK3yx6nQ5AeODRRy2LTU0Yjm95gXZ
         ZX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012766; x=1798617566;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=ag7aa4t9DF8D+AYFlf5cfnfEuRhzYtVX6NvLoa4CujTv3hhftUc6GXIrrWF3ornfiI
         ePP1/OZxB0SICxycv1DvlsjffW+/+qC9hnFnkXwIe1rBtHBhyf2A8wTOZJD/avWRxNRm
         mvAWoIxw7UT0mAEOUWdpfT0uqLWDibeXiMn+Lpr8PL4adwzhPks0NVvHPhZe5CQnEmV4
         MlMUen2MFjOruf6MeE4OA7irWku0kpPzFXKpVxXuOS7ZxI7j3AD1Tuyu6GjCAXujJbyy
         bSXo4HHmDhq/BXOneQ/h66rSpunGig4kP0gJ346n8AHgZWxdzPURH/roAwO1H8/w34Zi
         HLzA==
X-Forwarded-Encrypted: i=1; AL+hErFRCww7I8Dlt6KEHqTuZeIv6nc5R8vQ9e6zPa1+ZXv7uS/nqWl0ws3v2JlhkWkUm+3Oz9qAddIPJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgj3rXfzSaUtF2EghDau38VS0JdJcd+Ijl+SetedbCws+tIHkq
	AWsSziyZfrCDVPs4cLUJPgrFHt4dI66Kca3zMKSXpkQ+4MiR2bOJL45DnpvYsOTqO1NzYgclWe2
	nb9TV6A6rzhGE9qPHKtnbS40INmq5wGYgtIhEjvo=
X-Gm-Gg: AZFdTZevBiggRcAR6lXTv1uaVFhbF4C4QD9CR6qBmI5+60sTf4SZx0Luabw/7rNRR2/
	WAuoRLlyMTI98Aqkdk/TSdg24DsO9A+cb3SYcKz8FT6d+e7sKxEE3dUVPNufyjyih+MPmhUqhwi
	KTpIVvTUR7QIilcE8wx3qBRQZkOeT0VGr6RosruRAsT46oV4r39ZrgTwNdJ/ZcEinxN2G1yjQil
	o6b6gnwzt3rfTyUVzHopUCiv/tn4wQIAjqHyaA7SHfXeuvwSlfA7oEp7x9xXixngOuoAu5FUQSM
	+LhWfVYjKJ4RkLJ43fV6PF8pKjC17hLzel6JYdAu7He6KkfY2MZj8kHSzW9UP1ifzzfHmxKrVp/
	/a9bM4CFQM0ps24k5zlsicEhAf0Uh3U1ILcKnrdHB1we+NmVN9OUQum/z69RHd/X89zvGoGT9dF
	YSBEcHyxDGP08uT6Lm5ELSNLgInH7wJGGWU1zUkzCbT/ZSmm5KM3e8Xyla2AwROFci1El2qquoR
	9A5K2ckrdFsBZ0hicHIXdr26yEUUBPDmeJHg6ZBAA8IpoeDnaNfOpmYoXLq0Z3K3PlX5Cj9iT8h
	0EKVKwH/5x9vx1l4RBuy2qOeRWk=
X-Received: by 2002:a05:6402:254d:b0:6d4:6572:501 with SMTP id
 4fb4d7f45d1cf-6d465814b84mr870136a12.39.1798012765768; Tue, 22 Dec 2026
 23:59:25 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:25 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:25 +0900
X-Gm-Features: Aa3M54q6HZp1T2NTw_iV0Y3DoH0Cwu-8PSO2wSqIu39dNkwRWM0ZezV3NW5ZwJU
Message-ID: <CAKtGcbkZoZP6sDfHC0ehctmyQjCBgpDBCB_0_K18O+B=dVHRDQ@mail.gmail.com>
Subject: [PATCH v3 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

diff --git a/drivers/power/supply/qcom_battmgr.c
b/drivers/power/supply/qcom_battmgr.c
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
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct
qcom_battmgr *battmgr,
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
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void
*data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }

+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, otg_work);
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
 	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, enable_work);
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct
work_struct *work)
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
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void
*priv, int state)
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

@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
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
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;

 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);

-- 
2.56.1
