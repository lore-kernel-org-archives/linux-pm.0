Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343961;
	b=w5mmHVFjRf3mTwzpzHgc4jgbpll1zOFT0jKI8eBIpzXkbA38+CMyjv1K3VFznMjk4S4C
	 UMTO/LYw+j+RDzC81bOSH0iH34nCTczedrq3rXZr0lJorylD/y590387tJAh9Y+t3/swt
	 EyB5aTeVOA5+JVzT2xWF7sx5e9eT1gQL+LTpId25IXC3YXtH1loBhRmk8POvpuk+c4eMD
	 wuEhh/5GeucojgUCDlWks1Nr6qIe8wjtPXRCTLI57Pxw8kM762qjJqDoAG6fFgSB9UWHO
	 ddW1fl+y4BZElanAxBDnIQzk/CHMZvlbcMozzS7y+Y97nfRMCqbuXPyH1SaCDwd7sEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
	b=cv19y1bYITo5sxxjnabucsXw6Rk7FYmJRxoACEa+nOyRFJHPpMGTCU+4o7rdmUIZ9NeG
	 vqHCu0kj6HBhcT1mz7gZ8fWKM2jLMHQx+HvpnzYUc/8yb0+hF7wpvA8WpQhlJgdyXS6ds
	 BzHMJkqcAHAABu3P3SK/dLRsPuryhkgJazxEprLvz3N2OCZjF5uMB71eYbqxqTbbgMbKk
	 eEjffGFY6ouR4Vi4joPuiPfxFJShlCM1KrrDAfep+PjB9a/3g/EhQL8T1BMkwNE5YlzpA
	 BnOPpvhTDIgWR6JB/H0BUNctyej8jQHhQ8IFx+Vut3crGfTMMvgVGIa8WKA7WkqfeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBGpXT7D;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7A2606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBGpXT7D
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b877050391so421200a91.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=FBGpXT7DOv6Ik5n1/kf0vE1rFXk8HtG4/lP6nn+KqYo/6QiabzzNzi3uVllLSeOyAY
         wIL6rJaULIMDOxBTxEJF3K2N3YMok52JwqVbAAbCXoC5bZ+s6tnxM1YtBiWXxMi6TcPn
         l8nb79nzM1XKO8WjRhDLvmO6BJdK0hS97KnIFRDPrHaAYkxEXGvHUw8kaXoEmFP8LQYB
         Uj+eRx2znFcVlXAeRpBFsmRVwqpIasdBdDpvYxULNZStl1NzVPsmp4X+T5UOePgyfZ58
         G7w3JuVczFNcDbv4ztPsWgEO90T09UqFKHl8CGY5tVrmd4OtHZBTmQcf1zXp+qKARfPR
         fgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=TCwHbeYA+lVRkm+WP+Vk0S/EpS4wZp51JRpr11/RzKEyMn9lV7914wUGEhyaRZmRL+
         jHndJNz50efqAG1Wv0jJBuVIH8xSxSNrzgzybWeku7kspBLS36LgRcgVOY/WvDNRVYOj
         ngSEUpJAqNUHyXiP135hN0Izgft7UWiQGYe74WBmahoUoPaNR2GwJ5P02tv7IobkA+Nm
         hcrFi7zPF1VnfifNUvjk5stfR6Dfnaf43RcTdFUxpsbys9OFtR4r+WnI1Iq1Pr7GXv12
         GgLGp+anhWoCLRgvBWe89mHwLARzmHBNB9t0zw2pjS6wUdyZmB9VuAVUqXruSX9OSzqp
         KldQ==
X-Forwarded-Encrypted: i=1; AL+hErGzDBqO8d//3Z3kJ3qsgr0yFFaX95kXPQzPqebmyXwwZzZaRmNPMMowdCD2Le1hu1FFt5kitGhezw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpvHrJvVDTcfk6gcIK81BBHzNvw2L4ffyo5MQVBEYOR6ubNmDE
	k5fwTuzwcwmThCadoU1PgPfYUNN8pL+iYXSz6kiUvz4kAHC7VJTdG0MRLSQu80loMbmjWA==
X-Gm-Gg: AZFdTZdGdcZHUpYNDogBbUtPJJcL3wGZDzq9gNU6wB0cqZR0TuqvUQUa4+4ym6IeY2P
	TT1yTsOpwLh36RXIc5Ge3hwQ0isvRre77CdH5tEeK2Ut1NUarQgnQJPPxNEDuCTSZfjuFpjWZ1B
	v3/cZNeGNyBLomX4qs64UyCu45BCJVU47OUAFkQQkRN+XQpR5TbkRLJZg+thrr4MUkNgLdf3VZ1
	ebK8HkctKFHQtDI7W3DieqYvvKZLhONnLraaUQopmsdNfcnjAU9przGjoMsGxP1fRKeGWAvJGxj
	FGSdR/72yBkUGP2iZ5DJatw5VgefmmGKb1IA9bxFyEs5A6EVCI5ZcozRsrxIkSAqypFNVHKvmEH
	BrQCtjRWJ7xCSbzxcAFPPco+q5J69+cNY2m88KLdAaYICZ7+F6y4TjuYf7/2yotBYvk5Yh5L/5N
	TYelZ22x+AcU/LpAAlGNqYdFAT5fIjmbvol21MDI/kBlU7NZvjOz/NS5ca66DKAdqAx5SVgXpwb
	ktZPszxSZPVOSNKJ0azhf5h9Xx3AkZdA+CItFeglyAiSHz9n6Z9EgHCySOiEaxhzDsPAEdJd0nb
	LevazfsqxGkf0YHvMEJ9Gprp5nj2laTslzyECvmJcPrlIfvpIEBsGIW/iDXft37p8o1dAW3JLVo
	Y7gw=
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1356631a91.8.1797343960698;
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 22:12:04 +0800
Message-ID: <20261215141210.617139-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..ff61897add38 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,42 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* SC8886/SC8886S OTG Voltage Control */
+#define SC8886_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886_OTG_VOLT_STEP_UV			8000
+#define SC8886_OTG_VOLT_MIN_UV			3000000
+#define SC8886_OTG_VOLT_OFFSET_UV		1280000
+
+/* SC8886/SC8886S OTG Voltage Low Range Select */
+#define SC8886_OTG_RANGE_LOW			BIT(2)
+
+/* SC8886/SC8886S Charger Voltage Control */
+#define SC8886_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886_VBATREG_STEP_UV			8000
+
+/* SC8886/SC8886S ID Information */
+/* The datasheet lists a default of 0x00, but hardware reports 0x01 */
+#define SC8886_MANUFACT_ID			0x01
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886_DEV_ID				0x66
+#define SC8886_MANUFACT_ID_MASK			GENMASK(7, 0)
+#define SC8886_DEV_ID_MASK			GENMASK(15, 8)
+
+/* SC8886 OTG Voltage Ranges */
+#define SC8886_OTG_VOLT_LOW_MAX_UV		19520000
+#define SC8886_OTG_VOLT_MAX_UV			20800000
+#define SC8886_OTG_VOLT_NUM_VOLT		2226
+
+/* SC8886S OTG Voltage Ranges */
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886,
+	SC8886S,
 };
 
 struct bq257xx_device {
