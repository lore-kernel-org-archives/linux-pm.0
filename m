Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529242;
	b=rEGpG/yfFq0lEOwUenRXx1sA2Rt8e98l8spoF0qjvlx5Cmyl/1VGWA6t7VOTNDsbBtu0
	 5pGK2tj6pjrsqB3MVKQ+g2vC5LvsPW5NZmmx/4PSBgEPSX8aBpQyuS0ZKWVBlSfew8z2m
	 LSLULo6/oFjN16uM6kA0ZhSkohdEwo8SZ9bkv1lryomAyCheFKuUWXlmYiOvxQZUOi7mH
	 1lRIdCTMLZF7mYrbDnQsJmDsdZNC4sxdEdq/V+ZdQl5hvD6UCNHLxKkfzpnN9YzUX8fKS
	 FtSJcUXwdBB9zbE5sYXXDfuu5ywOdIn+Mi2Z6HD9KwgYkCDHuDR+/Ljt9HNdcKlEewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
	b=srUhFHTj7AJTz9vDtLyl/oCirPQQzQVfdT5UKDNqTHezYhkhNYkEyU95hiLIaNUadyR6
	 daJ2tuTsktWMQG2MAvKpF1kG/MSAYj6B7ChqXXZvFLPPSdB2vlKvQibjcEHykhJSEYHnB
	 rN2IENlAKNvkqM38uAp8bN47gHrngvi/L3YQuPLR6M0/s7qX+PrtS+8IqSoOcypslICcg
	 g851Lm9GPUzoSk9fRZcMOdOrwaglofZnKTPhLNF/6wVaG+uVCOcyKJmOsxB8BW7wOHK9F
	 94SBGnj6Qw5vAQAFw+TI/zd0EeUsh2ePe8Lme+GskrA4NJ9b2+/7/VXwNe1zc2VPX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=phBunRl5;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613A0606A692
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 17:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613A0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=phBunRl5
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c567956a12fso185828266b.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529238; x=1798134038; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
        b=phBunRl5kfoiCrJIZu1ikaDshJAIoUi/jcT8g3ihEWkq5RcH0wTrzZh/c1W+K9DD/+
         3hXgu7HVepdCTfK88FWRMhqQ3/7DIXT2vNI1r1euK7py5ZF6+31fdm+EKCGggYNS9KqJ
         ece/VXy9vcLnbi5birw1+Q7aTL0FNayVVqYdoe2kUY0TX2V3C5mLkbywnKacl/YHeWya
         ufwCssP/CRD5OMz8K9IwC+r3R9HfV6X0tiz1fxNN9TaEm0vdEdEeAHaddSJFsGIsLEN+
         hQ2EIwxORVoYVJrc96bttypBNOBtXQJAK35kifKX9Vxp+AI8vsaEDT7u5CHbkPS4HyI0
         OCuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529238; x=1798134038;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
        b=PyHWaQaxw84k+Lltcfu/BLjmuIvdqq9TeiDJqQTfFEnXMtl3fK7CwAAUJ8+rDVFbjs
         vIBPm/lYGFSMCnkQJb1d4PoithEbLPbdjiHKNnUpLCp+2+Hzzrwvku21NAddKwC+j0N8
         qSXgFayS+84y4kxEgkMJ7ARi/lM6o85BX+Gd7JkXnyU8uCooSsHXdxrP3ILdUb+kDJrd
         EVZCg2mEintv/pf30fVY/KYIrKy9JWr9bT0rfe4ogGgt1tg09IleImQJLv19rUKf69W/
         yXRrateYg6itWqQk4rHoVVhO0nYuoSzNnMIIpJChHUhUkQZinbIG6wOh61uAzvifWaC0
         QwFw==
X-Forwarded-Encrypted: i=1; AL+hErE5veX4F42bvRkUtPcGxHWgBzCntEinA+hjAG7I3sgCzaQDVYrPcZu+8cudsXtg5au7wWlTjavZAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpcV5cjyuwj16EIwQeXyxLnPlJrHYZ3+TjtCGpkcnFWFbREg0B
	P8dTbM1kAd8yjOCDhe2L8oU4F+25Q6PZGYdjej+Hf7q9P4WYpJBR8YUzzKQBhXR6mIg=
X-Gm-Gg: AZFdTZegEfYU32D6oAAWtn73kfShUSdbmJSwaDxAfeLx2UsboC7UFqFLQE9ytDmB3kF
	mEjbs45oA58uo/idiFsPGkyhHMa7ZzJ4uBuz40IEeOyoLGymaGqvsCHJfGseDA0/ZqSTCJPSCBr
	xdjUemGeC+RYlfGIDjRFAS6+pKkANRAmnTpT1IEct75Xp+pD4z4DuG7tWq1s8a5atj8zrQ6tWYR
	rmQgTPhPCmhFqi8sx/RhtfIkEPNTxYMye/69plER7maJ/suVoEj55lM4mnY7rqOOrq4J0AowjV7
	IJ8kXbfE+HI9SODVbQxpXl4NxdWcwN/Yqpvi6GCZ0hHCl9RhKX935WHtWS9bBCL4wzQihvZOvmp
	dzJD9SEPBWcfTcxzZ65G72mv0cXXh6/JUcESFXoMEpj8X7ADM1i4NDOamVzneSBydganhOl5FMC
	GQcX/ANXO5YtBvTAp9BIMSLLPmrWjwZtvunSuJHgwdO2POXNNIC5EzYFDNvan3MYUEoAIAYvQvS
	kSp+j8LsJOjhgTpBETivT8Mm2FXoeJ/tvTGvpb2cCsvge+lmlKXHw6zIXZRIblYxBbKFfX9kytd
	J6f7FLMBHiHZfPgYXINl8nx8QGydxZXZhnt3XQb3vR8Re1pz5qx7/vkqiCaH8NGOTmafel9jOlN
	ecVAa3Co+sacQCbY5vloDLL9ONSEy6CvGYBmHVMw=
X-Received: by 2002:a17:907:b411:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c56a35ba4e5mr173455866b.18.1797529237801;
        Thu, 17 Dec 2026 09:40:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm194860966b.54.2026.12.17.09.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:40:36 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:40:35 +0000
Subject: [PATCH] power: supply: core: mark psy->removing accesses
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-b4-power-supply-removing-race-v1-1-f096bf997244@linaro.org>
X-B4-Tracking: v=1; b=H4sIAJIeJGsC/yXMwQ6CMAwA0F8hPduENWREf8V4gFmwRrelFdQQ/
 t2Bx3d5CxirsMGpWkB5FpMUC9yhgnDr4sgo12Kgmrwj12LfYE5vVrQp58cXlZ9pljiidoFxoIa
 Orna+9QTlyMqDfPb/fPnbpv7O4bWlsK4/8qnY8YEAAAA=
X-Change-ID: 20261217-b4-power-supply-removing-race-f24291016762
To: Sebastian Reichel <sre@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

power_supply_deferred_register_work() and power_supply_uevent() read
psy->removing without holding psy->epc_sem while
power_supply_unregister() writes psy->removing = true, causing an
unmarked data race.

Use WRITE_ONCE() when setting psy->removing in
power_supply_unregister() and READ_ONCE() for the lockless reads in
power_supply_deferred_register_work() and power_supply_uevent().

Fixes: 3ffa6583e24e ("power: remove possible deadlock when unregistering power_supply")
Fixes: 3dc0bab23dba ("power: supply: core: fix use after free in uevent")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
No Cc: stable@vger.kernel.org because this is a KCSAN/LKMM annotation
fix with no user-visible runtime impact (device_trylock() and
msleep(10) already act as compiler barriers in the loop, and
power_supply_uevent() reads psy->removing once).
---
 drivers/power/supply/power_supply_core.c  | 4 ++--
 drivers/power/supply/power_supply_sysfs.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..019ff7503322 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -178,7 +178,7 @@ static void power_supply_deferred_register_work(struct work_struct *work)
 
 	if (psy->dev.parent) {
 		while (!device_trylock(psy->dev.parent)) {
-			if (psy->removing)
+			if (READ_ONCE(psy->removing))
 				return;
 			msleep(10);
 		}
@@ -1985,7 +1985,7 @@ void power_supply_unregister(struct power_supply *psy)
 	 * about to free.
 	 */
 	scoped_guard(rwsem_write, &psy->epc_sem)
-		psy->removing = true;
+		WRITE_ONCE(psy->removing, true);
 
 	cancel_delayed_work_sync(&psy->deferred_register_work);
 	cancel_work_sync(&psy->changed_work);
diff --git a/drivers/power/supply/power_supply_sysfs.c b/drivers/power/supply/power_supply_sysfs.c
index d851e655f841..aef3da57e044 100644
--- a/drivers/power/supply/power_supply_sysfs.c
+++ b/drivers/power/supply/power_supply_sysfs.c
@@ -608,7 +608,7 @@ int power_supply_uevent(const struct device *dev, struct kobj_uevent_env *env)
 	 * Kernel generates KOBJ_REMOVE uevent in device removal path, after
 	 * resources have been freed. Exit early to avoid use-after-free.
 	 */
-	if (psy->removing)
+	if (READ_ONCE(psy->removing))
 		return 0;
 
 	prop_buf = (char *)get_zeroed_page(GFP_KERNEL);

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-b4-power-supply-removing-race-f24291016762

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

