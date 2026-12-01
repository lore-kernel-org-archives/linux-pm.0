Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128758;
	b=ado0ogJHtyZKysxlJmjlgftq55Jbx+jJiok/6DCgHiiCbBwQIrC2mHnRrpFX2Uyrdfra
	 chPAYk8t+MxXXQctsnlqnVbnTTHFk37KpIQZX3gQZ0WXNxlGydvAuxPgQQDj8q1Xrk5sA
	 XnqtZOvTWe1xwz/AKakVHLUkqZ+fn5Et6hHee7hKZPtBPpl0n83MWHTM/ZhTkJVCcsmy5
	 otcHom4pyGzNEcdVuDhtlMMzDuMqp5ZSVh795Eug6kRaFaPfNWlgH86z+6ciY9idueqXl
	 yU1Do+a6Y0mly8yYnlqoy27ifiuSaNtvrFHtTMHKk8Sa+iXa/QB47icA4LV/e3wkdtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=kZxy3FI02EKgMGqRZzQQOjoHioUQxW4OdvbZsV3bTR+yLPOI+m7Uh41keSoDoubKbKvC
	 qRP1LgGZ3xxiQnNsGxv7ZKGQuD2SC2mildhiMGNqbkD+DtGPJkkSPXnruHK/JulZwtDQm
	 kfDNcc3HtGMiHb6Zkxuiq/RWK+JOmGP80CMZu+/6hgFBokCQwZn3oNHPncEFzjbC93t0+
	 af+scbte9V+A2om/Rw4dGpNBYNSA4wK+uZM/hjVTXsppGQOu11heUP48FT9z+E83kwt0P
	 l7ycM9Z+lhhT6gQ1/jlVemHL6Gtd7Fr513oNJm5TNpVjHjsXllAteWNL4w5H2r9gxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YA/6I52X";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B59B606A331
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B59B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YA/6I52X
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so9088281eec.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 04:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128757; x=1796733557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=YA/6I52XVVO5+599DKWqnBs4wHY0k3WNKK5gZ5SzEI0dbxEBgqNa9P5ehMNBKgUmk4
         YU5qcz3OUi2eTP4xsJufRTkQONvTrozAh1GGSObUGAP7T4ZSpQYl5EYKtLnV7PjDNhVd
         KoIFz+ppErDKjuEmlbuZMPF6/A9QAWhZMBWqh6u5bxPMPJa01eMe5+aqNp3czV1IJaCl
         L2t3W90WnNcE/BnJT6rzrK3vRxpRJKf/Pnb5OQPNX1kyHRbFDcs+182152CxSP3osksH
         oVI3djjQxxBGzea8fn94fxMwBBfyKA34aR4Q/b9cRiI/RYcVz92KzMp12fbN1N+jlIaR
         NiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128757; x=1796733557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=ZOUSvnAPKXdXGYmqwcNnyxbbpSu+zXi9mjLzSK1fg+2DnqM7cA49L9OXAN+svpu8K+
         AI6tfMC4G1r4onoS+tG0LSf/lJTc6HPrX8mXbNU4+jkoG0V69/jKkD52vsOBCJEHT2hi
         U5lqU6F/0o+8W6OtZPatAdohzmz/PGLQsDrx9uYmTPNxPWs4nFSkNfI639zhVwqMAy3d
         jKkM1aWsEQqdEtz0Fk+ndSZUXLllZ8kdnLOdoUN3zgeL/o1MPBH2tq+k4NTvXcNSxMHt
         3yVJU4pA32WohpAf5qh7pP+kMzLOVDgcu1PGJtGBrnd+HdtX3lEtjEpSMPiWRG3Vb0rH
         YFfQ==
X-Forwarded-Encrypted: i=1; AL+hErFSeXXSu2s7F3hp1AIQsJz4JW4OeQgT88VGb8d3S+ek6wW42Cx5KTbge3feTwGU15UnyJE30za43Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tEAe0KVZX/HWmUdheA9d0lstmnRVzPW+81hkY+NGSQkMInV7q
	bX76rBQyNqu9hsl7W6Zw13pfeqCxB8FR7qwNflj0wohnzGdWSSSty+Nk
X-Gm-Gg: AZFdTZeXp5FEyjPG12YCIVQiMF7jO7RUBFrJOCMS62xi5aAIhSXJWTKY7fEwDcqdBn9
	p9URFD12GUEbHnMsXMUvMZxW++vvf60PIdFIv3QA2GBp6v2t3urbwphoCFisGpfH5/RqPw6dZrs
	9qdcqK/QwP5uOGfed/sVOKV1ei4PcuVmwkI4AV825NenRBqF6AIu1h5QJZiWqIRo90t/pKoC1r+
	fz/2BuybCtT7iOO/9GK7SkMXQnFtzvlartlYdIjAlFaCmpq+X1RuuBL35O+6zirta6jEJ17TYe+
	EgVmFBWmxfXsXPyx15g4/pvuC0fPtNi3iuyk492hMQ3CAUpZCA+6QCWN1Teb0PkJa7FCJo8DllH
	d5zX+MiEvXDhZ56KeDV7a6GOu8XTgCkoS5/6qJ6xTGdSYN3bB5wWIkK0j+tM70LVF0F0v2uczUD
	EOmiVju4ECCuU3TZT8zaebF7CdrmhK+LZgjvufXVlTjOsSYEphZpothdRS2ovu0iA5PmIdHcB75
	pRjnV0UBGxOiD3L3uobMLbGx2qB03cyLgv/V7LYlnAw73zKOqsytcfXfAkWU5e+vsovu3k68W2T
	/HC0KmpaYJ/qDbpCej/mcRrW66Y1Cwo4Ma4wLdM46/o4EYBGKqKm6PFe0JE0HNKun3mwpy3RM4H
	IP5/HkpNT65wYD6MkmYUkUCAcJDiDAA==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr51595725eec.5.1796128757410;
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:58 +0000
Subject: [PATCH v16 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v16-6-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=OdlB+ki3JZh9p8l4+3XYi2gVvHD9/4Or97gxxjXTcSLOtqOKYTJyBlcbPVtpVGjfQ5VPRc9gB
 bHKJpKUD3QlB409FSbAmUGQjL2OmmOJyxQN/7amZOAawvxE0ab8HasS
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

