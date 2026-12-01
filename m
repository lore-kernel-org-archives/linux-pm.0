Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133172;
	b=TOXCxXChvI0zxc2Y2GMJsVFz7KiLKDyOUZzaNC1HoSv8/3dwZdXTpDBiPkDljtMBK3Mw
	 rwfo3CoSSQBevuujY5TaqLRlfinqOQIiWDivvHrqkn8lYHk4YDiIUetHxCVS/zrcja+Hi
	 tcMwSR9l9rahQ5SKyuQxWGX1Jl6wTNuSZJNFWA6NiaZfVLDYR8AFAQT6WJgQQBEdi+eCY
	 sA3tP+yl21RUTrwaMOODA0wG9JX8TD2YGSwcgPQ0+DaQhrs2bBcNzj87jLtVnOCGpknGA
	 w5xLkJeEJswcpYzcL0sjoPIAFFyKK6kohY96U0OC/i4lYyrVosB7mgTQGyPJiJ5Ra2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=tYhr9Ov3KlAh0223Ka5VnWQeT/W9qrjOi0F7jX6LPN4iAOQMCUsy5bOak7e0bTFdpCKZ
	 Ne1BHJAhAo5qJMjLNO+dp4scar5O8YRykSXRtZ9kINdxAoek+Uk2kU0b/hzL8M6f2WnGO
	 ebIioMV430uCdEanFa0GMKo46xe5+GyvtQq5XtRPIE5JAvVlvR+/+C1pkRpVd+XLMPUyv
	 RqnNrL1eujB7HUdyGOW1kAD/0X8GgQutGnm4bDj/ktcKBai3p0VkVQkGaxuBmjY0rRXEH
	 vQZtd1Ahm9Eky1kXFaVzeJadUKyEgtGHN8v2anY7WpZxq9mbZiucmJWQIFI5CauRWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AA0606A32D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so19263403c88.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133172; x=1796737972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=yclKopP7HAGSvGLUENIVjIZYFhpuE8xH4giUM3Qf6/kcq0jqBENokhPIHu5dXJUOoO
         b7ZSQH6wTTgiPAnkm+SoX2XmnENjTDZdEvVvfIIU1HEGKQHD1M7TlrQvifje/345zNeM
         FXmev2UNOHlG8UZ18JYHe48z8aem6rj+Uio+9qvUk9WhT9f1u2ux7J/wpGHuYOOeUNOh
         UXzAj002XXkIpyEVayRaUZkV2sr1vAXo99S/1lSLNc3I4dWbQe8LkutvGYJpFSTC0kL0
         4nWkxac0W64isDhqBa+ClN6U57plgS/2inhMUv6aWb2AKNUBqsev7EJxSYWvGwBKMsre
         UBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133172; x=1796737972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=N6yK6HqtNFb44pV2kn+Ny1X+cgZQoGiLt4WmLKoZ79UIWCbfHq0fu0CMr62W2UNNPI
         ZjMbgIM3SYYAN+A3bFGgiiVgpjvTE+sqN64ZfWrdXReNj9jhgHQNvOflW7ska1eTF21d
         VDW1hx4XzBQf/PzFnWqsyGI/oMXhULkKjOJ+quIwacJD+ZAEINOAqbYFcMpNCyERjAyo
         fSPIKFmNRuOhfGpS+nLJuzxzUlYWd/tkE11D/3fT+0f08JGJT4C1ltOTYGXv6uMMLJKj
         cpkYuYuV5Uf2V7Yj1X9oprYf9xLLiOx7uLz8YS0Oa1q4FzD8ReMI2GFt+fbt5e7lrCap
         dQnQ==
X-Forwarded-Encrypted: i=1; AL+hErHUGY78jpQQxKRabhIE0sq0yKla6hAqCN+8xDoCVHXIwXFUjApbLP/yrx3KL83u10agby+TNz7nQw==@vger.kernel.org
X-Gm-Message-State: APuU4Z81a4cuUGI/auPMIlQjPe+coCFq9Rva8x72tJqtrqG8DmS2D8S1
	7AwLSosKzwCvP0/uhO7OOWtjz3fSgMzKagJ2Mtz32qK1aiTFG3oqgTBn
X-Gm-Gg: AZFdTZf5WC5bwhB2b9syDxkvXVsuga0LrsaooO2Z8DEvjDsYylSlWvJQfHsz+DWgJqW
	TUn7aywo/DizhYHY9J4zSjEaOPoVuqGSdjYO5TteJ8fA1CBDwK2IcrMdkVU/2qIHPKeuwF02Mhj
	k6XDt1xdDbqx2IPeLDlA2xwlSGYwWMOvt0dZZ/dMbRga5AktBZ/phe9aPPH9TnlGBz98HY9EMXH
	VNJyhov2o5x9oDcSpghWGv8KT8kw2sXpq0SaMyKcbpJo91N4fsE/I57NNR9m7dbHsNYT0gN8s5E
	OGAw6b11zD3OKd4kN4nOTTl720FF2yi7sZtwvAZG+u/bdmTiPISA+D6rKQXfKBaTFvFUXjFoN2Z
	Rh1Cz0fubV67Z3MinzAChhwmMysnmZoV+qDBkjkLpp/jnC+T8NZSZuvGjYGDZF5jeayk5+pp9V4
	Of1wfTsyA85j9azm1C8+fKlyTr+T1arMdrnF/YBZ2/CUM48NwCf9QYc6Um73UtARzO7/jtH2r0w
	IMRiDBdr+Vlq5Zvazo1DSqxVgMUfcSjglW1c5uXJiO40zEn1ln81dVG+9S88K+/mGT/mfBopRbt
	72XYgDKBc8JTI5OMpLK6mv5+FWKVnvtKCHbPhXT9ra+afpMgQV2jEMXv4hmvytlpdIp4atu13my
	Aiect9Ts=
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr35292671eec.16.1796133171304;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:42 +0000
Subject: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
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
Message-Id: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=2KIlC3jiBagKT7OnNRO1qXmud4KqVk6inp8fIRYWnVGMzyZEi0h18vw7BwKZozctn8k4cMWtz
 u1f7EFs5ih1C/baePRIxuj71xJHIKawec3YIM1Djtqr4V+bww0oxlv8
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

