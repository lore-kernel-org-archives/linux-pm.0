Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161665;
	b=JZ6vQus1ye6O1vTPRtyqAWusqo0y/hBNiEg37qsGYCqBzaGyGX+BRnHeQZIREBQacrIN
	 mFpFltQEy9CVUqV6gd/SKox6sQFsT84xu7G8wzLJB3efsMViUuQ5jeSvDwDgFjpyh4dVL
	 +RjWxMDOgSWqtDiCwOmYeaNVPaPXdIsm1m9suKaAXkus0faFh+vJTM6skoZSe5ixR8HA0
	 gPfxeksl8OfjDPB6irgolyhJ5+kG1r5Ion6YfBLKO9BSNF86wyfEl8aaZtZY/3KfAJPx8
	 NMXTQs2FJYa+XZhneeLk9PnXTqG2zw80gT+qUz1+95HI6yKtNuPby2y4CxtY6AgKy4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=QpBpgrmxstxEpQqGvyFvz6Ah38516pSuh/rbXgn+LBl3JSSE85+yIGAVG99siCXH/xK3
	 yxQoa55SYnA9eDh1x3EF1RLqh3SYqnroOVhja5pm6ZYfVT4H321Azzel1PDFaJj7XX+hT
	 Onb3I62SIR3KDGyBxrOcTgOUqUcEQDUAtM2h+VCrwQrOvHSgMzBJwetonqr7HW//4XgkN
	 QsGSD9uZEs4w1NuEMTU7/md77MCfhHY/0VyvRJ5U38SU7lePEmnuEXmrS3tp72q4rQpUi
	 8rlGwCnqgL2ProSi7ympgQmz3Omtn4rRhOwwuxVReNO9A0cJSVRaC4tDipF7fhiJpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8045606A33C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8045606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a192844so318362266b.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=gfoXPugZ2cN0DRRhhlM0XlgEb4hcAcgYHBAbb145Fzm2H2hO0VW6axQlSIVpw+oxYr
         uzv2752kgnf+/rzNbO696/9mr2fAy9uYwgfraGT5qmTrMa4kmwcDGiDbSXptp/3UEvoD
         9LHpaI5yElB6h8BCkPiuWutmw/rfinhHLVrgNuyvROPZ6nyv/RO+2D2EPEk9XP1tCkZQ
         if+tvhK922vwvrTEIIdMBvXbuumDfdEcrYoe1MhzFdHV4IUyH1SJKDGfsCwnofLpqh/1
         SSBAeSK2fYsm0PTBtcXQ0JGFd7N3XIYY2pH0HCHfnuYFdWFkooF0Ecsf2wLIyqLjRt8p
         V2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=TpQTEkfyrJ6iykvkbYBePC1aZg6tAxzRv4H8HuPIIZqRqudSdOQYNUhhGoReSWfNqy
         s1OYL074g2JauhoOnFZ4XZzZYHlTf/GhGuHDkqXsP07UBxel4NzGjnuuHl/PmQo3eu8Z
         S//SuSzCNZp3Blw6V41GvubiUYs0cwOlyA+5QL1q5dHfqxm5MoqRA9WXtAaEJZVsyZpA
         oFnJSKKI+K7+knkpmB1Un/wxXTTYMcxJ+KhFYaipY02tbaSwrGwJ6Q1hZth51vIXhHKj
         h7PzBH8tcfGqso0axI6/mHB6dnoXPFhXhb15kaHzsmb2kU8Rjwe4YW/5T9z0L9yOto2v
         z/vQ==
X-Forwarded-Encrypted: i=1; AL+hErGFGKpxI4M8TS5uXd4zQ3Z22DDKjEPt3aFhQgZNZOVvkV3R6KCxvFqmV6ffMHS0A5N+P4Tj2prvKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wfnUZQZaqU7dhFZ9mOlWEPW+LsOV4S4oHNT/yD3OH6+lx0ZvT
	QTe8GQCYsGZqA5ASwNPSlCKqZctiYECB7IoOSSvmuYxoWkvyqSFDfs1H
X-Gm-Gg: AZFdTZd7pACE4D69PzNz1aprtSr/ml4oLYt4eH6Wg6Dxfqd/uYeLlnmaxvE3pT6UqY7
	RAoe37pGceT4jYF3oFnPLUQC0/b/L3ya7qRmWkgQKFGN2klqCQV5lGlLCTczHAi2eID6eiCENWT
	N+g+ysfOhI2k/uLRJCWLPCSyABujhuYWxvLXAnsfG7REoC/545jMCD3sn1yt7+rPzBEJbarMFPc
	uHje5gRu/C6qEZ7jq8pKKZOXeUYhozfNUBFBFElVpYFIf3qpArbtCsO57QeZrWxhM+/UOthN68w
	NWpB/We48fHimzK/8eyf60YvRS6zIMooETEV8MKoh2YRT3VL/4+jdDA/MvgQVN++fLAStfDQoMk
	72fl6nyONJQwcmGZ+FMwARrNxT0nD/2BtX7AM6nwkO2KNoYq+nguPWCoSJ3lV1UlHptozdNv85A
	mpB+9J1vZO3cFN7zbi6XnbhXL/qp24w8s65eUomOuKrID5vvMmr+j0x6022SiGH/uvNEJUSR+u6
	5EePpXFe0eLAjCjRLdGdHOKYhfvzP9052WmRIL+ckrEvZQwaZ9flzYDlPG9MYzhXVfzntDkWIZc
	8zxY2TwbO/bmhhdCwDfMpOleIlzV3dwMoHgfq6bA0TTGDbM=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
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
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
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

