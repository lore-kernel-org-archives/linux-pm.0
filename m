Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044036;
	b=Mn5Fu0lMoMomdbUfZaZuv0r+TvIivjiKJlJPCfLSFE+BuhGymnXDljyfmDoS22wkTxzZ
	 RWxrpUjsryX6FUcivyyQ2h8X9GP0d7Lu0XkWV3sL1eeY4npcPqlwQwTx1+CWb05GtQ/IJ
	 aRB1GLFz3wPF8K7wFv/rT4cFhAUfCX6r7qE2xEHGJ0H8EqbB0mVZ17dS84vCYPDbedk2W
	 7ePiaTZTjLssBtYdCx7zDXH/dQtMbIqePBdmb/ZNHZs3gNRUMTxHlkl2RmFEn7SVMSt3b
	 nxlPC8+Q22wp+tS9DpB6Jpe3CX9jyDOvmLGYTlEbZzxrfN78+FT3v0OZsYBYLfR8F7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044036;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/j5VqcdnmKSYVfhbFeEKYs+xZhQ8j1suErSjT6ioBrE=;
	b=LUIiNSH0mPOmktpgdEYes7Pfa4MYxNgki3g3jbL6GxtfzrNHsFb6n2XaYOFOPqmSM51v
	 1MJtT4LLDLOJry4dmy1XMYN2QK/qWgtItDve8t4LvuFWaOCj+pQjZczWtv5fbXuyfjjR8
	 hpcdeltX93R+cJog3w31BZO+370QO+3hCljRdEvrWwrhZnEZ7Q0NjuJ86mhZ+OORu63BN
	 UupGoAETJflVhYoc0O1zAXw86XD66LOOgeqA6Cz2jMA7uolzsG2qC59coWRjn6xj7kUE9
	 sENIskoDU/Zf3Wga9+uCjeLAgvO1DEmqGrc8r4+gUt5K4N6OGC7QcCLHpHbFXsL98QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gKxrAIG4;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346E3606A329;
	Mon, 30 Nov 2026 13:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346E3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gKxrAIG4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/j
	5VqcdnmKSYVfhbFeEKYs+xZhQ8j1suErSjT6ioBrE=; b=gKxrAIG4XOmjLOcYBp
	xfu0GcXqeAgV4gSXISpfLT/YVuevKxUFPSid4jpg1uojzWT7hYcUhcM1Z0dN+tW6
	DgbGK1w5v9omzsPVE47usYdmesihxoETIZrm9Q2LXoeSmP3IlB1Dp25DfS56297E
	swne1ix3AMJRrpSV4R8rP7+qg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3Dy3ydA1rK6RpMA--.51402S2;
	Mon, 30 Nov 2026 21:06:58 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: djakov@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] interconnect: qcom: select REGMAP_MMIO for RPM and RPMh
Date: Mon, 30 Nov 2026 21:06:56 +0800
Message-ID: <20261130130656.79415-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3Dy3ydA1rK6RpMA--.51402S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW5Jr4rury5Ww13ur1Utrb_yoW8XFWkp3
	y3KayfCr18Jay5KrsxCa4ruF95Cws7WrW7Cr4qg34v9Fy5AryF9r4Dtws7Ga45Gr4kGrW7
	Z34jgay3tFyrGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hJ3QGsNdPJQfAAA3H

The RPM and RPMh interconnect implementations create MMIO regmaps
for their register resources. INTERCONNECT_QCOM_SMD_RPM and
INTERCONNECT_QCOM_RPMH do not select the MMIO regmap backend,
leaving unresolved initialization calls when it is not enabled
elsewhere.

Select REGMAP_MMIO from both implementation symbols. This ties the
dependency to the objects making the calls rather than enabling it
unconditionally from the top-level Qualcomm interconnect option.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 2b6c7d645118 ("interconnect: sdm660: merge common code into icc-rpm")
Fixes: 0a7be6b35da8 ("interconnect: qcom: icc-rpmh: Add QoS configuration support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/interconnect/qcom/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/interconnect/qcom/Kconfig b/drivers/interconnect/qcom/Kconfig
index 7f3a977..634ab92 100644
--- a/drivers/interconnect/qcom/Kconfig
+++ b/drivers/interconnect/qcom/Kconfig
@@ -250,6 +250,7 @@ config INTERCONNECT_QCOM_RPMH_POSSIBLE
 
 config INTERCONNECT_QCOM_RPMH
 	tristate
+	select REGMAP_MMIO
 
 config INTERCONNECT_QCOM_SA8775P
 	tristate "Qualcomm SA8775P interconnect driver"
@@ -527,3 +528,4 @@ config INTERCONNECT_QCOM_X1E80100
 
 config INTERCONNECT_QCOM_SMD_RPM
 	tristate
+	select REGMAP_MMIO

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

