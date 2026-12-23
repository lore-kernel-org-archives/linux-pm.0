Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012766;
	b=fKUyYYcu9cl8wNvBww5NuhGMhg3iCEq4g+HM48VRpLzciYMrFJ+VvxhJh3ydMBvETb6Z
	 iIw0sTM4/g3mBe4ESdsQjsP9W2k33wT96tBTQYzbrtv05WVX1tUVHShOemFyMxe/ufaVl
	 WqpWkQsNjlIbfxBhoUMsfeDwloHwStFY1M6YdT9okOFGYyH7xgGCGiWDqIZWqEunJ4Vhs
	 0U3tqGIGPwaYTvWylyPHeT5dEjvzLbU6Wm4QfDWc3osd5hkvyGbqqV1ylms4Kxz9tsHKw
	 2mtc9xDi/glG6epfDxueOVqHHE9nqbDc7cfDEM/14ZFQxh021Lh6mEBm32HOuI7z8eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=lQptHuKMgPlB05vHmmh2RJBxU1PoLlVwfTWT9On/GVYXzlnFdpuRFwI5JfcPiBzcLiaz
	 H5xvfeOskZyCYgMaNuXthrnz0hp0PVCF/ZAHFmWTBIeyn1AGg3Xu1E8MM05reUarLbxwp
	 71mPyZ521TLHVMXjA5egKocWS2v30CpEWOYVRjAtjDiudBT3ceb/m2LHp0zvxPsU9vPZP
	 qmHh9P/vSt6Z+yYHornR2JSYtZktBW8iPGl+ssnQYuU+USan71FzdP9hNplIu75tNmq8Y
	 eDheoR6U5PTftE4SFyYVKGNXb3U9Dj4a/p/rRhsCIClQTnOCOsttTrJ8AXRUT12wxKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4FA606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so301709766b.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:59:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012765; cv=none;
        d=google.com; s=arc-20260327;
        b=kOVQLS2DUW0g4hMP84DOzNvMy/cTjpLJ5/+I8inuLh6r27mbdwEWLRUYoeOpe8oFB7
         rUSPQwK0qYRqKG/jL2QDlXlpCXc/d67i8Uk3kWmbkA5vfKHXqbnq6IFG0WQx9npoe6Ol
         50AEc3LJx40p+uvBbkTKijHLnrrsty2/R6jToXpDB5N+NWAqN7gFRKTpJnvb70tsnZba
         AZYhcUI8PLXvUVkX93lq1kh+UFNyoTZ9r1GPqmCGfLuQbgvnX56sJfJHFUct0YFB/oRU
         XZkhIVPDBDWip4rehanpi7Ith9/NDSflUC6df/7oYlyv8K3nmDrPFhREojdRY1KRdhSg
         4Htg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=PBU3lUFYa+2J/xN5bR3CKkX1GRvaLcD0T5VuP5nhyYc=;
        b=rmXfef4u2SqBb0LRpm7Joc4/byyPRB6NC4j7qjlwe1srYEXqFx9ZSxafCNFgVfbll8
         8Xx6avbpieT5BPYYyEc8U2rvpWMUKcHwq46kXg0p6wzCdmTBuuNm5bg7v/WUfFxMnSj7
         f6AV0X5AHu1MobGE9K1zXFTy57UxHMgHQb+wHsoMXsNW1XGYnLWLJ8RayjeBBO3j8Swr
         pdtpBzgaSKUzWLw2CiIldYCVC4VpRPc5g1aAyUeWPpph9Ke3/bAMz4Id4CVol/AYQfxy
         r+tWErGYSQ8fbxba7IvOE/hHz/hv8SQcJ7kwRA8APkw12iAsNepGmsMU5oegsJYKfuV6
         ltgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012765; x=1798617565; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=J0f+oBR0LoiUMQf6sQTtC4sGh2U7fPx2PdzmRRaVXbK/sKtYvxOGFDydIKkW+x/LVZ
         pFjK1kkGbaTl7ca/pCIK1gRkhssYAlqa1YOEt633R9HXAD7pNuGEAjFyw0tquzKsbq/1
         T+Wyq0FF2bOC8sgvcZbIAbGnQL2aHPMBtO9Wb330N/ZO6DW+QZGjPoVNi/BcbCOuN/bp
         GPtqwWTdh8qSulZQX7ygwlIWGhQECM7JqaKEwrviL11ARr7lvjZ7wPkuCwKFGg81qEhe
         GL2sAFyT4AHF+URIojaESKoqtqJiwPgj5zYJCC4sPgvA3z8ioxfz9WuFu/ZTaRP+l21m
         ps9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012765; x=1798617565;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=djM6FO8cLVqERkETcTV5pDw0ZwsYlanfSTFabcDGL90eqb+kqUWui4DW5vGMnjZvbX
         sNWH6S4OPtdSPO0SXj+0XhQc43po0x7NAD8+B3x3Y3P/wBaBR4IB5dAmPfONo9IWMrD2
         pol6iYoK+R9vPYPBt09qk6no6lcVWVL9FnfihxY/sfwAssm2CK4ArZNQ4UWWa8o2qOCM
         i59L/Xed2WidNr8OdI+Cqxpd6KUxSNIcO9P6w9G2FghvYQQfMu5hE2vLXYePvmRzJ1GD
         U+s4PNu5S3EK7FLa/jhFeqQKBQqfd0o5gQGZuqG502xmuW6GkQzRBdRpQKv2sUjShHFo
         eY7g==
X-Forwarded-Encrypted: i=1; AL+hErGbo6MEsnezz/rCYlfEbVWhdke6ah3D8etDV/dY4IcJWLDJGl8NHTqkGN8uaHyeqfmjFA+rWfqLHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+HeW0juBcOmDpxdli5UsJpMG5Vr3+4ByxWuG5kVZhz181VzQc
	dc1aa0D9YpWUxBWpsOVf7QCOuJJlih/UTqBZtVQ6bdC6FeaJK/Dopltm5gPIEHxtH3ECxDMg5mO
	fkRvHm2iqRKAhuY+6w+OD9fiDnIKJYA4=
X-Gm-Gg: AZFdTZeSZ/kj5bkh+qVYAakOXG+mdejtxj1uWButWL/llexSHbDjsEBkdhvjjaVg6V4
	6XJh1ctfX7rh20iprRsAkRYLLD+8C/DIwDHi1gjE0hUQb0mc9M8feNJuFRPg9Czwsl4FBFjM9EF
	VBkMv4RGSSWCCKBvYmva932W21fFiWk4ueavC9Un5XppPgf2Us+ZUgDqsAvpy0iwAPIXX5e4vhC
	rjS2X3BwnWOm6P8j7+1Y2DWdizPxmn8DZOLu7cGl/oP8QUrPrXgV25HIgivBLn6su/8DKS45Rep
	xQSTqtnWvH++GQYKu5D7hM0E3VnhitMBbo0CrhvEP9D1QP17buJh5Trd/4jz7MNn1w2oVkFuF0m
	cmF5JgtRJfCb+Ylzu9UcD9kJGk7kRgPmwLZAfqzBH9qegxjc3Qpgl2csykrTFgDvFmB4jzQx3II
	s9ptfEy1qcnGJzcb+buWtoDF/FfNO+3/pqaJgmLAxDQcxDKdkyMDLetAZnEINBwnPsXZTNDOmS1
	+/AWsPAxozac3FuD7/QIwlwjB8v5lV4akKFrmyw5EV6TsfrBtGgVIvO6Dq0hzQAOCfleV8cOOY6
	21iezg==
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id
 a640c23a62f3a-c59e12c0d32mr401373066b.17.1798012764801; Tue, 22 Dec 2026
 23:59:24 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:23 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:23 +0900
X-Gm-Features: Aa3M54rop9fwlkYiw2uarICdM1sozkjB0anuRTGFdDXbocYXnqPCgwgXDqkWbeo
Message-ID: <CAKtGcbmKm4DYM48uySXtKws_LEYzSQsgRoDYZ6VGrCj6aBff+g@mail.gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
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
