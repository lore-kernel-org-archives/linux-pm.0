Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529272;
	b=pXkCJDLwKnYcDqwZnrx51VRZhi9x1gU6aAi61D4Zlw0TBsgHD/0rLs2hBEa394T992WP
	 5idNkQyoz1FtNN292bkXx7/v5e0n5ZQ1frHyOJaWqy/QV/9iwDGDiurr4a9BkqSfg2ztM
	 YDoXmmyDgEtOLD3+rf6+bgq/I33xSYdyVhDlxxJLpOSuRwdPlzRkLKx8QiKWHhXlPFWxl
	 dDh1kbYLcAhfAM7w4cqDrjT3U+vj0YaN/qc2MkGYDQproui7BuzPWBOnyq5nlPuyq6uyz
	 +y6wPO02IM8N7Tg+zJTcxERCOiHlfhcZuH+ujKhGV8iV1RiL8EhDAfo31VgKbkctTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
	b=0HEH2fl7j6UPsOzfo4erVggDmRenWDjAEYAOXf98zuHCdIYz4QRiZ2jfccYmazUlqWmQ
	 JL5/LZEgL+ZUQTKwDhl7rffVPG+Zu8XSU3Pa+wrUHTA8Ovr4TE6yeAjmIMshRcF4wx0ju
	 JzXO/gLRrlsrIFjgTSnJe+0PUUrPJxU0CeXMdaxPgbl2MLpGU/Q3X8hnUlLSQWqvHTT1O
	 F5Pcw6CXKQJezrOrcEswHC7/mcVVgkCtqOm67yooELj66A864kmRQJeSK8iVAQf8SNlXK
	 4gfIGVyrlkf+Sb6VLGozyuMt2xUBAbLue0PrhzzHQLKV/CKs+owTk2vu2piVmZbuTdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40105606A33D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40105606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5678b92ac1so160787866b.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529267; x=1798134067; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=QL7WuEDakftZYHt9MKNMO+aKoUxAipE3CJNjakae8rpxOZ5IuxkNNFy53fQRwY+21u
         D7zmOzJj2dsh01Jn+FgwykNMwvpOTFpTOdOto7+ZAsZPrTDtUA5yFvAsNQ4zvsHlX9Bo
         eLCBMCDUkPU6xmQ8lZ+mC9LDN+UJq8iW5vVl6/BvQ1cqk28YW6HDA7dPppXTagFn/Gw8
         ApTKBJkPz3BqoDcxtFnRg3nyCjWdFnBOTMYHQV9wvzvm7UyInjtqH3Rntc4Rg+0kpQux
         skCMHS/LTV5Vh9LcNc+O8CQIFnldf1xjHLukVodED4xufrvom5zTr2YnRl3zxuhbDsZ0
         +GOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529267; x=1798134067;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=epPsOQZgE1PvR0lnUQHiw0YWWP4HyHDavyY4HA9xJDKGcxUpxj/VUGIECI3uvt0OR6
         6feCjMmO7vY3eiELYWbjo1Z2e3PsG8LNUVMzXHSZIOu0wIOmPif9gx7jTpVWSc4oypfJ
         9Zyq8vRSycrelSoZksXDFPXXSWUsLxu9lh4N1uie3pBboxlA+uJTSvU+cIOWzO93lUAZ
         oM5iJEmRbuSSxvD1/AY2t1mMPx2jBnC60b2iWej5EFS0vKeYfdBN1jWtaMYr29ZLWtI0
         mBaQ9tmgNldq0oCjrTTn/Q70bvngyy5oEAzXc1wnW14uAVUimpsZr8cs+xOKoVMsWnt3
         f1hg==
X-Forwarded-Encrypted: i=1; AL+hErFODWDi2KFGHRtb3g9aBShixVdvfDL5KdLoRdb3FfA+QQRDQ2tmK8GwApoTnvtf6IGYg6hG6XL6wQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvHRWvxE+Yh++jE9affROJJqa3xr/RCFrbiVCnG2J5DLhyXWSv
	EvVprr5gqe3rwrfokpqrok5cjoemL6dOLLq0rE5ZU1NZd37/R7nU0ogf06qNDEg4IUg=
X-Gm-Gg: AZFdTZe5dDfPry2Aa3N2MIBTnYRgo0YWifUG5LyV5XRURW1+NUodkF8q8t2EF3bG3xL
	aRAPyYyF+vNuJIZbkL4UCDDOKA/Rlt1XnUD5OVnHQTKH5tZkB3BtpjS2jDJ6mSKOjs+b5atSXS2
	ibUjyxLeYmknOFtu54NxOh2xy+ttqOxo0PY4bzAy7OhR54q4JjLirUzDupdz2Dl0mnDJumr/WDY
	78cOh07xL6QcXF8I/zd3cGEsI32XVO6etXMwazhYH5mK8eJ6dsJLl2iEZ7Wy1gCdPaRa0MRbikF
	Y2ZpapeIJVQo+YTNmq/jaXb8F0QFNLUDKW6cqFwXg3CfAEmrj9g7air7sqc/Snqr1Fp+vV6lYSO
	NK6/UmnGN17Yv3ZfL9b6ku0FJpHKnCaYdl5uALk1tgDPGt3AxJDposScGAqdT+3/OU/uyTlj1q7
	dLc5eeF+yjalN6XzALkGDz9ly7nokTTBitPOTwqwqGRIPt5e2CJ23JLlQ79kbQRqP3jGnQ0LHSO
	/JPaZghQ/N6bCCyov1CHlJwlkI7Icl4q1y/N4yv2P9gg7Vum+hAst731zsnw0FB66YcyOoF8PI+
	LBlWp/Q3x/K4wPsaYN0SiD7wsEDGuNKX2SMyO9rV+DD6CtsYoaLb2ItkZoS5tRNF5pg65CzzGBr
	fyHMI1lAse7iQJWPK4luEnQy89mEsb4SSwnXBwJ8=
X-Received: by 2002:a17:907:3d0e:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c56a3758d24mr194144466b.27.1797529267543;
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/2] power: supply: core: freeze async work during system
 sleep
Date: Thu, 17 Dec 2026 17:41:04 +0000
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALAeJGsC/yXMQQ7CIBAF0Ks0s3YSwaKJVzEuAD86pmmRsVZte
 ndRl2/zZlIUgdK+mangISpDX2FWDcWL789gOVWTXdutsWbHoeU8TCisY87di1MB3j504OnG3nl
 noott2jiqRS5I8vz1h+PfOoYr4v170rJ8AAuL+E+AAAAA
X-Change-ID: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35
To: Sebastian Reichel <sre@kernel.org>, Anton Vorontsov <cbou@mail.ru>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Both patches switch power_supply core work items to freezable
workqueues so they do not run while devices and buses are suspended;
both carry Fixes: and Cc: stable@vger.kernel.org.

  * Patch 1 stops power_supply_changed_work() from running while bus
    controllers or supplicants are suspended.
  * Patch 2 prevents deferred registration from contending with PM
    suspend/resume locks or arming wakeup sources during sleep entry.

Problem
-------
power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, and power_supply_class has no PM callbacks. Any event raised
before suspend_device_irqs() (or cascaded into a supplicant via
external_power_changed()) can run into dpm_suspend_noirq() and hit a
suspended bus ("i2c: Transfer while suspended" / -ESHUTDOWN). The
reverse happens on resume when drivers call power_supply_changed() in
.resume() before supplicants or their buses have resumed. Per-driver
disable_irq() cannot close this race because synchronize_irq() does not
wait for psy->changed_work and drivers cannot synchronize against a
supplier's changed_work.

Edge cases checked
------------------
  * Wakeup sources: pm_stay_awake() still aborts suspend when
    wakeup_count/autosleep checks are active, then relaxes on thaw; on
    manual suspend, changed_work runs and relaxes after
    thaw_processes().
  * Cascading & unregistration: freeze_workqueues_busy() drains
    in-flight changed_work before dpm_suspend(); any work queued once
    frozen stays inactive until thaw, so cancel_work_sync() in
    power_supply_unregister() removes it without deadlocking.
  * PM callers: no in-tree driver calls power_supply_changed() in
    .suspend(); the six drivers calling it in .resume() benefit from
    waiting until all devices and buses have resumed.
  * Hibernation & CONFIG_FREEZER: hibernation freezes/thaws kernel
    threads around dpm_suspend()/dpm_complete() identically, and
    system_freezable_wq is always defined.

Tested on Pixel 6 (Oriole) with max77759-charger and max170xx_battery
on i2c-1: a brief CPU load before rtcwake -m freeze reproduces the I2C
warning on iteration 1 unpatched; 20 consecutive cycles (+40 charger
IRQs) plus a /sys/power/wakeup_count cycle pass with zero warnings and
all wakeup sources relaxed.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (2):
      power: supply: core: use freezable wq for changed_work
      power: supply: core: freeze deferred_register_work

 drivers/power/supply/power_supply_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

