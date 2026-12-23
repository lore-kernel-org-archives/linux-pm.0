Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013817;
	b=xoOZZzQdJ1e+J4uERwJHPhSBTMz0pyhAsBOyBR85JhJEAoiVtiRecrLgrsLh79sQ14a2
	 O4SFxp7d+Kg0i/cRgWKwV+6tfvaQakwveN5HIQZlarTJLosG72argLgmddANf3AlX+RSZ
	 Nsu1Um1b0lSCpov+xMGGPK0UfMtjMZRi41Y+3mHxfehWIo0+uipLI5DgHx5SfDCIxL3Kx
	 zqS3BaPUmmeTbdE9wZidNPY1FA7h8dW9BaVui55b8NgOutF2Lkfago875FGGRAJ14Ve6o
	 Seg/HLe5ia+CmJuoe/KaBWuI9LehfOTXnS83PoakgEgrLALky03Q1HM+Ns3iOnrKA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=za3W223OS8q0J5e8Hy0JUp1L0PbbNoNTQhlTkkTyesn+1B1JMRgitoLNeipXvivDiI0+
	 xjTsFKfoKXqW/1tEnW5fYxbb/1CErhNXd7rSbaaQNTra1dZzPq0etCGHw+zp0zB0kXALw
	 qV2Zf3UvLwqq8pZnGqfPmD5oSAuWReh74g8W1/SAH6eYfseVib4NlZl4C28gNHwgshKzZ
	 1/50HSJAwAPFeN5nJeCRIFTMGRv4MmjlYiyAfDLCl234gnATxRsbl89ery50iFOAVbXvK
	 HHyLeXN3oe9yXFUTEakp1k44BHbE+FR8i0Fz9Yquvu9Scov8JMtTnMW/CyzeURi17oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7622606A334
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7622606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1078690f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013815; x=1798618615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=lIdJA9wj4pXnFqeHVJXcp8ebK76kcE5FfOqfuCdVHYyNFhJ9wBxRaMasELGl7IOqab
         xYvdMgEiJfwLNXGpWCqU01TICQiem5K5oJmm9jXe4t4kFLCxHAZfyxpv8EwpNSFC/Ag0
         Kyj9tgDq6jVrc0CXaXH6ZfaEWetXhg0ntNgtUNYC9rlBmw0gNYdI1179DQBhTej9sp/K
         zNFlcGw4LQZmstlLyqX73bq2O1IJinTB3ykjhKsyb04CGzcbm8vIwsAVEu8OQZD4/H1q
         QzVmLvZ4OdzSx/WhAQfYZT2JxHyfZvcVIrzmKQ+675md8ipjCchkPgT5D73tJzbbMbmK
         eRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013815; x=1798618615;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=drPqA7p8r3gPvCHAu9E5v8O3QM/C3+1b41hCl7IBkamYSd2NX5GkVaY9HnFDTalcsF
         YCH0/1ihiiGJuFCryEXRT9GeSm077q5DtUVvsr55miny/T/et6vgpwya4m4lJaqtru6C
         DTemXWKfRXrqxXGuxlTG0zBbWEH+Rzss47NOgKZvqS+bJA7goMHJ/HRTzdp8mCZWjNiL
         GGa5v00eTiwo+gRzYURKuVRUmTNjoTEnUHQjBh/Xe3YBs7npVhAtNln37dwV1EbKbLMJ
         5ZoR6NHKpCDE08wTJRqvdZdz/Q6arZZyVQyJteOnZTetpIXYqldm2rYrApiUktAYX1T2
         ujpg==
X-Forwarded-Encrypted: i=1; AL+hErFzx04CYhMG1if125rOgHrZdlDiMO3N4h3KbgyMd8vmNUdcYt8Ffw/EgR/F8Ra07liAoe/PDtWTwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlZEoilV0nc+mS/1kIdzr76Dv6P0UCGru5ZSUJWYptgZPIlJUh
	6RQrxEcU7b3CVTJsyLwLpdDkB+6MeOcXjife9f5NVi+EanzF7vG+dGcu
X-Gm-Gg: AZFdTZcAFmVL0iTaDSkOl9wpE+f7JClnaKCZqypOuhqtLnYz0S9Oj6yWHSpY4k9I+cu
	JdlpiwXZwhV0xl+Uh43v3VIuigdGriMamY3oQPsm+FLu7Tw+Ubbbv7FLTeyYv44VHCLwD/QeXJ8
	sUv9uiNnNhIOKT5SrSuNOenC8uySnju0cRryr+RzRSzH3qT9XNnt6s3wTC7Ps/a2uyZi4a3p0Sg
	f2LhKmihWfiAtqqF22fq/igiiIihAS2Y1QvlFI1ojWOJ6IVe9NASleSw5N6IDQHYNxaWXGfXYWe
	ROcKpJqsrzMieJ4/qT+z9fb60Z9nira4cLjUkzUDWEMcUyfc66QyDT90GtJPGbD7Syyv4WBuECM
	yOfQRKU658lInedROpkU8k/4Sooq1spOpwrnUbLP+Z/zhvfxFADadIY64+E3uYckRFF2NlSAjQY
	xhRH6Jgw2By7rG4lUilRIrHFck9WEoZEppvJp/DJjvWnkOFxZsJU1AOvxGnqOVR5p+iiDC7B+rU
	4xcr10AQIuDtQkt8T39K1C8b52AKAsRZIp4SR40NA4s2XwMJ0b0dvEIToHJKHeJJ3ic3LI68vnW
	lVfnRu2p/M3Nld3o+yDJk1G1lJNeHsxPFnnE9+1q16IR8OsqGtKGQ02sKXQOkVAX7LvPDvmng4K
	GQKsygxmekbazVaGwPUCz5uRapqUJ+9L/k3wOvPRMpdvQJ6T5mRhD+CzR341FXRjBDmfx0c+OIW
	ToJ/PomOSuR5ItqdNiYgKQn8E+rLcFjo06MdaXvdX+9Q/bTQ==
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4eff7a22829mr12201920f8f.6.1798013814931;
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami
 compatible
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381206.356402.14745574346755810526@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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
