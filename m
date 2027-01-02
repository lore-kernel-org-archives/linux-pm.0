Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895898;
	b=NM8tNWe4NcrbIDc3xqBIh++QlI8vzPFp2UMvgbjs5Dos2TVNe5RXhyTv8yMJqCMVEycS
	 88GPHv1BbavWSh1jwtPa/LK7/tCFf0W/crg1zyA19pQSzLSbtQ7LjPkuCntlHyMVQCcF6
	 TL15ZOEj00GQ5OGmbX5rHzZSBdGH9cyzQFQeb1c/dTRvM+EQTx3ffiB+dcyMvcGpe3bqv
	 CYRj2ICT7/yPd5928rIiSb7iRdPOO5xA+pktUELAwDOYNuVFjlBHUXOxcnFNQDIXRcFsh
	 rjU1cnZAZ5QSUypnLsl8No/GzdP97lrlxzwXKSNgXJVsQJ+QvprzBL8/L3R+XjFKzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
	b=ShUNrHuM/Vnp6xA3uou3Wtl0PJlgqcJBwbECQ480B9OKD4I78D645TNgyuhFleR7YoPq
	 CofwO8PRhe/MuB6AydQHBpXe7xAkhqpAc4XA1y77IxvakkphVoKmYPs+JwdrNnTuAI1+x
	 q+CJzFs11Mrp6IxabDr0O39yCwzhDf9qbq7vRO6oqNcit8fY8Thn2phbBDxPMBsNvKAyo
	 zZdgy6EHPQNPVlOs7aTtJb8kHjO/9GvVHqEtEKOI/zaariqP7HgklZnF3Iq7IcO5CNayj
	 bvkVs0OozzQE3AMgA1tCp5/+V40WrTPciWa924efPvnGEzjqpoUAJnTPGpI5uM59NPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6B1606A685
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6B1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so14459536c88.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895897; x=1799500697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=JQiD45KDODfaGQEBbMvN8jsnt45Xyb+DeEWnN/h0y9opT51iSDfv5UHQ6t2MPaOxsW
         ZUyqhLiXVl2rToCWTw/Yh/lbJt+Ux2KMZaKSdsXBH6DlmulInxRlIpN0mghHLZj0fuh2
         bIccT2KOFA91w8jbaXoHCFq1mF+WUNJrEDh3OcOZeblBcNVkaJzjzjBYId509o7DU1eP
         qcul3sUiNZeOAzxrbZN+bLw9E1Aib/Nhh7l9jWIrVahPgn7QrQYHeCnM2OsgfhA8mZIG
         J5FLvLzQRlceyI9TsZF5d2bhR8TFuJtn0vUCs+Mf0Z9bb8lUVbzgSQCJz2yxcOUR5sq8
         vetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895897; x=1799500697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=aJ2PdAtF2FXiG9Onpy/f8kQyVDZyD/dasYW+0Df4YN7mnVptpTtBOLdGM+5iDhNfNh
         RmA0Z0nPG0hfLckofu3LythnLvgeIIN65WHf8p+TlvUleTrEHB4hWb3CC8yM3MfcR3LY
         qBnjDzNPemobFSgpQ0+VJeGgDs04hf7D337pr/DZ1lGNHEny8+yqTJALVcqdrn/Nqq6o
         bM5DLBSZPGB4j7H3QrC2h5MQHeWcDMnNyFFDIzPenfbtz1zP3wc7nfU747wEjGg9awZ9
         Pr67c8rLPCpVQme1shfwO52/3pbZ8hELUDUbC4l+eblusL8oZ3Tt3pe1ZB10FDomcaBq
         SgIA==
X-Forwarded-Encrypted: i=1; AL+hErGzOHsnrLcc8NnQOabgVe+HlGFsaROTn2aYdbPEmfEyITbG92Py8VtY+NAXZVSwzW+N2RwmxaqDnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2egpwlAPLymNs+2e4jAZiiQkzspH6NwlyhRxlYzusKoe1GxDU
	wJK9HJF/7fyFzkDD5YqIwCOmcpGQAKB7WU5mW+edWUVmc7RBOL/ebzun
X-Gm-Gg: AZFdTZf2nyPtNG10XsxtsVPckANawh9ERFUNh/2SU0WxdRH5DVpfW2EV69ypjDqZsMD
	MxJb8ZxpZtKgOtjzvFE7Z/vHIbCdBzCpbIqNaaigCEMo5Ze24toEyNGdF8OWewoCgOhdQyrNF/H
	faiZFu1/qbTABeWji3DdVoAxsds327072nlT3bGpZZm+y28gTsPsP1btggJ2Tl2lhoGiK0DatqW
	SW59VA6UMYYj5IRU/Ojhgkemnc5wOTulefgdytnkHnAOOpbikeiO7/SiilUKwTynJF0d+hSydpR
	gjFND8wc7/QLgtRz8mhSobJoAshycDqjg3NXjA8G7Usip1y6OpeorP33cspnqOBiJ7+SJGzRXLk
	+VwPYDRTcfOXzayTXkHRYu+fQvjIOk6p1TfrqYpPlx4h/bDRakJ5nmpc+PRl5EcDy0RE+vG76zH
	qmQuZxsjm6+VKecVr+xcSy/YnZX48MS5iH2ONteSUY0tOYsEEBMipS4Gs0MdTn3qtBKyrH4f3Fk
	9U6nKyeuGhcDGNFAO9xfYhoOYHGGGen9ZfrLBq+HukB6wo8n/4JhoBrGZHPa8IUokmH8O6jj0cU
	+Kw0O/9LD8K3qYkqMgk75Brcj5vrFh/S1U2Jut9E6PivDW/kngKSVkDj3LsdVBCeONfPoziR6OI
	7KUJOm+9gTE6UQwfK
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr37916387c88.23.1798895892789;
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: bq25890: Add support for Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:57 +0530
Message-ID: <20270102131748.a6f989f25bd3e0ca@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The Silergy SY6975 has the register map of the BQ25890 but reports part
number 1 in REG14, so the driver refuses it:

  bq25890-charger 0-006a: Unknown chip ID 1
  bq25890-charger 0-006a: Cannot read chip ID or unknown chip: -19

Accept the ID, which none of the TI chips handled here reports, and name
Silergy as the manufacturer.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq25890_charger.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq25890_charger.c b/drivers/power/supply/bq25890_charger.c
index 6af1811909e4..5a7b0653e3fe 100644
--- a/drivers/power/supply/bq25890_charger.c
+++ b/drivers/power/supply/bq25890_charger.c
@@ -21,11 +21,13 @@
 #include <linux/of.h>
 
 #define BQ25890_MANUFACTURER		"Texas Instruments"
+#define SY6975_MANUFACTURER		"Silergy"
 #define BQ25890_IRQ_PIN			"bq25890_irq"
 
 #define BQ25890_ID			3
 #define BQ25895_ID			7
 #define BQ25896_ID			0
+#define SY6975_ID			1
 
 #define PUMP_EXPRESS_START_DELAY	(5 * HZ)
 #define PUMP_EXPRESS_MAX_TRIES		6
@@ -36,6 +38,7 @@ enum bq25890_chip_version {
 	BQ25892,
 	BQ25895,
 	BQ25896,
+	SY6975,
 };
 
 static const char *const bq25890_chip_name[] = {
@@ -43,6 +46,7 @@ static const char *const bq25890_chip_name[] = {
 	"BQ25892",
 	"BQ25895",
 	"BQ25896",
+	"SY6975",
 };
 
 enum bq25890_fields {
@@ -525,7 +529,8 @@ static int bq25890_power_supply_get_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = BQ25890_MANUFACTURER;
+		val->strval = bq->chip_version == SY6975 ? SY6975_MANUFACTURER :
+							   BQ25890_MANUFACTURER;
 		break;
 
 	case POWER_SUPPLY_PROP_MODEL_NAME:
@@ -1318,6 +1323,10 @@ static int bq25890_get_chip_version(struct bq25890_device *bq)
 		bq->chip_version = BQ25895;
 		break;
 
+	case SY6975_ID:
+		bq->chip_version = SY6975;
+		break;
+
 	default:
 		dev_err(bq->dev, "Unknown chip ID %d\n", id);
 		return -ENODEV;
-- 
2.98.0

