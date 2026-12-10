Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914823;
	b=IhzaPmLFp/nOxvRDou0UnlsnK7M9oVverjX3Q4oBySDsTvXxVCT20gCGudcG4OV/377L
	 ImKNYjsP9Khlk3kv4kAzyPvLS2KcsPn/UUB/nokvhuXcZqkJfF4UWHCzkQhwGwCBgTQGP
	 ir1wcDzLkE9ccU80VJ4z61OdZooDlfq20o3edBufwJkJZkXOquvYkWtF9a+bVtFQH+fxl
	 b1X5Myn4pK3lKebm3IYJV3te1XTjB3l6xpj0mEtjghDN8alAkFkbbLHTwQsBB9OUzEgO3
	 gqyuhxmHZZFnBS1Uv4ARFTu1esG1JQ71IiRxk/N7hj5eGJ+eRwOfX2BAyLr8geJpbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
	b=RQDMNBOWOa+kiF5yb3/pjVe0cg6q8yTwibhgH8iPI/Qt10qPXJLkHkpeOGgMw5f+Mixa
	 QjxK37K1yz3mvsDpcWKg0DGdP4CBzeGUVtI+rT2Ovh4mZiXUGNAP+wmRojDnNl0woHlvx
	 JQdjx74n1zptUkXyfAbfShYPrElF1fEylZPd/PcslcKFeLvDMHMckMzOjSI0WByWtKDSG
	 s7cqYKYYijFr3W+bIB734F4RwRe43uYPAFGuVu2f5cJFokLR1zr8R2OapOdTfN4ugyV55
	 eQYOJxsltmsRAUMi5d1CoRut/kIhNKFYCFRxensF6ObM9IS6JhvGau4JJRU1WTbwRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB3E60A381B
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB3E60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso366019a91.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914822; x=1797519622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=S88CSSkUvOvCx7yCnu9wy0pVW607G3crbLlOoi9MeuC2Pp1i7ecxXkvjwSMW91zUvQ
         /VciLfvyqs/ftzk5WWWLfIqMzCH1sJEYERJNaZLlzdv70KptD8pfIGLrFCVnTBWG7Qtm
         b2DxLwvawtYKWqorkSDx7NcLs2TFcVqG6Rd7pFXGfM1wZzC3JERDjfeqtu2Lxhm7qPZM
         Eqy6Qlfe9rK75TkRY2zIy43hJVU0xOgnA6bHOpOAVF+AJEVjZ1NL2PJRm0VGkH489bYL
         KkInS4NrKHs/c3+u+e80CKq40VJ624/sqClzXElijZ7qj9TudZoiGYW0wrQfvXlAiYad
         zL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914822; x=1797519622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=zbBzDKhKLUSFE3eJfZTxLOv/ZqPBTSr9Dac1aHX1xEFa22LNXgjJhQKJljxasgy8Um
         Ez8Jbivn3IS70Iblfse+RaapTQfHxi8lsntT18C1v8cuRi+f0zM3xSJrlVY+D12wKsb0
         tauH0K1Eg/3GP0/c6FRJAo2CdNZsL6f61P9g0Fogqb/pytw79THuLs/HNqiLpO4Yy4rg
         4a9tqxT73VnhQPneCRBebYKHq46sHYVnXzPmg7L0y+nuo8ICjWm+dhnLKKPteVXXkpS9
         Kh7NX75cuc04XXkC8MjmNbVWBsF/Sh25eydkiZF0/TTVZzTgOuEvsZ4VQvyztTaxrvSc
         mIwQ==
X-Forwarded-Encrypted: i=1; AL+hErEp6+k4lGPhS17zcgJDGdSs8RzXSHK0G8OqsuZNpssnIL5a4tg0YExRrVqiW4IAT+KPM7tAjYdw1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+I4Rs5/8B/rt86rVMHKL0iA85IXYvNKYs/fxYXeK0Sddo9M1V
	gg+4mKckBVirMJIEfO8mvduGE3eBq4zYvIX5yQLIZ1bHa/la84FL/XqN
X-Gm-Gg: AZFdTZcHx2jb4nWTCUvyFq+HNEEWfVjfFEXdPm8Yq/9K8SY61NGCNAM+U09t95o6hux
	pLoSWxyASJJfqarTlJyz1EqOzh+uZOREq8pkk9Qml4KfMpbo9CnvIqzLJSSAV0ShmMscgxFk+qw
	f+iN6yNIoo86Ra4jJe66p0o2X+cCBlXZZJodFwbeuoH5SFXh5KPf3m2PT8qQYcBvbMlh/lUpy3i
	RxN4TfuucG1BOgFWZ14zppjE+R42OQDx03JeNOxMWlfvHJH45Iy36LCLBMkeiJQKhdGhH4KXO8O
	5VKHf5KaRWhMmtaqLQleL4iVDdwgzSdbdJ9T0Kv9CNMGwAYpxEiIc5IH1x6cBy4UUUtDknwk/ya
	san5QLubnT6T3g7FIw8c9K0xeVQ90WnhCzdD9frsoi/SrI6Axd9Ub8nHHkcZiz1IuLaN3QveNK1
	4KKvUahuICFk+Ip0cBnTT2OudVYDEnJJoDpjEt1SIx/Ztg7rAkp2sCykZX+I92gWuhjjod3i6JA
	sBHQqqubm7sTQg/5TCwZNC+vrgs8b0qHuML9Pu4nYc79rP68K5yZnPp+3YRp+iS4Qw3TWYtkc7M
	1B5v4TU1nGMit81ugm91wKuA8nIxlzuTfnTHzqn1UvZ0JHrf5DBSc3mQ8Jbj6rqfGqVdhJdvdUe
	aGCR5wSV/NYrUjTatZ3nVkQfi/AVp8CafpeFQybnI
X-Received: by 2002:a17:90b:2d4f:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b86f73e64dmr6988424a91.45.1796914821610;
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Thu, 10 Dec 2026 22:59:56 +0800
Message-ID: <20261210150003.853955-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
