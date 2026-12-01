Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135843;
	b=4IVGOJK/XZ59H0qc1X3eMkkHhXpbCcnCR407wdIWkY1PVDFmsAkWEDmdmggslpVQbe4F
	 8T9jvd50PJ3KEVGiD9KtrtTqjXyX0jakZlWfOABZZrfSSj1c0hHpunCHOPZmFEYY63n5B
	 +DVF90+rksqEr7s4RY8iLg7Z/lh1kgCykgxS8IFZMrSfgPs72Jv73nvqZ+HtjG9HoBIh+
	 nR9JYJgA+SkKd3mR6uNUMrm+NdCz9X4hoWWamgFDDsib6zUPvCaJOLBy8Bfurt32CQUsY
	 WuSG7LKgOm2ONk+FdyYjwSpgnr/EmwsNJFZAn9UXfR8sL3b2A0Sz7vV7ZgqdLFpQxwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135843;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=dSzqnWHsE+0urAyEKdfdenvnlMT/4RtK3VYHIMnZw/g=;
	b=HJXCgEvmMX8ABurBAFnDgoFOjGGEFjwkPz+rXGe+8z1tz5wgSOf/rATUI+dKi1CaepmA
	 Ca85i8kIDyDWF6D7Lc/dL9RG1VZ50b5mBntA/qMf8iX2FJ1Ao3jbb+WEkz8ESwobTat/t
	 X5G/RlGXAyDgeubxLHPT5Ol2yxATNUuLPjPD/EhP8GAEL+yNY4GBZBZJwGdnJ4fenJql+
	 Ust4R6Cdh8rE+ML/lAurscnygtq/chAuwfI1bE1Dnazb4iPrVyW6/+PNKIcDxTc6tajkO
	 clVx8EmHn4QLkwi4nMW4nY4hNZF+fE9UM0gd0ysnsiFhxXNsZ3AyJ0QxVf7HCDvQo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Vtu6LNj5;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6E2606A699
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6E2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Vtu6LNj5
DKIM2-Signature:  i=1; m=1; t=1796135840;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:Tv4/81Tan+F3qTm9tXwC5U0TFFX/
   XUT9JpIWMxQGfgXyAyW2iGXXu2r+2o95oeMGsEW+mgb+MndO9w1T/MykcELT5GDEZofi7mprqUl
   Rxt+UaoWP90JazwUMJZ6UDUMlVUsjpX/rWSR3EadTb6z4eXh+HmZvp/jfVf/9ZpToRJDSthiJxV
   3TNiWthX2CZsI66TdGafq+IH8a8FSpsljlom/lup3CiBN6nOJhZHgvqhabua/j15Znt7LNLQOLY
   d80PmMJ/lABAK9+Sl8X5iSCUJB0hXtQZrmpeVGgYj/if910U/tmNykBdIreR3UfaLMpu7JxDCTV
   dg1Oe39nVZSc8w==;
Message-Instance:  m=1;
 h=sha256:
   rEhhalq7XV6ZrX10b1kHjrGLI5/2eg3Nh6zBDBf1nSU=:
   Q3O5G0FQAEcAP0108HFZ8JOv0FDBe9IIC2b+m6E1rxY=,
  sha512:
   RLTPSWAOn+5zB7oHrBHKcuYlveUrd5iquYbYGPDffYU90+heOm633WfO/n5IyK5i16WqUAqv9jKGlXJpyY1RHw==:
   9g9mzCkJq0A6xekrT8z75Z7jLLBQAs8FWm/usKaQ/KqfHE1qI6K/VIZ4raMBEFxuFXKAnkYSxSK0/jvF2LXZyQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135827; x=1796740627; i=w_armin@gmx.de;
	bh=dSzqnWHsE+0urAyEKdfdenvnlMT/4RtK3VYHIMnZw/g=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Vtu6LNj5D8HlMoWOZoqexgRBXXnbZl/O2w4PT9U+gc8lUFiJj/4gNlSHS22y2u/E
	 TDOo+bBzqoyiSymLgWDWgp4XlrEE5YKgQtnmX7rco8nTyY88vNfzundWuvWa1B2o7
	 ZyHzEj0POYcwMP/g0KnFa2jqJi3eamL6aNiRTVqyOrEfgaYDNYtAkSx/KcMDf6Dl5
	 C+LNrrIv8mP1BfU3DVH2wCZIB+pTrdB8Qgp5b5jy/WBHPkawRADsCurCpEB0cPstk
	 ucvhjwSvJ11ci4fFGT8KLQ0t82vHC8QHOfRJkfQSlhI4kTchfSPhWv6SE35skd7HM
	 MDcj1eE5/s/ohu0w4Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Md6R1-1y7BQm0DHn-00ebwF; Tue, 01
 Dec 2026 15:37:07 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 3/9] platform/x86: uniwill-laptop: Report battery cycle count
Date: Tue,  1 Dec 2026 15:34:39 +0100
Message-ID: <20261201143645.312632-4-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201143645.312632-1-W_Armin@gmx.de>
References: <20261201143645.312632-1-W_Armin@gmx.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ZHdP93u/Z8FO0WBzE6CTrxy6Hyq2v9obduFZbfNSv82t0xUFJcd
 VkIhaucWEpDaQ+8uo0ZTdPIgBDfkiK66vtoVQTGCihUkeyAaeMsMEtgg+x+wrgTqEZ6BUi7
 xcSMOy/1Y0IPQI2GVq2ATZFDBZa0ppI9r+669KE85Ckyoe2z1mXJjq24bwlHhEaQInRpasu
 szl/LgegaDByjNtyWkHkg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rbHOEe3ugMk=;6LrB63nmgc6D1zU/9/MRiqaeN5X
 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
 gaxEl5UqqReWq8yUCMWj+V5Ari5+1iECo

It turns out that nearly all Uniwill-based devices do not support
the _BIX ACPI control method for ACPI battery devices, instead only
providing the legacy _BIF ACPI control method. This prevents them
from reporting the cycle count of the battery, even when the EC
reports this value.

Fix this by supplying the battery cycle count using the power supply
extension on devices where the ACPI battery does not.

Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 94 ++++++++++++---------
 1 file changed, 55 insertions(+), 39 deletions(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 7fb52b574190..01d90e94ee1d 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -392,6 +392,9 @@ struct uniwill_data {
 		};
 		unsigned int last_charge_ctrl;
 	};
+	enum power_supply_property extension_props[3];
+	struct power_supply_ext standard_extension;
+	struct power_supply_ext cycle_count_extension;
 	bool last_fn_lock_state;
 	bool last_super_key_enable_state;
 	bool last_touchpad_toggle_enable_state;
@@ -639,6 +642,8 @@ static bool uniwill_readable_reg(struct device *dev, u=
nsigned int reg)
 	case EC_ADDR_SECOND_FAN_RPM_1:
 	case EC_ADDR_SECOND_FAN_RPM_2:
 	case EC_ADDR_BAT_ALERT:
+	case EC_ADDR_BAT_CYCLE_COUNT_1:
+	case EC_ADDR_BAT_CYCLE_COUNT_2:
 	case EC_ADDR_OEM_9:
 	case EC_ADDR_PROJECT_ID:
 	case EC_ADDR_AP_OEM:
@@ -686,6 +691,8 @@ static bool uniwill_volatile_reg(struct device *dev, u=
nsigned int reg)
 	case EC_ADDR_SECOND_FAN_RPM_1:
 	case EC_ADDR_SECOND_FAN_RPM_2:
 	case EC_ADDR_BAT_ALERT:
+	case EC_ADDR_BAT_CYCLE_COUNT_1:
+	case EC_ADDR_BAT_CYCLE_COUNT_2:
 	case EC_ADDR_BIOS_OEM:
 	case EC_ADDR_PWM_1:
 	case EC_ADDR_PWM_2:
@@ -1966,6 +1973,7 @@ static int uniwill_get_property(struct power_supply =
*psy, const struct power_sup
 	struct uniwill_data *data =3D drvdata;
 	union power_supply_propval prop;
 	unsigned int regval;
+	__le16 cycle_count;
 	int ret;
=20
 	switch (psp) {
@@ -2010,6 +2018,14 @@ static int uniwill_get_property(struct power_supply=
 *psy, const struct power_sup
=20
 		val->intval =3D POWER_SUPPLY_HEALTH_GOOD;
 		return 0;
+	case POWER_SUPPLY_PROP_CYCLE_COUNT:
+		ret =3D regmap_bulk_read(data->regmap, EC_ADDR_BAT_CYCLE_COUNT_1, &cycl=
e_count,
+				       sizeof(cycle_count));
+		if (ret < 0)
+			return ret;
+
+		val->intval =3D le16_to_cpu(cycle_count);
+		return 0;
 	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
 		ret =3D regmap_read(data->regmap, EC_ADDR_CHARGE_CTRL, &regval);
 		if (ret < 0)
@@ -2093,54 +2109,23 @@ static int uniwill_property_is_writeable(struct po=
wer_supply *psy,
 	}
 }
=20
-static const enum power_supply_property uniwill_charge_limit_properties[]=
 =3D {
-	POWER_SUPPLY_PROP_HEALTH,
-	POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD,
-};
-
-static const struct power_supply_ext uniwill_charge_limit_extension =3D {
-	.name =3D DRIVER_NAME,
-	.properties =3D uniwill_charge_limit_properties,
-	.num_properties =3D ARRAY_SIZE(uniwill_charge_limit_properties),
-	.get_property =3D uniwill_get_property,
-	.set_property =3D uniwill_set_property,
-	.property_is_writeable =3D uniwill_property_is_writeable,
-};
-
-static const enum power_supply_property uniwill_charge_modes_properties[]=
 =3D {
-	POWER_SUPPLY_PROP_CHARGE_TYPES,
-	POWER_SUPPLY_PROP_HEALTH,
-};
-
-static const struct power_supply_ext uniwill_charge_modes_extension =3D {
-	.name =3D DRIVER_NAME,
-	.charge_types =3D BIT(POWER_SUPPLY_CHARGE_TYPE_TRICKLE) |
-			BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
-			BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE),
-	.properties =3D uniwill_charge_modes_properties,
-	.num_properties =3D ARRAY_SIZE(uniwill_charge_modes_properties),
-	.get_property =3D uniwill_get_property,
-	.set_property =3D uniwill_set_property,
-	.property_is_writeable =3D uniwill_property_is_writeable,
-};
-
 static int uniwill_add_battery(struct power_supply *battery, struct acpi_=
battery_hook *hook)
 {
 	struct uniwill_data *data =3D container_of(hook, struct uniwill_data, ho=
ok);
 	struct uniwill_battery_entry *entry;
+	const struct power_supply_ext *ext;
 	int ret;
=20
 	entry =3D kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
=20
-	if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT))
-		ret =3D power_supply_register_extension(battery, &uniwill_charge_limit_=
extension,
-						      data->dev, data);
+	if (power_supply_has_property_direct(battery, POWER_SUPPLY_PROP_CYCLE_CO=
UNT))
+		ext =3D &data->standard_extension;
 	else
-		ret =3D power_supply_register_extension(battery, &uniwill_charge_modes_=
extension,
-						      data->dev, data);
+		ext =3D &data->cycle_count_extension;
=20
+	ret =3D power_supply_register_extension(battery, ext, data->dev, data);
 	if (ret < 0) {
 		kfree(entry);
 		return ret;
@@ -2158,6 +2143,7 @@ static int uniwill_remove_battery(struct power_suppl=
y *battery, struct acpi_batt
 {
 	struct uniwill_data *data =3D container_of(hook, struct uniwill_data, ho=
ok);
 	struct uniwill_battery_entry *entry, *tmp;
+	const struct power_supply_ext *ext;
=20
 	scoped_guard(mutex, &data->battery_lock) {
 		list_for_each_entry_safe(entry, tmp, &data->batteries, head) {
@@ -2169,10 +2155,12 @@ static int uniwill_remove_battery(struct power_sup=
ply *battery, struct acpi_batt
 		}
 	}
=20
-	if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT))
-		power_supply_unregister_extension(battery, &uniwill_charge_limit_extens=
ion);
+	if (power_supply_has_property_direct(battery, POWER_SUPPLY_PROP_CYCLE_CO=
UNT))
+		ext =3D &data->standard_extension;
 	else
-		power_supply_unregister_extension(battery, &uniwill_charge_modes_extens=
ion);
+		ext =3D &data->cycle_count_extension;
+
+	power_supply_unregister_extension(battery, ext);
=20
 	return 0;
 }
@@ -2180,6 +2168,9 @@ static int uniwill_remove_battery(struct power_suppl=
y *battery, struct acpi_batt
 static int uniwill_battery_init(struct uniwill_data *data)
 {
 	unsigned int value, threshold, sanitized;
+	u32 charge_types =3D BIT(POWER_SUPPLY_CHARGE_TYPE_TRICKLE) |
+			   BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+			   BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
 	int ret;
=20
 	if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT))=
 {
@@ -2203,6 +2194,8 @@ static int uniwill_battery_init(struct uniwill_data =
*data)
 			if (ret < 0)
 				return ret;
 		}
+
+		data->extension_props[0] =3D POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRES=
HOLD;
 	} else if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_=
MODES)) {
 		ret =3D devm_mutex_init(data->dev, &data->charge_type_lock);
 		if (ret < 0)
@@ -2211,10 +2204,33 @@ static int uniwill_battery_init(struct uniwill_dat=
a *data)
 		ret =3D uniwill_read_charge_type(data, &data->last_charge_type);
 		if (ret < 0)
 			return ret;
+
+		data->extension_props[0] =3D POWER_SUPPLY_PROP_CHARGE_TYPES;
+		data->standard_extension.charge_types =3D charge_types;
+		data->cycle_count_extension.charge_types =3D charge_types;
 	} else {
 		return 0;
 	}
=20
+	data->extension_props[1] =3D POWER_SUPPLY_PROP_HEALTH;
+	/* Needs to come last */
+	data->extension_props[2] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
+
+	data->standard_extension.name =3D DRIVER_NAME;
+	data->standard_extension.properties =3D data->extension_props;
+	/* POWER_SUPPLY_PROP_CYCLE_COUNT is usually already provided by the ACPI=
 battery */
+	data->standard_extension.num_properties =3D ARRAY_SIZE(data->extension_p=
rops) - 1;
+	data->standard_extension.get_property =3D uniwill_get_property;
+	data->standard_extension.set_property =3D uniwill_set_property;
+	data->standard_extension.property_is_writeable =3D uniwill_property_is_w=
riteable;
+
+	data->cycle_count_extension.name =3D DRIVER_NAME;
+	data->cycle_count_extension.properties =3D data->extension_props;
+	data->cycle_count_extension.num_properties =3D ARRAY_SIZE(data->extensio=
n_props);
+	data->cycle_count_extension.get_property =3D uniwill_get_property;
+	data->cycle_count_extension.set_property =3D uniwill_set_property;
+	data->cycle_count_extension.property_is_writeable =3D uniwill_property_i=
s_writeable;
+
 	ret =3D devm_mutex_init(data->dev, &data->battery_lock);
 	if (ret < 0)
 		return ret;
=2D-=20
2.56.1

