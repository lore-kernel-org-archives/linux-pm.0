Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=MWvQpyQHFhJxB5rwgBExV5nBVzQw3fPzLB842uBsovcJCZXtz4MVkAazvLweGUEMpXDq
	 QrAkE6tfXFUBhM3Xy+2RE2VF4A6vBfYYmMCqeLnbMo/mpqwXtMO77ZZj5SVy/x3yYnN34
	 Tz4bGC0ZqJqlrrGc21JSg5+TqRc7CtA2m8jzm6lfc0LOtBpjVOG2zpgucvZZULaRt9o3i
	 bLmlJAcBJX5gjk3AWQPMhVN/T8c2HeAbPCS1hf9afGzjR9YdYXT1G9fCjXhNKwvNZ9gFl
	 NgVpAoURatZZvu+SwgiW/5i/4Ec2l3f+IZMeiKNAzMQ9XHYbDFqJZNbFdEIX0Leon7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=ql7uUi2ud2xpu6K82QvACycmzpdBcm3GzV0JeCY6dsYFIFWg5m7nlcGkI1p9epyty7Tx
	 sQnm9NbtqCrI99jHrGsHkJoMnZ0DTSQaJg3nSgHOPhk1+7NHvsxqOi2tSRC520QY5GhUD
	 NrdPywWRdJshJSgfiyNI0c2KH5zEtR6YcaLMXpeLeWdprpOkTX47SMZSbQ/MTGYX+y0NS
	 us64OtIY716GvDtHS1Xg5Y58EuK29LlVJsI3d0Zj+jf3IXrLvdrpPlWBFZs2N01ambtyB
	 KACu91FwwaWbEk/OmcHzEQltFQaOoT3nubFQEels+dm1TJu7d+lUWfaF+PZMsdlNqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C16606A691
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C16606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so100039655e9.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=wXsCR/yRDTENuEhNWdypb1VpOmJv1ADY4YxIw9E4PtvtFHVHaBppDBLUJSCMVwkmzu
         79/kX2lqT5XS7ZPtsmAsnLSSE/8yTS0tYVMHfi9F7E1wgpKOo41qaNCFBS8NwA5vPULv
         XsTqy+RfcdpE8Bv6vICgUkJCgR1B10a/YsvlgbIjNcY8rWZnEWuI4/2ro4aa65TLL3xc
         y89OYquVxmDseBGaM3AAqziQeUTpOfV8Wmx+EqKiG1D/GgxxB+1IvXmskIPDnS/TBPPl
         icCuiYW+QqPPyNlsLZ4ReJh7TPoGmjowIwIGukicdFgNkCdaL+mWCbwUU1hezirRVAah
         zCCQ==
X-Forwarded-Encrypted: i=1; AL+hErEpCPxfJnCFvyq0uZRV759pyF137LRFW/AePphdWJYL8qmDmPWqQXhxZx7vhP5ZhxUbLnEW08Dmdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Js9TsDks9uyefpv5fypGKLlOfSPSKxldhbeEeQ0M7F3RJGuTo
	nXpu1phj2ben0GIY7UD4XAlwi0llLUTUd/UVTEd3Yu0P4C+c09sSMRJS
X-Gm-Gg: AZFdTZf4NcvEVD0UKU05ut5n/yRlxKzzIEuBmjLRABpLx4gf3z+AkHQVtdB5ERlB1Mm
	9FgysYvGAnCwV6Ml7vQhPgVPItwVA9quS7aoT/7JHT2ptICWgF2YQNH1O7jFJyFoEUj5FwfFm9t
	ie30kBXpLGx7txlGM9kvZuXAtyI2AG8Gyu7+Rpqa0A7rV5LZXAENOybk7GvO4lRYM+CX1Q+qOY+
	x7T3+WDsOt0ktIor2E5V+KkVPIdOIzT1YSU7IFOpWmsXEP91qMumQMwfYBNmDvRvMGguzMCY9PB
	vsc7GDV3ecVNfj4JZ15YY6f21rf7V71kG27k28tRixUfHl2tJHVsBHc1kx9pViBRxLSimX4B2Kg
	ZI5jXF2fO3FItBFCHAkCDhoRLFNGHRXaQApoKcJf0+9g8I+WtpeMCxL1oKsmwCjOBZXuaDtK79Q
	weFtiVNNGsq3rTca4UH07iXz/iyUNOMCYnrRh/yZft5ojqpSStNIxCQBaJ2BsXsEn0ds7LLCeyA
	Do0z9hgUSOswU8K16pYDkCTc7dvmhpXILl3pQYTNSHy/yyfMfJTMevSkG3wiisQWzDjD5mwOiVd
	SU44jC7I2OhNIxPDIPXN84vcsZVy3DkZvmqIqw==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

