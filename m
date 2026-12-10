Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914833;
	b=MDrHFxFJd2tw3pDGNXMCIcr+MqUtscyR3gcDpFILAqPc44wOfsWzgtKpFT0KQHZtyTuj
	 Fwu4MSnADk49V6tnojl9nboR+nIxH5UPq72oSRHeBtIBllviVZp13yVTFVqQyI0CK0vjU
	 86xmINv/3m4VuEz7+9sVEJE+B4fvdkX+36nAWrYB3m74NjSgs+QYKg8K0NXnzWQ8uUrXR
	 vlIViijDRW+tt3CTAszZ+EPJS+7aQSlG7POrH1C7jWrhHzcyNQ9RxWJLdpgIhS/xkROTT
	 PuKR/147apGYNTE7j8oNloIrg35y1WIN/+qTiyYLIR+dBCKpPxQXp5LTqidzEEUlbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=BAbVm/fn8hK95cPtmSMRveBLtPIkvtfr9XLMFhTjz5K0qRgdrY++E8lz/AnJdf+RaIw8
	 kioDaPKLa9qk2VCJjqn4dd0poAGrfmUIdKjIhYD6M5MLvgImn7ca+gJFpcL9KbusfWUhi
	 cnhDI0z9yoV6m97lHRafSIR0xJyutGNW8Isg9qDrsaPn0Vj1M05V3bzEiCs3e9sHZ4C8l
	 /EikbIYIHRfLvioRjJPjX5WCtpwhlRJv72epWmYMQySTGdFn5w92k9xOUa3YWeT1K87wI
	 K2kBhHQ7eBnSigfbQdmN2uUv/5ZxIHbX3jPF54skDJBUVHd5IaSari5jNYc88n7ogMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8413D606A339
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8413D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso617904a12.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914832; x=1797519632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=sszo1g2S/WIoTXxtOF9QT6UiHA+5zXnEhC+W1Dodi7KGB1aFxdIjCEENjzKbmfLJRB
         eu0a9fA+CKVP7/vgBwTvO9Cb+GtdRkXiv+1I4yE+E5OaK4PSasNUrU6bYYXtDggq1DfN
         pvDCpwynuNYicXQvV0kRb6LjOUB0gVSGtSHV4xhMWEYHgvbiGnsxph1LGXRrcHd5/a0w
         mEa20QQkaQd/38NIHVAG8j/yk+ZcapEHpmjYtZUC1n2QtKj+4naU01xl4L/jjrFEa51g
         2BvJNGka98PgAulW/bjH8PlWFhTeumu7lOBJzhOdGVd35jtKUEraaHIytx+3igPlvrKe
         av1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914832; x=1797519632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=dHTCFrRO3i5TJr1cFX6KqfghkvhzCnph3EtAPbh4d2HpnSgzWllOOUrcYbDqMpn1xG
         AKzZNN9Z0K3wVkLx5p3I7BPDuQty3RLEztQMac3/iXteraS0dIz9yPPkvfP6TawENWu7
         HHgrGzCLJoQVTP1C4xQZYaYMc46ZsyBHjYGOkReolQd3PJoIXB52IIdCh9gLzIkBXp5a
         S13cV3QE7hXYNpoXpE7CQfWR9FRbQjz7pV8j7BOrbM8IQNKufzg/JqhugeICF6blQWoX
         ccEMjZDmibnnQwALIt3krkObqkbiQfiIK3wrKYn6yQ469g1I6Vbt25SsiGmCstiP2H/2
         AV2w==
X-Forwarded-Encrypted: i=1; AL+hErEf7PkF0bjrmfX+bB5ZQ4Jkgk2Ycvfbj7q8IhoClyqxnJ6TLL2mXm04dnPD3v3N1zr44G4KlPIOJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6i4cioskAqwMo80YJ0IBkb/lh9/OVHOw+Nju6a8jEZBAAV92e
	JMDpdcPCfyQiuB8WI9O4/SF1kzD20gu4srb6YDeCyLvD4r2vKFMIBF3l
X-Gm-Gg: AZFdTZfHherM/uGVk40gyGf+LjWwe7CskWyWWQPC4f7Jn1luqgxhH4vIEg47eDfNGNY
	FlLHdnW11W/y3aA0sZOWNOT6q9eCodu2IPlomDtWi1Y9cMMtpb4i+WWbOm2fajyVyFFduyipR/s
	xg3DgKJq5ccruoTyk9K66vPtFCDTNOQ7pdcjrMg54sasnVTjEoYSqCSClF9vkPX9GVFEu+s98Vt
	+Mx9vAE0MaJNxM2Z05wG6bneDuBUERdZ5qydckVNtRqhLqfwzW/4lm1mgETY5DB+5nuOoMr3s99
	UgIIeg0x77AiYuHUf00soEEiVhteYjQ3rScN8RO27nmWAWopbKdD8t8NJYKWSO+uVk/fKssJxhC
	u5cK5LsoBVdB9kZrJzfO4099ZZaVsNwFGaKKMd6EHEF1qdf3sbI2D1kSa4KyUJ78K5UCr5hIySq
	UzX0GRKZ0I8JwsVkmccn6Ju9X7sgkTxD6AOF/hL0d98NYheHfF2Hm4nm0aHIbkHw3FUV8NSHEN+
	FLmuuJv07ny/wRnJsYbMzA4lxmP7KSTufNCNzwJwInKzqLuey5r9J3WL+u+JOhWKoAobdWfBG01
	BHzfCPAe4rUjicjNk1X/YkzZ6M5HkrXQCEuZtOd1qe2ntEY2/JOph5LooiV3OaZd++HnTxVY+C3
	Z0iH+kad3sZ2JFZwF3tDMtH42Lfv3i1PGTak7SUYC
X-Received: by 2002:a17:90b:580f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b89cf5da2fmr1930291a91.14.1796914831856;
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Thu, 10 Dec 2026 22:59:58 +0800
Message-ID: <20261210150003.853955-4-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
