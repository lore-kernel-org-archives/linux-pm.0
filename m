Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135874;
	b=vbMGLxhfgylqrKv4itdrnvjqUQo29iW7bEIDw6HMLribgDfxhzboskiWJmabzNw/xcUe
	 R2KOrWUiJBiXzZu9QsscMARv3zIBgsckEIU2LF41ULbvIttH0n23tg4EDymzRLJHYI1Cm
	 OhZwzNHYLA7Gvfji1m7bHlXVYnxEDGuZ2FRbVk8OSwiLxc9v35zGJfIP9DrH4ADMMV7uy
	 HN1FD9lNubVzlNz1u97Ba4VlRRquRn35AzvJNSnoEgelkZhJ4a70i35knix5MK0FgZ28l
	 fJhoj3aIn+Mc5tEpSH9n/nglNgrEcMwQRptXJUE2bM2IzV6X+x9VnRXnrU1/gYS862A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135874;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=v/sL7Dv3N9jBXBJnNtX0NKjWCAjMtQBQLgeBsEP6z78=;
	b=vKQU+lPIRotdIg7Q6VmRqTwmxaYzrCyFd9DkOv873XbyZcTnc3Uqeh/oDi0E+dPN0bC+
	 hYKTZDT2mofn4jxkgA7K837XvYVF7B9bvGvTqGAFZDxxCMFOY1VM0LSLBf0hfFDsvPiJc
	 G1XiesNjusFbZoju3FSuxq/RCOzSRJvlVt54veZG9hIFpnTRq5Rmvhbva8RZ7bSt3FqYr
	 iN1svNJviyvTvqXNI3Sj96H+jdRH12PY5S5cahdpOvUHCQZq7vtnrTkL4b27pDeFsioPB
	 Vh1krKaLWmoKnW8H5pjLVtd72aUIjP11DOqVP/U9e/HO8C1eUTBPGi8kmS3SO5eU/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tOUkPWbT;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E63606A33E
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E63606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tOUkPWbT
DKIM2-Signature:  i=1; m=1; t=1796135871;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:bsws7UuBQ2Md0f4yPS43rQxBiUXq
   zDPRpXEJRVVIQoTvUXxe4txMdus/ZrUMGo5Z2LjYaHbnG0GGmlOwnapYDiINTTirtlVN3q/RtZU
   f54a1zuXVXDSxGgvs3SDIWGtGYFm5G+k67Bx+Hcio8dkeL6WsOUwRpuJU5buOQanpQt2d9Zrve8
   ST0ezzXKR7TkxI6CTTHhnaGKxUcdyLzdB9f3st5EkdZH27K9O1j2J34cHHS6eWS9wfDnPXaBn+R
   s8XAz9VTx93Pb7Fz5gmDI6gINYo7Ph9D4Jf1jhyFXXIRceNWZhJh8esKP5hh0mGy+MIzEubr5TS
   3tPPluBht0Oqqw==;
Message-Instance:  m=1;
 h=sha256:
   wr7TMz5ZRX0K59WkQ5k7wFpCeqUcihog9n58/v0obBM=:
   EDD8cfuMPok1SJHdJVQ+UL7Q0wbxgwJSsjx4Is+jgPY=,
  sha512:
   nTBXZxz64+S7F9tgbVg5qA0qGBT0SfMw5Uuq5wlyWGAYijufggj6T/REpwYikk0qlOCoLMbUxGErbTc0W+HA2Q==:
   FPAfJYy2BO3OEC7+oQKflMKASE4G9s1pLNWApcXpDL+t1G835559otz6kIlBrHFm5sdY0s0tfagHeyK9W/tfWQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135832; x=1796740632; i=w_armin@gmx.de;
	bh=v/sL7Dv3N9jBXBJnNtX0NKjWCAjMtQBQLgeBsEP6z78=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=tOUkPWbTV7Fl40DUoNZkuYr52gh0fFXXoVLTEi7b4ZQ2Yu41vG0kzaApknMVEGL8
	 wIJQCCzmFNyCqWp2Po3Ppkw3n/h4dUjM8Cf4A3WSDZuUeN4IBgYQjL03+sHxRNZVk
	 DHDNGiM/OtcoljX52uLWeZg/TgDT4XnqRA3hGamswSlMKmS9WfFzMdC8EOeu4616p
	 PpIJp98VQSyHEWJzO5nctSgVeNdOeKvQ9bfhmshCZ6r1rJtuZWpOLLUDBq2Z0v0AK
	 l+TLM3SPQjvqFZ9cHWT8Qaqp7+UBm4FBluTIz37inEwSWJ39VAP6Z6pivpm+6ibCp
	 g7mcIaCo3jc96VJnog==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mel7v-1y6djh0KPd-00kefT; Tue, 01
 Dec 2026 15:37:12 +0100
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
Subject: [PATCH v3 6/9] platform/x86: uniwill-laptop: Mark sysfs attributes as const
Date: Tue,  1 Dec 2026 15:34:42 +0100
Message-ID: <20261201143645.312632-7-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:cPSdTR+g4trQkZg7FRnWsh1oZz+YVUDztldqtWm8nTFsQY+GimW
 cIIUrrZbAEYLhfS+KDPSdIhUpZc+k7iZo/MrjmDO16ewOfr+k2RcnDU1F9dZ/CarWYrIelk
 wc2kQni6ozy77SAvHUxd/rnQjQkQlNQYWfPmL/Gs0A6Jq/2Up5R7emPAGTlSeA4akhU7GPd
 qw3RGYY4kyxbg7D50qM9Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ynQpUpeHZ4E=;Z2lfJ2JI98+YSr1BJC6pNKmaRIK
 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

Mark all sysfs attributes as const so that they can be placed in
read only memory for increased security.

Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 63 ++++++++++-----------
 1 file changed, 31 insertions(+), 32 deletions(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index a38f68ed6098..7244e0ef8b2f 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -740,8 +740,8 @@ static int uniwill_write_fn_lock(struct uniwill_data *=
data, bool status)
 	return regmap_update_bits(data->regmap, EC_ADDR_BIOS_OEM, FN_LOCK_STATUS=
, value);
 }
=20
-static ssize_t fn_lock_store(struct device *dev, struct device_attribute =
*attr, const char *buf,
-			     size_t count)
+static ssize_t fn_lock_store(struct device *dev, const struct device_attr=
ibute *attr,
+			     const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
 	bool enable;
@@ -772,7 +772,7 @@ static int uniwill_read_fn_lock(struct uniwill_data *d=
ata, bool *status)
 	return 0;
 }
=20
-static ssize_t fn_lock_show(struct device *dev, struct device_attribute *=
attr, char *buf)
+static ssize_t fn_lock_show(struct device *dev, const struct device_attri=
bute *attr, char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
 	bool status;
@@ -785,7 +785,7 @@ static ssize_t fn_lock_show(struct device *dev, struct=
 device_attribute *attr, c
 	return sysfs_emit(buf, "%d\n", status);
 }
=20
-static DEVICE_ATTR_RW(fn_lock);
+static const DEVICE_ATTR_RW(fn_lock);
=20
 static int uniwill_write_super_key_enable(struct uniwill_data *data, bool=
 status)
 {
@@ -809,7 +809,7 @@ static int uniwill_write_super_key_enable(struct uniwi=
ll_data *data, bool status
 				 TRIGGER_SUPER_KEY_LOCK);
 }
=20
-static ssize_t super_key_enable_store(struct device *dev, struct device_a=
ttribute *attr,
+static ssize_t super_key_enable_store(struct device *dev, const struct de=
vice_attribute *attr,
 				      const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -841,7 +841,8 @@ static int uniwill_read_super_key_enable(struct uniwil=
l_data *data, bool *status
 	return 0;
 }
=20
-static ssize_t super_key_enable_show(struct device *dev, struct device_at=
tribute *attr, char *buf)
+static ssize_t super_key_enable_show(struct device *dev, const struct dev=
ice_attribute *attr,
+				     char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
 	bool status;
@@ -854,7 +855,7 @@ static ssize_t super_key_enable_show(struct device *de=
v, struct device_attribute
 	return sysfs_emit(buf, "%d\n", status);
 }
=20
-static DEVICE_ATTR_RW(super_key_enable);
+static const DEVICE_ATTR_RW(super_key_enable);
=20
 static int uniwill_write_touchpad_toggle_enable(struct uniwill_data *data=
, bool status)
 {
@@ -868,7 +869,7 @@ static int uniwill_write_touchpad_toggle_enable(struct=
 uniwill_data *data, bool
 	return regmap_update_bits(data->regmap, EC_ADDR_OEM_4, TOUCHPAD_TOGGLE_O=
FF, value);
 }
=20
-static ssize_t touchpad_toggle_enable_store(struct device *dev, struct de=
vice_attribute *attr,
+static ssize_t touchpad_toggle_enable_store(struct device *dev, const str=
uct device_attribute *attr,
 					    const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -900,7 +901,7 @@ static int uniwill_read_touchpad_toggle_enable(struct =
uniwill_data *data, bool *
 	return 0;
 }
=20
-static ssize_t touchpad_toggle_enable_show(struct device *dev, struct dev=
ice_attribute *attr,
+static ssize_t touchpad_toggle_enable_show(struct device *dev, const stru=
ct device_attribute *attr,
 					   char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -914,9 +915,9 @@ static ssize_t touchpad_toggle_enable_show(struct devi=
ce *dev, struct device_att
 	return sysfs_emit(buf, "%d\n", status);
 }
=20
-static DEVICE_ATTR_RW(touchpad_toggle_enable);
+static const DEVICE_ATTR_RW(touchpad_toggle_enable);
=20
-static ssize_t breathing_in_suspend_store(struct device *dev, struct devi=
ce_attribute *attr,
+static ssize_t breathing_in_suspend_store(struct device *dev, const struc=
t device_attribute *attr,
 					  const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -942,7 +943,7 @@ static ssize_t breathing_in_suspend_store(struct devic=
e *dev, struct device_attr
 	return count;
 }
=20
-static ssize_t breathing_in_suspend_show(struct device *dev, struct devic=
e_attribute *attr,
+static ssize_t breathing_in_suspend_show(struct device *dev, const struct=
 device_attribute *attr,
 					 char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -960,9 +961,9 @@ static ssize_t breathing_in_suspend_show(struct device=
 *dev, struct device_attri
 	return sysfs_emit(buf, "%d\n", !(value & LIGHTBAR_S3_OFF));
 }
=20
-static DEVICE_ATTR_RW(breathing_in_suspend);
+static const DEVICE_ATTR_RW(breathing_in_suspend);
=20
-static ssize_t ctgp_offset_store(struct device *dev, struct device_attrib=
ute *attr,
+static ssize_t ctgp_offset_store(struct device *dev, const struct device_=
attribute *attr,
 				 const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -983,7 +984,7 @@ static ssize_t ctgp_offset_store(struct device *dev, s=
truct device_attribute *at
 	return count;
 }
=20
-static ssize_t ctgp_offset_show(struct device *dev, struct device_attribu=
te *attr,
+static ssize_t ctgp_offset_show(struct device *dev, const struct device_a=
ttribute *attr,
 				char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -997,7 +998,7 @@ static ssize_t ctgp_offset_show(struct device *dev, st=
ruct device_attribute *att
 	return sysfs_emit(buf, "%u\n", value);
 }
=20
-static DEVICE_ATTR_RW(ctgp_offset);
+static const DEVICE_ATTR_RW(ctgp_offset);
=20
 static int uniwill_nvidia_ctgp_init(struct uniwill_data *data)
 {
@@ -1036,8 +1037,7 @@ static const u8 usb_c_power_priority_value[] =3D {
 	[USB_C_POWER_PRIORITY_PERFORMANCE]	=3D USB_C_POWER_PRIORITY,
 };
=20
-static ssize_t usb_c_power_priority_store(struct device *dev,
-					  struct device_attribute *attr,
+static ssize_t usb_c_power_priority_store(struct device *dev, const struc=
t device_attribute *attr,
 					  const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1064,8 +1064,7 @@ static ssize_t usb_c_power_priority_store(struct dev=
ice *dev,
 	return count;
 }
=20
-static ssize_t usb_c_power_priority_show(struct device *dev,
-					 struct device_attribute *attr,
+static ssize_t usb_c_power_priority_show(struct device *dev, const struct=
 device_attribute *attr,
 					 char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1085,7 +1084,7 @@ static ssize_t usb_c_power_priority_show(struct devi=
ce *dev,
 	return sysfs_emit(buf, "%s\n", usb_c_power_priority_text[USB_C_POWER_PRI=
ORITY_CHARGING]);
 }
=20
-static DEVICE_ATTR_RW(usb_c_power_priority);
+static const DEVICE_ATTR_RW(usb_c_power_priority);
=20
 static int usb_c_power_priority_restore(struct uniwill_data *data)
 {
@@ -1125,7 +1124,7 @@ static int usb_c_power_priority_init(struct uniwill_=
data *data)
 	return 0;
 }
=20
-static ssize_t ac_auto_boot_store(struct device *dev, struct device_attri=
bute *attr,
+static ssize_t ac_auto_boot_store(struct device *dev, const struct device=
_attribute *attr,
 				  const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1149,7 +1148,7 @@ static ssize_t ac_auto_boot_store(struct device *dev=
, struct device_attribute *a
 	return count;
 }
=20
-static ssize_t ac_auto_boot_show(struct device *dev, struct device_attrib=
ute *attr, char *buf)
+static ssize_t ac_auto_boot_show(struct device *dev, const struct device_=
attribute *attr, char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
 	unsigned int regval;
@@ -1162,7 +1161,7 @@ static ssize_t ac_auto_boot_show(struct device *dev,=
 struct device_attribute *at
 	return sysfs_emit(buf, "%d\n", !!(regval & AC_AUTO_BOOT_ENABLE));
 }
=20
-static DEVICE_ATTR_RW(ac_auto_boot);
+static const DEVICE_ATTR_RW(ac_auto_boot);
=20
 static int uniwill_write_usb_powershare_high(struct uniwill_data *data, b=
ool status)
 {
@@ -1180,7 +1179,7 @@ static int uniwill_write_usb_powershare_high(struct =
uniwill_data *data, bool sta
 	return regmap_update_bits(data->regmap, EC_ADDR_TRIGGER, TRIGGER_USB_CHA=
RGING, value);
 }
=20
-static ssize_t usb_powershare_high_store(struct device *dev, struct devic=
e_attribute *attr,
+static ssize_t usb_powershare_high_store(struct device *dev, const struct=
 device_attribute *attr,
 					 const char *buf, size_t count)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1212,7 +1211,7 @@ static int uniwill_read_usb_powershare_high(struct u=
niwill_data *data, bool *sta
 	return 0;
 }
=20
-static ssize_t usb_powershare_high_show(struct device *dev, struct device=
_attribute *attr,
+static ssize_t usb_powershare_high_show(struct device *dev, const struct =
device_attribute *attr,
 					char *buf)
 {
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1226,9 +1225,9 @@ static ssize_t usb_powershare_high_show(struct devic=
e *dev, struct device_attrib
 	return sysfs_emit(buf, "%d\n", status);
 }
=20
-static DEVICE_ATTR_RW(usb_powershare_high);
+static const DEVICE_ATTR_RW(usb_powershare_high);
=20
-static struct attribute *uniwill_attrs[] =3D {
+static const struct attribute * const uniwill_attrs[] =3D {
 	/* Keyboard-related */
 	&dev_attr_fn_lock.attr,
 	&dev_attr_super_key_enable.attr,
@@ -1243,7 +1242,7 @@ static struct attribute *uniwill_attrs[] =3D {
 	NULL
 };
=20
-static umode_t uniwill_attr_is_visible(struct kobject *kobj, struct attri=
bute *attr, int n)
+static umode_t uniwill_attr_is_visible(struct kobject *kobj, const struct=
 attribute *attr, int n)
 {
 	struct device *dev =3D kobj_to_dev(kobj);
 	struct uniwill_data *data =3D dev_get_drvdata(dev);
@@ -1292,11 +1291,11 @@ static umode_t uniwill_attr_is_visible(struct kobj=
ect *kobj, struct attribute *a
 }
=20
 static const struct attribute_group uniwill_group =3D {
-	.is_visible =3D uniwill_attr_is_visible,
-	.attrs =3D uniwill_attrs,
+	.is_visible_const =3D uniwill_attr_is_visible,
+	.attrs_const =3D uniwill_attrs,
 };
=20
-static const struct attribute_group *uniwill_groups[] =3D {
+static const struct attribute_group *const uniwill_groups[] =3D {
 	&uniwill_group,
 	NULL
 };
=2D-=20
2.56.1

