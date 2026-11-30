Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046389;
	b=IhQgaR5Ws3OQcdBBOm2BBavMk88H/eNsznGL/AnqOxQoZzPfC84Po+j05+VmZIMz5Yiy
	 7FDjZBvJoDFksVVosz+/gEbncWNfKXduxZ3C0cfPeaIAswqTEIdgI5bXG5cqgj9Z43vk0
	 w0LlY/75WpIqz3cJMA037r2hAp+wx5beOJuHgN0DdvK0G8lb6LxQTApU11YkPtWC2T8Pf
	 F0+y+xNuDWFtAUE5Wbty+IMw2av+MOvsTWYEtsq0WQRDAU1BHzC1ygYBTnoH8YpRJBCeL
	 8shlWVF08xRji2Zjl/L68nflsTGlGS9hYD19EPhZYE/WlRPcbJ2eHOMJMapNWtlf+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=2Jrt3ttwy64GpEfg6nl5T0GuEi5zA/8i/UEm3xftjiwhI3JuJaYBysXkKsf/j3JSvskK
	 So2DWz22iK2665FonprIh0yvPT7wdEBXeek+YC/BuAD2OQNvPGaPU4i+uon500oYPvbJ/
	 FEYgaov6mnrIvxl9AMP7I5pJ3zKpNeCucTLxCg+RAccnuNcJ2Y3aGeyl8QTmVw0dfvQ/Z
	 CTeOph+oaFL0z2+ZWesfR+pLPcOxxHrNnZlw5sDUjv51vIbiwp+bLlY9mjNHbwoBMZtpi
	 sz3d1VFfVPcXCFoRNz+QaE5KnGPI7XxaP/0cogYzo2BbyufHqC+goAGXyYb1Pp3FEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D7E606A329
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so110971805e9.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=2UtsuSnhBg5bDeLo+EaiMyG5EgaBffDfgwO5dVUGF0w56c+6D9ZuVpPBnoW4XAbSZ0
         Vt27soJmAzAayDM3uxWe2wWnloVPae1o0/59Gk3BJAmuWajN3Gu7w0OnCNAyk0ftH6AT
         YU5GH4Y6dsFsacvwsn6MkeYNY2eBG8z0kkPaCJ1UFQevhjTg+A1AOKbA2g1jKMlXiIX1
         JDxSGmfAwi9BQWwDYyRkRgsJH9OT1Tjhm/brZ4dIhJ3e0daDnm11Is4gUfQLVy0Enq/w
         sGr/anTPjLlRnqYuzrJXcO4rTE2BhmiCGfzE/fZLFMYe20Q0QvgOrBt0Sd+ozN3DnfR6
         NR9w==
X-Forwarded-Encrypted: i=1; AL+hErHUWcZcaX/wo7n/tUXq+cq8LVzKBkijrWD/bn1tB6+qvX4sSiBY0EY1yC4hNmQuA/MrIyvzDzGRTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+cym6iU/VnmmDlTbOhbhvj7qWysf5glYdoBsbb2/Zb33OTWRE0
	u9M19lVWar8VGPvVHanxV1TyMLr3nJyjfVFTwuCxRsYuvjvz7v0WDuDn
X-Gm-Gg: AZFdTZejIIwlET7xv8fuG21oIYWlygnzwbUyBD49bmKaBzLFpNGYeUg6SkJbhl+9fTv
	2NDDIVuWTrIVtpq+4Qqd/pA33VXtLhPU5U3MVoW3F+ZbYa8llhkCk51U0QiGFmgF2Zo4WXqLXrS
	+t4+0hZlNxqT8pHEKjCiX/KbjMbm7BrBSFPBmk4GPJZ8OqtgxsdyILiFbNSehj+lR/Rze5PDYmq
	h6W4znMLQuL++KBv9AynBsAltpS142zZDyYDyt8S+Y+sgOm2wHkn+pacaqBKntiiOuNMQA141Tr
	6FUSQy+cRpYCA5Kd/flYW9TJmCOJf0t1Kn1tKlvE9tRLwuEikZvU0RI9nbbucEj/igYNVJmnfB2
	J4fXJMdqdjoBw+sORYE4D4zO+82eDloibFCVMLJ8W3NfgkDegFr4a9lTy+RQRpcIvynWtYWn57U
	ZGYS39PfGATfxBb65v/Ig+TYZoSMBp4Hi3vstwA+3D72IX2xUJcHLieZ+bJtWZWpJxVtjj6x218
	n4Kz6RM6EMnTCIQ9v2Jp882NWYLV5o7OkOnGw4whmqDhieU3QbtHswYMJHh0//g1M91wUvk56bS
	w9sRMAaeSLiz4Lpp412kB4UA6SKcvhN43TZXJg==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

