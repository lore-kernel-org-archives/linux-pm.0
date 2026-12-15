Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374344;
	b=NQVX0w+sbTT9v4PQyQI4ws5h3wpIZjP1b8sjA0GSAhbubPye1PcmFMy9gM8ze6QWaycF
	 0sXJTN7Hb47jU1eTqQTMbbAqQxBohWBjReEcwbo2xOVLzXcPMIFFszwa/S1XBPVMUyI8w
	 LBckNac3gWrDzhv1M71F0yNCNcHnceqzBc3KnC8yQWRfckRTarWSAYFDQpHS/Dh6E5mab
	 CBV63DeLCq4hWbGDuVvXXrP9/un3JtmvNuYcsPmLtcE6WALgEkfuNo1rEMfI8hPIF3bcK
	 JWZh65TZ3A9qMErNw7iDNUv1Dv7DI5u7nYjxondfo60j99FwT+Pse4XuUx3VlKViFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=u+uUNJmkT+3i4nXfrtT76O1T2ajXoMQoslFXaePnSyaZQhjACcm+KAl3FUKOqCfh/eEa
	 X4HJurIcuEaw79llS89A7nlHPHm9pJdIVVDDIL0WuEHTwYMH2T+Nc9FqTLDdYz9MNWxUE
	 vb+3svt+Ac7qyZTtg8wGhbwQvdn1snif4pwA8fE3W9ftgRw/27zSF48YkDgJ39EosiD+O
	 7r5LVVdBkCKqasOBLCgRjhmMiieHC4xlrejsHDyShdzVLuXqMAb3KBMtgWP7Z9ot6dNDu
	 2GN8M5QyXDLmz2vUpLPjSf3Cd406vxU6WMN0yIzgezOf9imn8QlOexQJMDqoF4XFhcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F8C606A685
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F8C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so11128675e9.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374342; x=1797979142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=tQFFsZZTY3aYr4/MkRqYKsYZzjI8pijOIiRNDe10bTI4ronTpm2aZc+xZVlupoPPOa
         fliMiJqzjrh9npoS8jxt1fZS3NIsrHaybNAqXXgWkmaGBjTYmR8g4tu3VUvYcka7hLCg
         Ey4WH5npZfFgMBeNdnHEd6Ipeh5TeCTRt+WyJ/KYj1r8PShX04/dKfshn52s+bqsOKv3
         8u2rDYRIcsnL7TjHfvot1grftweRWMN/8yAyRADE0rONX7JL2X13ZNKZCQb4Uu7zZr9/
         X5pbK2X/yqNAhdiTx1cD1fHC2mxQEn62oSySoI5DeSNVgY7oqo6xGHG+qpOFOI7tSjsi
         9G6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374342; x=1797979142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=yozxrLlygQDfZrlHAeh66bdlShuXiya95qoLNaXvgn5sPPdNwo/qVqUcga9dxy+C9N
         sAajuiBytb8MBQLUkwIcNLVFt+W17gtm0zl8S/zbVqytpZLMMPnOZvxoW9Zos7+tBu2+
         Fq5/7wbE3tlH2e5vsp+IvFzeQkuMIzVOWBAA5m4lvd+R6cGbDv9AayPtCAPVqiYxiM0a
         eR2rFR8BaYYFo6PrzEP/+flhfFmW38yup+PkRx0DjGAfb6yvNzq5doGK9e3yz3nt9//O
         Q/hwOUk+SE4HREIHhbW82yAnrGb3YdqctEfw2GBc5VoIvPgR3v8221avnsggXe59WuJb
         rNHg==
X-Forwarded-Encrypted: i=1; AL+hErEoByAbB449IhvHh7NS8DfztLwaNjfWVZzVxFcKdE3QRah+sq4UrTcezxE38yJP1MFZ6kjs8/z32Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPmBVafI/gIuATisMDr2J85h/e30pnp/DXUdKYZhYfSBD3df5t
	OV0ooa9621z6iPwHB5xcVCHKbz7iHPqOrtrd0rvkIoJst4dfRyCrPm1a
X-Gm-Gg: AZFdTZfgZ3NMs90MVe2ppWLM57dKBcj3iLXcVBRGBy8kDYGk8VuB5MfPt+Mk3RPAndG
	SF1EPX+ENXUXxyGjZYH38sDt/hJMKkXSYzkLl6YC9KUY4cP3koBq7Z1M7Ia59+PZ3H1CGDUtUZI
	om85hCPMQzwFCJRXJNu/Hv5kwA2/JSa6wLI9uEKaMOYp5qiaG0BS1wSTswvb9hcwPGlfLnd/eup
	HvING9o8Q/08nrEMf6WHr8Ix1I7gb3juLFWIEZejXfI34/h1Jbww/kmkrtcNVtyiQ+B+QrgPfeK
	/pI7UMA5a9SYJtWRbvdV3eAYiEvsaewh0mZDcEYBWTwJCjHpEeqJwYEyK3izY0h++krHQZQw98d
	Q+603IIjhVhm0E+sjUlYg14r4kJ5KJAllI4ZYdIACYSYQ3mk6TRO8eF81YwgBgpLlX13LpVD0Px
	fo1krXvEyS7dRVJhEL+WX1nQ48oIKeumvAh2nAkEDBmFVZEY5uviBcYbsuYuOZuqNNGhU8TWr64
	bjRIYre9VOUYv//so4n7Q3gHn9tCYzqysG+Blzu80ClVvGlIKUgZRL8jU4L2EkiOIpRs3qHItTt
	4BgG3UqvBm2IJxPt5fsd6aXWAa+yQXRMXLmALFU+1VMKs8ZP
X-Received: by 2002:a05:600c:1390:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bd936cbeb4mr6556085e9.30.1797374342281;
        Tue, 15 Dec 2026 14:39:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm83803215e9.11.2026.12.15.14.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Tue, 15 Dec 2026 23:38:55 +0100
Message-ID: <20261215223856.177803-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

