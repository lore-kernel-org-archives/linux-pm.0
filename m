Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816214;
	b=OXTd4qJ2AnKRRUOoJUjUkVy1vVPNk5vyoIc7VCRzRVlxU84XI68ZOU7DBfhL+OWIVbC5
	 LbFOtrhiJx7OhngXjyR5ECczUulA2U+RbXT+SiwP1bqmzCkqWjTzi2ccHwWyCHNLcqskq
	 Zqp3yZqeQxIg4S4Eb8wediTynYmM3LKB2pIpUj9J7XToE0aKq+z8ehbZvD14m2AZockxz
	 +ewwW2loolmZeIzJWWXmGBnSCfJsb4WWLQo7RRKK4EL5HELB0WBMswY1Zj/Bdqwheaxpv
	 uwej4gvncJ6HZaY5DdTlmqn2jqG2k6TwmbBNpmRuj40RBOulUnnKaj4k9I5emJ1R+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
	b=RzED2sSNSFGucv3r5TN37S2KBlCYA/Db2pyIWgYvF4IISn6ZpZQyaAm253K4oqcQELwh
	 d15FRioykzj1876j0ZCB0WCeXwqVVGApL4QCvBxDTOOYOiFNIV2tqmN2bUfa9GaU0+QBE
	 mOgVjIYhbU2cLgoZvM7Ne2bW3+H5v1SBAOxgg8J0aaDpDRrD49wctkPU3xyYltYmMHuAP
	 ULVE7GzKEmF1I2Me12WhspwQM1qwgJ2IcdpdetrfM/NDb7m+yyOawqh++tNZZRizLNA+W
	 KlHZJ58iWhHv+Du74f62JCjlbqv0+0+vUp5lfW1p5LG+QsmzBGSxEoqCcc+shByaOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIZo4+KB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A430606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 15:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A430606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIZo4+KB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so75362325e9.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 07:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816213; x=1799421013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
        b=tIZo4+KBL0JMr16gI31GqOarN5nmMLm2priH3O7DdunOrRj2Cx85W/ObHUUizzkzDe
         rJCuOnM9ceGsSLYwZDPAZ0yFpaEbGZsh8Lyn4Ai0Q7ZwgL6MZqs8D94ouSIzLhddVXAw
         ADr8U3w3bIQP/3YkdJkcJyJo3rPYFRZ2H3yvSUI0eC+rAInmEzCX16vEvQQjarDY4KT0
         PosaxZBKzCuq61DxQJXXm8i72Gvv/zx7VAcERYV/Se/804Z9CIzwN2L3kT0KC8lr7vXO
         P0efy3jja/gAgX0PAyb7HK2INFkScJTGLW6qG8Izc/Jx3UlPaP02PI8/qYe6d+4AkKmM
         /atQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816213; x=1799421013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJeg8RcRq216oObka+j0NLi7HGnu4R1r+JwUayLkaXw=;
        b=eKvq1KcAwall1Sncwa5BDjflH2Pn3GN+JLfb9MERjQreReZeRdk5nSPPhjlPtlDeD5
         EllP0OIRtp7viRExjPsNBbiuPWS3kh4xFWSNHlo2WIMvdKx5mxluMmO6bqjFJlgWleUO
         EcPuAyit+RUaLt2+xzEJCIpUulF6v4X1cb3h0kaVI6hE/XfQE30MD2E2oOawSgd6i433
         qzZOYGqqVdyf8BhFEufdDWu8Gzc0akn/o2AZIDcMTcvQd/wiIXx4hbt/fiHn5kCFaf6e
         dgF4vxCaJXPKn9/1mk0VszYbmSHk3BXnZaTDq1Y3DU6O1KAeA0L/e6QOQjgXD9qbh7zX
         sSQA==
X-Forwarded-Encrypted: i=1; AL+hErEzwJRMSq7R6oPx6rMGXEU5jlsYJ4kMfrQdwMyKPCqBNkVB9dd3XRazaj8h9DN2P/Zp6XXlFEdiBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BgEoMEWe+khsQ2u7gbl3LueUMZ1DZOVBRdequocKKsIUVyFR
	C5X86YP1pJVScRSnvu8DcBlwUshWle1aONo3SLOr42FZFeTV9oIiqvYz
X-Gm-Gg: AZFdTZfFWRbcFdVYe6NKsRtxc3+yCZft8Jz56KfA1mwzzYf1YgwIAX0201/X2/s+tPi
	/mz05Ce5SxhVxGgQOl21e6bDSfKIf3htktgbYQMOcN9odoee3KAnpgY/XlDp4OzKW0AxgejQR/x
	jw/dF4vBa3qAZrnP/zZsnep7Cy5PE6llBEJ88cNVjdW3ZgLVHg2m1mYFER32XoI41k34pCpg6ok
	x7y8Dff+o9jtM8PYqqRmgKVVAymX4qYutxE5kKXcK5KhphvpVv/ugu+YSqbdHzGahJGijoBw8or
	kPyAMA0pwJitEtoEaxfWkx6vFF+6pIBEdE37d3pjI6pvYf9upUNCgBHTyp8rt4OK/Lv65/hSEAY
	YcWXZhRh8FcwLlRodDsyZL7hTwFEhWdA/5jw8S/ttf1iG++EElAyrCDE+a3JSwVlEgp2Mu/KqUq
	idIzq+sWj2z4JthAknjVXnvLrQRx+VDJiIeL7bw5KZNa4XGYuaiRCPFexdcwP1AjFtEFkwP6JXq
	SpZurwcd8JM1NoZjj+p8/Zr5jV52UDjAcNbtT+qC/ClrOuU6msEMbabtZb0blPGjkgcLIImvVjT
	WsFrG/sHe7dZKk9st9lMbGFUZagFYyWdAd/a+tWjHPTd/K1jbpdCrP1uUgqxgPhHiQYS9co=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr572601245e9.34.1798816212691;
        Fri, 01 Jan 2027 07:10:12 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm684243945e9.3.2027.01.01.07.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:12 -0800 (PST)
From: Constantino Saviani <brainlessvibecoding@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Chen Yongzhi <yongzhi.chen@unisoc.com>,
	linux-pm@vger.kernel.org,
	Constantino Saviani <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] power: supply: sc27xx: Fix the sign of CURRENT_NOW
Date: Fri,  1 Jan 2027 16:10:10 +0100
Message-ID: <20270101151010.1029631-1-brainlessvibecoding@gmail.com>
X-Mailer: git-send-email 2.43.0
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

sc27xx_fgu_get_cur_now() reads the current into a u32. For a discharging
battery the value is below SC27XX_FGU_CUR_BASIC_ADC and the subtraction
wraps around. Since sc27xx_fgu_adc_to_current() takes an s64, that is no
longer truncated to a negative value, and CURRENT_NOW is garbage: 2076 A
for a battery discharging with 170 mA, for example.

Read the current into an int, as sc27xx_fgu_get_current() does.

Fixes: ac31585fca31 ("power: supply: sc27xx: prevent adc * 1000 from overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino Saviani <brainlessvibecoding@gmail.com>
---
Tested in QEMU (2076389360 before, -170000 after) and on a Nokia C01
Plus (SC2721, 7.2.9, out-of-tree 32-bit port). Not tested on an SC2731.

Found, fixed and described with an AI coding assistant.

v2: Use my full name, no code changes.
v1: https://lore.kernel.org/linux-pm/20270101143945.975770-1-brainlessvibecoding@gmail.com/

 drivers/power/supply/sc27xx_fuel_gauge.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/sc27xx_fuel_gauge.c b/drivers/power/supply/sc27xx_fuel_gauge.c
index 0999fc5bc662..213b7fbb0bcf 100644
--- a/drivers/power/supply/sc27xx_fuel_gauge.c
+++ b/drivers/power/supply/sc27xx_fuel_gauge.c
@@ -403,8 +403,7 @@ static int sc27xx_fgu_get_vol_now(struct sc27xx_fgu_data *data, int *val)
 
 static int sc27xx_fgu_get_cur_now(struct sc27xx_fgu_data *data, int *val)
 {
-	int ret;
-	u32 cur;
+	int ret, cur;
 
 	ret = regmap_read(data->regmap, data->base + SC27XX_FGU_CURRENT_BUF,
 			  &cur);

base-commit: 0573359ca7a313cfe272982d817e128af914aac5
