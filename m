Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=Wkalch3dN0vkHmt/Bt6ecoP92t7THazyBOkHN2X/xXUJN2wxJNHcPPyL8mHaHdjrltuw
	 UgvEF30FM6G//FLGTJnCoZdkm13/XrHTd5z59hqL9i9XOO8TxzlBF5s/hKAmTJEXblH9J
	 HhzLJPB+OMG698hoYV3GJr5yxMT5Kp9v+0M8hNyZdEn5K7NwWOdxVbnWv7jUBKXQxSDa1
	 0SHD6chioQWiWj7o0lPAiTab/+IZSe0o+rXUDzxVSm4tdZFB6r31QACYCoE7MmNaaSXPg
	 sohbqeHWxf0svwtSAE0LW1FZWJ6hqaPTNXT3v0LwLS1S4BMCu1X5pz2O+fyfAsI369A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=Y1sdxgTRV+HYPPTesMIMJZhV+Kh2RsQBwzEddhyz+ld7Gs7lJLraatgeuj6o9Ey9T1sN
	 Wbn5Vvjox32jXyBnWOweER/SnMuCgWHYooneRi3AXnabchPu3jzy2A19eWpCE89XK4wpc
	 TSAZAC3037f+NNNthhJ5kZzjnoDgtDmCLBRywVQR37dqzy3r7k1Kt6lk7bUEZbtO30OW7
	 5Z96b0q37NcRGLLp/B1/31ruCq40kKT7WPWSCKQbafQQQDvCRD7WIQEJpiGH3boS/2i0k
	 5W3oubhLd+TcqrJr145jyOMJUxDUDem5POsaWCOI9ZcgmBTmACMYv7Nz97w8oMDR9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1B2606A68C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1B2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so6185074a12.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=05hhJVEfwBl4Qrrap2EMbqdlq8aEwepVNlq3yBoO2i9OgmclPUIiifyboiBkXj5fHT
         5JAW/ViaDa2VDZkUzvKJm2o3MgNLAYv280U5fes7aJacvn0ASX6i+IuOnnjejFIfMMv8
         3GabuSW72nW6GwxKPNOGBPcoKtoMdszFq7GcOSTOX7XPZUfZ9sZk9QFSGR0FsHmOdaeW
         9xB8YBqaHmXOdRvP4F01H7sLmxDWr1iW+lwTkMljtBewT8iVrH+tWREZ6FrxLbCR2iYW
         Xc5iiYBZdRNXKzxF+SAtWMv8Tl78+Van4zHd+sE0uO7ZuGNRaskfEjuKwIsvH+o29pcd
         vI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=KV413Lk1W8Y34OfAcTapoP55n3juSLKRpRtBREJzdlC76kPJmO7BSfxibbyDaEicxy
         LjEI96ir5cliTk8YPm4f0hVB6Qtt4LxkE4zuV98SMEjl2bLBUal3hLRjl7nR6g753zVw
         YU+9pzV3fGrDRxBC4Hg50SfK7jE6IgOKnrjyBQkqRZBL8/0/nzyvvGjoFYBfqnw5mQ/X
         lxpTvRYOHT8MYFXyhaKL79ENJ810VmO6lv3uhgCfVOXvTI8h74wtQ99R0TwmCDIMKJDj
         jLWL0x/TXRgNUaKfPTIaeeHYHX5dGfk5StPvjKcABGEEHxjn/0AiGLy8FOffcrJET18s
         cKtw==
X-Forwarded-Encrypted: i=1; AL+hErEYCkBjnz+h6/NWD5AdXDpUMMMrFtjUC+qQhYbVPHAfWrP9vCmIPF6dJw8D7GdohQR/YV7j04dBLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9yE5+z9CbO7l/eAtny+XUUZsjLJFqJQ85kOzQlFTedgGxJyO90
	0I6ajU99CPHdbLtNRXHGUpTJWyK4F210d6csW4s5jdo8iQw1FtyuIUS9
X-Gm-Gg: AZFdTZcrDvf2yxVzFTHKoQeQeIJbtCljvsc28wW5R2ISKdPQ2P1B29rHWqLxlWxB6rE
	/UrOHg0+eHWSkSpyFuYlaY/jOw9GElr2gXvW1sXokZrmTsM3enoepmby1PTTY+y2R1xwKoIvVG/
	JqWyMWJrbyky8bhx8b34DsDY9Iwpc+ToUm030AzHqZ/QdR2VARKaYNdICBc/NGgUpIDXFjZ9RMW
	RC8hfneNWNtEs5oHQF14KmZQS8GDfMNFkd4/N6naPeHJ5J0LKGPeWC78y0hpjQ1D4vCPEJ2Nr2a
	ZL1l1ntKA17UFx87IOfoDuLAtdtXARnXIHKXqxkDLMZL2+JqbQhcHfPGV2WaSQqHqhWvLcjHknw
	PayUImeA8Bq9+iRrJHFrYX30NDZV3wygf3J2xe7pWl2gAI3CM3ANECWjFmQZQS75DBaxLWj5mZq
	RRW/198FS6qhjGshJrIAwnV20txFrOrLAZlrVxQLj82zmVQnmg4N9DYM1oDZxRqKQmZmzqV3ebD
	42OJvMxwbAJoEH+E9ZFkyRKEo8t3TMY8r5q4P9n5sV7ZZTfxVj25L8Vgv5i40CruKIstTFk5Jmn
	nIr8JFQih1D8Hc8wetZbXSMhDf5LPhalg1XEEg==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

