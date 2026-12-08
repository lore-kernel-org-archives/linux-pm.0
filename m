Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742131;
	b=SG4F/DYF2BUK3zS5RqXXb8+tp8ATl2Yon7KSLTaVuwdVRl7OT1BsKgsr7OHgUVeK1MZJ
	 TNSgidFDVsMMFhrVa5hV2IVvWfAwlfxVvi+pTq/2YWdvvFg6mTKXRykhEf5aNgv0VjX8D
	 Lmq9UXyxvhr/AYAStrIHNLQzfWsaOEJ3X4rF8OcEgBQzTIlloYE/pA1IPGPprOWVexVsw
	 BVqYrftwp65QHpGtlrlQAjbYp1xAgBDzM/zn7N3C+cFGmrqWmZ0rSLcnesIcWFaridtg1
	 W9huFfLWgOEXxgd+1aNtGb8tdNU8sOPwty120kOcK8uKw5jlRmwehWOOczYewanRz1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=iYTbmrMH8cyxindg29X4/wKP7lNJyXRuQ41WYEFdZ7I9f5t30O4dCjHl6H51R4WeyJNW
	 nkGMn0YlMZlSGA5m7T6eFTjopN7ydmjqpowH4XT/I1RJiRi49POTeyxwpQ885LPk+eRDo
	 BubB4AObjOJOoOAByG/zY6q8btx0kp0x11QNyPBsvGvF6FutAoMZJrRMGVVcUBOtyOZ3q
	 HpF0ODxQmc+9bkW79mQkYvk4ejbCXyUzEaiLYW020SAvFk1/aKEEPrWyrxiCB7LkycpCC
	 2Tn20qCYHtdtG+bfGW8bmME49OPNZXqq1hEcyGqcXYoQoNLePC62Dr3g67s7sXrOf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE7B606A684
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE7B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso563172b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742130; x=1797346930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=cl1mcp3DdinupenLP1OK7IcHbg/WhkS8tRu1prwcmLk0hluQkWOleLX+ELthXPjcvh
         GOug0rOu5A4mF4XW4oxLvR+4lgWVYNG7G23bNj2HuUyf8e6hWf1SWA+XkP2cbqZf9pTm
         Ch9B0t1fSRNoR0pY6qFrabdsfEhrjshqPsXdTjbILvwkHczjUowtX8y8dc9eoPDZMK1D
         9LtI6TprJ9aYMGvXXB4WWc0lIPRAK228DA8CtgONMANkbkq7R2T3/pjHLXTwVjBlnEsJ
         3nH1PTV2jEFFkz3clxWdCOk+y7kSwhxGCb3XFwxHvcZG1a8kg2X3nC07BLX6hZht5egr
         ALVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742130; x=1797346930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=B0mX98Mdw+vvo6up31NLpPQ+gEW1zFOesJm8PcVnWgrRvRQzQxFf6udfwMcSLJLgWo
         BUbUPB721tXOmM4jdk6zZRuPFMMlhVoPndqBtij34QprAB18fqLxssKd+bOe0UspShx3
         c73rPY8YSwS2FZfIGyAp6VJHchlCUMjYKSAa+cVAxXP4diNry76be9nstMeAbRxB0kY1
         nc1hSHZ3fsGPn7p8rLDIwHXrb1BfN3vb8dVDWThOPqMYwGhXQhBpiv2Q6cdEWBKezkQj
         IeiF8MLKGmXx4q82qZLqbS3qOf0H3BMZJhPH1R0ovhnrkiQ2hddSGMrs6HerKn6iDdjF
         AbVg==
X-Forwarded-Encrypted: i=1; AL+hErF+rmgmh/Ur7JBtxVdYodW5+xWcfc4a4+wehvBvJDiyMT1iTJOnOYkzDPwgG/aPeCRMSR/Gdgvh+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8f4cA5ZXpmVwFhdw3cjX+/SAtzJ/Y4sL572mH7DLNBjIscM/zT
	7TB9OcXSv0Qf6HFax2d4Gbar3sU70efQ/4YqC7f4cZLzO84MpJllGwWi
X-Gm-Gg: AZFdTZe3ARFbBxDnwZ6BkJxG5sqm9c/mQ2nEVJ8tM0SvOisJ4vZEhzB/ZVwSu+wsq+t
	/1TtEfhdZjhEfzeurjLjmAr+w3jwW4bL26zRW6GvQjj+ep6XxaGxxKsM9CXIs6V6TGWWZkrQBrz
	foIyPtdDkDhpXUUy1C1DRZyzmgBYY5ZT4L+rQWmLmxA3TRBwUqElGxPA4eEwvV7PvBzPgzJa3LQ
	RULx55WaruJMRTVdRENPcZ6pNfzHcuIbeQA6lm3VDRWjFbxtmpDF0pcsoXBhjbiDYINYftSjSme
	8A8nMI1AuGZCpRR0vPvpo5aEWajaPguSMUr5GQ4E0cKpffUiVldNTFvLFYwM5MQBDPo9oqy2Vkp
	5RyGEjrE1XTDEMQGweF62pTn/Bv+itJb5TR1t+w/AFYzas0UMlkTOTs92qFWjVZs6Wiud43fCo/
	VGglAoBdavFZVHzA27cwP8TWGuIpQiwhtJRYfEG75LIV2DDM2AGtebOTjOOO2QQlzfrbUW5WDXO
	UbEm9w1nBkFZxomjRMNB9cp/6z8+iLEuzoLwNA26PgSygGu6J1xOc7wSfJIHnO8DVMHD9q9whdv
	Mqvotqlg9KmlumYS2q+0hq760sHiTDnj6DQEI7J+HNMR6tbnqCmKobLQZCrqlXVwV6FmwdlqK36
	rVYc7r/JvYfFOR3vCaA==
X-Received: by 2002:a05:6a00:801a:b0:8e0:b727:8c04 with SMTP id d2e1a72fcca58-8e39c093c8bmr2062489b3a.18.1796742130073;
        Tue, 08 Dec 2026 07:02:10 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:06 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Tue,  8 Dec 2026 23:01:41 +0800
Message-ID: <20261208150146.591931-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
