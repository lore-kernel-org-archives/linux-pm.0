Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=asbMwcaBCbHYoKJbIwsJs8l5fdv//FtYnNWpgd5nORaKEm84kAcTvd4XyQqppsHteYTU
	 J21imqQ0eTP+IpUWvozqVl1/z075w5bkOXTQH//LXwTJP49TqkzoVZK7awQJ0R72ud7sW
	 NbVUbuvASm/DQ9PDG3fieNrqt2eqq8BPhVpAt2rS9v3OxZl3fkZyjGlvXTdEyA1Q7G3vC
	 2yEBFXeo76Y3la0pPTT4YCjzmip5RK7GHu3Cl3ugYgcCl21KlercF4aNRLfD1rU9Sel8e
	 8tiBukMG380pIv+o6fvohPEbBqUPsi+3hvuktSPgkcBE9VWJkKHpY19G0vfYV3hfL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=fCu9wDxtG0UrjxDWb25QqwBYsxTaLU829CotYqZIRpS1CLrMTS3ARbR7iNqYHXNtPJON
	 /qcOy46Dp8YlOoXlwA3ZsOdOfx7jI8Q16XC4pnrk7v3eWHOmav2xlYsOcFzHiVOCK4BUZ
	 d2PF+Eev7Xy/Q/UZ4daov9CkuYZtf0QAiidGZ2jf/antgTrdrhjSBzRs/gzIEUGuDq7zA
	 nsxmUYmdH8hzpyNGVpMZ1U8dawcX7gP+Mi6iBGq/GlegbSieSMEJHu/TDjRKAQp9I4b1k
	 8UwkgsyfzBhWw2XNJMsyDqB6f7/sXwAfyZBy+GMp8qwLGu4CttT2uS5BHcmnnUW7M0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1A4606A329
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9299540f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=f6QtYijZZIC1pDn++xZnbe5e+zu74jm9cA5zjYBtFVfIDImimTH13bKZWQj9mijuQP
         lBYJGCe4Z4h9/X/CqKWeOkKEQ6eQJvX3vpgZ31qeyDWKD2qECDQ8jcMf1vbD9BcdwHsY
         9wPkOnSHxoBBo/ldFl1OetyfDBF0Lo5jLrpvB+KmKSU6DPVZCldLt9eKHq9YmrGVts/7
         v823y416aAGBVrh/B939SeZiQHcEsAOrttdTTgNYlTJdmlXVF+Jp6jCHh/NAC235M7LA
         ZeFKhOkEakK7W8MTKRWqWZOh9BoUR4V3FjQw3K95H223vfjKiufMO4nbJIxGeJBYWRRr
         L3FQ==
X-Forwarded-Encrypted: i=1; AL+hErFjmX2GHOeGNawH4ujJ/5q4fNCKK6ls+ZrNyL4bwRQqRjJoq/r27Kb1clDeC858pvbEGghN2gXOlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8BOcagACXu69UFpLRFTBwqKmqx7N+PeOOLCkiQZUpJgRLKR/yV
	m4ckgsm66lSZTfVkIQJqahKKJ3qmbTdvKnEUV1821fFRR+mve9uibDBrAlLLetjkLUM=
X-Gm-Gg: AZFdTZfCXIbaClpNafw9czoC1IN/cYHlNLVCr3n0LVp48CA5anRVXJxCuj1EuW0n8uD
	sq6FbWgyWX1K8uf4g7a7IkRp8d32gW7cnfBG4TV/c8u2T1zQ948fxKo2GnqE+hzgIZADSu8FSxw
	Bk7SCNiaYzDgMefpGkus4s4LtGBBQKtrBTegS4IRKG7yGdT1cWemr8eN4uhphIU7lJzSuLlnicG
	cq0iwEmBxcv34SNuIN19e+M6sNsWwJNMMqeOmamkBiJdO5hkpKj04nHVzo1iDDcdOwbQNyuOVqC
	bbIIW+F+GgA7A3waGh+gboOME5kiOMIpTx88aPZ6Ne6Xi821hSAM/AvH+BxOShGBmjCzbNcDRxN
	kYyTG3aD9xSOdlA9fV1c9fo7DTer8vr4vH7c9bYn+f7Av4M6J3wVvcYYa9RGvryqH/vJH76uEk9
	7che3oV6KRnnkPUmLIxNK2Py2iKvUNDcmJWbt4WuOhT1Y0ETjFZ1J3eDIMi2X1R2yRP7i46dtrc
	Tm3+PbcmI/D8x2NziX7PPoqYFjpCNOjDBMHBqmsEahdjYTl9a+ifF7M1UulZyVlRkxXDfaxDMwC
	TjB7zjZzSzTsvDhiQUIaPEHtBZiJw0BhhhPmAA==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

