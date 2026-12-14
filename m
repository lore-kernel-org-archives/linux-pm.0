Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235922;
	b=YbB/iH+Z4LFTq90jD3m2fFs2fu6NgUCsqCSVYDslN24yuIAPcynwRtFEoy8F4uR0WAnO
	 MpVutry5XuGnmEQYOCOpi69OdriMHtZyeVwqzxTqscR2dFCfhTBtPoTdlausooyydfJgm
	 crY/z5S0AGb3lQ9MatetEtc/afka12Lpcu23XLN7iDp0jQhpZ/YMIatdtODNWXBj34pxQ
	 kDinBUXgflR/ZFKbJqJv1LpWxiis1ltUilAcAZYWd3LuR1majetFF8bF+visrpPqJbPBh
	 ubvXIIq9tOgdkiKh6HxeLsH+36JYGhf1nnRYoJp4VofWOPQze1TVQNQ+e5roa/R9etw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	b=NWG5Uf4a1nyAFruykm59OeMV55+lTHA42lP9JUh4FP5zWCdtczeZL8TaajELVr3eg8nZ
	 alV8g2kF+0zZ/PNhy2DcQC7xG85iFWbp0jTyOsLunC7JlejKtQp5JDBPzF3986cm7VRgc
	 uXP2VENRZu+1MDS2x57MJcWf7jeRvIqDjP28jT3KZHUiPRkjy58oVQntDCMsYvQr2Cs1u
	 7MIxtbWAw7iwxvDAU+uwpSP0MborjJMV+ONj2rfvPeBJRqSL/eO2reegIxeFcLHelryRP
	 Z6D7ciA1tnZX2e1lorPGppTZ7WXjVSHIlVkTIX0o6bv1PY54cCW+2+ICUidGBEuv3DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BaiAc/ec";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5321606A687;
	Mon, 14 Dec 2026 08:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaiAc/ec
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235922;
	b=oACUoPTSKcPAphgotlIExekbYbPOepl0K0CzBiQVOdDnEUeD3G+pqLt1Ya9cJWcHacBe
	 mZcrDwpWQiaM6yD0sGcnecLz5OZkiVT8mIaMhbppC1DzIu2cKITJ2g2CUYrZY3ULGpiM3
	 Wg0TG0y0JW//jAxw2cZaptSoJrpAd/6eFXQoN0wh0cyo5Jjg9CnGZVU64aXeQklYPxUvu
	 GILIFTnU2v55BIRVzVpRvm2ScNHSHtkgtsAzrRU3QpqDOdyP/4XQ0eX4rMsYbkJDe9dIz
	 TtpP7nLWYOKLTQVimjba9I097oG0N1UUwJM91t1cGkyamtv+bAcxJCvYAaOSVWTUSkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	b=T6ZHjRKYAHsj+wVJ3VWzX96nZfOmoZHzSvzyWCIQ2smgJZks+UnnKsq5astQA0OBGuVb
	 LSESOi/ZSPvZil6x8seForjEp9kQJzNITEtvZ5fFHRZ/hUnMFi5iyim+AuZiy/fTkKCGb
	 hFEVN2uL08T+OGfrCXWtMdLgDbdrbrSVGd9innOSP1bsUKK/SDGX42QFR87ZYq4bH/KeR
	 9Ik/p6I4SyfYkBgO8SgsBuRFhZKSfzNeJUcYM6U+2yTPvOZV/FQ9tFHmngtP4GYfV5x9R
	 khCaMtBlhdJddDs0vG5PNQayk2USFpZy0JMvctQeqWnWTmkjniMUdgMnydQjvFM5ZfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB5C91F01568;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235922;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BaiAc/ecNzntjHZnMi2PbKHmULbDXvc+jjT2kSEB6xbVPJPxssPaXWXn11M5FWPym
	 yXH4FwRF4vBlirE4DrveqV4v/ikaHVThMm1C7UM1IGp9VTSnqqDeZ2v0iaz8E96026
	 eUO1uki8FUtoQjJjJvgAURY1RDPtrM3dzYflAnQAaiMbARt7cjGWVdOesdSZ7lkpPD
	 rrz3ngZMSmXjGk0W4xxsnY5qWH9E7klDuhJfQ4lmkf9ct2+petOrkyeK4AB5RShh+J
	 QRepViXZvRBw+R6NNsd8hWXpFzAceA1M7QmMYEp1pkXsUfBMUv/s5rJvWj1DVt9OPa
	 yKdutn9ObzQtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB2A53A80;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 14 Dec 2026 09:11:54 +0100
Subject: [PATCH v2 4/8] hwmon: surface_fan: Add support for the KIP fans
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-surface-sb3-dptf-v2-4-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
In-Reply-To: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=1652;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=oG1yeABeaFS5VdaHCRh5tHbX0bqHHJDCPAsKoZWn7Us=;
 b=pGO1WYUhwYNpjNw0x8wkpysrZyghNL1CPaktsK5qIIK9c3bSM5Ki6kLycJ4CwJsFizgKrbJxs
 w60fOB260T7CjCHWYwtrGQSwLZMfcOUOzEbRE9yNYlfdu9/5puujwL5
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 base (keyboard and peripheral controller, KIP) has
two fans of its own, with the same FAN interface as the fan on the main
controller (SAM), on instances 1 and 2. Add match entries for them so
that the driver can bind to such nodes.

Devices only get FAN nodes on the KIP target if the registry lists them,
so this does not change anything for other devices.

Tested on a Surface Book 3 (15", i7-1065G7) with the registry nodes from
the next patch, registered from an out-of-tree module: the driver binds
to both base fans. They report 0 rpm at idle; under dGPU load, the raw
EC readings through the SSAM cdev showed both fans at about 2700 rpm
after roughly two minutes.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/hwmon/surface_fan.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
index aafb4ac92..5fb18ae6c 100644
--- a/drivers/hwmon/surface_fan.c
+++ b/drivers/hwmon/surface_fan.c
@@ -64,6 +64,8 @@ static int surface_fan_probe(struct ssam_device *sdev)
 
 static const struct ssam_device_id ssam_fan_match[] = {
 	{ SSAM_SDEV(FAN, SAM, 0x01, 0x01) },
+	{ SSAM_SDEV(FAN, KIP, 0x01, 0x01) },
+	{ SSAM_SDEV(FAN, KIP, 0x02, 0x01) },
 	{},
 };
 MODULE_DEVICE_TABLE(ssam, ssam_fan_match);

-- 
2.43.0


