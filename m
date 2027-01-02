Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897162;
	b=aO5U+rBIEH8PLRuajpxMapU3lYXnU4ub9Q5k+lHaNLukccqwvAElSVLr3bqwDc0pGdVj
	 Ipy7RyKwlUUlNc48qme2KuvNIkBkajdvqTJ4PYRSgF0386WHIs/kvSHrHW1XsAexMTbmB
	 k7eMnJ9f2IUhFLkzgXiJKQ9dXEAWGf3ZXlgrLCdw/Z/+5u/wc7ct44akJumJkC7TiXN3T
	 fmP7MBZJrKHVlXXL0w3i4iQoWfNPuDBBlbaW2ygQMXWLC9REhxINwGZ6ReIeQFFKRfVTV
	 /fk1IRIevDXFIMp2yDrTEi5VXH+GajegChOdlplFoAzlKghSCBme7d2HAD9iFtHajRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aCIhSfCuYyt0NrRJAcw/HP0Xpi+IsWI0gXSYFWk8q90=;
	b=fvGZIuxSzQcTTju/o+sDEt4LvTKg0yJKFl247FwvOmuBy8x6GhPZ3294p3bimMO7pCcT
	 2nER2+DDeDc4dzjIpxc5VRYWjOpkPUrDyMS0KpuA0AJUPuB6qx9XzXTEmDPAvTM/ctbrn
	 P2wgr7O80Km4Iv9uvkBAzUW04j6QUOHhwNgfDG8nop3Hpsxa/MY6jyAvKlJe69qrGpCDs
	 MUNXY3ITBV9OrYQAn4JLxthgB/J4PiP79mdU9L+Z/kdg9E5++DkA1SdCiyRXmi4ag45Yo
	 E8XhE3/bKbCvgvLCWQ/L4Y0N9o4T+xJJM0UoMy8pI4iybzyGxh0ywf66dzVxRiCQfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFNdgX3x;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17830606A6A5
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17830606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFNdgX3x
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso16103474eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897161; x=1799501961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCIhSfCuYyt0NrRJAcw/HP0Xpi+IsWI0gXSYFWk8q90=;
        b=pFNdgX3xu7x8rESNO7rXo3hBuLYZeOqzRkp45bt+k7HL9ql113mU5tLLA9rMgXVx6t
         U3jSrzIx9kWoTZ5/plQ6GIs8pIVCR+6Q9oty53Y4M7iirPMBCA3sOSDWGsir8X2oEnUE
         JYAa5zsNXiKmCpNRC1+OE2xzg/dwhqmWtT9+4ifFORmxl6K2ybmbu75WNB14IblyqcTQ
         C+HOx2MQFqFa+Fqu+UlCj4V8ro4VwLQsRppDvWNj1SmsRMQFNZMuQn0Fy7IhVvFwD9M8
         xyrZ1NJ7WWV9/d9hbydqSlYLz7Vux8FWdAPww7QcL0ZHfBNWT/oLh60AZZHsHANbcoBA
         b/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897161; x=1799501961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aCIhSfCuYyt0NrRJAcw/HP0Xpi+IsWI0gXSYFWk8q90=;
        b=RHWMBNawm3EcE3/es2GDGtzYzPko13y0DTDRQ5C5HgusVM+a/403FQ6vTk3wtUAiYk
         U4rkl9G4R3GP6BxocWEbS4hukFNs982K7OBx5n0YpoOO0oiIlYdoD38TPRgS8aCGkSQQ
         Jn4Fw8Mk6ngh6UZAic7HlhlhhsYFY6qEDwTbKI1gHTdu5khbTOnZHAwdsCVi9uJkfd8W
         fvSpGWTfPTUze7lbv2brAuHYMl711/+kDNkRx6mE284XUzd0av3ZkgiaxB7niWwhTxu/
         7OpOaX6fg23XAc8LUf4cmYEgEE+YtUmAd2fkXMRshWrjZcanc6SkX4Q7gtFKVwbEU/du
         /y7w==
X-Forwarded-Encrypted: i=1; AL+hErHSDqglrXvCAyUhj8035jbFa2xbUBZUDUiaXVld9EMbkRDYiZiY+38DnemlDXwcGu1U9T/d6JBk9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1NEfSvi8+DFfhYPMCVHa4Df18PluhAO2zzW3l5yvKBJGJv6XV
	TiKBv+G2PEL2gbM6hsts61yTMRimvgrca428xqj4LN/wyXudDWSUMx6Txf3hrT8d
X-Gm-Gg: AZFdTZchJhXgXuAHxO/2D0vFuG+WpEJT0GJ8IJsigtL0pDzoR1gOmS9ePo+jZ6mJYYV
	MVMIXYP+LQaYgYHtvk6+AWYxuWvCP34ZE1yEURwdt3u71ntdOWmhXZNOdgAmyCB5raxR4dU1vIf
	TgfRTe7LtgHdTWV0Sz1xrqbloiyX0dDseU9+R0VXLujljsDtGBxwCZJVE1zlZWX1ghqrUOToOhV
	BYRG9OzW+iSZz7pDOWN+Iaj8Azk02fG5PdHxnW5RmT27ZLp2vb5BLSET2Qgi4d/Os3bv8BCsH+g
	/4O9TE/M+OQWbvBQ1RiI+NWiZdU6tQ9fAqp8JGvz3RqsebrwFzASeBOOMwS3VWBiDWC9UTWKC/d
	/VY1jtnkaRUPauM//ktG1nD3+EudvhzdQogcJrNYN1GbPMQL/LM3USQDVzJNnGdHKJh+tJRuUJ6
	q+9PdhYZJTZf8G7og+Zq6zKYusLQDvjvFgerQxeFoBeKLWlspT6MurAAkRBCTsbstUGdnz9Jhom
	0JTAE4+y4JJvicVNs8h3bVVxogetdO2+tm998z92i3dru6Sk+6zpy3+Q6vgQrKKYr00SxwOeVFP
	BM3xy37p9fzMFNxCOos5rkHBsnXWm2rMz4hU/IjJ0EGgZkijeO4YMsFx8uIk9+2Sgv6ILcAvOR5
	GeYU4ukK/I8RU55SL
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr53383444eec.30.1798897161213;
        Sat, 02 Jan 2027 05:39:21 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm96149586eec.29.2027.01.02.05.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:39:20 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Marek Vasut <marex@nabladev.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT 2/2] power: supply: bq25890: Do not send a uevent for each NTC reading
Date: Sat,  2 Jan 2027 19:09:09 +0530
Message-ID: <20270102133900.855381b06fc11c24@lapis-mainline>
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

Without an input, or in high impedance mode, the driver starts an ADC
conversion whenever a measured value is read. The chip only powers the NTC
during that conversion. With a warm or cool battery, the NTC status is set
while it runs and clear after it, and each change raises an interrupt. The
handler calls power_supply_changed(), the uevent for that contains all
properties, and reading them starts the next conversion. This does not end
before the battery temperature is back in the normal range.

On a PamirAI Lapis One (RK3576) in high impedance mode, with the battery at
50 degrees C, 20 seconds show:

             interrupts   I2C transfers   uevents
  without        478          16975          81
  with             6            195           0

While no periodic conversion is enabled, do not send a uevent if only the
NTC status changed. The status is still stored, and every other change
sends a uevent as before.

Fixes: c562a43a460f ("power: supply: bq25890: Reduce reported CONSTANT_CHARGE_CURRENT_MAX for low temperatures")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq25890_charger.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/bq25890_charger.c b/drivers/power/supply/bq25890_charger.c
index 54736fa4425e..899add14c257 100644
--- a/drivers/power/supply/bq25890_charger.c
+++ b/drivers/power/supply/bq25890_charger.c
@@ -821,7 +821,7 @@ static int bq25890_get_chip_state(struct bq25890_device *bq,
 static irqreturn_t __bq25890_handle_irq(struct bq25890_device *bq)
 {
 	bool adc_conv_rate, new_adc_conv_rate;
-	struct bq25890_state new_state;
+	struct bq25890_state new_state, old_state;
 	int ret;
 
 	ret = bq25890_get_chip_state(bq, &new_state);
@@ -852,8 +852,19 @@ static irqreturn_t __bq25890_handle_irq(struct bq25890_device *bq)
 			goto error;
 	}
 
+	old_state = bq->state;
 	bq->state = new_state;
-	power_supply_changed(bq->charger);
+
+	/*
+	 * Without an input the chip only measures the NTC during an ADC
+	 * conversion, so the status of a warm or cool battery changes with each
+	 * one. A uevent for that contains the measured values, and reading
+	 * them starts the next conversion.
+	 */
+	if (!new_adc_conv_rate)
+		old_state.ntc_fault = new_state.ntc_fault;
+	if (memcmp(&old_state, &new_state, sizeof(new_state)))
+		power_supply_changed(bq->charger);
 
 	return IRQ_HANDLED;
 error:
-- 
2.98.0

