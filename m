Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485067;
	b=gf0S77rTkOIm7u2P7EjAFCV9LjikP84L3Prwq3RMANf7flJ4byfQO5UPhl8WEASFCHjz
	 bHaOHwA/S64PBDCLzyxvmXMgRL3SDOLrSO1UEi2FYGPfZ7lZNa5dtNy3HZVR0fcWRwRRc
	 RN5jcS9lYN0luTRay5qeRMO9qHOJVMUrSTGbAxVxJYg9K4fD6HEO8tzktVzNdBibLCqb8
	 d/ePGHiDJhDy1C+QCM8MaQr7gkrHCdUKlaJcpk24JmYZhGlgdJEBm/d1WZHiCBK55V0Fo
	 REls22fdJ6NtVZJ2RGvOyUIQL/+0APdaC05hydtHZ5WKWlJsjcJSCiqkdLrX1BcrqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
	b=PzCj9N3NQgs7fAkAKbrHfDua5qQ3NCVhvBigl86W29dcXp9cebS27/EI5aM0MlHwNAL3
	 urBK72Bj49U+VRHgDzc5ojQ3rX7tE8yppRpsb1hTY+Vq0smFqUK+DS8llDprlqTz7u1Ay
	 9Tkqb5pZjZ5bl59lIw61F96js7Cob5hL4M9pexgzu8f9guWMPFQdvvLeb+i9ffbAaPacd
	 BUC7WzrT735u3Miu4YmtVBppzFsp+lzN/cHyzVAYTSUe8r0Bxh50x7h8ZlqTZyP4DxqUE
	 1i+OSQqpGndIhAwgdEF3ke82/BCuFOe4mXoRnGRj1fELr4r4FlYHa5mGdJWC2j77VBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=nk6bcVq9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A205A606A6AC
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A205A606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=nk6bcVq9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e3b22e971so953236f8f.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485065; x=1797089865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
        b=nk6bcVq93yX5G45dAswq3BJuF6WadKYDWtIo2VEXUWT0wbr+dCuuIrilJe7kQb+W7o
         4CZFHY8aF7vfvWBbLkGNTqzzJpF3mNTsQiz9p3mMRHSVrt/mj3E8qDUdSDAasnMiN3a9
         hI3Y7nZONolGNVSaKsaBkQeWxfeEOqdMIePPmRfAeZ/hkT/0uWMrvdivLKJ649ZsCago
         9lh9K3I+LiTDWgVNSlN3kLOSLuiQBDzgC0qBSVb551ZPeMXsgf2lIZOnghd/qdefLwrQ
         1pu/ezoCTh98gceanFBeQH0S+0Z0u99f/iQaTbb4OXaQvSZOxj055uFKZyYK7huT3Ngm
         oGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485065; x=1797089865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
        b=0rOzWzVMXyV0p77XpcVoABPW1L+WDUSMe99XMpvzHD4qughQiy+Nlar/+3cv1OSqdB
         zR7chT02F0FmETck2wplbrxBUjKG0rfNw54jAN5BqOkWLIlx4QrmQQ0m+rht9dtf3B7Q
         hG4tiLck1zrfZ+aLgfDpJ1ilI/KOz/YaAvGezHgU5FdwdtASIw0m5Cd/qhMDIDk/Ev8a
         IGiZKOzjNvi0bZiHhDT2mMquy2PUK1cfpxvog5axtyGa+K2iA88/vAviKF76/AOnhCxF
         auHokO38l5zlWTITxTmeHauFNorlB7crJvmdMFdOnnv5yx45XEsFNBBJiPiBKK7X9/yV
         Qprg==
X-Forwarded-Encrypted: i=1; AL+hErFiIjQEdmapPjUebGnWKlFOyxy9t2SlzqEVimUWSlc5qKxfAtExzOhbbS8ACZx/IpCXfnHmQuYUwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1bE3rucML2uY1qfoHOM6voxgmPGLzTchEvct6hpTDHm0rLD3F
	Iu0+ixhG8M7lDMAjgSnKrESRdK+ENTitRHIPVtAIIe5LVPNK4t4F/zDgkY22Y07Veq4=
X-Gm-Gg: AZFdTZcbR1jsBBRQLpLHvmm2FS3D6EJ1IiIfQqv8e+2ze6Jbsqi08KKxPFuNoiGvTzg
	UPAt0CS5cBmVUsrQlclshYx/qfQfs7u7Z9B2uAgYWdzJ60cwaVpxspzRNiPP7Dow4rjYmun2Is3
	pwB0LW8NEhet6oczN5ErUPgMaGhEC2RWrJk5Bi2j7ZdC0M7fgTi61EZ17l31hks8FK9MOX0d3f5
	EXbDZcSWZnXTg4o6mNTuoQwIWko6DF+xA/bnM+FfrmSjh+L7eHQGykHvOB8YNM+O2uY6vSpLNhR
	hhfnsFSh57PNtX3SVEbNaRlHR1UeTxYVKogv2cPTsCfvgUckLxsEWtpGpCnYYlZg/u4mSS1X3Iw
	DriI6CyBiZ5MB4dcofpPJn3BqiZqM7+ltkwXwT86KN/O6l507mpLqdOTQoDX+7rtm9UKVw+56H0
	wiHcJYnh/Evw115PSXuRF7owNZJGtJJK38k0/dGN2OK9geiYY4clksON0cRYnhBaibHRZyl6i0Z
	ySp4Ka7ePB31yBbl0SLQT+/nU/igR1l804k7YbAAlt1r/+BDL+S2EgbSAxopKVP9Li0vZzMY9Th
	mL0ftAT1+1R8TgoFFV/N2n8B41f1LziottcPA6yT/DMgL/e7NKA9RiDnmYgsTKw=
X-Received: by 2002:a5d:64c9:0:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4d1eb8ccbe9mr10727669f8f.55.1796485065138;
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/7] power: supply: axp20x_usb_power: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:36:22 +0100
Message-ID: <20261205153625.21329-6-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

Report whether VBUS is present (bit 5 of the first status register) and
the input current limit (100 mA to 2 A, in IIN_LIM), and update on the
VBUS plug-in and removal interrupts. Nothing is written: the AXP2101's
VBUS input needs no set-up for that.

Tested on a HiBy R1: unplugging and replugging the cable gives one
VBUS_REMOVAL and one VBUS_PLUGIN interrupt, and "online" goes 1, 0, 1.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/power/supply/axp20x_usb_power.c | 86 +++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/power/supply/axp20x_usb_power.c b/drivers/power/supply/axp20x_usb_power.c
index 53e3e05c2..3c6aee54d 100644
--- a/drivers/power/supply/axp20x_usb_power.c
+++ b/drivers/power/supply/axp20x_usb_power.c
@@ -31,6 +31,7 @@
 #define AXP20X_PWR_STATUS_VBUS_USED	BIT(4)
 
 #define AXP717_PWR_STATUS_VBUS_GOOD	BIT(5)
+#define AXP2101_PWR_STATUS_VBUS_GOOD	BIT(5)
 
 #define AXP20X_USB_STATUS_VBUS_VALID	BIT(2)
 
@@ -172,6 +173,24 @@ static void axp717_usb_power_poll_vbus(struct work_struct *work)
 	power->old_status = val;
 }
 
+static void axp2101_usb_power_poll_vbus(struct work_struct *work)
+{
+	struct axp20x_usb_power *power =
+		container_of(work, struct axp20x_usb_power, vbus_detect.work);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &val);
+	if (ret)
+		return;
+
+	val &= AXP2101_PWR_STATUS_VBUS_GOOD;
+	if (val != power->old_status)
+		power_supply_changed(power->supply);
+
+	power->old_status = val;
+}
+
 static int axp20x_get_usb_type(struct axp20x_usb_power *power,
 			       union power_supply_propval *val)
 {
@@ -315,6 +334,42 @@ static int axp20x_usb_power_get_property(struct power_supply *psy,
 	return 0;
 }
 
+/* Input current limits of AXP2101_IIN_LIM; 6 and 7 are reserved. */
+static const int axp2101_usb_curr_lim_table[] = {
+	100000, 500000, 900000, 1000000, 1500000, 2000000,
+};
+
+static int axp2101_usb_power_get_property(struct power_supply *psy,
+					  enum power_supply_property psp,
+					  union power_supply_propval *val)
+{
+	struct axp20x_usb_power *power = power_supply_get_drvdata(psy);
+	unsigned int v;
+	int ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT:
+		ret = regmap_field_read(power->curr_lim_fld, &v);
+		if (ret)
+			return ret;
+		if (v >= ARRAY_SIZE(axp2101_usb_curr_lim_table))
+			return -EINVAL;
+		val->intval = axp2101_usb_curr_lim_table[v];
+		break;
+	case POWER_SUPPLY_PROP_ONLINE:
+	case POWER_SUPPLY_PROP_PRESENT:
+		ret = regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &v);
+		if (ret)
+			return ret;
+		val->intval = !!(v & AXP2101_PWR_STATUS_VBUS_GOOD);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int axp717_usb_power_get_property(struct power_supply *psy,
 	enum power_supply_property psp, union power_supply_propval *val)
 {
@@ -643,6 +698,12 @@ static enum power_supply_property axp22x_usb_power_properties[] = {
 	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
 };
 
+static enum power_supply_property axp2101_usb_power_properties[] = {
+	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
+	POWER_SUPPLY_PROP_ONLINE,
+	POWER_SUPPLY_PROP_PRESENT,
+};
+
 static enum power_supply_property axp717_usb_power_properties[] = {
 	POWER_SUPPLY_PROP_HEALTH,
 	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
@@ -682,6 +743,14 @@ static const struct power_supply_desc axp22x_usb_power_desc = {
 	.set_property = axp20x_usb_power_set_property,
 };
 
+static const struct power_supply_desc axp2101_usb_power_desc = {
+	.name = "axp20x-usb",
+	.type = POWER_SUPPLY_TYPE_USB,
+	.properties = axp2101_usb_power_properties,
+	.num_properties = ARRAY_SIZE(axp2101_usb_power_properties),
+	.get_property = axp2101_usb_power_get_property,
+};
+
 static const struct power_supply_desc axp717_usb_power_desc = {
 	.name = "axp20x-usb",
 	.type = POWER_SUPPLY_TYPE_USB,
@@ -722,6 +791,11 @@ static const char * const axp22x_irq_names[] = {
 	"VBUS_REMOVAL",
 };
 
+static const char * const axp2101_irq_names[] = {
+	"VBUS_PLUGIN",
+	"VBUS_REMOVAL",
+};
+
 static const char * const axp717_irq_names[] = {
 	"VBUS_PLUGIN",
 	"VBUS_REMOVAL",
@@ -815,6 +889,15 @@ static const struct axp_data axp223_data = {
 	.axp20x_cfg_adc_reg = axp20x_configure_adc_registers,
 };
 
+static const struct axp_data axp2101_data = {
+	.power_desc	= &axp2101_usb_power_desc,
+	.irq_names	= axp2101_irq_names,
+	.num_irq_names	= ARRAY_SIZE(axp2101_irq_names),
+	.curr_lim_fld	= REG_FIELD(AXP2101_IIN_LIM, 0, 2),
+	.vbus_needs_polling = false,
+	.axp20x_read_vbus = &axp2101_usb_power_poll_vbus,
+};
+
 static const struct axp_data axp717_data = {
 	.power_desc     = &axp717_usb_power_desc,
 	.irq_names      = axp717_irq_names,
@@ -1055,6 +1138,9 @@ static const struct of_device_id axp20x_usb_power_match[] = {
 	}, {
 		.compatible = "x-powers,axp717-usb-power-supply",
 		.data = &axp717_data,
+	}, {
+		.compatible = "x-powers,axp2101-usb-power-supply",
+		.data = &axp2101_data,
 	}, {
 		.compatible = "x-powers,axp813-usb-power-supply",
 		.data = &axp813_data,
-- 
2.39.5

