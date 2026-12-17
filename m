Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529270;
	b=Mwmbm693WbN4nJqaOcNN1mBTWHyPN17cNFuUn/lzn8D0Z7MeF+VEZxgSBkXa5P3WipJk
	 miBP2Vg1mJv+WRhRFO9+0UlbI4m4K7/M98ba9w+Aksql8ODA6c62/ALvaYYz7q55Nk27O
	 CmwDGrfD/z6JTUlZyw+MQQB3VFKv0xePwJTSfWjnXzOV6jNJCs90BhyEooQlttsV9Nh+w
	 dnOpu8290WfGxlxoQF+qPXP6tsKiqpU4PNwOScLSMlPnQt9Cf+PC55kC9WzZvRbfCS6L+
	 kLbtelWAvZWT98LU+JO0aL7mJLGkQ11w2RP8m+GaCsM8EbdrrP8IPZsMn3UZYlhRPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
	b=dHMISiXq8CWtYzQx5I6+iVWqse3c1oSk1Co8YsSCqNTDxIwtCpbjLNvppid6hDr+cH2W
	 Njq7s/xb93otTj0W6tPwgv2MNpxXzahYEiVPXQbzRoFHnLvEyGCGLWlG68lR8sz3k4SoQ
	 hFc+DyQ8bOdHbIzk9Di0hSAHG1VbOZVKwGhT4F41ZLDL7FAJTKMRt1b3EvvNkwDPRQPls
	 CudpqESjDL20aNgiGMApZNwFJ3dglRtXJYLAZ3uURJXttRh3i2b8nKVeZA5OpTTZgkyct
	 qYWmQUCA7ienyMC5tlXHWIXXO/GpYDzRfvOWPzqosGUUORQzh9ixaZUTVQtK9HGsVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86173606A337
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86173606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ceef2408so152614366b.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529268; x=1798134068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=XL+XxoCQGgG1xTY9y1RU9Xvi7ozHNcaxLeEBhk1l1ThGY86wtkUVeOuqhzLyWxNoUD
         tx5vfZg/RYk6PsSOHM0maLuhE/BtHWLEj5gLbxYp+/bVq0WIVyQ0rEKnx6Em7Mb5x5q+
         GISPJgb7wwevdSf+MFDYKXRrhP4zi2vBoNDeN5WfYRcebt0vbgi3pWJy/Ygc7rS6VNe0
         H0kS+1T56o/h1WiFO/Scwo627YK0H69uFKTB/Cmw09AXvrCza2SeGkTmR2iabVDmqqBz
         b9Ki7hb4hJBSJF0HrkmA3PQ1pYPJcMFtxtQyMs8RKHI5gNenXDlQKJKQ2bz9pSUai95n
         BVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529268; x=1798134068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=BlmTmfF/MABEES/GCkKINPUvFuMdn9rPsvK2Or2/x9ZaxEdSq9lf00NIpyHiOdXqvI
         LEifFAhNyJBqKx/5qk5OA6j5Aw5Tk5un2l8rMm2h+/t2QB8RfPC2U1E2JI9kcYmkIFMi
         hbMMRGHGOQT8aMLMt8JhC12lhxav96Ocen28+X0KRa00MWEM23tvDp1YpsBdaPvMlQ1y
         ShYrPXiJzlmwDXmkDl2Vq7BYqcuPjusn9gmp9ZJhtIYRmIpjNG2xcMJ4qE2kJXzLgsAt
         aJWm2pFJSMqI7ydFN++Gohe3jF6+rqjK883RKpD8CU/jROLPU58MthJeXGJI3mGZZVLW
         6+7Q==
X-Forwarded-Encrypted: i=1; AL+hErHWkwtgjfVw/EQCE6qJ+F9L3WcOCDeMpgqtzaNteGRW+ZwVJE3gXT6y20FO9iQ8Y7CoANovWag7zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeizX8XEHS7mgxvANuRml0z7NzPhJhLkkh2W5tJN/t0DlcNFtI
	k2fniMi/MKlT16dHue0iBGiHs2s/BmP2g7bwEgtYpiju3CemvK4HuCf+EEhYSPmQwkU=
X-Gm-Gg: AZFdTZe5kvYdrqAfR6msY0oILt64PopOFO766SAUhofT2CmaEO92VO3VnDiGjg2RIbt
	OwPhGxN+ACMudXId3MwLJdU/TouXPo97k5hRZ5gkryn6oqV+IwDC5nikLUIfAR9LfcF2zZ7z9Pm
	nkWGHa2/F2N7XPGvcaWDbDfl29Md4DucCgkaZXp2RzknHi4LNZ9tH7UldP/0iDgq8q3d6svcDv7
	Acp91KXcPq7AMwxo180QEkOhN+VC4RaFaJ1EJ9R8mvTuVT7W2ZKIImAg8+QlXmLmD++Dgd6IitE
	kNHybMh5xIs891U4Uv11o28pmAAyTY/oM46N4ywBADCfJwOZrf8tFAMHudGX8/Ds9rD6Lh9L1IN
	vOFt5j4f3ihEijYcz2OA8i7NKXy41nmqx0oZSWAnDTcBJMt1d/CxE2RLPmjdk5IdEXSw9c7vh8J
	5xm02PJgFGkc32PSb+yB7VWcuPCkohIElr6djudodFaaGA9b1YtQmf3V16fiu4Cr4HQ+TMgGXRx
	PRPFAmikHSdpoIaO3fXJj3IzVoucuS6qvqrVQNwzcx61DwJehv3vsRwUzOgYTAmk5Q5AKo8TtVV
	BrExPHaaftoEiLP6KI235tjjOxIKInxJWf5S2EXHXd6ForLUGKhhT/mT3UHlmMFj9j83b5oZQBm
	2mjKLfGBJ2cYs7ppLH+/AFYVHw8LzPRacCFxZfhI=
X-Received: by 2002:a17:907:d489:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c56a36dec34mr192202966b.14.1797529268111;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:05 +0000
Subject: [PATCH 1/2] power: supply: core: use freezable wq for changed_work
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
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-1-bd9b8f95ec74@linaro.org>
References: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
In-Reply-To: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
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

During system suspend, power_supply_changed_work() can access suspended
buses and fail with -ESHUTDOWN, e.g. on Pixel 6 (Oriole):

    i2c i2c-1: Transfer while suspended
    WARNING: drivers/i2c/i2c-core.h:57 at __i2c_transfer
    Workqueue: events power_supply_changed_work
    Call trace:
     __i2c_transfer
     i2c_transfer
     regmap_read
     max77759_charger_get_property [max77759_charger]
     power_supply_get_property
     power_supply_uevent
     kobject_uevent
     power_supply_changed_work

power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, so work triggered before suspend_device_irqs(), cascaded to a
supplicant via external_power_changed(), or queued from .resume() can
run while a bus controller or supplicant is suspended.

Queue psy->changed_work on system_freezable_wq instead, so in-flight
work drains before devices suspend and new notifications wait until
thaw_processes() after all devices have resumed, while keeping
pm_stay_awake() abort semantics intact.

Fixes: 4a11b59d8283 ("[BATTERY] Universal power supply class (was: battery class)")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..f0ddc799c5f1 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -157,7 +157,7 @@ void power_supply_changed(struct power_supply *psy)
 	psy->changed = true;
 	pm_stay_awake(&psy->dev);
 	spin_unlock_irqrestore(&psy->changed_lock, flags);
-	schedule_work(&psy->changed_work);
+	queue_work(system_freezable_wq, &psy->changed_work);
 }
 EXPORT_SYMBOL_GPL(power_supply_changed);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

