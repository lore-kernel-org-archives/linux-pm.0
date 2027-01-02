Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895885;
	b=IZ3PK6WxAwklEdDpxCd3ZV5hA3cdZvVQuD8aboI7TUrDgmOxm6mhxdIp9/I6f/833IHi
	 DvWwiR4LRhqWELuVQQNnguduHWHTELZgHYLPDVGoyfUryzutakf49DAKMwH170/XliWKS
	 W33YaxKYLC1y6KKnsTbI+iREPWA38iHA17AmKP7SGGwI0b2eaa887B08ZRfwb0o1rInFU
	 W3ers/jZhqaXdJdL4HZurZABb+qlo91KPuORB8QlJjn+68nTskHnwEg0jcFqNPmeziQy5
	 mkuRSnMNknIVAUl0GBuGUm2wV/OfqL6nPmLpUwWfxRgpU7TB+zVbWZiIfTBCuX75eFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
	b=YoTWURKXkpSd9SfdoXyj9TtOWaT1s4dXQ7OJMK7YqqnJQ/rhoO1nKvLFON6SiD3BqIbn
	 HAsm53qo20gGpobX6ZeQyVum9nu2AnQS48GtXMmk2byBKVhoeawmX1VtahmmSZq98hFwW
	 GjQC6P6JElOnEF9QdL9BnO5jwP2Tq9JcU6DUR5Iu9NHFavYnjpW/YZ1iRNsNorzkRKSvp
	 ReiMoPhFfCYbYoFgyai3qzmKjWG7TdPkD2KyktTWLKFTuhvHbl4qwbyf9gXdzL4+maUUY
	 2vvIxrRYzlA9YR8+sGiIH47rcoByFPaIFTZ3M124rPHXDPpowrkiRkeW9oT5h8X0p9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9944A606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9944A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so11240267c88.0
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895885; x=1799500685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=uUonPcfrTYePiV7GU8IsmZ0Kb15pU9Yx9Ib2bu8GsllZ3fMS74MjvDYFWAJ4qia6s6
         RFK1FPFH5np0+raAz5xukj2D4Hu6QQwXMU6spEoIhl48Ue4nTBaCtQ1OEQS86ziJsTZQ
         JgWURFOW8Uzwrd7kf3fMLr28v1GUw2or1NU8eZkBNEU0GSVwCTo58HG5TP3badG2BjJG
         0m3bri7AG/H1vW6UqTHEIsGQJX8JCwHSzDRNOHpyasDhHrSHs3AwJLdSvnfy4vrbVgQ8
         ROhmmQ5sGong5VIKkDKK8s2t0jP/0g3CJJC1jna9J+mQfwbbNgolvGk4BTfuDYjlBcxJ
         g7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895885; x=1799500685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=XVn5w5qL7U3h0rlWv6X2b/VSGEMZV7QJr2uucjOiVuQuhf6byHjvXEUPJODupCzO4l
         KaoFUWjKr25UUAbOcg1u/CNbFRF46WRG03ty49yAx4Myq/1rmnBSm1QWS4nxtDit4XvY
         gF5pIJXGVLkexsMmH/WCI1Dqi+3KKhfNIekb6jZ1vysXwP221kDmzkVRDz6qxgMQd3Wz
         w8F+bDIQRmMDifJdBTiGLzOSsMfZtWyIsHHrVkV5ODcbusWiwlbTytqgr0gbywp80Ndv
         BI5ODHnxaUIb7OXBjbzI6dOtuoqExtnxOVi3M0qvr5hpJcRW/8NugsstoZUdwoiPv17l
         VCfA==
X-Forwarded-Encrypted: i=1; AL+hErGa7BgaRI0RMwZip0yscjVwm8RQchMq2JUIjbm0NOC1dvZBkaTgNa5mcNSwR3vvYsxcPCOxkDfdpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkRasUYopVRajXPpCbOeMmEKUY3NXeRykXq2yLMbyv50dbgnJ7
	neH9Ftwx2o29+5BGIIV9Au06STUGP09bee5uTu32ISP+1Tl9ri2pbnzS
X-Gm-Gg: AZFdTZdqfT6bGj5NI4UZzVzeVjNvOVDGtYRtrGLJRVjQ1lPMswT5XXE8ccHIBQ+BM07
	GYDcGqm+lWblmsfP8VOofT6uc6gZ3Pox30YkgDB8PhB5SupD+AiwdIssq/z6YqzrNv9t53Tbrej
	JYhEd3vqJ/8EtwRlRoX1XNiwMoyrN6gwAgzxFHmFSzPjl1w2n5rzqOKbUBHYrEprhPXFKgIWA5P
	VV0CdZee1SZZxvqJnUbHFnHaG4eJPs5v+F0+JAKlUc84/HqV8yazQp86g/04XOWt4YoMoFJJq2z
	w96h1Y2aeNGuvxCg1LBeLNxREvXvDcAEOFhWCU3WLCiXd+Dz8A8jxOedmI73/fgojfMshZfW4y6
	60c82h/0YTGMhrmBRMfvx3JB/oFLEH/gzhtO63XGznj5QWgS+veOcgUBuLyn/L+kSXoFCDjnBDC
	F6pQ2ssjk0ReLp8q9mB+xE03lXqutHu0dnb4t8+6YwB86Hq5wT1SpxI4vq/bH1GyAcnyLrdFJyC
	IAMb9jB5l+sxTGH6jFjkcX7rs3mnUn1AVraSDPc+196TwesggUpnd41PS//bwkqUxUlVEQRZ3uP
	4Kd3hGqEjGzP7AQ39uv/6VUYm34WGdOtjFtzwbvb9jpxrvJOv/OUUtLsTqD1CFrVb/+7cCfWGl9
	YmfRvj5QjNqRwupuV
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id a92af1059eb24-1c9b7bc7f14mr59808221c88.27.1798895884462;
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: bq25890: add the Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:55 +0530
Message-ID: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The SY6975 is a single-cell charger with the register map of the BQ25890.
It reports part number 1, so the driver refuses to probe it.

The SY6970 seems to report 1 as well (ESPHome's driver for it checks for
that), so REG14 does not tell the two apart. I only have the SY6975, and
an SY6970 would show up as SY6975 with this. If you would rather have ID 1
accepted only with the silergy,sy6975 compatible, I can change that.

I tested on a PamirAI Lapis One (RK3576) with next-20261229. Without these
patches the probe fails with "Unknown chip ID 1". With them it succeeds,
and the status, the charge and input limits and the ADC values of the
driver match the registers of the chip. The battery voltage is within 6 mV
of what the fuel gauge next to it measures. The input current limit can be
set, and the input can be turned off and on with the HiZ bit.

D+ and D- of the charger are not connected on this board, so the input type
detection is not tested. Boost mode is not tested either, the OTG pin is
not connected.

Utsav Balar (2):
  dt-bindings: power: supply: bq25890: Add Silergy SY6975
  power: supply: bq25890: Add support for Silergy SY6975

 .../devicetree/bindings/power/supply/bq25890.yaml     |  1 +
 drivers/power/supply/bq25890_charger.c                | 11 ++++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

