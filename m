Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967123;
	b=EbQsJTRyNI7S+ZzgRecjawwo1iEnWYf5s1Xesl7AdZ4g6sTdLm44BbIhug7ESDoVifQt
	 VFtWSV8co8d7OB7sICQJexR6Gk1Gwj59XvKSQSU7LmQyVweD+fl4UnjFiM1uJY5GKYq3A
	 luqG3J7jOfUGXRMeIeo15U9EB3LCkB88PPxyOEDABWbh8U+VREuOtEjwZah3xQLr65Fm4
	 NU9A7pg6rjIzQz7OyazPHoZgA8z6GHp/Xqd+KnOO5YlpQLSCnkcKMDJCVDhN+UPqcE1Ix
	 ZeAPFPhfBicCX0j+hA68CYojpN/I9BiuCtRVPlgZ2BMDqd6u9H7SlmF7G+UhmtWjySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=lQFUBAQoEk5Yz4xPU/QJk8QDAKgK/sOpe9HbMiGStmh0RmvqiLw9UxXr4bneCSFVM3R1
	 rgZYtx7yAXTQrkBHVcO/rq6O68Pxh5EvSogkxqtEOjP4H0EVwQ0l0qfIaoejWq3nlKONj
	 M7CD3eO5j3toTpeAnAI5Gy2vUjyNgTlub47D7Do27ieMX4DcfIVSVnD/4Fwf9+hBTwJ+U
	 UF+hKsSS1wBZQyEXU1iRV76wlGOS/wTeNWp/Br28HP60vtv+oTgF6n8uR8FcfSuiYbBSh
	 z3/4Y0u4xXutQHBEtqvSz0OMgP0RWcGVVB7yBYF13wCji3lfJP45UHOOJtptd67Q2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0833960A2603
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0833960A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so653482f8f.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967121; x=1798571921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=pydKeXYynRvqURXt/U8GQUfKHwby984B/jUX1iMGAnYUC5h7QFRSJ2oyUuA0xxmx0t
         jBAGPMe7O4bDWEldYTM/WQyvFDgIaYBC5ebWzUu1mgCPKXZg9R3V9rUMDINv1vTWtGQl
         CicD5GdhBbTK1ug4BMzRPv4tECdSu2Vak158aRtIDFSLo2rlCplm46b41vsFyfiBDN3E
         9aSEtvUg1+++EXNjKZLmI6ZaUByeR1tCl/1QxuNldz6jWcGmtVbPkg0Jg6FXoTBj/EFi
         Wulm5l4KB9UC8I/mw4Mwwe5mKUnsXF46HOuY3diJb5wN6GcaB8ajvWTWs8fOKHPfJeVP
         h7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967121; x=1798571921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=igd7oQAI1ka9/Lnzfx9QzXdvN2pJAIZcePA01CPyyJQE/T1WqOPtIzAYqhuXY+h6Kr
         0wY865OdiwOmJpLWkbNebMlPY7bI94E/e5f4uQbf4Z7DKVvTj/4VGn7qdT3CPBQhHSPR
         IHQz4p0hCMQZAwi8roFRsx/vERi3fhesXN7SvL4Q6rPrE19rQS+zMn2PzCzmE7mjZdFz
         vwNCPqSEXoTq7JPzByTkwHMs6SQPEf6hlAXOtPjH+0Wnb/tWLNFcEA3H0THNFuUSVjBi
         ALg3Sgm7KTpA9zWtVS5LNDfaNUHCyL3I0zVfPx5k0hRpNE7c+LFto2exEg7KAyIhU/G/
         UUxw==
X-Forwarded-Encrypted: i=1; AL+hErF4p5ALt2lQSmDP0XlsXtGoKyJ+SjwQ3CL1CO6DXYfyuTrq2fimPucAEpCUBDkpqRppUdOtIS0/ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD8DMhJw9diQV52xicZXWE5DUH4Zm6FVD7xEaC7NlDhrHYNzWb
	LYg5BEX8aNKJVaPRQUQgxhPWmJ66Jk0Y43WbTNct8lioEN2llsBcdjX3
X-Gm-Gg: AZFdTZfHRa8U1xj0RnfXZNEQoE22yzFQ2YPBTQGIofLIicDEX1oPBCkq81WkIxTf99n
	baCgHlA9IDHjLHtckTTsIkWqbjUzNU2LG4VrraozheHIEFiLcV8kZI2TkSx3qVnm0liqXbF+A/N
	j8K/U0CePkWSE9Tn2OrcpXy8pI69bsUPE2cc3V8TKsboSn6ARtKovkpNZy01kwhD+9KyobdGyMH
	PHsfIO8sRe8L4rlWr+FszyrPHcgRF0ZE4e6/cOos6WuCnLuV9ujWXN4tNvmfc0gIOyRU7nJHaCI
	6V1uJjpL8Zxyha90lixyF0gtSlXwwFbPNWc2b3H4ml+dPk07UgoRwV9Kq1C3Os8yIe0nwed4kC1
	8lHaOz3mZq9zWky7x8z1JLUN2UTCcNcoxTqDDzSNRh5Dro9pho/KqlmnPEsBuDErrknYGFpTu/d
	vi/YGjCn7NdRvAM6teL1oK3ZHPOX7PLnrRKtKXVmRsILy4zKiPznWeY7u41uH25NeHowJheVzu6
	6xHH725JpfhwqjxgQizyBeUkkwXwpbPewnau7lJUm0UOyjakixZd5YmMK/dJ0oY/wIePOMxHMrS
	sqHotLVuw5VPacTP9KH2x9mcLUbMMN3+a0260M04Nmb+5GcL34XbDu3s36BaljvUabUcfKS9Wmv
	M2Z6hqgNnTSZMdq9X+uo1JqoI/LAdQ7VelN3WwUZjEfgTJbORbftZnLdBALNniK12g7KVDOJGt4
	niO5ZHbuWIc7IYbQ71RQ15dMv14VG+16wkF5+TRw6VQzyEfJSvkgFZe91nffLV/83uTOVGP1b45
	g==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr5416122f8f.3.1797967121392;
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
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
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 5/6] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue, 22 Dec 2026 20:17:08 +0100
Message-ID: <20261222191825.1086039-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

