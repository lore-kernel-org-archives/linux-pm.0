Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607283;
	b=L6WSix8RGhjKrH7vN0Xu3AYUjKUDthR5lVbR3uDs8z7ZN19hB4sczeJGGL4rPFR/iw1Z
	 M8rDgHqLbLRylMCgaqjlgeVgLxeG24M5muQtFqADAFstV+YXFrEAt0wuQ+c6pqIoEOrpZ
	 aKQXSbzD7G5HB7tqR9I2FIavi4RocHTUx+HjBdXlpOhQfIdEVwpF4DnNt1X2ZXdsqAvyn
	 Pb/r7Qu668oN39Ik7VC645kINqRSGp6zhrOXcPT+TBWUj184F+UUQdSF6DKR3ZRO7aHph
	 Y7Z7MqNr5IGmyPfKWZ2wAQa1+dRrdWLG3Pu+BopZZNVVKjyX0Ur0ytK+IUI95mjVEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
	b=zEzNKKKRgU2dnFbMjPFePxEaQnYlXyjfv5Z7lZsDm3N/TW7nd1tlXlDDzqJVHXp/ESHM
	 3JSBXMtrrtlMP1NCg4lhkF/1ZjfnQfr48tXqmm0kWSbPcUg66Ghf9nw6A5HlW/in6lPqZ
	 qqBlNmVno2W3vUgBF8PSj5lHOIwv63WDsdfrkm6jqFb9skRdAbmzaWa1jdFSTFf7+rA5w
	 cQ5kIwzDV26a6rTKXegmrX0uGV9OqtO/jRjfnsFPOhmS2kZ7mGpXCEYSlHY/A+ELjbtJF
	 KaiMVtdJwgORv2CIE8UvbsJwObEmYANbH8xpxcPyvItmr8yWkfjfc4w+us/L54pCENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7552606A6B1
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7552606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0213202fdso10451905ad.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607279; x=1798212079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=0ATP1lGllnekEis2Vk+DUSneZbi5t854wZQxhjLmg25ipsKkZcvFcz0viCOUun4KPV
         uRF7kBXB0Y5hyOZHwaSTnfVUwvSnzeKl2vOQkGbyBC8RaMlm+QmO+k8tg3eiJZ+e2LOw
         A9AQpCD7eOeFx6iJHF1Ygiv00Ve5AWTZrBIWVwfDJhGzA2MowLJppHlWCNYyjRbyDshN
         xFAjzd3Ix8nv9vkAScNW/k5GUuYbcrH90arOIdT5i+OqYLZ5mgopuA85rwki5pyVHrpP
         1ms3kMUTwVSKf/plRC7KcPh6CFdGpMXptvPvbX6J3QeRPlwj3Ex7qlO94Y12/nDijNHz
         i2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607279; x=1798212079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=nc3RW2NXZh6oeiw20X9lDThZV/UvYjpApIhdXYd388hCF7k2xmIhzY+1I2Rj1/ZCsG
         JTSTCqKxk+XRDpGYeC4ZDE5xR1ZBvfhrAKbgS0L9hAWV58EwLZSHSTCpl0DlMadG5YkD
         dD5GCehZl9XcqNwPf17XLezQYLITBaOa/lrhohhDsFBgk+u9lkH9ChxoCx43b6zf3jcC
         v1O1bcSC7AgfmDm+s+XC1RtNFmOQrkHiBvBGb98ZLrc5DnEvaZFScU1tOHshVvYdMl0A
         Lxmfr4kmPSB5cN3TOLujvmEMu2Cl1mdCSVJzqea8KkT893Re4ATde3QThE05LzRrj3AR
         5ilA==
X-Forwarded-Encrypted: i=1; AL+hErExzQ/jnA+vbwNLARbeN32du/x632djJ/uLHTHKwxR0zdBtY6aauxt4lLBRKX94GIcbw420/f+L6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNx3tMJxcjxbPzwGYYc0qZESJ25GjylcyAyLvg03fL2xLITznY
	nwOrGqSL2MMaXvsFcN8KhIi8ulj5TrTA5yhOuCbeHb9IEEm9HxEGCVSX
X-Gm-Gg: AZFdTZdqgyRrmrFEMLQ9xXIZBTgo+pc1ZQZp3alrIV5gTzUpffrgaCM5UNvefBF8zTp
	kFF++8dEndf36Vr74EdX9DyDEPmwSE+Gb4LkYROvoIKi028viLFju+RwCSS12UCyuWblUhOg947
	U59dsqybZEfFsQAWSk+lBFgZ4Eb9SrgJx1aD6IZM8tgBlfKIezjcYnzYh+HAzyC76SsGzrojIxU
	Xrn0FD9j3eVLABmRzcH+E/e5d7WAeOQB4PXlzJW1RAjodq8nJm6cXiUYNEFzcp+CGUNvUpnT4BV
	PjpoMnUcCA7pjS1YDIqCFETX4pUbKG3qahc2g71uTGtM0ILThWroEf/VAgakdJDelAo7+29+0/j
	XgNPYlCxMo4r8XuLPmmXay4VlESMPTU2k2wTjV95OklQkqL7Qk2+iMNxx5NWXA+kulta4esf8V9
	7FCYBOo/zDHesbQkaevnogFqcaHOwzjEySBxAhfrcza8Jtl2zSBOZHpUimd3yVrf1NVU/iO1uSd
	sqtNJJfybX0V9jDBZ6m3lDZfRRhJaU/3pur6+P4ed1LMS269RkO3BdBV5c8ZWDd76iAW8M7OnCS
	OOmjaZCeo9Eg3zfW+W1meKh/V2Fs73eLAjYtRZviLssN53nfgt5f7KXsh3QhF4GBk0NhXwY4Chw
	XGrkUK6AWWsQSi4IDNcA/HAeE97KwDkrIk+MqqRmP642Z8BZFIXVNWl8cJr8Bo697Jf8sIlCzYr
	wtGDSD91UcROK+uP/cQFAS
X-Received: by 2002:a17:903:2301:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f548881cf3mr58494755ad.5.1797607279239;
        Fri, 18 Dec 2026 07:21:19 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:18 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 8/8] regulator: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:22 +0800
Message-ID: <20261218152022.13561-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index a1876a355aa6..0e07e7ed106a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -383,11 +383,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
