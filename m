Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690277;
	b=b9A/j5wOXz6dQo8GqNtC48iIskkWjGXZjWuOz6bqBj7Hd/8Cm8baIwHXFFF1EnVzq2CH
	 9Toe+WQAkJ3pLz2lsisBcAL3oVCB7+ncG5HstpetvkCH8SZRBROrkA0YRqHYbZvy92LZ3
	 9tQwV2FJ8teE90EuQH/Pw7IKkB+uRq5CKYr+jAZcsyKJ9lEi8XBrEMLQI+BUENtFu9/pw
	 QaLKH59zOlDO7lr1QvWmp2atxUekQsqKXa40yp20hwgmG2I4eSUnTyCZniwHou6V4tAz2
	 +u0vJhDAb3ORHAkNmuJuYtpqGEGxkmF5AUiWdHU5DlhDS238LsPAWU8JNjW8CbiPnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
	b=K4eDgTyJ3vXW9AmCy/8kGD6EXxjXM3q2StXUkvIkqgLkBIcxXv0vj+xsGmdL8iZYi/wh
	 Xy/6dZEZObpmGDT+hzj/nzmUpWxCuVzJ4nxuU9IiZ65LLsUl/av2kAHEfGFUd5WSsbfln
	 hJkiG/IjBppwF8fdcW74aeSapK39vKioQJnZbrfX+YpTBFh7U9DvTsgbK+8jdUffwHarK
	 w3zFFf2z18KVi9iDND0oseONKHDeQQFM74SAhYrOUtR55pwVLMJgLXxuB+mmF56THuGZ1
	 mTdRCvy7Fk6vpYKwmQTZONSS4EfBmTYOnaY3emx/wcBi0f4ti0NVlVxpJp/8wcxBy+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia1+KVIr;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643BA606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 00:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia1+KVIr
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1679910b3a.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690276; x=1797295076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
        b=Ia1+KVIraLcV7cxfM6SZRj7717v4fboW37Wj1/+J1xI8JqeNFUjcYjZniYqMAjByCT
         0Kzr6M6/ygqiRZlyNEjtvHKSHGSpw6c32w26nibfeM/AM+Cyz7cZ0YxmmyyMxOaxaCoD
         4QWKOx5mbkEs+orpU2s58Qe+vsfJF+qYAfPEHtNWc9y58E6e+Yyw/HyuCcsKSvnNR0Fa
         tGQey2WtfNcysqINCBnlIno6GBmHQI/fH0Nnwy7CKj7TfmNyQSB6tClz4i19YWaLT8T2
         6pnJXUU5PKjAyr9DYA0zXvhjE3x2uiZyAD/OlyGoGj3J9oLqUEh6VnkUwa+PofAb1sFz
         /o3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690276; x=1797295076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
        b=CvUgh+Vcuic1cfaBxCkhr1LMgCB9iQzSDr+a/3pG8sD8c0Y9hTJ+Q2DihP+P/S7lRc
         wr3+dkjBUZx2JXZ9gzxvB+oRs1kJIfmGG4O2y2zf1qqzFU3Tvx39JGzuLGWag7j0bmAs
         t/D194oy1CcLg6O1FzQzcG9TbD0MVyxPRi1kEsCVUgoBIGgU6cAEL3kvm0MqD6Dwq0w8
         l/rSjFOxw7S2HzfPtcRLNtoXWSeFproCIlGkPTPH6VvwZP7hUWVzV8vWAhk39E0xjmbZ
         0mJnOdLK70yhDF8XvnhNs8U3ccgGi7zl3kToaRCs8Rox51G+3CSC0SBBm3Yl/JAda/hO
         OcyA==
X-Forwarded-Encrypted: i=1; AL+hErGfNouvms5E8MW99oyF3ccK2KiZ++spr41sWnl21yYNKp/qd9Fl5o7hHaBhUeC0TW6s5Pctl34osA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WljuZWonWVCcclom3faHWx+gWz8RFplc2jOgXJ/GXm9niYbBJ
	83mRzOqlqUJZ8cIbTy9d55UdhJ9chMoTtVKJlsiEaGSv1gEKZEO91L1S+S8gfdFC
X-Gm-Gg: AZFdTZdovBT7WGRL26SKUs6uuQAtP1gc9nAKwUGVagNFVLdjchZzAIZMvL7d71l1T69
	EdL9uGs+dsSHEqUQQ5tatQwhBCqkegDyGD8fjP7bYbzAx5SC1HveDLItorCDSYfLbT47hvO7DPM
	f7umeQIjS1YkA13XJa0D1HOxJQHupq8p/ogpiwSq5SzGDwqnqdokkHHagBgHjdb90ha7bHZSzlX
	GmhfHG3/T+PjlG8XxRqhJX+jik6lfvk3VshxxeGmmiqSdoMAP8mYETz0i3ql1vnyxefNcBnINTr
	+jUtsbgp0aJwr4RgEzOo12iireBCha9y6JwIcjRAK+KLWQVvckpCQk4O9kWZol66XP5KxNxYUgR
	WiamtHOgSsQcOP0QbA1krht+LvMTSFiy6joYmck3o7jwSr+4B6jrr4AeZ8EyterXpYqp0V4VImr
	E6y6PAXWs2VdTPYkg17w+vghVx/KLh+z+v5OBwXiLSMuVQOtpGkE3bjhISKYWwa96tfbBg1FjKn
	T/Xbb8dlykp6lagwQBR1/1OhKLKBkEa/fJrsHKfOWZuciwv9prCY0w2Xxvn+AH7OTtp281OunoQ
	LWhHY03+SyCXBgcEpgxCANA2Jfe3fQ2Y/l89WV6txEiKMV8KJ+hY+avZX/SSTRS9Ie8h7Q==
X-Received: by 2002:a05:6a00:244d:b0:8e1:4716:9383 with SMTP id d2e1a72fcca58-8e1471697aamr5110572b3a.27.1796690275655;
        Mon, 07 Dec 2026 16:37:55 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2294450b3a.32.2026.12.07.16.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] power: supply: generic-adc-battery: Initialise work before psy registration
Date: Tue,  8 Dec 2026 08:37:16 +0800
Message-ID: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

gab_ext_power_changed() queues bat_work, but the power supply is
registered before the work is initialised. A supplier change in
between queues an uninitialised work. On detach it is the other way
round: devres releases in reverse order, so the work is cancelled while
the power supply is still registered, and a late supplier change can
queue the work again to run after adc_bat has been freed.

Initialise the work before registering the power supply, and keep it
disabled until adc_bat->psy is set: gab_work() uses it, and a supplier
change during registration must not run the work with a NULL psy. The
queue attempt is dropped; probe queues the work itself at the end.

Fixes: e60fea794e6e ("power: battery: Generic battery driver using IIO")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Found while proposing a devm-helpers change; Hans de Goede pointed out
that setting up the source before the work is a driver bug and asked
for the drivers to be fixed [1].

I found no in-tree device tree using the "adc-battery" compatible, only
the binding. It is one of the drivers listed in the RFC that Hans asked
to have fixed [1].

Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
warnings. Not tested on hardware.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/power/supply/generic-adc-battery.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/power/supply/generic-adc-battery.c b/drivers/power/supply/generic-adc-battery.c
index bf92e2c05..93403a86e 100644
--- a/drivers/power/supply/generic-adc-battery.c
+++ b/drivers/power/supply/generic-adc-battery.c
@@ -231,13 +231,18 @@ static int gab_probe(struct platform_device *pdev)
 	psy_desc->properties = properties;
 	psy_desc->num_properties = index;
 
+	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
+
+	/* Until adc_bat->psy is set, gab_work() must not run; probe queues it below */
+	disable_delayed_work(&adc_bat->bat_work);
+
 	adc_bat->psy = devm_power_supply_register(&pdev->dev, psy_desc, &psy_cfg);
 	if (IS_ERR(adc_bat->psy))
 		return dev_err_probe(&pdev->dev, PTR_ERR(adc_bat->psy), "Failed to register power-supply device\n");
 
-	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
+	enable_delayed_work(&adc_bat->bat_work);
 
 	adc_bat->charge_finished = devm_gpiod_get_optional(&pdev->dev, "charged", GPIOD_IN);
 	if (IS_ERR(adc_bat->charge_finished))

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

