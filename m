Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057898;
	b=y3A4q5a/rHK/xv1QV3wchArOxzFkpFhj5Odnw2/05p/mPC6WeqNBTcphDoWxkjKPQ7s3
	 0ASpCn1pJRS52QfdIS7SjlKNduZgp18I08j8OrvYwoyruZYwvw81elfmvwmM81Uy+/PE3
	 xKGEVPWVBegsLr+OkKOmYkIPuEzPFsZfPE1y+SnF+AA1+NBzKcg+CNhm5oX3v/ZgxQkch
	 8j/pNVMlXo0uEkpBhqtYlMyB5ahYdW9WGeAOBJxzzuZo1sR1jYuvDjUVZQ2HBcc/53Eey
	 Oz4KkZE7qTkv3OdQBe9TslVAMQxfcMFlbEZuIZ/C4amxK2ttyHroj8d1TcHxpxhYwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=mARFGmEHlSsIgvtYaCpEHJaVe+sp7jkWeEDzWE4llcPnK2IOoxl5WWccLp6yeUIxI3xq
	 nNosnS4LAfIN70uj8NcrpLqFCXOmve7WbqFqY0+2F8C1qjIxwoRUYVc053Gm9fj2EsUXT
	 ENW/C4xkFyB7ZOCFyi3xqA5t+Yqf6vr5UYB5EqdkOZJ5trg/GAMt9fjigl3h46RYlwGfR
	 aPpJevRbfS5BNGs4hQ0Dk/bKA96c8w+4WsxupZtRBOesxsnq8AoqDrzWSrWWz7440UxLa
	 uei7G5iaP4Ev0aE+bUEDZlqztPV8/gxkT1EK6BgXKY7n1TvTVXl1+CKL54e1T8MPe/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF4606A338
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DF4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18024735e9.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057897; x=1798662697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=feQa3cg24nt56oZCGtC8s3Snw1mT5PrUuA9QZvpnGbyEdiQw4HrR/o/UB/cEJuIkqS
         C40BUX+gmMuV10nB+PzFqvyAZKuj8vGOMI2b4aWqaq2htdY10qA4+aqfelj3JxZxM+/b
         oB5nBZBsAf802D2bdejEe11chrO89sQXJVYtbRHfjv3WG+4XJR0ppn4vyLtumy0ChwFs
         pQLd1zshITPv7CPedI8COexvT2RbaYXWRXEdbYDHLkXYP9W/6tYwtHIutw9xWPq/mY4B
         2y+6A5q1nbHRBt3YvzGfCOF4cAAgsJdwgM4dc90jy0pKOVS+BfevJQqSHncOxNr2aLNv
         U2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057897; x=1798662697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=tu9Z8rrf7iQcw4RoW9J/jdbHdi606eKJ5epyIpm9Otw2gKanCQZQOeGQ9b4QphwkG5
         4giaR3pLT87oRfYNS5xXbIIk8kVUz/m/95wOw8v0aWJbNRyU+XfhJR0L0v5ApZ6lF2CP
         cnuLcIgqDaHm7pzF6e0Zf8IjOrYkWwWUw7tkb8pbQFasHAN+UsUQIycTZSuHYDGlazBb
         R4hzu4HSnjB3CAM559t5FDyDeFLAVYfnlGHLUWug6bU6UBxjfXBakFWYT7LmK1jSY8cH
         mj96SreD/VrbEd8t1/2FiJ6uqESVhnjiBMvhdil8wYBXz/hecBWUvPBiFyemVCd8wCMF
         cioA==
X-Forwarded-Encrypted: i=1; AL+hErF38EJ0GotNG5awnfGxLe+08/RoxqSMzxEOfnGCJQjd7oKROkX3Tu5XIJLw5n01395lfNt5x3PU+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/QQW9Knov/qu6NUl9Hv5w4FkJ1mVC2HsEmoOshnj7rSe2pd7V
	uSQ0K/XDh+T91mVXno2K4V5e/IfNg9/xf2I+wv8VmfG+nyXoLHJ/H7dk
X-Gm-Gg: AZFdTZcO1bHgrFpm4rpDjjdNIHxWIQzAmJ3CXydlUVsxQf5JlSf/m3GbCdkPWqjcKcK
	VH4oD7n+k0xknqgDOzQBG9auv5JoGVjjvmDaUrGddN1R5OU2iLKPNbX0Rh1gQC3AegoUXUI/3fS
	KUXkYg2+rjbue21LQjskZOR58slcDvapbkkPFiYaWxX4ai+ZFXarsfV7HjVvTd2jorYMcnMuH00
	R9MbfX8+3Dzyh50Eo8oSNoZ/scXw2QGOCL+uz4Bui9fkE+fuZG4v8A/JAX6XZgZQmz24IiuQXRy
	Cf/QMznoC78QghNV9bsE5vWKSu1k7qVVlpihzj9mq/hzSFqBLWGS8A5TFuKLsgHLDO4bqLGEnO7
	HAU/0RYzDsI9oYqION30rA33FMPXNPRHTofAgAGmHTkT9bxZpSTJFTnlxdUQUGDXR82VyFi8Cb0
	ZRB23H/I+2mLll2JNtv715GAvNt4NctLLcCziiXhqyluQCenGpQR2GkP9wgsDj2pSwT4j8Ua9Qb
	BbxCDet1DEwsbeQg3KKig6XaW0lttII0d3rM7BTgvW2y4AfebobSazEz/mz9YKJEQwb0yjDka2O
	TVie1yeTgaOWUSRDk00I7Aol/nM+7Yp40j9BT5F7tlT1w/js7B48GsTzZ0AXF3BlXW4pkJ6C34f
	CobMZJlIJye0WOv5RTXRTP4s6AjWtuhEkYrjnsqwTVKxklMjNQI4WiNb7MToDtAY8aw9x5Gci+s
	Mu0JFkt/2I7K3UVURx7fZUXEoE+nbFFMVxI4o6jpZAVF2imK1ROr0Y/F9XSrzr8zUgnEc6cLy5i
	Dpq
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr114342355e9.15.1798057896831;
        Wed, 23 Dec 2026 12:31:36 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:35 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Wed, 23 Dec 2026 21:29:57 +0100
Message-ID: <20261223203117.1652562-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

