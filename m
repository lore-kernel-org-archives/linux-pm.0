Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161684;
	b=Z5ZYzWH6Eh7albCH9dyPCnjC0ATm4ut1Dkz+5XQQKSlWsy4Swd9kiA1GmjCIcMWkLnxs
	 1IQ4c8NU3D29XbY/Ber/yHLdn7F65bVqIZkUyphZeyH/mpiPcE4Y+LxRqWr874eJlbnuW
	 dA4aW2vBLkT+vXRZXBh0lHgcVbMZQyaiE5GtRY4Lk7x6kl9jbrOibBmdjWHnxSsmCswTU
	 VlloayqEGfUhbhmMh8yC5BWmJkofoMvUKKuPl3MCpjSSbTv8ubGcMJuYIr4x7UCRXf4X9
	 q1Z3glxcNJRgVxYpQ0ucH51axt7R6unRfBYV14LIDC2bEmwYKJULVoQplR7YckjgN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
	b=GjOE+MQDOq7LtWDvgxz9uf3+rcZ3/WQNsGSxJDAXJ6msyWehpPHwjyN6o3WSnG7sLkf1
	 nfj0GfXrFXDKAdjAq0lilkERNfQoCRE7zMuLP1tqVQ+ReHPhqk44SSO5nZggBGZgF0D6r
	 4VwJCcbFf8Gs5spCe7dfHKUpSngOW/KE2VBaZHAc5oD5ApSdL3rqiCV95aTMnPvQFDwiI
	 Lt9qeQ5umCHkQWgT/svYcNAfaA6uFMPdwVSE4sgABLAa77lLj1a/pSbEqz+yoCswQXsJ4
	 9n/6HucbABmcLXun+OWhvmpNMQd2+XeZy7QaQWT6yyMoAr/z9+208cZZNmuXG7Qjv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF1760A2635
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF1760A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2650611a12.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=UV2s3YS4LhU1pFv2O/t+9Yze3kE+VcuiO/ypcWsZgTs9sj3rcQNp05nNSXVllgJ5OE
         AhZGzyGr8f+klqmnwkJx7nNWHh+XdiDzEvHXMvC6+M4Fxo6GiRIDRvcCqzBbku+4n93Z
         y0QjLQWZhtG8KgQP5UK4h8paPD3K555+PYqN8PmAFc27PEw5/rxtObnYrb35s1FmAH4B
         xdR5dgZ1QgXdnIL1QJCD8N6mPESqJ+dR3ft3ghW2KSCthniW7scwuxcWof4bQGBX/lSw
         gBnusD3akLOuZzogCFZvTpwrBNn6LmJ0mchR9pCRnG9oSOyQylM3SFAkVZoBJxUV9rf4
         Q9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=l6F5AUoDVzvLDxjRDneoMseJaqv91FrMYnLqDLnpVsm1sgYICgV72PtS4fgLzM2cKc
         NfruDO2Updj7icdCizrrcVz80Mpu9TIFJ0QQE77DuHz3JVxi5xAqiSD9Bcj47pE3/Kyv
         Rs2ygO8ClJoJrjq+Wfu+aCyIsmkX5Z/SCx7W4Y8WN6iNZvMBPF3ATW3EXXXuTC7XV1cX
         4HGMqfTEiwySQPImK7gOFTibSOYqtDMk4+84gXV/Ok6WH/JpF5rgF0d1gGTYKA7AjZyM
         6JId8TkPhUf5J5D9VLCQlnK9WEn91YdVTI2JqcVDGTYkQtJPrw8L8w8iAIscZfFoHHnE
         xjGg==
X-Forwarded-Encrypted: i=1; AL+hErFMN2nCvbBM1rahF+xzqAhV0LSMW3TcDd9S3f9pVd8/ilIHULKtxnyZxvk9l03/qpBJolo1jSZ7HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyB7PgD8QR/eiNCsiUWF2Ke2kh8cXGxb4aYy6w3ckEojAiQyGT
	3O/NAPTIDV6uBfzToz8nQsqTBXuXiWMXbmtfNpmwrPiVOfftINyBXKZ6
X-Gm-Gg: AZFdTZfVSzKJEQFBIKgGh5idaooHFmbmUkh5/Vi7wH/fWDpL17RukT+3qUk59EE7uCF
	5jYcr3B4uSsmryqP/nCsm1OJnXr2wXHouoKC55XfxIWYyE2pv2PGjMO60eIZIps7vi+u1mighCJ
	8BiRYjqjw4EiwincKdVX4w0+veLjMlyTEZ5lx1607HYTHU9VdHGJlCSiT4v373YwHuUZgys7ETO
	3NdGTQz1K2ojOs3LZP+iUrX0pVl30oyxjk9s+ZlYIGK9fK9RC5div8M6YWTs2IZB0Lz32OTNG2S
	vgW/J2tNHXhjI1VmZnpZJiXC2rGUSwLmYOE/L8QjCfIIiPjhP2zh6eLNB9EcHll+ga6m2i7EVoW
	jRsjrPQKpZMbXgKedsetlhGbAsL++nmaHR6IHm4H8L00/KX83GstKsXsn5ZSQMvfeWuIeZDabPb
	Z7kH7hiTFBmbxTmjilDRg9uW1BXmHI6MqqSzbu8SKZbA6iA0XS4kRV6unsK9+yuZoUBm7wSsDOj
	IiwtEQK3uHM1XWPgMfN6IbmNzsqeB6zaOvAGfuXwWp1Jkt7ix2PwSJyzMq9ZyLIJsR+rVTIdNqz
	X2xRh/E0JIJYfFTxFQpJ8cDhaJrTJeE/QaeTn2uBwH0uJGU=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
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
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1

