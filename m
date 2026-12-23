Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010484;
	b=M5KHN1nXQlzQpA2CM6LY/5TfqyJnmGd8ko8OMn0xbeoLUmpau2Athu1mbbh/3ozl6dtl
	 kFHyO7EBzkJeglw3iC05Qts95It2GqhVN5EmAJM295PSUgDmqDmZJ/nraUAhFTblSXzzO
	 NUqclupvxYmODkCbbArfKyaQl2fv9NE6FRNhT/XtyhVpKW0VWM4DVlWTK9ePnLbYTB5V/
	 ve30YksTMomApovmGbiFTnnR3xitScri5EsyrEpo6xTkZqpvHlLDS1yTypAeIRzRJfmRS
	 ND70bpKrckXppHDI6ciZhLT52MfjEN9tGANu4Wh6FoQTCf7MEEur2TATOTDmvXRe2hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=krsV1Po0imzrQdCqa+GtX6cOOgc68IOZGW5XLmzSvBsYPno+ngPLZbOFePZOMDV5Xnm3
	 0xmAkW2pQd+rqrdKnTvjievQuOVcdOUTH/RYPhsZvjLpmW0p7Fkwzgl2wmO/6wfDJV5qg
	 k8YcjC7OPBVQgcAebnqpR86SLwrfbrI0dVlYzpxZuVk6w4w1rx7n5vZXESqOHYW6T3Kd4
	 fBmxVpwbvVqY265axXAwFA+m/+12jTlEtFEadn52/+H4o7zHwHF5lKwzXLpzya2uVhg1L
	 whTapRswids/6LYBsfbKvBrqy+oj5KM3LCQ+05qFPKQkBD9Mt3IMV4Xm4bKFz02eQNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BE6606A334
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BE6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1701678a12.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:21:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010481; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5XfrAJv/ZjPzyshd1KaePBhvI+P+WbBNizt2ampLcQ0C2gjIkY894FNJRAHdu3JLu
         jm+Pg3VeoSNpBSQU+MjNBA4B19h43XtxUeAR2JkkqZeDb7jAX8/Fl5aFnYmCMDVtGh1E
         UwLHKGrPK9HkzaDsdk4k5dIDc1BnOIVJTNg/XcyWjfQ9tRp3FBRv/LkQleexggbTPLhD
         ytRlXbPdqhztdz2p/UFq+D2uM8BAwZNXr5j0Wg+PMau5hBLyJSqq+QeWyynmIaa5VU9h
         WnRDyi/FiTIFA7WylxBFRObVPSnMC4scrdVE94JTomV8XQ2NUL6VXbsVDYdHxDORIWvk
         QAlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=oudp5UAZael9lnADyJKMoFypwKvlkN2U7sx7vAn5M2o=;
        b=bMWw14M/H/QqZW8RYaCWKC85N3G75TK6ldRb4oxyuNptYWlwuTY8BlOuH/CQc5zha2
         FLstrKqK0frv4/kL+oLaIoa2Cj8v2pP7Vso24kdvbG0cB/xe3wdU/i2UrOLumdjUhvPU
         KpoVgzMk3qc1/LwhU31g4QoyxM26R3XxgrAt/VHOhGRF6rSUU8ZTJMlYABQ6TMr4YAkn
         cJ2dckyABknB0plqlepqIGFSilpJPP1eOzz9zBAZI8xG+3XgG0sVHvlR5Oa9nK8Mqp7L
         xmOQt1FDc8k6xA3fMK5XkRBMKB/4wxdKaAjKRRwrf5atL1OXMCHZL8pFZ9mokIMgczy3
         99JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010481; x=1798615281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=qVzTVCGx5B+Hed6o4S9IklXRZJfML6llTvaQ51Vv987LwJpTMMCT+g06Exg0JpYCFZ
         YZahunxeAfDF1tUD9o0nLxfckz2g26+8GYUvpiPz9HKw80EyqptxjSXOAkmh2S41PpMP
         HlL22XFy/98XkDeZTGKJcPd2zoyMV4inhP4w4nqQntbZ4A25j4jwRtncqUQulzRZRsBe
         nw7HffAcSsAYAS9YQAi9KgCiu4QXM2+3uPC3SxiHGbRrqvQ41wVlhJTjLTRQi42v8TBl
         PdKOSEx0cQJhkUNWXvOG1K6sQyEWRe9KEDJ8bxuzzf6K3D/AGUDwVq+2BTQkdt9bkiIO
         j5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010481; x=1798615281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=vBwPLhgzjgKMer846CcaqCtGSAqFBIGLN8hOjFSStvIxoeDR5jfLJXte9YyoOnymVX
         Znoj/PHnjBgrPyGKdLz8NcChmio6RLQRcAJiMaIUCakYJ87O1DzT6w5oQvtSeXUYkql+
         rnXldhnVL9lakWEVfg9M+3zji4fxe7xo19j7wxak9PD4czU2T6lL4D8baIwh0ntk/ytt
         I4Sgh3/zgSs9MfR3PlwGW4FBkt83es1YoeKbtHrtRNjklqlq9df/GnMTfKFxfd8RxP31
         fg80QQN9Ic+u2cFwdDQ/WpOv7R2sPBczoO6ZzyzQUSEtKeNcb5aSIYf7PP/YVGV2vzGk
         xybg==
X-Forwarded-Encrypted: i=1; AL+hErFdAHjIuOC6xr9Vpd8Va4nyHFF9hh7A0fIWNkDdlNJlYla3Yh28y01L8+5Stk+6FqYmfsn97R03oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEF21kZ9WFOdhRaEocuOOZiOvcVAnlIlgPlytNjYxfgt37aA4gV
	9fjmVhqvB3fklQk3Kf8ja/6BdpuoXEopSKM1J7kocwM8VxoMi0WkdfyKyCcuJGpvCT4SNL4C/QQ
	izS0xneyVw04OBIlqd2IPoMOyvonsqbc=
X-Gm-Gg: AZFdTZeSFM9WTbMGOV9DgmdKfNN116iFZu/2MJracy49aMj9boLKuq37EpIXa4fSYov
	A0DW8FLYeUbAdy1JcYK2QtWDmFkUVRnFQbDE2fAo75L2kAieIrWIgiFQbmoRm8Gx6suog+ukdrJ
	jvtVat6sWOZ9xr3SOzczjVWStypFAmSNn5zeKc/XMhNmHjUGZeTZ/b563lpN1WmeShKeDrpaD3j
	LVUwuMCG0zGwCmfjjy6mZ3GUjVwE6kr6NutAjnheU953i+hQ+oEYATnMhA5rVxcWfclEPHbHTcg
	Tnlsp4EFq1WlbuDZcf68aKtcZaUuKic0Xyw84Majf62YDSm3BIUkAH6hrzSHOPU3a/woNaDSsVn
	cjlpNZ1r5EmvpzHeo/1XPIgx1gRDc+nGAIoLJuiIgBjsnUTRmi38Sp3NhNDiHmjzaX91+DrV8LL
	dqguNF+BC7ousf3FUMZXm0FL3hjZoW/XpOqCl7evPCvpCqFrd4eOiTzgth4hLvr/Ul+Cq84OtEb
	AGpje9hUbSo4GRRCTv+Ullwc/T1u+bbkaYmx8e1IsYkmeXIsdXjoml6Hq8th89bXUMLSaklG3Aw
	btuG6g==
X-Received: by 2002:a05:6402:c4d5:20b0:6d2:bbaa:a75e with SMTP id
 4fb4d7f45d1cf-6d2fef259c9mr1936370a12.13.1798010481386; Tue, 22 Dec 2026
 23:21:21 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
In-Reply-To: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:21:08 +0100
X-Gm-Features: Aa3M54pKsoWZxJH0HzIvMU3WVfECqV-z0zSYjf5y6QfTUDSNl3KIs4P-f-Zt-F4
Message-ID: <CAKtGcbnKB6QhkfOtwdnwqa6=TNjb3X--wDSJZg-Qtg3VpBUOwg@mail.gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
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
