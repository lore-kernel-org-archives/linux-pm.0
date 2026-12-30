Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620587;
	b=0yBs+tgkp3fEz49T7UopemlJFDpH9mhnjFjJaRv1kbc207eq/+Ef+xcVuYVL509/0eSU
	 fG7i60J+DOLXb4DacZ6A5+hoV6XbRyR6BEzmwoO/FMQiEqdpvI75bJra5yVu+P5qgICF8
	 NojML0M8IWoDpDy5dS0r7aQiVIiVu+I1j2IUYvU43Q5lWEaUAtwbBztZfqMSlOtPJ9b49
	 AQFXcTdOL9uyt95rmkHc1LaTn7GOkmQf6GtfzOmmmSVXLF5ZyG4+9+CRLE7GflwybbzRP
	 iAmooIVwmRAIQnpww1ga7otTeUrCoaDhnOU9Zfaza1vLITpBcBQtShqVLjgthWGFpZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620587;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l1qM1z9GmaJrVj+m6U6CqQ/6N18H/fA4HHgxRA5q1S8=;
	b=y3unE4Y/v9aFDLpOiA8y3hXlvB9+Zm+x2FpF8iRoyv41mj0iMkKe0vrwT7micSbDoXte
	 zV5VaTWtyFCYL5cBhhk0cQOiPlBIsKcMLIQFBiXZoqIXtjf3n73/xuEkGtk8Xy+//w6Wv
	 uAytrdWlC8HH3DNKiOfFOip7DnKuGuioaZ2fYzQs51OTmX72gJ3qz/z64azUaJtrpFHjq
	 VhycICjxxN+doyi1MYDp5dwNXnhwORZFpHojiMfx9cfb5aTmfOXgleIDusjM4ltLDHDYr
	 gwFzQ18MGh5OxEp6GPa32y5rO6DkcoLPa0nFnn3Qn4DisCSWqQp//xCwZ2hQvKac0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P0vpazFH;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B35606A31F;
	Wed, 30 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P0vpazFH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=l1qM1z9GmaJrVj+m6U6CqQ/6N18H/fA4HHgxRA5q1S8=;
	b=P0vpazFHk/BZ/c6wup3XxqnbnjWZPhpCs+ffFVTFaLv91npcg/FWXFhKC56Y+b
	IJFvIBw64ZRgWz11zKlT+6bluSBFjrEOmbHcNH0V/RyfkXMS1Qe7MXd71BJt2cXl
	863Wx7Kj7U7quR1F9hoollTCyRqyEDKTQqwl2S6sBg5CE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3t62bxTRrGLFgSQ--.61088S3;
	Wed, 30 Dec 2026 16:49:32 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org, casey.connolly@linaro.org, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v4 1/1] power: supply: bq27xxx: expose bq27z561/bq27z746
 charge voltage
Date: Wed, 30 Dec 2026 16:49:31 +0800
Message-ID: <179862057187.5288.4615990826923083503@163.com>
In-Reply-To: <179862057146.5288.17368376296591268571@163.com>
References: <179862057146.5288.17368376296591268571@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3t62bxTRrGLFgSQ--.61088S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFWxur43CrWDJF1Utw43Jrb_yoWxuFWDpF
	n8u3WagF17Gr1kGFWI9FnF9a17Cr97Aryv93WxX34Iyw4UJry0qas8tF1kKr9xJFnYgr4U
	Wry3trWDCF98JrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jwPE-UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ByAhGs0xZxzHAAA3d

The bq27z561 and bq27z746 report their charge voltage in standard
register 0x30 (mV). bq27z746 uses the bq27z561 register map and property
list (the deviations are only in AltManufacturerAccess registers), so
both chips can expose the value through the standard
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX property in microvolts.

Add BQ27XXX_REG_CHGVOLT to the bq27z561 register map and read it on
demand so I2C errors are returned to the caller. Mark the register
INVALID_REG_ADDR in all other register maps. No new power_supply
property, sysfs attribute or ABI is added.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/power/supply/bq27xxx_battery.c | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq=
27xxx_battery.c
index 5cc0050..c799a80 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -132,6 +132,7 @@ enum bq27xxx_reg_index {
 	BQ27XXX_DM_CKSUM,	/* Block Data Checksum */
 	BQ27XXX_REG_SEDVF,	/* End-of-discharge Voltage */
 	BQ27XXX_REG_PKCFG,	/* Pack Configuration */
+	BQ27XXX_REG_CHGVOLT,	/* Charge Voltage */
 	BQ27XXX_REG_MAX,	/* sentinel */
 };
=20
@@ -170,6 +171,7 @@ static u8
 		[BQ27XXX_DM_CKSUM] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_SEDVF] =3D 0x77,
 		[BQ27XXX_REG_PKCFG] =3D 0x7C,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 	},
 	bq27010_regs[BQ27XXX_REG_MAX] =3D {
 		[BQ27XXX_REG_CTRL] =3D 0x00,
@@ -197,6 +199,7 @@ static u8
 		[BQ27XXX_DM_CKSUM] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_SEDVF] =3D 0x77,
 		[BQ27XXX_REG_PKCFG] =3D 0x7C,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 	},
 	bq2750x_regs[BQ27XXX_REG_MAX] =3D {
 		[BQ27XXX_REG_CTRL] =3D 0x00,
@@ -217,6 +220,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D INVALID_REG_ADDR,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq2751x_regs bq27510g3_regs
@@ -240,6 +244,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq27510g1_regs bq27500_regs
@@ -263,6 +268,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x20,
 		[BQ27XXX_REG_DCAP] =3D 0x2e,
 		[BQ27XXX_REG_AP] =3D INVALID_REG_ADDR,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27520g1_regs[BQ27XXX_REG_MAX] =3D {
@@ -284,6 +290,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27520g2_regs[BQ27XXX_REG_MAX] =3D {
@@ -305,6 +312,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27520g3_regs[BQ27XXX_REG_MAX] =3D {
@@ -326,6 +334,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27520g4_regs[BQ27XXX_REG_MAX] =3D {
@@ -347,6 +356,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x20,
 		[BQ27XXX_REG_DCAP] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_AP] =3D INVALID_REG_ADDR,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27521_regs[BQ27XXX_REG_MAX] =3D {
@@ -373,6 +383,7 @@ static u8
 		[BQ27XXX_DM_BLOCK] =3D INVALID_REG_ADDR,
 		[BQ27XXX_DM_DATA] =3D INVALID_REG_ADDR,
 		[BQ27XXX_DM_CKSUM] =3D INVALID_REG_ADDR,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 	},
 	bq27530_regs[BQ27XXX_REG_MAX] =3D {
 		[BQ27XXX_REG_CTRL] =3D 0x00,
@@ -393,6 +404,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq27531_regs bq27530_regs
@@ -415,6 +427,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq27542_regs bq27541_regs
@@ -439,6 +452,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_AP] =3D 0x24,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27421_regs[BQ27XXX_REG_MAX] =3D {
@@ -460,6 +474,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x1c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x18,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq27426_regs[BQ27XXX_REG_MAX] =3D {
@@ -481,6 +496,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x1c,
 		[BQ27XXX_REG_DCAP] =3D INVALID_REG_ADDR,
 		[BQ27XXX_REG_AP] =3D 0x18,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq27411_regs bq27421_regs
@@ -506,6 +522,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x22,
+		[BQ27XXX_REG_CHGVOLT] =3D 0x30,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq27z746_regs bq27z561_regs
@@ -528,6 +545,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x22,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 #define bq28z620_regs bq28z610_regs
@@ -550,6 +568,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x02,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x22,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq78z100_regs[BQ27XXX_REG_MAX] =3D {
@@ -571,6 +590,7 @@ static u8
 		[BQ27XXX_REG_SOC] =3D 0x2c,
 		[BQ27XXX_REG_DCAP] =3D 0x3c,
 		[BQ27XXX_REG_AP] =3D 0x22,
+		[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR,
 		BQ27XXX_DM_REG_ROWS,
 	};
=20
@@ -843,6 +863,7 @@ static enum power_supply_property bq27z561_props[] =3D {
 	POWER_SUPPLY_PROP_POWER_AVG,
 	POWER_SUPPLY_PROP_HEALTH,
 	POWER_SUPPLY_PROP_MANUFACTURER,
+	POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX,
 };
=20
 #define bq27z746_props bq27z561_props
@@ -2106,6 +2127,22 @@ static int bq27xxx_battery_voltage(struct bq27xxx_devi=
ce_info *di,
 	return 0;
 }
=20
+static int bq27xxx_battery_read_chgvolt(struct bq27xxx_device_info *di,
+					union power_supply_propval *val)
+{
+	int chgvolt;
+
+	chgvolt =3D bq27xxx_read(di, BQ27XXX_REG_CHGVOLT, false);
+	if (chgvolt < 0) {
+		dev_err(di->dev, "error reading charge voltage\n");
+		return chgvolt;
+	}
+
+	val->intval =3D chgvolt * 1000;
+
+	return 0;
+}
+
 /*
  * Return the design maximum battery Voltage in microvolts, or < 0 if someth=
ing
  * fails. The programmed value of the maximum battery voltage is determined =
by
@@ -2267,6 +2304,9 @@ static int bq27xxx_battery_get_property(struct power_su=
pply *psy,
 	case POWER_SUPPLY_PROP_MANUFACTURER:
 		val->strval =3D BQ27XXX_MANUFACTURER;
 		break;
+	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
+		ret =3D bq27xxx_battery_read_chgvolt(di, val);
+		break;
 	default:
 		return -EINVAL;
 	}
--=20
2.56.0.windows.1

