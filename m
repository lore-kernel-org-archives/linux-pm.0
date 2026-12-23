Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018313;
	b=Kr0p6oxqirGZoSbjA2wzE2nc+hHpc60bMv9eKVWbYbNADf7kL/brek6RuXbHNCz1vJHe
	 RQXx6EJakwRGlY6hJh2OPz/jKd2Tcq9/OxHtYF80iuG5b0PrqN76jmpOAoHstY7/ucxKH
	 aLQS6ihZNZghnWPfBF8WiHOQOrvfrzGQSKVKAKpBauw3V+s0E3sdNjaqj0B8BTfXYdxrm
	 ZqDd+00b166A4/P91LvIE2tB36447IDcBEmBQbQTkIvtkjOQqGoidFDv1DHk0NDuNP9qa
	 SF42qvmI9TtngjmvXm3cXJmaFFa39/wbgRpu+kxvKPtnL9pM88wSLivVFL2j9QYgLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=pSpaTe2xsZNCBDegHrg7P5WgnCHLnsaRSnCkEXt8B+ZzcYstq0644ubJzTU+LveC0kPw
	 YVtKa/ai+aXcgv20nKSRpdFEYSKMpnEJHXh0e8Mo/Fpky9x8sm/bCztU0ORhN/aT+il0E
	 qVNI7+N4KZLNpYMtKLNW0IItVD5WRJCLg4VU7DcoNj0kAjUmhFt10KmqLUxewvkUOkV8J
	 shupRZQ4u4183+kg4fiyFXTtqfy19rBT/6obtzG11ri4YguIRcsRs18HGgqFEnM4muFPc
	 5SGRI8V6vyde3OzeSE/jbeq4eIyS+D3Yc5DS4wjx9nUiffQOsfnJ+uWjD3sXJZue3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6E6606A683
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6E6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so11327935e9.3
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018311; x=1798623111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=If0thVIe/xHGlZSe0c3KdA9QABRmKDjN82qP2ylcZGAzZ608JRMP4fvkANWpStyyC/
         qkBkXJTvpzz0GTz0ZqG1oLz91hdtaf31nOyAOFpfcVFHrocyVLDbd46C1KvLUf7tdofT
         ptG1Cfa3QbNOEKAQ+IaZNoDfpNOtwPKGy9fGdG5PS4JwPsvkXQ7GcC/yO6TqePDUicD9
         H2akMjVI8WGU5piCFV+UAARXP0rnPRmoplcD+oTkA4tt74Yat+hJZaMO3x1jm+BN7CuF
         ApT2yDOCe6dlT7QJxUQVOTN6GVb3NZ6hWEbKPKFgfzUbMM3J/sPNojDBRP0f0h/2vcJH
         6JuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018311; x=1798623111;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=bCEuuRQCnV3VmxoB4trlacVtjmxsqsdLjGUFDIVz7JfetrcfCqfDUFZKfNgv3ecqVf
         78WLvPQrGq/Vo3T1ZFelWl04Yem95d8FHOnkqioJkubrVnZvJKH5aPW9zp99Tq8VhVnX
         b67sfuQL9ljr2ND5unkH1UH0zqR1sYCOMHTZ8KprYg3HYamWX8uWfqA+0ete99wO+JTx
         2IcibZdUAmo6+Pqpr1e3oi506EObe+GadfmC8f4Y6Lspr7zFwINpEhUnUMiR2DBWxyg7
         9ADCYuETEnHWz4djvBtNDgsLJ3euVCPnk996Fbz1BM+KIW+3MYNNAjN54jAxIvGysAKF
         Xecg==
X-Forwarded-Encrypted: i=1; AL+hErFqdHEKc9jcgpZYPQjKLdGr3QwRh166DoQ1mgFDdKHrCqss7tBHbHAd0VJ2Zss//2Nfa9cy1JufZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Vx2wcJxunejlzKvmO6wI+yhmNogHnzyl2wezXxRIllJ8OlkN
	59VxFOTdihI5nXFLQJj0ydL9j736Fv57flq9zEYf+qvYC6CFFj6u75eY
X-Gm-Gg: AZFdTZfezslh0/EpV3Murcw9YfzKAA1G/HLz3NArGvPsQ9lBoED9wtd0NAyizkW04yq
	MHqQBAnp5P0YdU/N06Sx+uTL2OlV28uj/8TnyzFO+yp5d26CNWl45YF9AYheKxHaRMR2g2wsOyG
	jEkz+C4XxnE1GF8bl32cQ7JEUSKFxmtVNkAT2jBUBvVPg5BxJ+/RyAim6urM3dIav1IOo2Dl++M
	SVytNM0sGF3HWXXDB/+Kat/ZWG2qapmuhNJle189F8+xlBG0yfOGRfgXKKgvmJiQOFCc9TnpUdW
	/wHpwRU7Gty5lyUXmQ1be++FemJ8AGNcmWfu05H0Zv0wnbmgzOV6VdYV9QNOt9XBvbSyqBLFwV0
	byELXWC5poi6UczScO95gT+B9SF0HwkJ3pE6ICUESX+0gQ3lBne9isp7/nd9haXY9xvFeuTBgiZ
	Ne8alogYPTsytX0nxZ/mA1yruGEuUTQ5BqBakTOKE12IXUPcTy79QZOgQHCkGUhOfvSCBtpTxYK
	PCDwvRFQDwqq3TMNnL4tJqp+nxCx/R8QZ6bfBkyS4OFT2elXpmR5zQp4PqG9+0GzxBV846HZ6pv
	2oVM1OInWMFUgUjT4sT/cwIQnTjynFj+fbtGRoe/il1iIRNjLLRAOr88PBCXA5OX/EV4I7nusJj
	d7PRYfg2Dp7+mUahjsTZmx4rM58QRuHNxZMfn3tR9wbZk0VaM1Se8sfI9NL9LazZagsDSO4Rew4
	3KqHcCx9PL5haRoTKyGk4MAnO2XZTGUN4pwoADL+8q/fMd0RUlQEnR96MKICB4N0/9UKwufR53x
	5lqU6zOm3MuR9ZAp5YP
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr80846425e9.11.1798018311385;
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.4520028262865133606@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
In-Reply-To: <179801817593.382350.17491054554636592651@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1


