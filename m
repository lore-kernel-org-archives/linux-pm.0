Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046403;
	b=1ycMAJy5XAIExxES4oCbPBBmj0V/W4FL6WtrhvInj4zfqwS/eNglWr66yGfxYWj8DHRZ
	 1qhyWWPwwQQjAc+Ms0RZBl557Y7xaYSY6S+7nnbFiJbDxxSJnvDCVQ01zLvAyd5Rxp/yu
	 sHUSukwp+6sAYnyen3fNB2gfL3Su59S/fUcaNxy7gb121njEn+gSJZNDiCW+13GtZItbC
	 KMF8KqzzMpDphgsMYRnWsBtvAn+VnChF86vUrptyUzePtD9b4Lv6/g1xMBlagBDktp2GS
	 PFVpH+2/L2hq3E+6Cqqpcnl+B4FUk+UT7CgN6/U1eDvNrUVRUrWSC82KV9mTY0TCEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
	b=kPnW9uG72pjdh+yr61vQK55sk/cmGF0bRoZS4Zi6EJ176vZlXpRRriW2d+oHiwm2rEzG
	 PbqpswrBV4PsBNbFdBD/nb/+hPRgOOig5Li7rMQZBpdiTIL1tldzkOwwdxqO8g1MkGdyU
	 PlHSnco7AR0RuNWBgdfpvF3Ekt5JXK0f+haU3sMm6vDqSOkFB2kMJSOYGvAc0qDzoEx16
	 d2WI+nIdmFwHbUUff99/fuulZn9iA98veL1jn1x50RlqIgBDBHgQq+GWIrzkMY2eEyz+d
	 IeQeC+zS2VPLdBu5NSu2Rcj97q5jhVjcTMNa4fQUF9Hv+9C9PvxQIHJQaKRlfAEBfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B114F606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B114F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso9258826f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=lz4SDoM6TAZPemjof6PfvgzSM1pMNaKQVvesoh5c19H8Ak1LwofwHmv52HypPthC5L
         qt6a/uiPcT86jOY8Zs64CBzyfVI7IISrOeZU8WdoyrtkRDPvsSCyXeFBmq6ZC15oV/AA
         4gtdGNHlkAr3C6mu1+3wwyVBTMztnMxyXmV9e4Xu+nLeohzge8NK5zkfGsrko8iOepZp
         gWp739BzABdmHhMIp2ZeX31WOMKQyxI6XjwyTat54hahZ9FFvu+y5r4Loy9DUah5Dsl/
         o3a57lupAaIxP6JOYmVZNAc2zavHAmvlFVBBmJli2xxRclfBNtyGB9i2SE6yfDm1qZr6
         aGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=AR3JJombrzEBe5bVcypK5C+BTuNHfka4AwTs3pr0zN7GDNAe3UJ7IFCzkm65J/cWc6
         K7kD8Hh8TFDQeLQJ6zfMwJKW6MX8Bray6Bi0JkOE8s/WuU5aZF4YFHkuounCeL/N1qDK
         k9I3Wy9JciOiFwx4kxNO+PRU9tQC+kna06Fosm6Rd0nIiUqDf2OAAV/HJeetO8B5Jd4s
         1FHaBxWvGvkYJlr5rJVbahw25UQ+XiQccdLuaGKmk2+2FxBSSUKOkqBBC2t9eN2UWpMz
         PJvc96UfxzsLeHkTDsivGPJPRhYG/SVWSZ56WWvdcPdjtaKNZDbcwEgTolFn7C2VIrlK
         y9NA==
X-Forwarded-Encrypted: i=1; AL+hErHV9EJP+SKZEHJ68bOFqa07v6/wpa8BQUz+y8jGgT/72YPr0fdJdEA+hgVJ5Gp6xy3FEj/IFU/MiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nr8h0iI23dsRlThvWgs5NL0qA+v35mluayTTenEV6OdWV0x1Q
	lwkpu/OLUmWDPhG6So3AIqz03dIjL3eYTmhZ6OqE3SakD3m1BAKxN9Kk
X-Gm-Gg: AZFdTZdT/4PVdbtam+I9qh3X160xBa8yXrvZ9nNoeN57ZFmMLBS3OTzfrZtWipYFY9h
	A70JCaKwsx7nmaPBx8NPmkdd3/zIrqet7+hpXJpkai2MaMUr0DFcMYl1nmV/zKfPCLmSvOwgFl1
	jmlyaUiSbx9IIPeAcxJoSDPSKVXjs0aZVEjYSrtVTyB2b2worUxckeIJ4mtdnXTwTEK9HLS/oHy
	MSEySR1hATwmWrK3wBpU1s94DJyryzG4QDvrIg2msyoyZtOvFu6a1wFcjEnRJObfI0ons7uVNcR
	cHxzwv8wZmfSA4fuCO7+Tzo9FMV8xlYz2DjUdR2wcoF24UI9Ar6PGBmVlxz1dumHIVEUu3Va90I
	mrnHXpS0IrJcVfwXj0aTv/p0qnNsINDTgA6n2ptaW4fCqb1n3TN11eeFKGAzlmDS8/OwrO5mqMl
	hu/Qnq3jIUJCctz3/KENm+ReiFbBWco0nCF/FN7Jtk9pobelEUOHUWh8ZxteAEJxQZWTw7PNSiX
	k9RNJ6HHxvlDe2xpzxRc45KKtXcaTfZiekQ+Q43QgP6Kct6oJ9iOcpv+W80zmo2kAvk+mLipPUH
	c6cY8cQFO1rnzQ8MNXClFT47KmZwIqVqB8lKzQ==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0

