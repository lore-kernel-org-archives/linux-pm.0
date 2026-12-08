Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742120;
	b=yaBmpcqE1MvdLhyTMhdRR9USQhjYnDhsQ1q1bUAXnlfWjrzJPnsVL+Tj4E8kRYqV5JLK
	 eKY3IvFjopf5UOXp80WEYgVXZrbz9ELUWSxgisbC76FpOpKIsgmePcDyc/358lmYNyyoG
	 9T/yaxRhh/4ftHJqQi9Pbf/UxKb9F23UmhhQnpgrGJ59H+bx2UUPFAWv3Fis7UAiCzYbW
	 PfVrwk4br4r3lmAUnF4IxgipB3cKNhmxYy45u2R06Ulo5ycTqr0T1d7FE3QwLQCqO1DLx
	 woa3krQwablEnulf5gL4J/jS57tDwXfBAz4DuQ+/5JeEyidBq4d0WeQDlzVedqOnZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
	b=tc1C+uYUHofOcekehX8PrRg3vnfFtIbRE2Cux3Qtx2XN4S5SDOGA83HGHLwJ68T4jROy
	 kuyfYP3rqqTHeJZYtSr5iOyl8ZZBnaibFNBTkRtavXMaau3pttzWYfk3uPLOv3ek+E6ys
	 CF4j1hqmF+ze2k1TgRLskGXWbN6e2PJRi9qjv7I3zug9vAOTGRXK2GtCNFXy16gFKo/Nv
	 h/4k/zPrCTmY8DyBUUpyg65IQKzeaiq//JpZgfAN5tTMes9AwqTQnplcW4jb35ITMxZ2K
	 bxpnOHbNOtnb2AokCHLl0GTfcD7HsnEPcangv6tvh7VpH/Hw7a5Apa7Vre6OSUR60TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8689C606A33B
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8689C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so3394118b3a.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742120; x=1797346920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=m8ib9gw+w7YLhlkc7UwCM1Y4rC59yenU/7ws8hQWJiHSaXePDE+OLFCY6FDhcnGU8q
         x065WwRoirl3RMP57x59E8GGnMEJT4AWNKCRShrtIUV7VB2pgkw5uSRyggFW5OzcxpMd
         c2Ones+k9i2e8gbrRUWlWH8V7lciGUMbCz5f4PXPKDC9/4gcePnr9fjyjHJolcyaU/G+
         F0VW4fX6VBzYeIxFex70mFNhyF/Hjw0t57XfgowrWBLCrACcJXRWoYWXZPgAc5TYn33u
         G5oDHgt34Gh2+/vPeb15QYPHeak2gkGeAo4MgjoxvMlu6NNsheAKdwbeBgDDGSfF6NxX
         w+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742120; x=1797346920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=hxHj7vheUjVMfHq6QDZ516ivw1p2LszMzUqBr2MkPIs7DzCCSS3x/htCKhBuFzd4W1
         IlhfIkVkuO3WyqFE1VsC5+mv7FTgiu2gecBplcjvgxDvxwQkA5oY+YzxFxMD9yYGKRWI
         jb7Uj/nVxztiKIvd3LWoIHEBxmkb9hTzyT0PWi3R6raDQZRaz4lyFRQlgU7GdDnvLlPb
         jN4OOtscIAw84QQhyvILBjnC15OBeZDFbRRUTtigBBuPC8G4c2VUtXkPv6szzG/rGOuZ
         t5zqp1L6uZOaAEuTzhUcXqCT7eA9IQWHV1XiudSpBI5LhKD8R165j6MIxCDblB5j7Wz7
         GaLQ==
X-Forwarded-Encrypted: i=1; AL+hErEsLmfl0603qdq9QXIg13zcQ6X64KjRfYGDDUEspyA8RQ6NkK/sgUccvFfvKXcCHnddl5atCp/LhQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VdroxyzVud6V8hEafj44/jrZK9pPjUiXZP27uLEtbcB56jJcW
	+l0bKI+hfV/eQx8RApauDQ6HTHA5Vg+CeCUcHS/G774IEIlxtsPIyt0s
X-Gm-Gg: AZFdTZfmCqPwWIdmeps2B88L+ZRkqG1QgKeU8T+bJKm4XXKnEtG++r6q6bJZMgL0o/N
	7dXvtnpEW/HW0Als2sOvy0kiMBDg4uE+cDFCaggf94dR/pu4k5M+++6fMc7Mk57zi5Ta3uP57PU
	nqRhofmQlPBr/1RcAg26+U/q9eHp63y8HZjj2frQ5J+aiw49tEfGEVXhbh4QkO8PFFrOmUg86or
	qwFJXoeccZrznrpLiRIwEc0w0P3ngEeb+rXOtzVMgHqUjYSArUJgmAdYsHnbK4xPDslTTN7C8UZ
	vdHrusZsh3yrJsCzfmjDbNsBS5hTD9QAoO2HYuEJBqhi8WeLr3SKuHscS5c7nXgQJAU+mCzIl7C
	EhxNnq7oWsWDdpUjuZBlbt6ZKMeMUZ2EVI5qFxmgb8aQj/kYSeGzKv2BWOtG7UGyEY+g988VVVs
	wvcUGxSByeME2dnJWQsievEcQvQm9PA6wlViVbw2RfN4TpjWt7b2ZG9U/sXgOGS4vJHmmMiaRp2
	NsiU4HwV0q6sNvGAmDR+A4FzIaR0WXcVYno8/fNEWnoBei3ARkWLtITQiJQg3jfuqclSAkY6HDh
	WzOezbCXrYFtTI50B7SLFlL4AY6jNrmZzuV5Jv8G3GrSE7BqULLdeJnpqeSBn7mp9gAVy6QWT62
	Km8texG44gib9yqigWc6/szqcUto7v+azoShIwtw=
X-Received: by 2002:a05:6a00:420c:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e2b3923191mr5470559b3a.16.1796742118332;
        Tue, 08 Dec 2026 07:01:58 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:57 -0800 (PST)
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
Subject: [PATCH 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue,  8 Dec 2026 23:01:39 +0800
Message-ID: <20261208150146.591931-2-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
