Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529272;
	b=M6hVVhk9ZCJLYySM9+ofmygrh/6u3ZPWBIG0lLQefcwaZLe8JsnqcKjNHnDrGLtYlegU
	 3y3jpmYGnd2aQ++fUnxA0E9wXOOmioBZJgwds0wH3tMX70x1n/Uvvg3ukn3Ellofs/dEq
	 Yb0XevLtkv5PMj0VXOROGshrd277gBZBNnnGXEbtA9q00/h/BaFKE0lu09HWK/YmMlrOk
	 P5PnHR2cYdhh/6v3fRQPgVnYHEASxMveF0D1XC3JoKDQYoCmA3SF7KziHkMKBQOv1r+Oh
	 SJjaW0vaGNJGdofvfRi6YDE7TjMT9p8mt6pla3BXZPQwlBt9BMe3g7moXbRv0frTAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
	b=idGPOY5MsUuhgSRceRtIZW9+maB9m9QTwCIkYs1IN7WqvQMXBOkgNaUiOhZT8LIIXyYE
	 zk1yqUWX8Lf8jDfRruHVrsu1NOtKGC/JvIDLy71+RsaJDgaGoBTougp1bb3qboQtK73mJ
	 m50Fyie5qQ++UySmHoUEbe+EN/0fQWflajXQK7ETwvQU0qaGWb07ebUoVZL9yIVE1BBTR
	 8hpSgW65QCzQ0E8xZR24t2h1xWiGC59+bUl+Sqv6BKSiZJl1EdiL88BQ3sVtbT7lXo4Cp
	 CM0A7H0aJAxCNlh73dYnr853Vtbjeq1HUCA6pl5ercvNyaxd/iPYssIu2SNpTylnrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="awnYMD/S";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC04606A69F
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC04606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnYMD/S
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55995a9ca3so146448766b.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529269; x=1798134069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=awnYMD/SFmDEDO48Jw0f7ful5aION68gS4/5W8KLHoRY451nXfYrhOWsg3YcUKN8QF
         YpmPgO7RdrdsFSoLWZuRi5QGWJuAV8eabdONbsoOp/SfO3cmg571W6wlvhIcvUCeZq4h
         yLjVg72M8kXJWQfEIed85s1tV7dKLUqnW/Zm5d1CFFmhc1VuwwUQzi7h496viN0pMr6n
         3Y1OvA/rBkprvTVyuRCyghuZgvhX4dCtel1rW+kmTuoMA5sDWoIup+t9zgknG3eAgezZ
         CXNbtkYgnXzKk0mblS7bvVJ1rrgIfVKBAwwP+kKyggpOmN9VSGErH98FXhLBkZOoy6+0
         fibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529269; x=1798134069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=LgKOQNaIIjzGRt7JX+5/H5PYN49cBGpuh6t6IqxtxjBHjt34c0c73W4osR892eAuoK
         pzsOjucb6z3vcAisMtnAw22e1XMlS75brUVEceV1bLG34Q57N0aCp3WtrQtR3PhMZCiv
         OTGLbSWnSv/jzeLi55EY8fZuF227RDTR2D1V392ULVAvSDegZj3MUCo7NquYQcojJZ84
         pUOMJnmwsxxJyvLDrJVCFdmSsMGbf4Hj/IK/heGk/FK8fRH//TSABHefGIndcnv6BJ19
         jBbBvU95jH7iMCese36bKtNylIUDV90EjxgXGTEixw9gD55ccc2Jl2Ds+/60RnoTaAx5
         wihQ==
X-Forwarded-Encrypted: i=1; AL+hErF8+f9aNtj8tSBJfcJmcxfqXMnUDzX9qqeyiUf+sN959D8fs+lTbydVoXMLyH64nsXdjnSEqvdaRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uET40qxBL4wlvNPGrrTd5b6c1RjFbduLt2m5jeQwEuPHpO32reJ
	/h9XN7EnglA4OCPIHK7uOlCmMM9CdHUfWGT9RWVwqyTN69o5PUw3XyOp2ecCXP/0S2o=
X-Gm-Gg: AZFdTZdnGWJnxV3HSKCJfxaHgmuPcWnRYIlqRZPruoTv8q8/Ur/6Zaljk52cEsGXHZ/
	8u6qHg2v6SH6yxvNtZq7Jb9JNs0lp+7Shc0wqGUgMQs/Av2nZvcHHuZ7xW2z3QFBcCnJOf4EaCa
	ht0QD//Z4Gc1023nKCY9F0wZEAB1bLquRCKo7yNjStfDCk6SX6ovJ/l4uZ0aQp+8I6QZqNJXxP8
	epC89BiV3qDNNjxPZJpf2zjIGi5QQlPvCvdZgj7lDzX2rjwQ9pqE4YRQaDNWNymYDrh6DeYibQw
	OpEP26VNLRIy1JgRsyypjoMpkd3udf85lAjCvUFu78Wxr0XNS6OI90XENuMngjSg0tqUfe//HVE
	afqEFXcnJsyVDDpuhHtAbP+4JgD9GfxMV9MjvHL3AXLsrmqF/yel/+FePYkjf67ECNLrqjvM83/
	szMOwls4qp9Lne5NTiklZvQB5a7TdKfbS9/inN9y5ALhs8vx6IjiGeHxET2uHdyr5aCB5FkbB2M
	j9YHIatqA3UX3QhrYS5FYtyr1OYLrEyymgulMQwiAnFkvsJgqXWtaDCYsth8g4cqVhGnnOXXO9i
	A97dayR/oCKrcaQocMj3Q24hSyoyyX7FgiSAA2JOASYn00x3bhdTsBHazaMJjcEx7OLqoiv6Dt1
	GMVWBvDNDayCEgukx8W4g0k4LrKkpPmLTijK125w=
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c56a35c5d66mr199249066b.30.1797529268620;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:06 +0000
Subject: [PATCH 2/2] power: supply: core: freeze deferred_register_work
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
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-2-bd9b8f95ec74@linaro.org>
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

power_supply_deferred_register_work() can fire during system suspend or
resume, contending with dpm_suspend()/dpm_resume() on
device_trylock(psy->dev.parent) and arming pm_stay_awake() via
power_supply_changed(), because __power_supply_register() queues
psy->deferred_register_work on the non-freezable
system_power_efficient_wq.

Queue psy->deferred_register_work on system_freezable_power_efficient_wq
instead so deferred registration stays paused across system sleep.

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index f0ddc799c5f1..c5dc2678c680 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1881,7 +1881,7 @@ __power_supply_register(struct device *parent,
 	atomic_inc(&psy->use_cnt);
 	psy->initialized = true;
 
-	queue_delayed_work(system_power_efficient_wq,
+	queue_delayed_work(system_freezable_power_efficient_wq,
 			   &psy->deferred_register_work,
 			   POWER_SUPPLY_DEFERRED_REGISTER_TIME);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

