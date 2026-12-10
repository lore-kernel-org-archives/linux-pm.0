Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914861;
	b=O7xfz6kYDXMg/vbA4RbsbGW8Q3f2A/iy4h+tbcMFAOBVfUMwCQZ7PX/x4YUl554zqXCX
	 yTOXHgrWeomHlLMZEXOfY/al/a8wOueBO7Nk1fTwG8pNNsux79wwIRcrOExGX0IXu0Z0x
	 w7NBbiAu4wB/mo/RGjASndCzYWtqT6kmD4sOx43cLQ1G3ejpZyzvoBcCu1A1D9n16Ihnh
	 sODTPX6gSmHNBofb7VTxlffkEwJ0dTIKDOJpU14OvNy2yp0JMCzxDK55FEplY2McE+Af0
	 H6NRVVqH6CF2pNDJoREWuMMUvzrfcM91miX8kNYjfsy+7T3TytTzSDeUGk8vy5WQdtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
	b=tsvGTSAJUmKoS9WbGfzME0gsOYpFU4A28EzcANpPwQqsVpvnPeCMecFo+z6aDfspp0vs
	 7au9qgNCl1LWr0utdQy1BJG27lwlHYWfOl/OMN0AzU7gNVUO2Rgu2z8N0LZtpzB3YfLCX
	 xGiFfxUN+t0hTU6cZuZjiRnDTFAIuPPIB0V/8TfA2igWGdaJwnfd4PtkuBCx+8O4wD7nw
	 dK1wVtsNO1YXXT4WNzhjR+YHjt+H9rogc6mpPRdjEQbCD+B4+1OaIwdG+RT35cfPqEIup
	 eCuyzvMsGoY7M3pU2pvoQUpo3RPhCQbSF3tTE0Ubp3hXX0cCGzUke5Qo+QTqxHOFAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186DC606A6AC
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186DC606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso870466a12.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914859; x=1797519659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=ZDIVoXRlOREsf3cavOYp7/sYv5ae+OeiFrq73tpSo5Wcgabcg+eQX42BQRYeK8f/mu
         3p7VxTMjCRg5kkSDzZS28pos1SobRPKM/idNxWv0XWOgcvftTljxmfPGUOtGYSnoCDU3
         Nf0Ql693eHDOVAjStG3/bsNkGyGN1FstPj2GqaB89uPuaU4gTbUA28fxL5KyUSKL9cWC
         Ndrn5WC/YR/OvlAZSlaOv98xb5kExsW+spPcVczGVvJJuF1V9wwEIuROTwed5fN6UB8F
         DFHN0LyxDCTS6eJ4w7hWy2o40Dj5UuTBNFi+Qhbws/YZN9kFP0u79MgF8YvBp/coNUc+
         sdfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914859; x=1797519659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=A/J+Qk5R+iGF4WxNmkD3OE8VLsipOVCaleWzX9SD9qP/2OMiDXi2J7ndzr/r7ZIUHZ
         iAA1fGH7o06Bx1FMhgu4FQpkrAOUfR5sxqDFe0WUzydoVxXV92jJZD6tvHG/PBPzSH1s
         1Ea61v4PZNesbV8KcY4ne+/uSm1s4kmfkHLmeZVzZ9AtipY5Nhj23Bx+l1ya003i+Cfw
         wcgZWtGo3FkuAZ8yaFsV+X/8iVUNYgmFlQi70Jd91DIiyx/hOKCjivxEeVGMBNOcyBrX
         d82RtuhucaEjInvynV5B91o6nrkWL5rTJsT9qw30LURaqrc8lniCoHM4NqhMRD/huviK
         vm9w==
X-Forwarded-Encrypted: i=1; AL+hErH2FJ1bSiz6pWh1E1j/3+JBPH8C+/002pP/WRrU0hYfQBM5DGywIO1iNtVkbIx0TLqYQv5CNm2gew==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeTY3pkvHB7shtb7gO0zD5+0fJ24SMjSMc8YFvddP8yzSi7/Ss
	Peh4gCpj5KWrsZhRtxSb5usIf4vxwTgjJ2y6jNkcJ5YnfpBYX/85bSZK
X-Gm-Gg: AZFdTZf3IFxeuTnimXvFMpZ2CwEH3d+393cWaCoT0QIdq3aqiMjKpA7JSm2ZTPxyc75
	0ITUltFo/3DX2pQbYvxQXadc6C7e7y3rCZeYO1uQYOq3k1ztF5WDlMfyN/bxHkLcdlehs3udfC0
	65iR/MBzodClII6s477CCSLN3jEjRFk+plJtIUR7puI4/cEY9b/kgcBs+njCcDrteVxNlkpEhnP
	LFmaa004V3QBbjGOlzFYZ2tnJ5LF36QX/TRU3MvuJafnQoXqBFQJt4x+a0IZVxOrms5gYyCqoeK
	YKMO0bFXDMDLn78OOE5Bd8lHVEmTMDyy4DBckFkMtjROjI+HHvIDBsLBBOdMSEQMtljpYkEgu/a
	/zaPTemQkgsSMpFzCqqI9ICmje/sxKxFhhv12RR+pL4/CmgQHcA2ha01QM396IOTNFFDeWc5qd6
	d0c+cwMhua7RR46dOekMxYI5nJYiXwBYUjggCbm+Bfoern3R9e6TGLlrIlAXZi3PUuaTtiJQ/YT
	aIde+ROMbBtQUJlg8cBQTQm4V6TN5On30OTBxuPEcSNrvRTppzQZqq3YSp0bbfhCsq3kfBFVJj4
	LId32fA3g1zOJxxUjzkLHRui4PlvJx/vE5vwovQbsAyg7plVaYkyuByZA5Myr2ZhJKw7K9WJVML
	3WYsdwtRtsPd3bVrWpAU=
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr6494920a91.65.1796914859096;
        Thu, 10 Dec 2026 07:00:59 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:58 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 8/8] regulator: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:03 +0800
Message-ID: <20261210150003.853955-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index aa5ebe3750c9..9817d861256a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -345,11 +345,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
