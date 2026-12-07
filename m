Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656968;
	b=qjXZ3Z68ttYQd9pRbcizhn/dKuuuWknJxBggnzbmt4uk3+H5mj8klUFvFKsq3Xb0ipbe
	 pqBJVZFPEUE82x2FJya1bxDgXtLMJBvMbNn6FdYnfojpu+cMkU1mgjSeDd8Gh1NTQvvU6
	 9ymSWOZ0+2V8Ur6qSmd7vtgq7cEKekx7/q/956P+joNNSv4Il43zlP1a3NeEZLKkBGUKi
	 7dj28W5N/fdnrC/p12bMiDVh02CIwIADitU0PwbznuBhMw5W1s2wQl2nhcNoJEd7h3nbG
	 sTUS0Ts7im8lYAta91UGW4xydnvpfGUdYFMUBUOBPzM1PAvNIcKYSn6lF7HjMoTrulA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	b=Xo3HxpeEhFruwJfwiYCRjSdjXar+Q5u6LgbdjKYjYYVMJvgSrUVXCfa47A7ckw0ZBXNj
	 a5XZfjMD+QNBOCS6/+FMW5kRqzSHQzDDi4GzBoTIdSvbSkizreizBsC47Dg4FYpgVJrjd
	 L3Twg2DaTUx3uRGBQEfSS+A1J+CyzIjLsE5zaGhqVQop7kT7TO/Vx9XsPrqAc31g0UxOF
	 t/9N1/Q0d+4sW6XQv4KkLMPuUvdOshN2mCXFQzuW3bJAeUabAOkMzfcCDfCpScw0aMuAl
	 oDWDXSvXDtuiO2IYbRpRyhrGmAqZN39YHRqGRi0SMaMXlMx6u1N2T9Bg2+5YCjaNLHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaizQQFs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3660606A69D;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaizQQFs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656968;
	b=1wq9mJuxA23+I1SE8S/zefNzUoMGfGeaeNdl8wUMY1Tk8ZN4Dhfm1tDzWwCVH8s9XqPX
	 WQNrUpwNJSEozCIS/IQKQMNhDMJQ9D4Z6lEUE7lhdA3OrLiATthbOwqc8WtWMw/8ong6C
	 30K0YCf/7qnDSX8coAOorzMwJWuUaVnJW/fb1FGkW1fS1IkL+ZvDoc1F2EhUDFD6TTQAI
	 0k86thmuhCeTj9cbrH4vDnw+5IJChl+/DlNfaEcokpIGifjIKi1hY1o9CI/rz2PiukoeZ
	 mP8u98TEVIUTT5auvMHR5A9SFUd+wOVaCiz99nBMVZEI/cRh/fPTdNUyGB0MObuLlyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	b=iPlzHqSnLERQwTyjgHlrjzRRXj/ZlvkTjL80W6ecUDmtW22MSlHfvnaaBDzXV6vdsVyz
	 0YdXSifPuOoE0StvDHef8tuI+1m75PVoDqH1z+qEspMsGvbUptxIxt+Cn1c6AGTJeh7XV
	 t8bjUgfQJltGlOQGrNy2gGkMeRC7/rppil5J5+73SKqErTq8R1OTENLITezmb2+O3W23b
	 tWlzeuYVq14ANWg1Ef8FdRSM4KxdA5feNyORSPYSPojHovqg3p4N99YALF3MOBno/PDcR
	 BZFL4SgU5dmlKTG8sczaEJYiaND+WHhx9FiqKmQsdnPNgh7jhjwbf0/RezoJOQIp6Sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9EBF1F00A1A;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656968;
	bh=HKfus5HL+PXI3VBGLQwTnSP3na3nvvlZUFD+qBsrDe8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CaizQQFsDehyk6S8vG+v/EA2nUxwXzW3FsKsnN9wEDacGbooKwIJySp1DeGtUDyZQ
	 IxF6LB4K/kxnPRCNvm5GR9RpgS15nKtZQfkUOOfUsjuyA6/vXwtFIv6I4XWPHip7G0
	 wh5YOJSsy6uNGIpw1zFKssxjN8xFPvfKWndwPGJ88mtvw8uRsLdyikGyM0/NYx3x3s
	 LQ/8Jj5gybKEvF3NZ1fhfrSOrvFSfn8cGnRPFNGge8D+Cb/YayCKXcQ4Hz/KR+043y
	 qKh+g/JG4d3vsd8Z6zAVQ1+SZeYAYCAMLOuNwVSu/1j4Pga8ZXkRpM19UlK/wQA73n
	 +VBXpOOAHlehQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51BCE50DC7;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:10 +0100
Subject: [PATCH 4/8] hwmon: surface_fan: Add support for the KIP fans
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
Message-Id: <20261207-surface-sb3-dptf-v1-4-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
In-Reply-To: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=1652;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=oG1yeABeaFS5VdaHCRh5tHbX0bqHHJDCPAsKoZWn7Us=;
 b=X9hWF8sncpBsEwHudPyomxbn/YiEWe5P1nbZp/p3LMZDiLtKPcE4KZxahdWDn838yydhgvnCS
 x1P81SqQoNxAHvZVOgRaD/7AKha2vEsvZMCdL8D+mCf/iBxtqVYb0e8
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


