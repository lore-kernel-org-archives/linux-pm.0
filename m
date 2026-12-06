Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534165;
	b=O9PUYjjapLP/L5rcJ+kHHM4sTDYeDwj16G0XfciOZd3LgKKBv+mnj89ORUV2GDd7iZzz
	 hcL2dSTuzIIF9473BkMqtugVh9E1ZV9C2G0DdbIaGCldppibERQOwW8D7huwR0IF8iJpj
	 A6gaNpcmDuVafgUHb1/CqvOORCanB+Y6I4B40yakE3vLrsmnHmZUEBl/a/EKYt7Pgcnrb
	 hqQ8P34mYoLLlwLQVj4HV/7DcmzO/J3+8hl2YWYON3e7Hl2TcK5dWLHwQuNnk3M+sN6XV
	 GiMFnMqrlIVuHMxJuo6UQikrxuw0Iek6kTLrj8bug7IbqnPaBAuV1ZUFBaDhMHnnvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
	b=yx9bxyrCecAId13f8FUi6DwDYMf7PrPxwrNbiTIwr9iJ5aEindC9Mt97KP/lXJNmSWH2
	 3bj083V4yoACwtbFXQlNzH66AxVzJDloq+kq+/FI/WYvgw1fzBNZqEAB+gxJt6Ch32/pe
	 /LkzCYcVOpIdyioBz4vEwfCUXwR647fUdhOHhTooE9CATCKRF8SktXZ0Ek8mirzCGdG2k
	 FPrbH/hcTLsmXCZar1lEANZzUX6Qgotf9SWF09bd+ePEofTeulBkcg8NkD0/rAmtNJTO9
	 onS9gm4tYkJ3YSwVpAwO3i87wvO0/dc4zpslFlE7uCY7utUOqpN0Vd7A594fOVeB3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3998606A330
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3998606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so3265999eec.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534164; x=1797138964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=0tgnKmBeOC+UcB/by+DbRmijqKTirWbTfj+/DPMNLO2TK8fz16T57Wk8+pCl0/0JuZ
         gZGoT9dFjs75mvcV2UrMyr0F9Tot9EmQCyft7q96G4BuC4OFnuFhb9DroWiU6xmlvMBH
         4E2cLFQAkUDMpETvzFDWFsy3+jYB7OUPfZdwyi1xwv+A22dM30Yeun74KZdrhRAInA4N
         +P8tM8K0k3GS9XyJgKeeVkgOhATnOe0wvnFYtNi1I482qhvyEZibV2nTnMfdu+X35I0f
         +4QDv5VK9lOxYzBuCaLTogkesjWYpjUnD/QlH1nA1Yg+0W9G9uLDvjBU0/MUbpkV47SN
         NXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534164; x=1797138964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=LT+ULDcRlgDuVsd5Gut+ErcXV6cY1zGHMPcz4z7gfvV0DJC/j/3cdsPC9QbbALYrhU
         U/ZtRZ0DDMXGWuypRY2U00OASiiIIKmP5IpftYIEJKmaZJSvLFef+fVu2kV5N92HNW4h
         OxmmyKPDrMdQi4BcgsYoK8d306Qfzmxu3kZDdMPVzEXIHBZOo7n7j+tE4aXEW39GYNoR
         aaB2akNXQ9/73SPVQYCWoGLlrbLoFvR+DQdodZAJGloFnas+moplELVARbrqa6azIu1P
         ZcQlRhufBi+C2IkORd2TgLXUqWIt7waWuHq5AZBo1TdG/q7KvZ1+GU4VQHbbt+KNxN04
         6vBA==
X-Forwarded-Encrypted: i=1; AL+hErGG9o3uYQ3PC8JLJVpvxr94VLQKOuWcnIV28h9e3ep/f+4o7H11Pu2K6N93eoM43d/gsajvR+q8uQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpM55L6h3vIYPG/F+nvgfF/F1DTSc+KBg/PTLdQZmjvVqucKxb
	uhzR34C64bxkUTJpshsDEONy5P9zYna4CtnfS2UndAAa3UgCYinBWyG4/qdGljE4
X-Gm-Gg: AZFdTZfSXDoo+BWx8X5+Mec+s+XC7nGDrmRcGBFIRCopoi80tP22ztW5u5oNmht2rSD
	eW+bES+/WRltStXVv+8WpD/lBcJxqrOCcbcZpGpwWIVgmeZBUsEYXB6ybZoAXD24rtxc4bXX5Ec
	Z2Nwcpoi7nL9u4QS2zagq4gSmIH9gnf3ivgDyeKgfcFyW6MxaITvwlWKx5eJ9CpWw4dNQoclYnD
	KJLIEq315qfCqv8hkOrPqB3ZMpdkIzI75o+OVY4lryKHc2f8uVDl3G/S4MiTXOmwhSTzpXFJQlm
	SQFMYBwM+hV4drCI+rGk3WUuUIpVaADasaCIqD2RJb+DhG1aglVEVIaqGJUwYt0du3SMGYki62i
	zILT7Mq5ox7yvrZcwdvHAYzse6whgF+XEly753C8vFBDP9EVYR3u/Ola7ATFFf/yJQugVgsPYUY
	uH6sNVRJF30xRye7dO7IzgpaT7QKh7EeirIn+SrIWV4gPY6/QeyiOhUW4Te+aqAQozRlpKW8dwP
	87UIMocejW06/bbb2lCx5dIBpLbqIa9x3HFFl6eMl+Ewh5DJy49ym5PVlV2Iu9vPvsVr5x/vjD8
	g5sUPFMWsHMnYiXsf7GXHB5UmGZBAD3cs3jE19f/ll8MSK2+Juqf13tF4Cfm5llwHdzBCt4/ju3
	fFGN2uRPtNFfcKNqo5qZ+BQV1d8LG
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr9582747eec.14.1796534164092;
        Sat, 05 Dec 2026 21:16:04 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:03 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:15 +0000
Subject: [PATCH v18 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261206-sm7250-v18-4-954befb935bb@gmail.com>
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
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=833;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtKuoR3ySOVkH/ZCrsLxwkdKTJY/dBdjl4ns7Mty/xA=;
 b=st8qVEjnyzLyBzacSQ0YXVgNjLZ0dpLl587ASM4i6DQ/UtPPx2PkX3LTiWw1DM9d3atj5xEpI
 L0/8ZplgQGjBM6Q49f7oWUxNiBKgyx69xemQ/1wRzWGvHZbmATtZgjN
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

