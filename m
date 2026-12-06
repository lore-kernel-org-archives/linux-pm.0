Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534194;
	b=KpJjaH4d9PEqbc9evPZnbXuT8bk6fHmF2CWbgNEPi/zWlbsW+gPgV9gkffWRoF52ETlW
	 nlKN5318Jwn5wqUsQbgwLSEU8ln9/8C3uGV+dHvUoi1lf7j7l9bWXU3scXbk1LDEDAi59
	 v0uo9+KrnRQsVDZ4/ppK9yl1S9+X/JdbxjqRZLwQI1hncyIHFMN2oC/NsTFXxaemraFLi
	 ArdG/gQ/L+3vvy23ayHgXtLNTSH7+aZZrKk8FJTCPEn6Kq0kUOdqY71SlQSKxb6oeBE81
	 WeN63VB3j7X3/QfZIn+F+TyNpl08npif8T7UPWAHafz4aLZsvrRbdbQJ8BvADsEyawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
	b=5qaKTlAC62/T9medqrA9t+SL++gMaqLIy2NeIh/dAC2pd+M3On+vcWAe1sd6RnHQTF9p
	 79Mw8yAEz28URi4SMt8YQASo/ck7wE5oI794rJYLd82OvV2q2Qkj2z9EbuRqM1lCXA24H
	 H4QAdcRoo+qHKKlAhwnv3HbNpHCZyE4ffvfYPbcwyLOLN1pph5c48nlc/PYfdWClyzD1T
	 1/peheHdNK5YNAm6F/ph+BdjBYsOO4hgIZsRW6BHAZeEnB1v+sAVNZMu+XPmA9r5X711U
	 lfZks6Yms9D8K/AfofuVV+xvWBCzxPjy7L8G8EVtZpfBMzletWnDziP6rUZplwiHZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264EA606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so3713103eec.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534193; x=1797138993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=aa+musZiCCWdfGPZEzH9lJw5wfjlxlw0mJEbCSTjubTgoOMMG8FFwRjKQW5U/nkXaG
         frjtEb5bc3VrWIA1DHNgGoPsOVSHMwfNZ9ORoa8r1t+Z4YSeg1b8ymiLNnEKUR7bltxx
         5tkzDetr/Mrz8AtG7JNVPBnjhY6i/QkLg8C0gIiTrw6TtPyhdyX7lGG6UV2hDlVopeme
         oNtL//XpwKnAypRT3k+3BXwuHzPmFXpeeq3lyuwVh6WgwPkQRu0i2z4bwf6gYXUh4x9F
         3WQZPqLx5nrIBA7wM/XlgO4WZhEj09tlXmljxZNxjf2uxjfcm1EHthbgnARG2KQpMLRo
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534193; x=1797138993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=Tz7RnIuEdU0R4VvTNDtGuK5km/3I5WEtBF0YJbIIEV8v/Osp8y+uQa66KhGBSyDX5U
         IA6X1Qx5cGXJeSC0eQAeqVPJK5Es2doG5vigaakE588UjiLNXsBO6cWM0dBqgOfMzikt
         x+NxWerZF4ZKG7jgQzxbRhwuHUXfBhblgbyrww73R1Uv5Wyo3L3O06slfLxvxXt80b4E
         pe8ocXk8hhDSaF8SCuAg+WFI0huz5uZ3qEr4353c1KB5ifDtHzo6tHnHf2/OLP4eHrI2
         v3o1EpimW2qwgfm2KUW6rgsYS4uKVP2cl4YOB8dk4OHZOdZIEDDPWZbmaWH2bu1IKBYC
         fUFQ==
X-Forwarded-Encrypted: i=1; AL+hErGSqUBO/pT6DLeAxajAsUNZ/PC6L+dZu+pN1sHkJlva2KowBhqjiVb8ApV4DGsdm1B8BvG+lrEXuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8obCCW85hXnhoMix1IK/x6PcVCM6COUrQrkzCR0oK0zpAWHa+
	EXpovcdNpYXH4THez18PjJHwHD/sQ5N26x1L0yzYJ5z0WPrCz6GKqe0VuuD1bGHB
X-Gm-Gg: AZFdTZcPH++mTqtefQ0l/32lp/DBgfAASK+rzRH+tRyrjnuBpsSeTt04nuBi2JAaGyu
	dLj5410pOW6LuHZ7EoGRgjwD9yb27gcG+29HywjVbQt0OyztMmMV43kZx3h3JNo3OXF39bTqXrG
	bHYQul92SibLUo37RavF4rxv2lOWamte8GZCAHjABqnOtaPTbTJytvCziB6MU0jIietdVuGmeg2
	efsxbHTb0tyRIo8RiEi0IAm2D4jwsLxBq9CGwS/1XVJDSpf5P4JoKzPOa62R8YK1qgkvlqtT8tf
	78u6kIKVWe0mt9n+37EPGXJfIBM91aUdhWpQV5KsKuRTQLvmVlRA7DD/r2MNAlJ3d4Lo3Y0XpRG
	oAtiJfXfeeQlwRkHBMTvynScQFVQSUnOGesU42slgCGJfOZSheI8+6wzLhv0h9/+Ly1OCOR9ps7
	VW4MBWmvTA3K3cfeCQwVJ0M9ggv3gcEdEv21pOamMXcWpeV5qWy4Yq4GA5d5m74FhtQAT93FHAM
	Mk+qqtpKJ+mjo86EB/tHicxn7iYBr/n4uwHrE3g9OkncJmTsY2XZ44svdkv/H24DGyUdxbVd1Cu
	Ql5mOe8z6UVVouW0uKaYjHc9B6Kgo8CXlu7oKENSwZ2klyrUaijJjsdi7JHvjTR0FfO80B5uw/1
	SM1UdKlc=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr7430884eec.33.1796534193283;
        Sat, 05 Dec 2026 21:16:33 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:32 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:18 +0000
Subject: [PATCH v18 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261206-sm7250-v18-7-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=1196;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=147AtSBGxFF0QYhXl0NHCsAVFha5o1ybZnYo6HBnHx4=;
 b=5Nq+52HCZ5wPrkIRis8wauIv06SnQ5D3KKFiSH6lVwEtcTYrfG7Rw1URpVDLi528lAxAbyfHL
 1lvK3+jSZrhBxeueofp9PqhhTKpaKkMasPX8N0ZgjKypXLlJGH9QF5/
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

