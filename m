Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506344;
	b=uqVZ/BUkbcuTPPPSTotMFdcBCacGsUi5xYDBjuYmmYrmcFePkQ9jfCbtRdxpbYNI/dJO
	 8aWScXdhcMgjYgyLdovK1J25K5NVxY4Yc2nXRakmlMassLl0ElqOnzdSXuBdjyY+1o+ym
	 oYTUfrAImS/LrTj9tdhp/8rz5vNpojNvVd5IJPLp6hqxOa0mLAPaNmRbVtP9MH0acxlIt
	 NSf9aHrTHKjf4t08WXWQuHnhu25UStB2xOeB7zHXNw0Z5wk6eLuFmxqDAjn2YqGuxek2z
	 xMl2VkQNdyKHlpUEBAioNv3gbvlk7hrnv495O+QRgjzd+6P3H/xaUZ+PMMWj3vHmXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
	b=jzojXq4UQxbKC816fQDj4EorvKz+LCF+OVDBvVLc7x0o9AShmPWPFvC75OeDsorJ5dOW
	 crzqZ3/w9+NSSwO4CuSXmmIkMB2cL4pGpoU20jY87xc9r4jKWdlRXkUnKDCzzcXkvvMah
	 1IucRtYTjRCBQ5ZcufCUOH9o4cl73VeQu/HWTW+zVyORPmZDmv2fRjJeYNI2pHRqn/Xdp
	 qOt3xmZAGI36xxOPBBORcGdIJjL83iqYwYK/DVmrVO5/ltTAJeqWwX06GR8XArwXT3ySK
	 VIhZ7gS2NWOxCklDCmDuLQtIaOUfEAS0CAoCGmKSskSN9Ku6WCwC+xd/h39DwI2PIMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D6E606A333
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so619667c88.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506344; x=1798111144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=y8kqnCPneXFbHXrGiCMa1J/XyqNxMWRCihlrOnPm7OXDi0Ar20bsvU67Nzniuhw++M
         /r/X/djPeE6cvrl7VKah6BZAsHQdUQX2mLtYMhoqupYJ0WXXQCqjhJoT24Rqr4pWs+NC
         4jd7CPXipU1Ie5WrtYVqCnHyZ/BhcoXSI8Mi6M6ZlOi/3nn4hVId+ne0dkN1XJ3fCEJl
         3zgOPHtBHvrUVChHMlRyA186wPCUaXrpDkM4CvNb+v4ZdA3m+Q+QlWoOtRDn1SoczANf
         uFkKs6YGnCZWMRcXl6mEHfKexBwvxXa5x9y71Tci4Imb1DmvWxI/iSYegIfpTA9cu6zG
         QdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506344; x=1798111144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=A3dqD6SEicIlgCUpFpaAQs9v+GIgXO56cd/N1CVadXYY7e3go5XUHjYen2lj7R7vYC
         fbOD+0tkYz2vShDderZZXPjprNBoCKJb3vYSQIBWw+JNoLgTxirow4r/4f2+mBUxp6Hh
         pF+M+A294k2K+ZVCtwbDgyHT6DyKE1Ze+JK5CpS7V+8gruInHNEU6w17BOJ7VMmhm1e7
         UFX+2ETxyykE/k6q9Q8zlCVAovJV7yLNjH9OMI3uyfuCPimOrSasQEfj3oyh6UyNQ5SR
         5HsK01+cU4WvwvQ//tsKJif+kBMMSDyaW9ifFPC6YZCC+VUetHr53lq6lT0Yz8tpdf5K
         nBdA==
X-Gm-Message-State: AB4q+uEmOkEdQdglWVBk7NNVxmyPKWOYMML7wRvjBUSJ6XVDnVyRJkEd
	kYC7ef5CIL17eMhbQW9/D3skU5FNlHdd1SaxVzQPm+UHMPntghADHitd
X-Gm-Gg: AZFdTZdnjnR77d4ysCGR+c7d8FVbCerG9bmxqBDHf2Victln9zC5w/noBrAq5m+rQMh
	/xuIA3LMXbGyopXBAszByp1ZDBbCAw9+2VHDMu4Kimm2CGvd1VF5C6X0j2EvJWZTajomcAuGk05
	45Ny/6JdAObzGDYvsXHhQg9kxWxCwafSiU9oCeVjEwlzkhEAnwlDeYFlkehaupIXWvhXEU3eQVe
	1ZWvmOxlKvgfYmhHzhCvS+My5nD/0gk+ydlJFyy0jCoY5WQNecBM44rwEz6pHsqR9Rf3pLERcF3
	j1vRzkDSqBHda7HnUA6YmfSbjfc3CWWlQSvRKVg5qtqYSmJrPvEyvoTj8EaRcWQ/ekXfmoe/DO4
	zuvd4ECbreTHHRfq+kmO1SoRqG5+yQ1gCI3QQgQ/IU/6L3yID5yw3bU7qcNvvMv0HJpcQl2mRTw
	dXUiWPtDaHQssDmSbIrqh1iQYm7VDXSaAz7PRodpC1JC1BBmV8zWJdFLCfFfEjsgrAuFthCR+d7
	USueRHJ0dGBDrwsScrjdU+MEjo5gS3HI3m/Q5WlUA9faDW/G65hDylbe2mWA2yugxPJDAQljz0r
	gDUscAP4gXkYdvfr7dj7/ZRxP6Ea0bre8Gr9/DxqiJqL7EK33rQpZ5CbfmzYKQ3CFt9f2WHDsuw
	mYgSC
X-Received: by 2002:a05:7022:b15b:20b0:1b2:42db:8a54 with SMTP id a92af1059eb24-1bc094900e9mr1340284c88.23.1797506343018;
        Thu, 17 Dec 2026 03:19:03 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm3058115c88.15.2026.12.17.03.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:19:02 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] power: supply: bq2415x_charger: avoid cancel_delayed_work_sync() deadlock
Date: Thu, 17 Dec 2026 19:18:55 +0800
Message-Id: <20261217111855.3883037-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

bq2415x_set_autotimer(bq, 0) holds bq2415x_timer_mutex across
cancel_delayed_work_sync(&bq->work), while bq2415x_timer_work() calls
bq2415x_timer_error() -> bq2415x_set_autotimer(bq, 0) on fatal charger
faults. This causes an unconditional self-deadlock when
bq2415x_timer_work() tries to cancel its own work item synchronously, as
well as an AB-BA deadlock against concurrent bq2415x_set_autotimer()
callers on bq2415x_timer_mutex:

  WARNING: possible recursive locking detected
  7.4.0-rc7 #1 Not tainted
  Workqueue: events bq2415x_timer_work [bq2415x_charger]
  Call Trace:
   __flush_work+0x239/0x560
   cancel_delayed_work_sync+0x69/0x80
   bq2415x_timer_error+0x83/0xa0 [bq2415x_charger]
   process_one_work+0x289/0x7e0

Use non-blocking cancel_delayed_work() in bq2415x_set_autotimer() and
check bq->autotimer under bq2415x_timer_mutex before re-arming bq->work
at the end of bq2415x_timer_work(). Device teardown in
bq2415x_power_supply_exit() already calls
cancel_delayed_work_sync(&bq->work) outside the mutex.

Fixes: 0bc98cc61552 ("power_supply: Add bq2415x charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/power/supply/bq2415x_charger.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/bq2415x_charger.c b/drivers/power/supply/bq2415x_charger.c
index 4fa923396b0e21..e7bf1e859a93b0 100644
--- a/drivers/power/supply/bq2415x_charger.c
+++ b/drivers/power/supply/bq2415x_charger.c
@@ -866,7 +866,7 @@ static void bq2415x_set_autotimer(struct bq2415x_device *bq, int state)
 		bq2415x_exec_command(bq, BQ2415X_TIMER_RESET);
 		bq->timer_error = NULL;
 	} else {
-		cancel_delayed_work_sync(&bq->work);
+		cancel_delayed_work(&bq->work);
 	}
 
 	mutex_unlock(&bq2415x_timer_mutex);
@@ -992,7 +992,10 @@ static void bq2415x_timer_work(struct work_struct *work)
 		}
 	}
 
-	schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_lock(&bq2415x_timer_mutex);
+	if (bq->autotimer)
+		schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_unlock(&bq2415x_timer_mutex);
 }
 
 /**** power supply interface code ****/
-- 
2.34.1


