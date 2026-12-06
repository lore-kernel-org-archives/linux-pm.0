Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534185;
	b=NFzSfPg9JzTV1MGDIs6+/f3Z1VZfzjZXjgso1PVwA9bIh2O0h4dIKHYtoEvMDJ9UVWap
	 E2naP/N1R8LPfcf0FAQ1XCYfd4dl3Yt0+hZ4E+TIO77m0TL0M6ocagWxJQBgLJrKujFgv
	 lRHXWSJw5Oz4WV7fhOwfm8rLUjktG7M5rwe/HhaicvZDq8W+TJ1eUZsz5sQ0wFG4eZW3K
	 L/cDQtdHuxnMkIFi0GCHHRjPxany4Uadinctx8uX5LSx/HI3azJcQcp3TebOepf9CWsM4
	 5H8yfkPKhsuDeBHii18nqR9+pk8w6ODeUUNjDKcraL4rX7PS6Y+73JP1hr3EkzTSFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
	b=SpfDgL0JPvo4rBm3XnN8ONCe4xq1fqGT9QUqAMlzAIeJzk6zpRgBaefr3M/Co9OA+hT+
	 JJImyyiPCXU0RBTfGAs1nsShFhAmsdejWnQyeATID3VW/2O3uOinINC4sUgj0aSHusv1z
	 5506EUs6zszIt+mc9SDG2IBxcxyalezJYePR2C2laLg3IGTtaoTHCCP79QeYjASXmhSxL
	 6DCV92bDA2LikpepAR9V32IXMsHg2EDGRkY209U8kx13i4uhC3BtoveccewwOAxzhK1lA
	 U2go8Txxk1VLcRqlLVbP231hon6iRrQ+iHpwa1qOWuuP3rOp4R/J2I/NKTBLkqxrI2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/zWze+T";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58447606A322
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58447606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/zWze+T
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so3371233eec.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534183; x=1797138983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=t/zWze+T4p59YrPCtaKlGz4NE/pYmNoFNP2g91wLOGq9pi1Z5v5g9CtbPrZRPGGmkq
         uK/NjJLHkctSWmwUq4120gefRPQw9INWq0FCGz6V4hBTyFnGj7pRa85EGTOpnU6tl/6o
         TFv9PdCrgXEQ2tkgiflnW4PloYj2V8AyZQezTdBX6Lxu/1sSQxdguskHdzrbZvacX46l
         JfS1xS4MpJO/YhUco1Azy4wkLi/SrhKnBNwaa4YMMssjvhFhvaG9Fr7umbTVpI9RDV3V
         Si7b/J+OsuoE06uLf3b8YRSYFhb4zM3I2reIfc+ssMz8G5NXWesmmOQA1ah8Hd0hwisJ
         8anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534183; x=1797138983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=Usd3sT+TfYgWBLJ98kfLAl+9Rg2V3z041WSyAIEw7y8na0RRGdspST/uFIFe8odVNq
         Z4WWuMentl8ZnCwxAkTLzrbCY4LEcfuCNWVxYv0zukN4z19GUVdUPBKi2Tv+D2uXr9Sk
         2eRqq3s2G/qqH5AaVRiPwg5ogKNLj8pMS+6fT1m9+YEWWmSWa4sSj8NHFsFi3dkJKANc
         Qo/tK3CpJU1Fmgtacjjx1cekpsKoKs5QvoqVok2k+uOLDKOb2JZRGET0MMrprBnlLqCL
         IOXRS5Npb2uHa4ISD5KTGULDHjWh/ZWyZTqCO/op5FDdVeHr14dGIQQPBmNd4jW7xLY1
         9ZUw==
X-Forwarded-Encrypted: i=1; AL+hErGKcuhKFZwKxWxHTrgQUzRv0nSsFu6Kx/enjuzCe66aKkYpTK+JWkuIw8iqmDYJFYFaTw4SGUrZ6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VvCA8t01OwFrlx0K3DkOz/hkg9jd9HM08XMaoRXs5IglVk8Gz
	rzbGWVLn1e4dmQBx5R/oPBatytqawsSIlSBm/nb67iAkREBSDfqoHYcrPwXpQmcV
X-Gm-Gg: AZFdTZc7XyZmOZrvkVzLsyBLrGX/nVsmI2RUXnDiBAzh7oHhM8gnYiRn1PVaT8S/C4M
	O5FuCB46/ljS+wQ/7vh6SRgGK+Kv4KkNLYZ9Dl6kurtG2rfDNbdyNlDpnKUnT8gWNifP5DWYkY2
	pOkB6y95A5bI42SO1v9aq8Ypy/2WXxlm5DrcXcHLCzENmpdlzW4YzVjTjqdXcg0vipxmwmCCeRH
	xkkTPk1KXd4iN8rkLKnEJBu00VcMM08kb4bcCqMyATVuKQmOyLrBM9VkQQs9VJ9mBnZpaT/jpnb
	RTAxcgNyhOx/OTIGRXVZy7Y7z4q7wjmPCZtU6nZOJeVachFurTQCr/USv+Mw7Yy0CyqwxhgOG8z
	kNKUOsvQtStT6I5IWvKfoc2aHx0JQhFgDT5t0xNfs+oYVuHnkSImPEAtsiUVf6YLVQNzpwBbdBb
	RzTfLRqalqgvQL9paxCpN/njtlL1xH7kWerj57xQuDkMTyUTiM5wH/Emn0Ml8Fz8qoF5UPCdfAR
	7YHnG5x2hwQEuITmvWRi4WcLzDRoYJryyrTBJuG+8D1LZXVRy2Q+izxZOHBJmaGALjQdW2BtsUP
	pXldOtGrn3hT2NtXdpow5DYCtVTTbdNKkYxJnztfWW8Px+pEX676VLe//wFg/GvtLeXavAK0Psu
	RvMLXqk0+HFaq8Bmjo4Pv87WY8nzlWQ==
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-3875211bd90mr6601042eec.16.1796534183545;
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:17 +0000
Subject: [PATCH v18 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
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
Message-Id: <20261206-sm7250-v18-6-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=880;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Iek0wPbNgnvA9RR3uq8PWC5Nc8mc9/VH/211tSNi/84=;
 b=p3JT5A6ehAGJTFOBopADuI6ZpQYK8nifBmmlvkkJd6WTnus4kowWyuk4PAIAotjaq1bwlDHEU
 OIFV5zul5O8BQsjMifbjberdJ+iW8J7owkhHZx9F7VtHWeo+QKOdBd0
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

