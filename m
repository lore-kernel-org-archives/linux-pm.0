Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133152;
	b=uAx6AE837b++j48iwWWjcOvKHRq/hIT2hI0Pj6/yov7o4VOlAep0wMDKZluOj66357fE
	 ITsRz9aLZcdbNGaOvtTISoMdqib8JGAF4Gzrkd1TmbuhTZTdZw7RJvtxEnghpLbqx3xp3
	 HR7Jr10vB4pOZv82tYSUMVvqnwJBieYqiIui02i9KYvpf4HadtzWdE+ttK1vz0s3Cx10n
	 XB4XN/MU2ZZW2ZA/qQF6NsZI9YYYNOOf88FtVWp24aN8Gw5SYerDUtDin6kQrm0WPDYfY
	 rSUY2gx83V1pXlCa+ge3KhvxDFS+Vtt4s2ZdQ62wvxTRfditDZOoGFRZUdfmTHK1Izw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=iR9+h0W49h3FYaDoDbiEqwFmSFPZBahVmjvYpK7KiPKUe2oKP7rBgcPVNXRWaHRXf4Kn
	 VxLqHa4xu5TbrR2j4+wVNid5QCgfOs4um8JfjyMWag/UkXQzHxfnpteBxq9G8PENBhkb6
	 KFGpFraCPofuFRVLHGyln07gn52uGEc15daTMJ/uKjBmHsQleone/7zmHKR0mHbF+EYXD
	 mXEcgScky3b7kL4nCC9c+PUQ577Ijht360W6jYloC/vHoVVoshGyUAiJB1PCTwTe5jl6T
	 sm+XL2FzYDuHUbymz7mZmUDgB0b4h+mb9Qhe3CgRI4kM0MCmnbPbnznlPxomBof+8zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59639606A325
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59639606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so16059892eec.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133151; x=1796737951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=Vnvbp2AEj6orw25hUTmJkb/STrs0UGFDiXQciSmVu/JoiDfPCtEoOtrXkJk1tanL5M
         HNRT0nUxv/7VhCV4in2zbMiXEXDiLzx6f6sFOhJAlHMQ1PLvEMkGi2v1fXqOi6oRLFRw
         HBkqx/EZ2U3dncbkpyuhzWyZ3eaUdOKTNk55PLq1Mkiio2nOtmRrZcGFC2nrVRnS9vFh
         okgjnNPdH/eYDKewLt7OjjW1OE1ibViE2Y9RnNBIjrY5m5y4RZf0tmvEW6LcxrwdXJ0T
         AxKvOJDQC7vAIoT9+r0L5RDmD7Cq7J0JP0l34RzTf2Iao1z6E7me98hdYlYoAgBzsbqf
         ke5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133151; x=1796737951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=e4F9jXLmoY29tW7j62/9xkbCtIaLltjHbxzlyMT8UEv5NHGTT6OyAPvAWi5AX9Q2w7
         E+GQ6SDZVDQoRsHeclod1pAljZ/6SkZKkRJkHKRXIgNS6phn1HW6SxIok59hf3qSMlWy
         S6DWr4NNbOcXJWHr2D3QE9StKffUxWTDIj4PPWu+tAt4iuLJkZ/RLIxiWbFeoOvNw2cj
         gTHfD9/mVy3C3QeWZ7KGU//BXpViXHYjHUs8lyC0YpGbrnIwGfbKHJvDNzXQiKfxxSaI
         4QRCAhcYHVFx0QreuSrTPXB9cr/I0VgMIdvB3If8WAzLY7T01OJvQrdsnBsciTSr7kbW
         GLuA==
X-Forwarded-Encrypted: i=1; AL+hErE48xUOPoVr3n6+xlgSXPAIV80i4O1iCny4kbt02IRRo0BvppcOHUDVgTPSwnpSXX7WRf5phAXVew==@vger.kernel.org
X-Gm-Message-State: APuU4Z8dZUd/8EteqxXuyLSkut3H/wnCrWyU5YArWRHnp2g32ZuniDbW
	SXCk62sweqQLmKg3R52yakQN+zaxcy1M/siWwgfGE55ecYlTMWQIvcTr
X-Gm-Gg: AZFdTZcnieIRMA9AtiNbdFVgKP6QFkodBCW0yYqQxk/bHOVb2DYHk5NJwSopu2ylgXI
	SXdVq+4QwqNulbHEh9LU35bmXpASN458iT5u9dCf8Q8NrVrgdGJxS4vhLwdNPT/EX8vIso4jfnr
	4kO/cwWKWC9s1YXqZc1hWp+XoA+FbuyGowCgbdXLYSNjEyhyBayMe/g7qlpwey03YkfZEZIlcwW
	QyTG/n4CYT6ONr2YFchNg/F028ZUN0fKcDMyn+BajubpTfQnzd/Pc4Ycftl5M9ZXiQzfgaZ3NgH
	FVqvF/TcwRAjOa1HvluaEck4ILV1yl2NahjuH8OWUcHFjuhzenv7nRwyE/UVmSh0dSHs+hJurmv
	iAvivrtYjk1y5DB7ugC5WIvklUZkAjESNN5mIP5rkMsUEWvNudbkp6jxjyazDqF0QEjsok6FRl4
	8Qq/klMpcwHJh6UbMyBx+i01ZH/mnTwTY/pzORCZPrtqTPBjRszOpbmEp/pzxhKqroKt+zlHF0l
	95jhxSExD9bmog0TjNntD7Mf0b/Vt0u8ob3T9ylwNafLpq3cd/lrrhvAFoFRAktfx2okCtkv/5x
	iGpPAD4LGYnuhbQxNepkvIHf+YnUxQ/Kkj7Fdz7ogqJjOIBbQcJLo8kaw5HzP3G/y2BrMddUcjN
	2xHyuklk=
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr20902168eec.7.1796133151283;
        Tue, 01 Dec 2026 05:52:31 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:30 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:40 +0000
Subject: [PATCH v17 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v17-4-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=0Q7Q646gETKT01ILzcWM2Uge+HHw6MVA0SEzOzwwljFKhLXzUl99Vk/56gXtBk36f5/5Cz5VX
 TCGx6/wHJBbD/DmNfxzIPdUmWtygMAc8GHQeNOqKC/3e1gtF83oHvkY
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

