Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=UOGIwP72TJCmgs93ojOouJ+razrPhJ/MWFeWAqftUnfNyd1HyqlT3dq3PhzIOHZN7+uK
	 /R5Su5AeX7qG4+b5QQMcZRkY7jPHlgVaYENm08FLLPNqJj6dQWKZMFLFm8MjAFP980A+C
	 4Q0EG4FgYEtUcR02nJnHueuNOF048xBboYHb5Uy5Dhp0+62WFn6go8JLQ6zLim1WAP4oA
	 BpSmwmvk16Tux7wQ8Rbjd1aaMOBILDG4ORHCNyuvH5cXfmO84OfXeLGClS5+s1fRoZFFU
	 y0Q04RtxuAcJ/gBuu0DdRc8pgbbqVj/t6WrvoKJTYZkDILqjQlY5VIs2HJf2X1k29WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
	b=RFwsyftXB1Tmf/t4PXsw30fQRvlGPj9EYv1+zwN2uXXI8EyKitHwRjXdmfl4yPRxUP/k
	 Y+emVk1uYjbS84ct/6wNyydmaTo37OQEj2wEE7FS+qbPVOdMd5XNH3oY22RxDoLyg6xZU
	 fB2SMj2DEbtigBwPa//B0IJIeC7QFfotHmB3z9rk6tJWiATaVlyirKJT4ZD10mEUyWfp9
	 g/bK7UTslIHGdQ0wD/mxk8aG7OmtvNSUby8b9bFNJSIzsDnC5bN1H2ydHIwUV3PCAP7eb
	 iLaPdwdHYTcrjrOnHEmN+v5hPFNbeSKCS7mZey2w6uhsiQpLKx5298/yqdIpSJDTAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D739A606A692
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D739A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55725f83eeso339426166b.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161681; x=1797766481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=VXRTDFChouo+V3yiIT/KThLVyuzIO1vODQOj2uJ/pkol1ERNKeSEfsEabZMYpmn5Ud
         kaNEVwH26ILoOOuoi3Vogi2aLcg25vZPSOKtoB5kKBJ2z4RPMSGL9liFphO1n0+XOSe+
         JdIEZ6DZRgjmIadRzuxIkUc86X6GMwOsyzP0kyQ/M81ph7LfiEMDAPC7Wgmh+9HImqgJ
         piIrkE/cvPg2lIIAQ+mkp+S6sTGRddlXIP5S+VHjhRMm6YhiywMSQyNbDKmo35iHey3d
         QYxYxyzGkP/HkeFja7CEwCy+I9s+jfHGtl/TN4OPpy2aR/Bpm3c4xVAqaBTTqwVaaLzn
         wpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161681; x=1797766481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=m7bTBR3G0BkPQTs8b5UeR3LnWvtIOKHoFcDPHKlrkDkx49vGY8vLbKeSNXUDiO/Zlt
         /FqYSAqGFsZaoty5FM9cgXxSdIRui5y6WNFNwSblsaiIrbjUCqx+Sr4XRWQ29aG1zX03
         0huotnFBNK3mkvq6RLbODxUc94Y05UgEu9jL17Y2sut4YFRBJl9Z7mWnvd+J1AtFXFnq
         O1C6erEaNi7Vn6vNkbOj4vCRgY7FjabB87ZDb+eZITc8+b9EOwu/eGVVOryAWrYSPszX
         5pqxXr9uUfWJQxiKOpialhkX+BcdqoRzULapf7ReToXimfMmAL31grg9XCO8haFGfCYo
         4jgQ==
X-Forwarded-Encrypted: i=1; AL+hErH4WDCEKP3tMAdX3bAnhXJ23JXmF30ihF/ZBgSg0ifmIfjsGrNGuTagPjVR9VX/+uY6Cru6fFrI4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvfw/x4Jn4YdU+glncaSwXajyUEiBOKoZxa7iNSzJZai8mw4Fl
	N8OgyRQ8U3X0fZE7G/JIPszT+cRp+W7uLzqFYYui1q1TXCgvspzjkw0R
X-Gm-Gg: AZFdTZcMfr2ywQGj8dYVOvLvJ2ypEgb8UMXYPFHaLkKeo7nuHsHiHqPs1EkvdqBSnKd
	gUa1ssYYksYqzl1DG5+jXR4Czs5ZERk7blk5wBEvT0egaeV5SA6BXWAdTbal078C4a2v3wYLH8y
	5BruMiUYcV0yLZGjf5IDzEguiAB1Wvsai/x/uVktu3y9zqcGh4s0Sn9W3t1sGqTk6xowEL9AbE0
	S9GZbU+msNU/dd/asNYlQTa+WxZAIxsiuxI9VoWgHNJweBCJqeK8HBMDvh7ikbGIPL5mlQjbI0w
	bjlp8vyapzxah7kJxcc+Y1yzgwN/7k0VNIy0zu7oWXENdJTEwt6NAvlOTv3oeOK1zowM8LErsr6
	v17ZbZgtK3tdhcfjq9pZZsMY++fwIsuXSNXQ/GhyceW7iuVlCiiD9O8pyQN4TivGpqEm4uRiz8a
	D5NJiVKAdppggDMdaURMcjWLXo8/kgs8/FvG0ubd9+pHXfMEMIGHHh2DP1DCC6y5I5veNCmJ0wc
	D0bTAh/RXCMqc0iFUK4UtNvlSK2JkZwZRdCyBnCSl3PdFig042j3etKsjYk++RxdBMHjoLRZxBj
	MyI6HYNuJr8u3k5ak1sy64VX9BkWAoJurQV1HF3JRgQizfW8
X-Received: by 2002:a17:907:d8e:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55edda78c8mr221303166b.20.1797161681064;
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181bb60sm56431466b.87.2026.12.13.03.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Sun, 13 Dec 2026 12:33:48 +0100
Message-ID: <20261213113411.2139181-14-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index d42777b7df8f..069e5417e10c 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -170,6 +170,10 @@ struct bcma_host_soc_data {
 	bool embedded_wlan;
 };
 
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -296,6 +300,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

