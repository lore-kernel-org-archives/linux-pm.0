Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046394;
	b=3SgSTVGizacgZ25KGa7RHV0gautMJUSet6QdVfsvampcvCiodAvCLLtiY1L2zao2RwNl
	 Ck5O+5nS6pr3fGV7pOCjjbEQyns2ryXOY+3Dhx0wm5dP87UQrUPbzr9/GHa8YMvnkWE1n
	 FaZgV2qZqv9IqROFuvD+QlI/lQlCy5Wx+vck0bY2ABYBghtHXAEQzLdCG/haYZOOJ+JOr
	 UWD01mkuU2ur/7GI2vRbOuQGmWIcrRtTo3/5oENp8HMKaVU8vRR/O8YhR8Su9z+krbie+
	 2rQ5cVOeDdNjImlNnf6XboF6hHRNn7zjOVdiUmUT+YjaxF8P4METxJoDyNkbUgUDl5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
	b=fnxwb0ShT3PMQhrDUZ2CFzOwUHPOij4/NJFzoYv8I7hQ8yqH3qJz4tk3DLD3muJ1LmPk
	 5Y96EPb/EN14sAcHn1AEiGC6Lb2mFhapIyonyTT1IYl7FaWbIAM2/9yzUM6E4FO+wjTQ9
	 bhjv0tpE/0BNS4zKKanqlQh+ncpiG+rxDdrcy80yeBbHggyocPnYVccs68cUPTlnWgPiK
	 LqhEO4w238+QFBwuVms0BP+mAI7+eB7Jj3gOz2FmuUIZh9sIpd6Svr81M87FNO76XFTfj
	 DE7lgnxmfaL+55hF+d8TTVzQGfqA3xzEf8K+K5KKA39f1e6NjFUbF1N8/a8C8k0KDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC88B606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC88B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so9125169f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=CkXwieL2zToU2w9ntxi7r19jOGgeuGQZOEHeYMBNki88MRBnJGl5onW0BLJE+CqPzL
         mMaBg6vcB96q1rxcqrsnBl7WYw9/UkWT0KD6Bsr4xHh27FX1oUsCA9CIh/mws+ZoIzWr
         qrEABDNGXU4eRtZ/thnuYRYpffkvkm8Llwad2vP4HEHW3Cb6j7jvkEa3uLlYo+itUqfZ
         lE5/Z7QXx8yoOVvxpcBjSQfq3yEh69sTPwl5mYi0T08OcJO6bSpIJZSX2ynXsH/+XJei
         R40O8JSfC2egCo0NnXaOh4G5iTHbyG0iYmW3ACeF/IZsA3jgeXVGo9gHVp6w67deZtxy
         LbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=0OWbUNQ0leISyoiF7XRRYS2/9HPOXSAtjz0O+eM1vYmad403wMwAarC1YAXHzwoFlo
         Dx6x2z4F/VlndfrhF0b0t+MkqUTzHCk5GbOqpzdFVSmib/pBn9GRUUSFLFOcSseGH8zq
         tF0blrD0d9QRr03DsC3py3GIXhrbHfDhUoEIoV/wF12QIMM2uSnIovJO5JS+C8rZHSGu
         UeQcP8egHqvv3ou0rOH0uvF9NxS2ltqycL9c/K4ch55AW26o8TAqqYgmULoWlf+kWFRL
         FOZC0IGRgGmS7gv/vL3Xqdv5F/bckXiLzyoxVyfkzeYkHVz4MHMAoJTUT4DZsoyuZoFB
         /2gw==
X-Forwarded-Encrypted: i=1; AL+hErF+Ds1gE2xw8N8tFc3nIqrm3gCITVNGQvPTMEPdHGcjNcxHRfg5WwLRwqob051BTvhots2tlAy/6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qFUqp4wCLZikKbpD8mQDo1dbzbxSMrC7jH74V0EFIUVSnbG1m
	OTTU4Y3VuYrB394dHmyOSrZqlH/IZvU6mCpic2ThGmYHXsCMuJ7AooXZ
X-Gm-Gg: AZFdTZdH7+3wdgE+Bwb3cAGrYOT8u6Upp8jwjncBUFAgmsxdGXrORb3QcPmjGz4N+p5
	Kldj0uuQykn3knq+yMfIBlSczWNdz4/qFN8Df0hbkbqHwLgK8R9hx5as18AXGa9bNbmRZdWkkfA
	W5vG5ZjiBlvbkXgPla8zJDuGZjIMX0k/61CUy+8elzjfETSmmxa/e0CZFqanilMn2RFL73NlLY2
	zS71eTTqgVBn7Wisc7Yn8foEDYPrg9r9urSYS6Rhyiqx213jW2HFxH5kx5wSeE3vwYui0zlLAMa
	7RYRmR0of48sOSU5CcCnULpzxh/kBrvlyCV3RBChTGPP9RnN8QIfTxnZhR+XFvkL2gQW5cTOo8S
	qsKY/CpP72tNnv7/wOoN2ktWxl/QGugOiQVzQlIjA7K0EK8bWmg2HFx8NXiwUqA4Up0ije1yDLA
	PH2IirS83czsqf+rMbZjqLFBUldmN2Xeg1Kpk+tiroRXFACjcLhRBt9kdehfK09CiSe31ve4/00
	x7ygidz2ZqNC2FUQX2unroqP5PSvDEI5t7DYKYumxReTFoSvCfLUDNSck+GOWGXVPCG9bLUs2OU
	lEUxkG4nIaniABPPrms2wLUM1faGFAm2WWDByQ==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0

