Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897159;
	b=5evxriwHlrKq5KOvv1p0R0t1Mi83KLTQIEgyWFNR8BUinROEshsfbxPnVqbf9RjX4wnO
	 IKH74fRRY6GqGhoO0PPDckHWIfbYcQC8l0nYi+JjiRAtVL4hlVdckW+WI097NlsQQW4Ka
	 Gm3QsVsvpSGQMy1FQ3cMjwwP5s17GPU7LfhUb/qFyBR6HSowRam+kwcCuqSAVI7z+joBd
	 uv3OaXXfEMxx8aCQm7b2oyzMWFa2jD7vTjcqvLDVsETqOsjN0rD3wxiiYxBJ0jzHCoJqD
	 uugQNvfe4RXCaYcB7YK4L9RzsKwbkGU7emILbBXxHDjLb192XZbykYEap4xVxyi9K1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aTMjDdQz1b8n0mPdhagK+6Ic8SYIoT+2bhN3nNpjnDE=;
	b=Yv1Pozduwf1EuGDsLv392z6ZK/zBFJmDcfPXEn4WAvb/esW8BRGxSqap4TdBSELOWgeg
	 8NlxcFSqJ2bUCTRbuM2r3gY6lr9PtEAhgApw7OwZF4vtGGYAn0AyZ4q49s7xkc0yqoGU1
	 a23k+RB7U1+kx3X23BJJJ+fUjfIJGRWFZRum/zbXjUttYoVUA0/QlcaXqDh/rbWeXaq6n
	 67J1MILbVlVFM9FT54A5M4usLbpbkyeChjeUnxLP/VzHmEkeG1GWOHgVfz3823dog6lrj
	 V32Nrwv5YwGQYmDlhcCnXJaZL3TR5tOn15K5gG1HHvLyT93P32j/S9wRwds10NSSGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8Yqs80v;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F8606A698
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1F8606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8Yqs80v
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so12514310eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897158; x=1799501958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTMjDdQz1b8n0mPdhagK+6Ic8SYIoT+2bhN3nNpjnDE=;
        b=F8Yqs80v8JcchUGchkh1sSadppT6Jum53eq5Ru/ztYcQG2Rv90c+I1ynEow/eSMrl7
         U7AZcDNGs/rNzFz6gTdx8TYj/d/puwjUvARefsD6jDRUCygfHk8owGEl44WjBx5uo8lj
         EnGFHt3B4wJl8cfDuhLeQQhn5iGuu6Vv+zPagWqWguVZifk7hrwPMz09VYYbEkVhr1qJ
         eVY47Vfmkzovwmu3qLIj0NgdTLZ2Pi9jdBEnb2DVJlkS3CYP5kWqRnpS3dKBQs7VKqtK
         iRQRC6utkMyVNN5oYqlSHR9KKRtlxgVEEhHu6EDuQOS7pf+Pvzz+JMC81NuzZhyZr1dD
         OPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897158; x=1799501958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTMjDdQz1b8n0mPdhagK+6Ic8SYIoT+2bhN3nNpjnDE=;
        b=OJxUVzTW+PSVFON3U/gPqyzx1liF4MblFdJGZZNih9ngrMzvWRwdKIgR7Y5Iy63qyV
         JdT1TTQZzEjACi4/BGnEpyWcfRTeJ4qM6tgv4rv1Nz64fhsh/EtHLMcs6Wy4rAX7D8VQ
         ApuJ4fgB8oVxfVToG5nVM74Aj+cNZDVlfHDvDKWFQsAO9dZpx32BF6iXhhUDabSPR71b
         CqYgoWFpwIB4Pm4CWDRXQo4aMRwtUvMRqOdbL17qKEfPXbymp3g381mMGqU6z7RJuMi7
         THvG8E021I+AmjuAoXSHidkmjWqV0PdQRnC7ALNqDZCvoQerrFmwIAUwNYXIqoHJOQRR
         SAHw==
X-Forwarded-Encrypted: i=1; AL+hErFHTYemQeZLRRl7at8fYiCpX1lwpb2xO8JlcrwTtrhhN/KiAAUUjZbPR3V2McdkKXzacnxYI6WvCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB8/bHHepDQj4i28cJUpRJSGRDvz2yp+1qGv3QC8X2qXYJOjt5
	P/j67zY1P0piuuI1ZUdto4utD63sU7RHgJoLomZmufiPxFCSVboJuS9g
X-Gm-Gg: AZFdTZcd8Irg5fCf7lOCNYk2ZNQn15j5C2yGy2ka8ZjJ0vDG/2qhZRLW9plpHyETcn7
	yx0HaZaS/wxNdhezPXsXorSYhMuzrSj78IhkMJpzTrmDlrI+REsYYOJwfxkHeNJdQnuPbYekEU6
	BLQ1rS+raiXYB9pE2f4qj8d6WqRgblPGC6AE1j4Dh427z/+JnuNTjSCzNLppM5oEMtR3kDfa8gS
	V1I22lVQJ/hRVOIWOhBseaA5pBLMzzUo/d04zQddeOfR0d8yPxZVgkyQmsgPi0UCMhGzgpiciEj
	3A7Nymm880O/CG8DoZOSckCmobTaE1uAjLDuIBTIUlMS0NPGrK1AchI7MnA7fvNaIurnkAVou76
	57hRV1aDxxOJAXBOdG6sWPMSCf5c1vrqn0oS3KumUhBC2Le6Tpea2e43n72lyVth3pWVFMNwBMk
	GGZUGCgEZK89CrcmSj1LCWzjERa3FPWEqe1hO6DSPZPbKmzR2oTg5zsxfNBwHAAQTjt0Rfj75Mq
	Cb6nntziKtGcT8hBTvGJdR43C4v/yHTT4O59FEz48WL5S0hQ4CMT6CN0IwwY+LPiQSxnsCShyz9
	7cRUOCshZnl3yR24ZSnfI0mT4/raAdMng12XLs2VTvyvbQF+8JqCrsHBCyCoF5obeDUmVtp/UiM
	2i09VLVP/V9HYb/jM6nrZGcKiVuU5iVsEKy0RMQ==
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr53321967eec.20.1798897158308;
        Sat, 02 Jan 2027 05:39:18 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm96149586eec.29.2027.01.02.05.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:39:17 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Marek Vasut <marex@nabladev.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT 1/2] power: supply: bq25890: Reject negative charge limits
Date: Sat,  2 Jan 2027 19:09:08 +0530
Message-ID: <20270102133900.a517b36fb33ea958@lapis-mainline>
In-Reply-To: <20270102133900.8bd1fe793b8e3b48@lapis-mainline>
References: <20270102133900.8bd1fe793b8e3b48@lapis-mainline>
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

Commit b63e60ebb3fb ("power: supply: bq25890: Add support for setting
user charge current and voltage limit") caps both limits at the values of
the firmware, so that user space cannot damage the battery. A negative
value gets past that: min() keeps it, and bq25890_find_idx() takes it as a
large u32 and selects the highest setting of the chip.

With the driver bound to simulated registers (i2c-stub), root writing -1
changed the charge current from 1.728 A to 5.056 A and the charge voltage
from 4.192 V to 4.608 V. Both writes fail with -EINVAL now.

Fixes: b63e60ebb3fb ("power: supply: bq25890: Add support for setting user charge current and voltage limit")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq25890_charger.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/power/supply/bq25890_charger.c b/drivers/power/supply/bq25890_charger.c
index 6af1811909e4..54736fa4425e 100644
--- a/drivers/power/supply/bq25890_charger.c
+++ b/drivers/power/supply/bq25890_charger.c
@@ -693,10 +693,14 @@ static int bq25890_power_supply_set_property(struct power_supply *psy,
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT:
+		if (val->intval < 0)
+			return -EINVAL;
 		maxval = bq25890_find_val(bq->init_data.ichg, TBL_ICHG);
 		lval = bq25890_find_idx(min(val->intval, maxval), TBL_ICHG);
 		return bq25890_field_write(bq, F_ICHG, lval);
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
+		if (val->intval < 0)
+			return -EINVAL;
 		maxval = bq25890_find_val(bq->init_data.vreg, TBL_VREG);
 		lval = bq25890_find_idx(min(val->intval, maxval), TBL_VREG);
 		return bq25890_field_write(bq, F_VREG, lval);
-- 
2.98.0

