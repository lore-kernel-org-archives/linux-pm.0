Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160955;
	b=y0EslCLGO3Lvl86yeY9GJlLrBN0MyAVr9pA1HfqdXxpiiUT9OduIMED9YGUIyNIf7KrO
	 DWEHQt69MttiX2EM2WBVzYokjl/BOiKztapyFf6lST5nu8PDoYL5KMMy1W2S2i0s2kfBs
	 znC13jnc99hyqRl5t2LhShJKI2YI5urdT3O0xPt0jLCcP+wFs4RwufKXsLv9XeTjU/0ZD
	 lChKcW7E55WDxVlzDeO1ZtdhzVIwDqQA4NZLlK5Uzc/GnqLg+iUUlGy7SrViaH+hOnToN
	 YugoynQcpy9/RrOBX1+elfhQHkFkonMaRFzXfemZoD+QOvc7tBGKNjnEztwms+Xq0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
	b=GjFCZ5GliY3L1/rTOAzv9tYmt8zKqaM/gHLi8QH0gKWD5fDM9eRQbj3Uqb1+3OS2sMql
	 ptoc/+uA3ztThRDgnDgxsQ4Z9kriE1Gfon8lQpWeDp7ZwvsYnSjucLxokDYc3tdnTWHzd
	 qPvlEohMoYoRIucHmTG4TcS8v5AdQesIDceFVbT9rzpbswyJa/Kjnasz+7totAapRnVlV
	 t/ez/pw03bcdNAxG/v9cgB8Dggu4Xab1RqANeJ+Mx5TJmOQZoQqa2BAos67bKRc5n8ftT
	 XDENNO4/i0Q5JnBoX5/omHR17VIZqzOPoOCvA+7eoM0SDfnRPijotlnoLeN+cwHARrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E8606A690
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00E8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so126889645e9.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160953; x=1796765753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=KojLhEk5+n4osQjTJiUepPg3kheT7KHo4j9t7I9bvC3YGVA0d7fJQPZmnWxoXMgVXV
         Y52bXEDNpH73biC+lCQrbMtubexeYcEOUxns/Ut3ywlDBf/DxTf/aY2wTEUt+vBb1bd5
         qQd9bU0l9ecv41peNd/be8nLwoIn1SSPhIF7NpXQstrT1gGxeaO4ZuQN6g5eESxk+xDl
         5RxwAcjYc1hbWZl/jePTlc0gGY15ivrFX56mi5XETNRopHgSoX/DNANwtOIL8R946BM8
         PmqM2Bzw4h+g1R0tIoAFCNRmUJ87idqtNfgZKQcWhAgIphwNPong0l1c8pMoyREYBS7K
         2jPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160953; x=1796765753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=rlldKZWC48fS73iHLLPCzDt3wkcmzT03pRggiqUEVNdifgaNNJzer/lId5Nd6ppPeU
         ghQPwcaS8d6QFpL5OsiAQ8gC/WGE04GNyT/NSDOBrDMvHsyx5eQLz1fcicGoj9nIY2P+
         UeHB9Tvzx1OWNtOBDOqafHY9t/4HIe+AbHIIkw8nIsSqYr2B5nyKfKc/7/pUMm7uiXeX
         Zv1gdMZq0r3mdSHgtkXtd7T4AA2Fpk2Csx0DEp9DLOTbcm5UsAn6aKuuPrPZXE+7BWst
         CSrWaXCn59LkK7kCXNTmbeOKUVlPZlkPVCWDQmUelMsvw0okdnwxy2jEWHM/fjUNmNel
         oqvw==
X-Forwarded-Encrypted: i=1; AL+hErGbjb5sInF4KQgHK62CqNgxf65yqzsYWRVYbLKoA9C/Ic+7Jqx3VCrhIFVS7diXO/BKtpMEe/xpXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TG4XuQEKz8sxEkoCWLYzVWUhIZ0LfNGWs7egJOKQ45Cfv0tW3
	H+hC4ujMAECLLRTEQaN9FbnZ5765PLtDGwG492xGfUmB3gmAqMY+0XFE
X-Gm-Gg: AZFdTZfxtAv33Eh15m4oJWHhJmQa0xrSJkjRLfI7DSdzKOQ0LAi+TT1qm/PN+egkiyT
	07YnnjfNjrKx2Rjno2+ZrNM9XkcoOkArThPc/DJlyH2i8rPExc0RiYbl+fAAm8Q3HF3XP4nCect
	x+xNMSAGWp7AY4Ck1f3RUf/z6XbweieAtsv0qrbmVCbtryrFpuzw0ooBFX7XxJK7hSIv+53U5w1
	oNEN/YC3gDHVqdBgI3JflD/8Bt701qW+cqxQ4q+bj9O7bPrmrLbzxPFbv30RyblmVITsgnAMzIq
	0RYbvklP2wbVy5WawVLgnHgv7jaud9yVSz/dMDLoZN7c0DTO06IEGIC6i09BQCzpTlkV9c9+JZn
	37ZkTC0ea/zg9TESLhSocxCfQlFJtgKS33mXfgEjcy0tveq0oDtvft21nwuHMd8P0KqYxycnIOb
	8819dP8Jxra9b7PZWxX+fNGTlBZEl8tzN3lYmnMe5wBYNzZD4PMNbNz6JylbcvxO6ATgjWzf9Jb
	PXRsUvHhFwPIVwVL+ACyXajI6znXoCku0CxZ5h0YqIIgStRyt5JsZFxHJof5ANjrY9PNNoOuD0l
	SMlllkiHJ5SdyknbOtGwOoF2XYEGc9XrNOBWXjtl2q8OueLVdsmPP0jzFduWXfw8DBksLiEMjaN
	eiU3+9RDBFfRJFJ+ooewFv2E2lv3PBnwe11+Y9Gq51IqWL/7eOsdDZe24Ek1N/BDnsigniF8Mv2
	zbEQYt4sPte9tpvOl08a+UJJ9upWgvZTmg
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr826086155e9.24.1796160953322;
        Tue, 01 Dec 2026 13:35:53 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 7/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue,  1 Dec 2026 22:34:20 +0100
Message-ID: <20261201213534.343361-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
index 5aa1ba130e97..5727a7263eb1 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -6,6 +6,7 @@
 
 #include "ipq8074.dtsi"
 #include "ipq8074-ess.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

