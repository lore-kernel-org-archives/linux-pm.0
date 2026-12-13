Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=bQBM8qEhB2pYli4tSLZIfiM8CMyHdTqC5XEorzttqMhJ2c3a8rx+NGI98aKIclNOKAOl
	 V4X/GV4OgaAnQ3a3Ku20w2L5qOtI/+Y3ExCasnJixJbSg73+iNy3MQ0u8fkCTlmCjx2A5
	 7qZY3CJBDtXFohIuZ5zqsJoFRMgkMx4MHStgn4givwI6TPve5DJTrh8eDYZW/IWTw0IRy
	 99Ngn3FBIYLxtk67O+UF9tWj9hP1jTWZxChh7l5bwskG6kmGxUnciSHujJDxslGgZ5pff
	 +fvri0DPpFy0+nP/jezlQllDKfGttSCL3GBePyLF5kZm/W52cTr+K1naFwa6AWUmgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
	b=izL1a37qD7hjbDoEBdzHL+UdBzBJuL3WHuGdOO/b4dvLfmhpJze85O9gH/uHrC9UcQxw
	 BOXGsce8hvCxD/MZU3efVREPslBI3mny2OjIUxOrRpsq5CeAU1c7Gz8/5unQvz9xZzvZD
	 +2UHn51Kh4WL0CHMDkSP+oyfoA85P2vFLepyEtC3u6RNhsouOePwmju3YiXbffjHYjzsG
	 YexYK0whvY4hI4xaCuDnE6zGRH8xXYyz1ns0bnR6WWJNf9yXwEA8hv8TJbpKxMX2hrrfA
	 r1U2iZlBeFSgsupxGTerfQEx5PfATq+q8jCKI6K6DNZVpYULUM4cg/nklUqJ08BXfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1808606A33E
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1808606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c554563b826so401558566b.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=kKLiO0WoEVDpegcmS9IWBVV9D42DKn4MAfH/fHp1MJSVPf6aT0UY/lP+RSljgNA+1l
         9p2H0PIBFwQEF8WL64eR6dcwytgynp6BPzAMimxUi+ErK054OJ44HXCXi/wuiQSZQoSt
         D4D+7DXy7bYPaZYuLgQ7RjtNHBEIL3CJPYSYt311+YngBvLD/Q9suWOtzDUg5V3j8t86
         K//itl5wZEIL6DGg7Zp4TEux1fVmW1Tm5Cg1Re9i0m9QfFZfMXL15OLQQKrVD1y3rIWZ
         wn4KjxN7CpJWe2ZYrxRJFwn31dQ7xx/TKd2vL9ywioHQ4zjOAq9PzvWR5Ia9pb2MLk+m
         24ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=eRMybvBmFsXO5GT1PFiNGK/m1hydReFbj0tzwHfk32/1Y/7/PP/Lb7w/1nMK89Ggoh
         X75qX2SyGgtLIhuXLJb5vdeEagsPRIOiPjSygvhw0dyAbcb26HBTsAId6XTCC+0GRCfu
         fpgm0NSSWvaQjpG9XMN6+UjResnRptuBkbTZ8ex4mS3OSlb3eQ9o9mQIrkwlAc+S/TjM
         LYZaim4FD87eot8ZNfNuv5r9uGQUSAvLCG2qHViBS/Zu1N+jF/UNBhmGWzYu41JHSF6L
         fM+pAUXpK2PSkmXvxdMa7V+fMI1NXzyRRXp1pH9madTfs0GTXWH4cfHsyMKotj9WDQtC
         V3mg==
X-Forwarded-Encrypted: i=1; AL+hErFKJFuZPOLC++1TbqWDKB6PLbmA7UuwjnoUyR3QayIAZ6yGEbbxlKqep6V4KNdjP7kyaxty7pJS5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsAyXvPS+96EP5c9W4uqoFU/Q/u1OKq0T2wYADpdo6Q+KsFZBl
	5JJoLPnT3kZlQ6Bk6oeYXHwi6vA+SwXUTeINgLXuzrPq3JkKzm3vSM3e
X-Gm-Gg: AZFdTZfO5LTI66OBjFtAzK8y1q+4CPVPLUmsUoBvDb6rYKD/1Jr3LrLbJdIdbyyhIlW
	Yb5MNiANNfiyfIVyUkPXNoW2v3daoMixFLTl7vs4R5T4GorMLmviBZCZYCa0OZZUhm+VQTZi3r3
	bCm2LoGHcokpyHSaCmaqvyZA4+IMXwyiRG8PPj9PBSvfkxhurjV95hxQ7NGBw2jebFEpuevDIwy
	hTW8s3wZbQD9ZQowmg9wUYIxxTLKRasc8E842qnlSNCcOitJt4iEy+XZ6oK5mT5GZjF1PdiOkQJ
	daxDYJUMcVp+eHbiucezVDya9ZlU5SybG06eHV0cZAmqqLnplC1y1m1X02fQOBr124+wv4PrWWR
	zAPcPJB9/8vNKpH5kvKguRbazBf77P2sSNi14+iBeyZ4kKxKZVnBeUYawWIhxlmjnyRpKzmzWcT
	repGRvDpvjuONMYxm59e7WEQeYq0Z8S2jnwPHanbL5EgOZxuuzvwKVEcJbwn051vzIvqcoyCpYj
	lwblVHX73MYh6MQ8FsiX7CkGN3kslI/wogropnCKVXy2FlaGDg6lowKaEBVfig5cF/m9c8n3i5m
	Bb2YqKg7q1ovdKcIRO3Zdq+p7/8=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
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
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

