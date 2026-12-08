Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747751;
	b=ywEOxEN6hiKu8TE00ayYxGiSHloq5fdQJDCNTUrz0uxvkh32rCzjRtpaychNO5sIE7YT
	 EN4veSstQExiblCoXb5XWTDivoimukwLvAqUDkj1hlVpaHHgQ+qRLlhsNcXZDH0+aQw/+
	 jpuLv//zaqLmkUMf+k6EATxnsFx29m2FPbHx9TREomFx3684al4vXmAcYQZ0IpxhRcvg9
	 hFdiOuAn1NEwpS7e8mV8B5rJgGantLY7HYdYczcXEMv76iILOfOt3367H9a3gTjyoF6fM
	 3Z7j859ix/4Ku2YEdcDw+0xqV0pFBNe2YyTQme4mWvO7yz1bNAqxWYvCq1m4A+gbM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KztY4HQZ26UCbnGccPfdh9P+02vV6ai6aH5jffow6Lo=;
	b=GbgIAhtgHBa7ybf0Zft4eR/l78YSNTJnDqJNNbjGKZ2Ka1RoMlgsIEkYIXsQ24x3yeRi
	 X5suQtLjVGWjfNzZwi3hCNYPsuoMEjIIyAzw4OMCRhvoEjJK6p0yveOfDVrJRFRU48h6O
	 Q5JwSCDMP0vtSGyZC7HA6tySGRuqYSIzWC0C3V3gkwb6UhXxWFUmqnqmPPee/DJdQgi9G
	 qT3GQRZY/aPWY6llEanQbhaImcG6XV4N1frSc25cuzd6L5QKi8mfbAvlDfj8t4KY2S82l
	 pK9f/wmoBXFq5gB8ONH3Jx4lK/pg4h5+M7hxaTbGnaqIoTdLib6IP8kVjspLv9j+MgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTFdcShD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB01606A689;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTFdcShD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747750;
	b=EmxSxTAXbnFgEDKPCMWo+dUN8XvocwWAjvqc09Yp4BcUMBZ4Mxs4aHZCu4K2mBREEnCm
	 dfKF5CtXfVzOESY9mnfRBRwimv4NWJxEeZHsyqvFcqiJSLp9pHiuql5WZ7ZzdzDFlymKR
	 yjUx0bLaviHRzW0ilrzLsNPMMnc5fgbVJrqRewCSn7AY1QNhpx2NzzOhiSvKm/ROTp3SA
	 hqYJ5z27sz+BCB9Ew0S44AHZkis9XdHgl7mXe29Jl4A/orJSN8GrRHEWoIR26hGfZ/GL2
	 Yg6DuQYGb7L7Sh4qDzZzn5R6yiI2H6NWfxrbtEsz2gC7qgiyOx+L3MhnQd6obzmI9gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747750;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KztY4HQZ26UCbnGccPfdh9P+02vV6ai6aH5jffow6Lo=;
	b=KMLOAGofgvU+RKmXTrx+50dCgmzSUGfhQcljPpjXLtJTC9ezQ5fAX47gN+5H2pnznXn7
	 4RQQ1EJXh3S5NLysK7FS0ZD8LmjRSelt/jcJEJGuSmxH9xtUzy2kh0ZJswz8Wxhva9y+I
	 8dAEjXZmChfanL1foIwiIvJYhQ6qkHfTRRP6LoFzVTwBWV/wlYYWjGw5LwgVqQOMa4JRp
	 TP3xVuGgeVUWnmhDP+TI2TFShM3NwhL/WAFsqY3of30VTu26dG5o/DfjolXwnONuSuaHz
	 TXmHKKJWeBXgia2Lb+ptOG7u6xGWPcXrtC7DItI8z8pwNvusA0Zo4IIY2KNFNbPHoDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F13C41F00A06;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747750;
	bh=KztY4HQZ26UCbnGccPfdh9P+02vV6ai6aH5jffow6Lo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dTFdcShDoHWDGboQ0l8+ineMmFHxd0l3zSqFnKj824DVFRHjdBJBrZXpqd6SPvp8J
	 dMK4AuKDZam2u5JpzjqeEHe9I2/6OxjM02SRnzXcnn6RTV4lSQrO1FTglKTomj7CKu
	 /MQXlEkEjdReJF8w7bq+CwASJ1s2+RNaPfCK4t3QWbz3iNiagh2oeNNhiC2e8KpMAi
	 SQXR0OjxNHJlKh1YJp/cBzhek7s4hLhYdsQf3urcPjAiIX0jtqNxKedZQAkNqeZbET
	 P1zAUGYKFQnARnzSBiczVMqt7T6yK0P2UVIWBCjK5or6W+3RNyIGwY+/TfypU8+6Y3
	 ERm8p3NaK22sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CEF95140C;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:35:46 +0100
Subject: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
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
Message-Id: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, stable@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2710; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=tSKhqzVD3KeAEDT7Yb57upMl+6/288IqLMqy8/jJe6E=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHkV/yPVvmRWRXhBuzM/0xv1bPGkpQRacv+i
 2MT7u2eSGmJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx5AAKCRBgAj/E00kg
 ciJDD/0VEhuAV+bDbrKwqyA8y2sHyxEIiKk81sKUe4vM7FbC0V4QqDCYfVHzOMEuyZVflV766/6
 S6vEa8ZD3HcnSQ5EEJyaoQHI4AWrtj8iEOgd7cDYukKUrgjnC1pwt8yV4jLm5PR1pgRp7GOG8F4
 8Hzbl+2KqfvSLgCxcvDxAxJkvTJibA/tVWjVPfx7hv2DGO8n3XZBdsLR19Pn8NKsSITAFgkWVnL
 f53My4u9I036YWYd1DP2qQbd9J/64Ch3upWp2OAB1tghuzWv2ApaFCi858olGacsfgdWXPPKV1c
 dr243VhDcIs62Fi+J9mdzN+DBd8UP+e/VsPlO8sxbSzH+BWzf9FNVrkHf865w1VCV/shF/mpwPH
 U1BhREIgkis8ydLxdYqedZZZq5XxWtBSmw5XrRzMTZpZTRp94AkJoCyrqUNmUg9EzMH9mVX4cmu
 +9O0nS137dVcd1AkMWi/mqQEez6maaz6xzv59HOzypcM7gpgdl4xSL1wlk7fHtJQ0ejKh1Ek76k
 NCpeX0qxXyYkYM8jtQNn0wSimbeYVSAwbB0GvG7iX0ZM71VdE174SOa5smjQWLmRLUrAsZj0/yV
 y0n7s5fR9UtAENlsHBxS5H5ACtaY/UdF9OZQGt2gIR/Lr1WFlnKo5BSUoZc+TpSF/xZMMeylUbi
 IL5GVfGQkKiPDiQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 8bit

From: David Heidelberg <david@ixit.cz>

struct power_supply_battery_info stores the temperature limits parsed
from simple-battery ("alert-celsius", "ambient-celsius" and
"operating-range-celsius") in degrees Celsius.
The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
properties in tenths of a degree Celsius.

The core serves these properties directly from the battery info when a
driver does not implement them itself (e.g. max1720x for TEMP_MAX or
TEMP_ALERT_MAX). The values are passed through unconverted, so with:

  operating-range-celsius = <0 55>;

userspace reads temp_max = 55, i.e. 5.5 °C, instead of 550.

Convert from 1 °C to 0.1 °C in power_supply_battery_info_get_prop() for
all six temperature properties. struct power_supply_battery_info keeps
using degrees Celsius, so drivers consuming the fields directly are
unaffected.

Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/power_supply_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd03..5f454ec6fbba3 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1103,32 +1103,32 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
 		return 0;
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX:
 		val->intval = info->constant_charge_current_max_ua;
 		return 0;
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
 		val->intval = info->constant_charge_voltage_max_uv;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
-		val->intval = info->temp_ambient_alert_min;
+		val->intval = info->temp_ambient_alert_min * 10;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
-		val->intval = info->temp_ambient_alert_max;
+		val->intval = info->temp_ambient_alert_max * 10;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
-		val->intval = info->temp_alert_min;
+		val->intval = info->temp_alert_min * 10;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
-		val->intval = info->temp_alert_max;
+		val->intval = info->temp_alert_max * 10;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_MIN:
-		val->intval = info->temp_min;
+		val->intval = info->temp_min * 10;
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_MAX:
-		val->intval = info->temp_max;
+		val->intval = info->temp_max * 10;
 		return 0;
 	default:
 		return -EINVAL;
 	}
 }
 EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
 
 /**

-- 
2.55.0


