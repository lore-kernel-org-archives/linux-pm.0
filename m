Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683365;
	b=S5KnouxC5ciGqb/OiTjpsNkBrgqd1E2Qy4snZWKQdkhFZfjti/+E+C4NgEHfl+8ckK4w
	 i2N89dyZ4noD65np+sZZTD2QYvPr5QSN18GL33wVO62v4WP9c9SfPzav+In2k9rkNtPc1
	 w3UzgGkptRav31yg/Vw1C8lOb2NtGibc4SCA9WYdULZbeEFEMvbWavjAQsghLwIxc9wzj
	 W+FkLQFo536PW7AS723hDdPx1RYP9wAV6c540LqRP2kYnCn2cM4ryfKTaSBzywkf8GT94
	 +syePV1ZOCwLlW4xlFWawacu8xw40w6oKy+8xzk5oY28ejsrJssPBdF5TGleKOfUGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
	b=HuS24ZVDXPzLOm/pqXW5RNwOTcQSQ6Eni67V4She9Og6/KDthgP3kGSyVGkM4t+ylKmv
	 SdmRszzCEj5yXuwP35mC8ASm14K935z5y8QjlROlmNfP7ZXqU6huemBCBsJ+gQYYOTCsR
	 7FXMzIvHyDhPnqPQRLNiB8hKJKAijPwI360W4fh7VN+zfcl+IUKkYMa4+Td4mOcPH9slU
	 uz7qvKuAy6P3hWixdXmiAfof6Mls/l2jVv1oU2tpJG6KIOWc5Fj5v6nPzqvk3gnKjU3gn
	 ROyuw5TzrGqzLT/ZVIe09blUcakjZSXP16JlFHof8H3DEzY6jRICzuwszsY6s6vdIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0429B606A68D
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0429B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5602618c178so91913731cf.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 18:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683364; x=1799288164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FHcVT5lpu4NSAVicPH/JhxIgZtmEOtufFgfy5E0/8iGfMyl4vRBB+9I/VmJ0bvtyVh
         q4MysOQDM7/E00kWaerXrevg9/HcpcuEM7jgtR+dWgKFhwSOhb5VPbsNtSoxrZGtmj+d
         AbA6XDjtR7rC45dTlhEaKFOx76/oS7IQO2wZ8dCsRP/DCfLSQWFKFHt6rhUnVd/9fOQB
         opoQYqpHHSU/YabZ0GJSoSXfBTvkUVKZRW/IIytoaRdvJ6Y4UKYa6i8DCyj7M6thfs7S
         BkOTZsu8ERAMDMUz97J2y0DjDpfGJOXEme6/368kHObcpsoJiTAw7EpRtwOoNSh003wb
         vrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683364; x=1799288164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=uzAMppolP2i6xdtZE3gVmhw8FiROLLkrlf6tNCzPeZjJNjCk07yWrVCGs8ga4sqSuN
         BH7eThFYAh3Ew4y3mmz2m+v+TIvgFF9aviuKzdEUNbzPnyQUjcGwSorAA4Esm02VEE40
         RCjoqqpD+VGcc7CRFuNMydNgnLmL0qIPPO87WlZdSOCazqL/UCZeJZH5YvZMPX7tzO45
         j2M2DjiyjSQ22rmp7kTwXEjBayyPomi7vbEPxQ2mtB96SFd1QZKZApk56KcggSvLaJKK
         B/0pp38ticv65FcKTFjNybvoeHyukaOTZdwkLGPwsllOpkHpMY7zEUgb3t/XN3LjGNmv
         kS0Q==
X-Forwarded-Encrypted: i=1; AL+hErF2ZLfxSxJFf03l6l/AmRcZj5gZUW7Wj3E+58hvQSeyQT0aqf4rKdFMSYr3Nle3jTOn2kQz1BAWzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFO555Dsb7paTa0HLtxwV64Z4RPrXRKPUTm7+OgMoNeJosIzgkz
	gt92LBUlh1tATMx8zY+vr2T2J2fccFeKq9IeXs0K4zJakkfeSMHUp04b
X-Gm-Gg: AZFdTZe//xeZcMgm6sk2jgqjpXX6mX4FMl4vsyYMaeerqzzYxC3ReT4P/bS1Z8PoT7U
	IiwBlTCxNRubZ6pnxzcjEJmYZ0CrmpgnTVVayeIgwWpTFZVNPxu45Zn7jyOlRjZkm7lqPmeAL52
	a2WgNbOij3dKDdgObmsP6GJC1KR/I6DRqAGJ0dUqvAZ3tEs9t+SOaPB/rRvxZ6pCpZkFSuqwE8M
	Lar2kzkUMUHyG55H8di9/KJiEj208lWYgSmfaBSzq8zXFrd/sWea3UfFPWtHXEMXzFoYjFFzwno
	jpY6XPE6i3ABWPDAytG8E//ZYWAIOp7U//DpRBH1O12F4TROM13sfp6vuTC4YJiI7iLBBmTpp/H
	m+ACTBw63GPpjQLJ97CHtAS2VSUOuV7TfwzRYroTELFUJnpFGZiAV7/thy95Xi4Qh7gCSrAQ0b0
	hVreUv9xMBEPu2F3nCgbrTnOQv1y13ABSpCupVpo+dmQoem+xyMkcpWRfzUeB89/6uqYgDm34rf
	9hyElEtmAmvMd6RhHv7Bi+9RdXkvK3MIPd4Lb4LeAaw+VIFKNiKyg3zpUlZvDNRJsN6UGjQPDCY
	V0zw3NbLV3UBPUrWnC91dowr58xyF6OSvQpGXo5ZdsSlsj3F8XdEbV4ctUU+JgNNfTYDzFLdDCy
	6sV8mbvKCJZp3zcl4IMO6dqXxyF3tV9+vFhPdszjdkPt1D+gq88rNcf3DaRLx
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr488047151cf.23.1798683364047;
        Wed, 30 Dec 2026 18:16:04 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:03 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] MAINTAINERS: Add an entry for the Exynos modem power sequencing driver
Date: Wed, 30 Dec 2026 21:15:50 -0500
Message-ID: <20261231021553.365721-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an entry for the power sequencing driver of the Exynos Modems 5300 and
5400, and for the bindings of the modem PMU and the S5910 clock buffer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..ea193d22d96b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25323,6 +25323,16 @@ F:	Documentation/devicetree/bindings/mailbox/google,gs101-mbox.yaml
 F:	drivers/mailbox/exynos-mailbox.c
 F:	include/linux/mailbox/exynos-message.h
 
+SAMSUNG EXYNOS MODEM POWER SEQUENCING DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-pm@vger.kernel.org
+L:	linux-samsung-soc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/samsung,s5910.yaml
+F:	Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
+F:	drivers/power/sequencing/pwrseq-samsung-s5300.c
+
 SAMSUNG EXYNOS TRUE RANDOM NUMBER GENERATOR (TRNG) DRIVER
 M:	Łukasz Stelmach <l.stelmach@samsung.com>
 L:	linux-samsung-soc@vger.kernel.org
-- 
2.98.0

