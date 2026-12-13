Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180665;
	b=mnVLbHUOlmOk+VZFbwldylJeNvQLoA+9v9fF5f9IszGpcSSPS0BxP7VAF/4n8e+EtgAC
	 viFONnpfowr3+GrNtIu+D6I3J6lSR6NGt8Xnf6QvMjg0j4NdcUcnybmLBMf5AaTxPM+TG
	 obv+7xQaBHgIeaN9Eg7RUtkquJHL0lCEPY1foV+MiX7BvrAeZpboxnkqJQ4Im/G0DMIkn
	 qJxG4m/98Mn8OjagSYcQbtHnrKeLsSd1We/eY/QiiDG46jWmaoN77vW/SG34OMVoCfRvI
	 uQdAuDrfJLrB5juJh+Q9R988V/0Y0b9Brflka5w2d+VaPjf6EPlvB8UPw5Nm5Yd2Aew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oem56SvajIHRNuioIvV+IQl6p7mZdfKuQIwKxttFCsM=;
	b=Cn7c0uDM9TfRxGxlYMSbLZuNDZuyg204DUOMn4Vgqk2kSPZL/Yy+AkGp5PIYQNpwyEoA
	 aMZfpS7aKRWZPo655S2ctRHsbQWa9/flZaQwq5UbJE6LfEXhMjVnOXs5awqR/OyPDX2a2
	 6P7NJONHMMyFq++3KjpStjW47M9cyxstTQh3BvCESzxSoz/5cSbGbDeZXKLJoqrJNete3
	 A6eYPVNiEU0IIWyqHqQG5pdB7SN63XQZca76Yma4wzFaY9HGaNCkEzDM/Zv8qeJEeMuOu
	 u5WqeO53fbY/nuSMnYMrZ0g4+vIIufobuWB+LKzG36EtUuEy/fy4c/tNC4TiP8zAtbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6XBxKnw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E62606AC54;
	Sun, 13 Dec 2026 16:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6XBxKnw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180665;
	b=hggjn9Yftm95F0UC3qR8AjBYUnX1d3TVFRDCLBlDpJu+xfCUbur8at9VltSZXspQEZTB
	 SVanTlQpmYMyEHXO2kl5VHTGaAGMoDcY/FsuiKQv3dwBsbaeHCKbJ49HOpw2E60tgXGVG
	 Mgnxn5t3KLdKXTsFSWmKeF3W+3TQsD2cC3mzXGKIObCC8zj2ybw/I7sTgKxyNc8guOXW3
	 fhAPWm0Yjj9eg1r+thVX7x4b+aOGeAqvE6gvZb2q6Sb4T9Jzso9jfZ0Cu5fTadr3woGlP
	 FJ6FgSgMFDVjDYFGKSxN39/dBi4YsIp9daB8CfmcWnUcC8uUNHDrxlQL1GTwqCAqgiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oem56SvajIHRNuioIvV+IQl6p7mZdfKuQIwKxttFCsM=;
	b=RdXThccHGIfnFx3abbXwi9BcQIeN1+xTIAOHgZhGzJzDRqTbAXMx6Jz9rJmAElnEVl3U
	 RZN4pYWpTkpYw+Skg/FWpuo9OYIu3frarDTlQ6BbE7vXJgnNmu1jmIVYps3lPhrMo9lln
	 NptxQfhzpcYbV7sJFULvUjdJkP74R7kTkanUvoN88gdtXUMLTRcYYAqL6bGprs+UlNnmn
	 rMYws858bOp/JFKSwmMVY82qi7uzDAvmwE3o/0Wv5xURkgswwsGzoXftcAphNfblec/Pj
	 /eLI7R/CP69zaSLvXOEV+dRANIs2eJfHw4sNXlijt+ts1Ye/xiaJyxqh8RTdDfyYEkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D33001F01565;
	Sun, 13 Dec 2026 16:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180665;
	bh=oem56SvajIHRNuioIvV+IQl6p7mZdfKuQIwKxttFCsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B6XBxKnw85DJUBNvkMbn7C+7EyMEt4bkdZaeL8J79f/fk3+uy4b+VmIASmozWSLNQ
	 z6yJQ+U0QQFIOC63KnYztH/kiBm2gDXEMHdnS041aPyXwr1gxcOGL+gWLx8+KpjMCU
	 ipYN5YSEGdlxsijGKb0Zu4w6Ho9orYwMeJp3TzIajuTAeMQEZlbMXKzP9W6zTYujP8
	 pJnWU8L+IdkqCnj8B66J++PmnADHHZOdXPNOGcVuzRdS4WbtIm5l5yooGY/mbQZsOt
	 GY5jUm0jqkh+AqJWG9wG/sWjbQ1l9dK0zwUXUvIE3Jc/+ujUKeAMpXejzuRY+yqLG4
	 5hp1beXmKQjdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F19E535DB;
	Sun, 13 Dec 2026 16:50:56 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:57 +0530
Subject: [PATCH v2 06/12] iio: adc: Add MediaTek MT6375 ADC
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=11620;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=UgN9kY5LYC5Eobs0UH6CPTIW4s6qsl47dWiV/H6v2us=;
 b=4njBRLerIVl3vVXabGfRxV96ZwQk1gMXtUVrQltrrq7+4xIWMbrKQzr9RzBtpg/AmLARCw0zj
 iYz/9T/xSKFCUSfhhIJa/rvgsfnQWNt0Gl3SvoBeVNLRMJmU/MySaD+
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add a driver for the ADC of the MediaTek MT6375 SubPMIC, which measures
the charger input, battery and system voltages, the input and battery
currents, the USB Type-C pin voltages, the battery NTC and the die
temperature.

The scales are the ones of the MediaTek downstream driver.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 MAINTAINERS                  |   1 +
 drivers/iio/adc/Kconfig      |   9 ++
 drivers/iio/adc/Makefile     |   1 +
 drivers/iio/adc/mt6375-adc.c | 313 +++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 324 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5b682bcd2b94..c22e6cb934cf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17367,6 +17367,7 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
 F:	Documentation/devicetree/bindings/power/supply/mediatek,mt6375-*.yaml
 F:	Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
+F:	drivers/iio/adc/mt6375-adc.c
 F:	drivers/mfd/mt6375.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
 
diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 560f7c16d84f..160d947dd28a 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1312,6 +1312,15 @@ config MEDIATEK_MT6360_ADC
 	  is used in smartphones and tablets and supports a 11 channel
 	  general purpose ADC.
 
+config MEDIATEK_MT6375_ADC
+	tristate "MediaTek MT6375 SubPMIC ADC"
+	depends on MFD_MT6375
+	help
+	  Say Y or M here to support the ADC of the MediaTek MT6375 SubPMIC,
+	  which measures the charger input, battery and system voltages, the
+	  input and battery currents, the USB Type-C pin voltages and the
+	  battery and die temperatures.
+
 config MEDIATEK_MT6370_ADC
 	tristate "MediaTek MT6370 ADC driver"
 	depends on MFD_MT6370
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 341b78eff65c..0de90918f27a 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -111,6 +111,7 @@ obj-$(CONFIG_MEDIATEK_MT6323_AUXADC) += mt6323-auxadc.o
 obj-$(CONFIG_MEDIATEK_MT6359_AUXADC) += mt6359-auxadc.o
 obj-$(CONFIG_MEDIATEK_MT6360_ADC) += mt6360-adc.o
 obj-$(CONFIG_MEDIATEK_MT6370_ADC) += mt6370-adc.o
+obj-$(CONFIG_MEDIATEK_MT6375_ADC) += mt6375-adc.o
 obj-$(CONFIG_MEDIATEK_MT6397_AUXADC) += mt6397-auxadc.o
 obj-$(CONFIG_MEDIATEK_MT6577_AUXADC) += mt6577_auxadc.o
 obj-$(CONFIG_MEN_Z188_ADC) += men_z188_adc.o
diff --git a/drivers/iio/adc/mt6375-adc.c b/drivers/iio/adc/mt6375-adc.c
new file mode 100644
index 000000000000..732a75518998
--- /dev/null
+++ b/drivers/iio/adc/mt6375-adc.c
@@ -0,0 +1,313 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT6375 SubPMIC ADC (charger side: VBUS, VBAT, VSYS, IBUS, IBAT,
+ * Type-C pins, die temperature), battery thermistor and reference voltages.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/fwnode.h>
+#include <linux/iio/iio.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+#include <asm/byteorder.h>
+
+#include <dt-bindings/iio/adc/mediatek,mt6375-adc.h>
+
+#define MT6375_REG_ADC_MONRPTH	0x19c
+#define MT6375_REG_ADC_CFG1	0x1a4
+#define MT6375_REG_ADC_CFG3	0x1a6
+#define MT6375_REG_ADC_CHEN	0x1a7
+#define MT6375_REG_ADC_CH1RPTH	0x1aa
+#define MT6375_REG_AUXADC_BATON	0x408
+#define MT6375_REG_AUXADC_VREF	0x40a
+#define MT6375_REG_AUXADC_RQST0	0x438
+
+#define MT6375_ADCEN_MASK	BIT(7)
+#define MT6375_ZCVEN_MASK	BIT(6)
+#define MT6375_VBATMON_EN_MASK	BIT(5)
+#define MT6375_ONESHOT_MASK	GENMASK(7, 4)
+#define MT6375_BATON_REQUEST	BIT(3)
+#define MT6375_VREF_REQUEST	BIT(4)
+#define MT6375_AUXADC_READY	BIT(7)
+#define MT6375_AUXADC_RAW_MASK	GENMASK(11, 0)
+
+#define MT6375_ADC_CONV_US	4400
+#define MT6375_ADC_POLL_US	100
+#define MT6375_ADC_TIMEOUT_US	1000
+
+struct mt6375_adc {
+	struct regmap *regmap;
+	struct mutex lock;	/* one conversion at a time */
+};
+
+static int mt6375_adc_read_aux(struct mt6375_adc *adc, unsigned int addr,
+			       unsigned int request, int *val)
+{
+	unsigned int msb;
+	__le16 raw;
+	int ret;
+
+	ret = regmap_write(adc->regmap, MT6375_REG_AUXADC_RQST0, request);
+	if (ret)
+		return ret;
+
+	fsleep(1000);
+	ret = regmap_read_poll_timeout(adc->regmap, addr + 1,
+				       msb, msb & MT6375_AUXADC_READY, 500, 11000);
+	if (ret)
+		return ret;
+
+	ret = regmap_raw_read(adc->regmap, addr, &raw, sizeof(raw));
+	if (ret)
+		return ret;
+
+	*val = le16_to_cpu(raw) & MT6375_AUXADC_RAW_MASK;
+	return IIO_VAL_INT;
+}
+
+static int mt6375_adc_read_channel(struct mt6375_adc *adc, int chan, int *val)
+{
+	unsigned int addr, regval;
+	__be16 be_val;
+	int ret, err;
+
+	guard(mutex)(&adc->lock);
+
+	if (chan == MT6375_ADC_BATON)
+		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_BATON,
+					   MT6375_BATON_REQUEST, val);
+
+	if (chan == MT6375_ADC_BIF_VREF)
+		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_VREF,
+					   MT6375_VREF_REQUEST, val);
+
+	if (chan == MT6375_ADC_VBATMON) {
+		/* The battery voltage monitor runs on its own, not one-shot */
+		ret = regmap_set_bits(adc->regmap, MT6375_REG_ADC_CFG1,
+				      MT6375_VBATMON_EN_MASK);
+		if (ret)
+			return ret;
+		fsleep(2 * MT6375_ADC_CONV_US);
+		ret = regmap_raw_read(adc->regmap, MT6375_REG_ADC_MONRPTH,
+				      &be_val, sizeof(be_val));
+		err = regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1,
+					MT6375_VBATMON_EN_MASK);
+		if (ret || err)
+			return ret ?: err;
+	} else {
+		ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG3,
+					 MT6375_ONESHOT_MASK,
+					 FIELD_PREP(MT6375_ONESHOT_MASK, chan));
+		if (ret)
+			return ret;
+		fsleep(MT6375_ADC_CONV_US);
+
+		ret = regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3,
+					       regval,
+					       !(regval & MT6375_ONESHOT_MASK),
+					       MT6375_ADC_POLL_US,
+					       MT6375_ADC_TIMEOUT_US);
+		if (ret)
+			return ret;
+
+		addr = MT6375_REG_ADC_CH1RPTH + (chan - 1) * 2;
+		ret = regmap_raw_read(adc->regmap, addr, &be_val, sizeof(be_val));
+		if (ret)
+			return ret;
+	}
+
+	*val = be16_to_cpu(be_val);
+	return IIO_VAL_INT;
+}
+
+/* LSB size in uV / uA, as the vendor driver reports it */
+static int mt6375_adc_scale(int chan)
+{
+	switch (chan) {
+	case MT6375_ADC_VBATMON:
+	case MT6375_ADC_VSYS:
+	case MT6375_ADC_VBAT:
+	case MT6375_ADC_VREFTS:
+	case MT6375_ADC_TS:
+		return 1250;
+	case MT6375_ADC_CHGVIN:
+		return 6250;
+	case MT6375_ADC_USBDP:
+	case MT6375_ADC_IBUS:
+	case MT6375_ADC_IBAT:
+	case MT6375_ADC_USBDM:
+	case MT6375_ADC_CC1:
+	case MT6375_ADC_CC2:
+	case MT6375_ADC_SBU1:
+	case MT6375_ADC_SBU2:
+		return 2500;
+	case MT6375_ADC_PDVBUS:
+		return 25000;
+	default:
+		return 1;
+	}
+}
+
+static int mt6375_adc_read_raw(struct iio_dev *indio_dev,
+			       struct iio_chan_spec const *chan,
+			       int *val, int *val2, long mask)
+{
+	struct mt6375_adc *adc = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		return mt6375_adc_read_channel(adc, chan->channel, val);
+	case IIO_CHAN_INFO_SCALE:
+		/* IIO wants mV / mA (and milli degrees C) */
+		if (chan->type == IIO_TEMP) {
+			*val = MILLI;
+			return IIO_VAL_INT;
+		}
+		if (chan->channel == MT6375_ADC_BATON ||
+		    chan->channel == MT6375_ADC_BIF_VREF) {
+			*val = 2760;
+			*val2 = BIT(12);
+			return IIO_VAL_FRACTIONAL;
+		}
+		*val = mt6375_adc_scale(chan->channel);
+		*val2 = MILLI;
+		return IIO_VAL_FRACTIONAL;
+	case IIO_CHAN_INFO_OFFSET:
+		*val = -56;	/* die temperature: raw - 56 = degrees C */
+		return IIO_VAL_INT;
+	}
+
+	return -EINVAL;
+}
+
+static int mt6375_adc_xlate(struct iio_dev *indio_dev,
+			    const struct fwnode_reference_args *iiospec)
+{
+	if (!iiospec->nargs)
+		return 0;
+
+	for (unsigned int i = 0; i < indio_dev->num_channels; i++)
+		if (indio_dev->channels[i].channel == iiospec->args[0])
+			return i;
+
+	return -EINVAL;
+}
+
+static const struct iio_info mt6375_adc_info = {
+	.read_raw = mt6375_adc_read_raw,
+	.fwnode_xlate = mt6375_adc_xlate,
+};
+
+#define MT6375_ADC_CHAN(_idx, _type, _extra) {			\
+	.type = _type,						\
+	.channel = MT6375_ADC_##_idx,				\
+	.datasheet_name = #_idx,				\
+	.indexed = 1,						\
+	.info_mask_separate = (_extra) |			\
+		BIT(IIO_CHAN_INFO_SCALE) |			\
+		BIT(IIO_CHAN_INFO_RAW),				\
+}
+
+static const struct iio_chan_spec mt6375_adc_channels[] = {
+	MT6375_ADC_CHAN(VBATMON, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(CHGVIN, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(USBDP, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(VSYS, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(VBAT, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(IBUS, IIO_CURRENT, 0),
+	MT6375_ADC_CHAN(IBAT, IIO_CURRENT, 0),
+	MT6375_ADC_CHAN(USBDM, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(TEMPJC, IIO_TEMP, BIT(IIO_CHAN_INFO_OFFSET)),
+	MT6375_ADC_CHAN(VREFTS, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(TS, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(PDVBUS, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(CC1, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(CC2, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(SBU1, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(SBU2, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(BATON, IIO_VOLTAGE, 0),
+	MT6375_ADC_CHAN(BIF_VREF, IIO_VOLTAGE, 0),
+};
+
+static void mt6375_adc_disable(void *data)
+{
+	struct mt6375_adc *adc = data;
+
+	regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1, MT6375_ADCEN_MASK);
+}
+
+static int mt6375_adc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct iio_dev *indio_dev;
+	struct mt6375_adc *adc;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	adc = iio_priv(indio_dev);
+	adc->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!adc->regmap)
+		return dev_err_probe(dev, -ENODEV, "No parent regmap\n");
+
+	ret = devm_mutex_init(dev, &adc->lock);
+	if (ret)
+		return ret;
+
+	/* Enable the ADC with only one-shot conversions */
+	ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG1,
+				 MT6375_ADCEN_MASK | MT6375_ZCVEN_MASK |
+				 MT6375_VBATMON_EN_MASK, MT6375_ADCEN_MASK);
+	if (ret)
+		return ret;
+
+	ret = regmap_raw_write(adc->regmap, MT6375_REG_ADC_CHEN,
+			       &(__le16){ 0 }, sizeof(__le16));
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, mt6375_adc_disable, adc);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "mt6375-adc";
+	indio_dev->info = &mt6375_adc_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = mt6375_adc_channels;
+	indio_dev->num_channels = ARRAY_SIZE(mt6375_adc_channels);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id mt6375_adc_of_match[] = {
+	{ .compatible = "mediatek,mt6375-adc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, mt6375_adc_of_match);
+
+static struct platform_driver mt6375_adc_driver = {
+	.driver = {
+		.name = "mt6375-adc",
+		.of_match_table = mt6375_adc_of_match,
+	},
+	.probe = mt6375_adc_probe,
+};
+module_platform_driver(mt6375_adc_driver);
+
+MODULE_DESCRIPTION("MediaTek MT6375 SubPMIC ADC driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


