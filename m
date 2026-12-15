Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343949;
	b=Uv1f39jObUDjIW7o2+Nm0ZukDxYhhn5Axr5BNNjsq1nZMteeFYjD0ZPDkj7F4vIv21bo
	 g42apCjdar6+TNY77+xvCAbEt3Jcnro0MIjQGHlVPoJTLBjC+RGUXqML87SZ+pCEv7FtG
	 Mhx09ijfVhu2Vcn6vNgMVKp9ztpldXWZ4b/595xMNs9NDH5qK++MGZPfNIUUkB3SPe1ki
	 lSJVVTOaA86RF0aQ9HTu4A1fiSfymiQrYrnKeubFD42nRjeC0KOZWtkAuOiJcLls73dcx
	 Ed4zJDUZ55r5gqRkmsU3cgQQTQwbQ1bospQT92h06Z7HM3tNB49BaCJqzk/kN2gWFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=Twy0t3yE3jwLUtF3s3VOEboSrIGmeMoBKw7DT5OVlepSiUufGIX1DOYshzqguFAPUw03
	 8yFf/gWXyebp5hi2oU5rCHfjUcGkqou+12a9E0tbAPqqQkL+//GUdfZm6e502M3/QGpOp
	 zfEZbwQha8C7HwcR9FwDIySBtDt4Qox+a4gYWjwN60sVn/jjEIG3cFx9wyAul5x1yb4El
	 rmNSNdX+HCR45inERLELO9+q+6xwudxLvB7lSwS0l6GeiCtwSjHbzEk9Yi2e+Km7rf6rf
	 3qimG/0XBVc7Sp9tC+x4wivqxMdoFQGg4WB1noKN8b5T8vUtXgWmFaZtdGNj6WhPsLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78353606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78353606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso560293a12.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343949; x=1797948749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=OHqBGRC20L3tSAGVauu5cS38AjtjHM6xev4XbLUTi9snRs4WLK+sv1Tjwe/rjHlOTQ
         HlknmVY18bMwJbM30hqjpD8jIr54p3jyZtnYUynj5eq6IZVse1rk9AiWUiXm+sQ+AgvC
         eyR+mZeY1+nOuklAiQ+jAiRxvmr+A85/OHOieupPdUoOLCO+IRiQJSy3eraRfBmxoMPJ
         3LNgVa+QT7j0TrkmPJb4/JJCePREWL5LwCkThTAe9WLOdCJRdBhN0jEOrfC+eOuyxZxp
         2T7ruRbffIjNLFFc4m1Wc3iMx3MnB0cQcwX9AKUn0FPCLOVY+nK4R6TAHVixnlHMzZQ3
         /33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343949; x=1797948749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=NeDNcf4I4FGDizil32ac3zlC00GSE2ovn0xCS4Qd/Eh8/M4HalO5nXMQlLri456h4G
         Dq4ce1/NBQR9IwLThgzOhKjsPoZzMxxHAIuNh4fxKOy9KmkH/70FlCyYfenTlcJffk9q
         Vr4vtrwglI8Tq8hsWyzzqe4LzC6LIq4PGtNgem4JSRq6rpD6Unv675UmDFl5OSFnPCng
         SEaGZSSb7MEhuhJa5/9oExFWhLwuXzsaB0PMuay3mnV4bsypQ+ahH0jaCtWZ9Sif2qIL
         TsQkbqxNUTLDE8LMq4yEZJeAE+ioaAk5kb4sNawsPbT975OqmtwFBj79wdEsVw3OX2uf
         KnFg==
X-Forwarded-Encrypted: i=1; AL+hErGu3xXagUppwkAr6A/lhZvXFEv2N/esNUje6eGcP/OKBFd7wsURLMndXht2A85O06VgmvkJYMqfwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzYKtBLej5x0l0Wf/BBubyHtoPFYhgcDuuj5NKBR9uXAzKBG15
	V+zXPnvORDiCtqJ95g04WvsTlYuL64xFblTE33MpQeaSW0K7cPblD6lb
X-Gm-Gg: AZFdTZcMc4gMnYRMshYX5bqZbp6/bdAbHDBgcZIySfqBiG128vhwV+5mGt8ApB15ELx
	cSOvckGqBH7h06s4ZHmbrqtoefU+WdJtzCu5n9KmgCNUavfGXXIdmgQaw+Bg+lj1V+98ulIu5a/
	cEVr0kfs8FE5jSmV2r02VesRtx0X1wy2JDWe2H9AkBOBSHBPdphFV33Z9Gem4Q0jGoiwJzChQFp
	FbbCBw8dIY6jwRm0TCQyZ3Q5ULFcpkDOZxgJSb2mVzSE240cuJcPcH/chjf9GskP5cNKpFoAlis
	ceNtvhZEI/RP3jGt6YcCO5LC+rExqh4RU630BIogB/KdQxqbb0ctGdbHHalQL+mCX4qJeUzU8QL
	7x4HkZgWCus4xQ+y4a320MGVpVr6h/Mb2/jkuOcUr4V/ZAT9wmE7DcDCqo7wN5sbdjOm0VTjEjb
	gJMu+JR0WHxbmHYBkGijhVbcJ41TFTQxrFqh0IZFWq999mK9UmiGqCIcUrhd9j6N1C0iuBxRwjc
	jnyyailORhYbNGuUhj7uw+2UwyJONkR/3nDRNkJ1Q9fqvfq6SAB8YjGd/EKZf/89USLB2NpcjY5
	wMlyu+ylbSB5LYl8mxzXXw4/wz5Pqawa6HeoN6Ivbbucysc/fbn1vMxpxCqOXBsazj61rBJUTif
	ie8g=
X-Received: by 2002:a17:90b:180d:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8e9fe1df4mr8714703a91.13.1797343948599;
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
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
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue, 15 Dec 2026 22:12:02 +0800
Message-ID: <20261215141210.617139-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
