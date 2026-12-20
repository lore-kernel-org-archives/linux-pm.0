Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776285;
	b=phuShXnWM0GU38Z/pauf1MqIg/4va9svDGZn6xz83dAZ27dHAbX6DTvLBDOeFV42KOx4
	 M7FF5lg717dNLvvLVghxINfWfhM7N9RDn4NyO35AE47w3ISgSwVMHEOO1Ef5/5rJ7MfGv
	 szyKWpF0QngEvtD5R8oXKwy/0BNJeISLbG1ApxTdcDD0Wb8cVEoTxbXrBGHOuEypGrBJ+
	 vxWyb6hQl1UKH9u8DeutlgVf1TFdf7LpnRtRgoL6GDZCjgZVn/Rs+YQg17IrKE00wceht
	 a78VOjazhQXH3Qn67Rvv6ENx794YZBOa19f0i2YmkllFXMCBnosK2WJVMtWYDOV4RTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=87KokdS7RtVx6L9XPJeQx5stc3l+PUYwZjtRLQCjBP8=;
	b=DEpSUqrkEUMMpCM6HDZUIrJaJE1pIRMVgzrekNy7bsdGCEFZL1e4aLE12pDI4aqb3Zbr
	 3Ljeo8apANHrPoWi8sbU7rZidRQisubE9H7dhZRhyY60nbx4WvNG8K+awIRDVQGV4sddJ
	 lPzp8QdKwLqL3qv7xz4gH8HzzmIsb33eIAsE7BOXCrTQ0/0npfrBIg5Xa4DILRVzecF4f
	 eHMwmsZfwQl4D6/g+3vllh5XXhapFe0IpRPYCeyjKA9/46gU8UnotQpj1+cPa5KEwt/JO
	 ZhhMHs3WX8hZWHahgp+XY9pixOQPsxyYPf0QH37XXlLgYWYl+aDMgpcl0zJaSqpHJ1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYT3Y6+v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01B6606A335
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 14:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYT3Y6+v
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2646696e87.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 06:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776283; cv=none;
        d=google.com; s=arc-20260327;
        b=Geuj8UXn5XibvPnYdD1WI1CKWxBRWOWVoOQyYi2hhfbav8Yeq4zGrU1wYS0kjAGVAL
         bFVFKV1eMBDTW6lYTea4ULTt0CdXTwt2lk6y+xQj7AQ/bcte2iP4hVwjaEnraHWlwUhl
         5fkGvj3dlbPD0woyURYEPagBbsV0vUQDlKJyk1+rX6Azkb/34wKrABdpET1Pn3lURhLG
         tW45z17aPpJkYHdeb4hu9/JmvbAqFjlumeM2uwGVAzd/mKQR/TTQW2lavbpdCPrcogz8
         qOxs1JyhsA5fFr4K1ni5+RLxWfXGB7QCYnA0qXL8Hv4lMtZS20nXLVjYM/TtmI3Y7MRh
         tfHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=87KokdS7RtVx6L9XPJeQx5stc3l+PUYwZjtRLQCjBP8=;
        fh=CnATMyQ4vh1zkm1f1lmrFloiwvDYLby7kUKj4dQKznY=;
        b=dwwV/JLiq4P/c1L75H7jtR3GsEDPOJtXp8fdtntPi+PFRdX/7PGi77fYijzOqtXKSn
         FY1MZiQTSBg0qU4E3BReE6vpQ2/5QoFnknniwopN6pVlobKDnJXmUX+L5FQHYZbefswd
         UiJFQnI0PJWOh2IHyNCPeFFZgQHo2ptlZS4XJbo6ZIXSmk6ksicQIMOemp0jVBn/RF++
         MmyOCYJYlifBPNpCG7NyPyy/18DLm4kKzIkMY+MdfAt9sZq7dNgKDt5mnqzbrfzOy5Ry
         lkxY0fQ/25tDp2se6u8KwFBAKXPNxZLMVn8TGKX//jW0vX77ugEJiBjLMVpdmxx0xSQU
         A0sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776283; x=1798381083; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=87KokdS7RtVx6L9XPJeQx5stc3l+PUYwZjtRLQCjBP8=;
        b=DYT3Y6+vtOIER1ZkYbQ5QbcnTPuBpkpAqqbbVtPX4yJuNWvUblNPx3FSuSD/dB2MN7
         Mr5Gmjg7/zhAFv9y+bd3sDwh7NErAuanyoYfjN5pLk9689jqB8m7NwuWu8+XBtOGBW0Y
         6EaJuIEASRv01ibRF9Ptnyyd3c5w2WYIpoU3rFDuWV8WbnQejeJImA9CULVna6l9bWwP
         0mXYgN4Y7DCnhamA5ue1ltPnoAnFarQtFnmh39SyUQ9iZT8fsbC6GqyaFoTg4AmUVOIv
         ZvChgBX3GRFxwp7YVB7S1hIJGV+l8LRQlpDRYxRAXBnzbZzFGNkcmnnoj9X9J5u9Gm+K
         C8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776283; x=1798381083;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=87KokdS7RtVx6L9XPJeQx5stc3l+PUYwZjtRLQCjBP8=;
        b=I7e7KcNTIFGO9Imvp+P/6Q81f/MpPuM7MqcNpK5Qqv9gMKEgp74T/EeetliF2mqXKa
         JWvXFgPAfT0y1vL7qcUoeU3v+P5UkJvW4V3ZFh1Z73hO7JZPytCaVUQ7w4l1IzKCf8DK
         DwRe2MAo73M0xcy1HL7qObIBwMcVAwHXPhJd3Ga6lw+kkiwYQAw4lrF2t8DPPuRA9NJK
         lF4gB7hlsPqgFaIfsf/bQyi97d9yzlL93KiybUZVGQGqLR4uzEh1Bct2l7GlhHjGwFLF
         a7l08z8ntisqoaYuDwVo3zQY3YYkKF9OjUzcZp+TUJTIdqIRmwKPypZKyEiXRsbl1upu
         S2kw==
X-Gm-Message-State: AB4q+uFGAyYw6RdR29o5WqvaigTPgniPy7MQdxNMM1uRoc8PXIA2xsOp
	jNdWQlKHB8fqSwtnkPMAIMdjuPLdRk1V+jpny8xyLcMrx4vJZmbeQrvOJHPvGhRjFXbdvjBXbgj
	XRyG9RuDFlag7iusPWYhoBNyFBhK3c042tYmdmFs=
X-Gm-Gg: AZFdTZd1meLwFKUOLpYomy4r12uumhyjPpDqR909vdhv7fClT5mZC7KwAPkRPrAQusQ
	yimyqp8HR/TQa82AJ3v3jIsYuKmPNLt3oIf7wagAhTeF/wQJxZ64uNBK4YVtQVeoR0ovolwkBK3
	VPUUZO23flFnalimuH4q2pICxrH5D5S23seqOHhBGuy+EhOiPofELalZXryDb+fapaPCSb6Vsml
	P01C00kdueJRc5MY7B0iMT7FwwpJfyB+PmXGf5S3mg9wJx6tAsM6h7KFbRRxgBs9RMNL9KHt+VA
	4eFBlDCIo8fJ1ZUuM+OaIm6xxUl2VwnsipSjDbHnSAVX47/t6c2o0sx8HDnY+Ay/4ivboFOZl2O
	sNRu3ClHtx/m9zEUss9svUoSpknmjcStYPlftXBXCDW7EnKVw0aGtpmCP+sgtbuTjYdKaJwSZOc
	8pTGe1STGGT3ycwg==
X-Received: by 2002:a05:6512:3e29:b0:5c5:4ed4:20c4 with SMTP id
 2adb3069b0e04-5c5808bafabmr741440e87.8.1797776282474; Sun, 20 Dec 2026
 06:18:02 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vishal Sodmise <vishalsodmise@gmail.com>
Date: Sun, 20 Dec 2026 19:47:51 +0530
X-Gm-Features: Aa3M54pNzR5C6a-5L_AaBr7ScBhwEIfnnvMCl80zpLSDKvMORSDfzuCGI-e7Qk8
Message-ID: <CAB8USEcujXrVec+vEdBZOW-2fjQ6=cbuORH+GEAK8KBqYzCneg@mail.gmail.com>
Subject: [BUG] Dell Inspiron 15 3535 (Ryzen 5 7520U): s2idle hangs at suspend
 entry; 98% HW sleep only with C3 enabled
To: linux-pm@vger.kernel.org
Cc: latform-driver-x86@vger.kernel.org, superm1@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting an intermittent s2idle hang on a Dell Inspiron 15 3535
(AMD Ryzen 5 7520U, Mendocino). Full details and logs are in this issue:

 https://gitlab.freedesktop.org/drm/amd/-/work_items/6331

Summary:

- Only s2idle is available (/sys/power/mem_sleep shows [s2idle]).
- With CPU idle state C3 enabled, amd-s2idle reports 85-99% hardware
  sleep, but suspend hangs intermittently at suspend entry. The screen
  stays black, the power button does not wake the machine, and the
  journal ends at "PM: suspend entry (s2idle)" with no further messages.
- With C3 disabled (cpuidle/state3/disable = 1), suspend never hangs,
  but hardware sleep is 0.00%.
- Sleep works on Windows on the same machine (reported by the owner).

Systems and versions: BIOS 1.28.0 and 1.32.0; Fedora 44, kernels 7.2.11,
7.2.15, 7.3.6 and 7.3.9.

Tested without a fix:
- external USB devices unplugged
- Wi-Fi driver (rtw88_8821ce) unloaded
- pm_debug_messages on, RTC wake alarm armed
- amdgpu.dcdebugmask=0x600, iommu=pt, without amd_pstate=passive
- pm_test at devices, platform, processors and core: 15 cycles each,
  no freeze

I do not know whether the hang is in firmware, amd_pmc, or the CPU idle
path. I am happy to run further tests or collect more logs if that
helps.

Thank you,
Vishal.
