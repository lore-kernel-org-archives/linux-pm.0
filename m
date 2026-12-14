Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235922;
	b=Z0Qkyv+tcYk1FLgqlcQna/ePxq+cjZZiSveSvXhrrHnwWlJvS22q82Xpb6iynxlnbd0w
	 SSHRDO8aCGjM+TNNhS8WesPyYrOB7Z76A+eRe2b5cxw6VLDBi8YZWH3qtKC4qjQgA4jQM
	 yQZyHVlM/ktYX7BpurEASISF7UGendJwzV3L8J7Fx+WiFlGkEFuZmuDbuyD2TeYjj59sX
	 TaqlQ63jGM9YUrCg890QJc423xg+MyTjYoMdVkhPdPHOb8uTvQvAluciAGKe8JaGTgY4k
	 GQwuUWx16bsy7euwvlvik8rw3ajeJfORJhDIbEZzu72J9tkVvOc+OYXYBlpnnP1Q/Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	b=Z6cMsIx+rph1uRFQH20DJlgAgSFFbcH9TI/mxDTpKm3Z8S9Ebs15+Ee61KwTRYeHF8nk
	 V++kNQl97nPFcP9TTy5SlT3An/QSG5c9Cs0psUaJDr4w2BTcjGzGMrF3LtZ2u9mSQ/jbi
	 IqJxZ+4G1ahT7tAG4AMDcFZ/KsbT+/txQD5ziAA2grRw0elSpG1aaUo5DeLptJcC6zQRp
	 SdamZ8I4d4WEZjujTiG7T6GtK8k+VBhQnzEoBd8rmY6WacMTZVt9xrSBfEWn2QVNlP6Hh
	 F9d+pSzx9HeeerF0XHWJKUyeJaOzsqCPFeTIyjTqp3mMf8xp1E2C38fXtVoE0DrSo3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuTYOmqX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DCF606A331;
	Mon, 14 Dec 2026 08:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuTYOmqX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235922;
	b=1QpzPVlfYol0hLPaMayYY0uFlROZ7Buu6jhFIhZePsDnGbwowCAi5P4mgQEeTPWOuM/x
	 IYcZpF8QJJmBkqgrEHpj8WDRuzoDtU9P1FOayskP8H9ivxcC3mtYaehHgippIDLXrWFqE
	 iAglCI9mvlWWTBqTJDYBPCjWyAYUT/rP+88kc9t+SfDiIg1J6Yff+VRVo8NSbt46fDwqy
	 0V3h0d18UWVMbU8+df51SD5hIk5VcIudaXYFDhpf9U+ZpI/Bnd4wUqI6517IPfsJGjThN
	 etTVsG4epo2nvVR/Xrh4Jfbw4A97iBwIDjL/MeMnWkgOYhGVg2eXJaNPnUdtSbRf2DQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	b=ukFA7DfmYBHB4DZGNjXFwEUtYTs/4keka/CP6p6DrJr32y03oTloNYl3266+voNlEYxr
	 9F9Php7RjPIyVPpGPqd4HmfwfShkLviwC9egpPwDSIr/vDGpqY+JGrfXzsYsZHDHt+g+I
	 gltkjyDvgKM/JHi2oI69Hkw9T2tyfMfLNuoTYar9SlPKhYyOpQKImWVsm6jK2sgXvpuDm
	 oxRD4X4/p36SvT1zE7t0BpW1G8kk5wcI8eGb1MSS5vIjNOGPq6PHzQAl4m1ZEErok8Nyj
	 A5ow7X88UWCDtBvqsMRiFVgEhv7SfdFTRelBwjCgzA59aC/aKQzsRYAr9ZYaWKsSTwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 742311F01564;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235922;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CuTYOmqXGD/nrhlqBkaCa7ulpBXEVb8aYWUUdyKSskqd5PznynesFRd9fi2u082gf
	 XF3lnBeWxg+ZHU+JuRRw8qgyKgyP8yCE6+2Ul3S8zTgHTncUIEA7uOrEahFjoOA33K
	 UNmYYwO7E8TkH7qPo1ubE4NqhXwlNegnMdvnom6BCrPRFpO9Gki9hEGsjNlg4kD4Yp
	 9TKvCHzAQ0Z1hF2ugxDweE1Kq2DbW0h9v7Y0haepxAN9PQJv3u2BqlmdxegX0A+kRf
	 w3bzMjJmq0t8Joyc0b/cTAn3Grb47TD7zMVoX+LGx7bxLBoufRHsiNmnIdH3P8qy0Y
	 8JZc+cBfEnCuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 043E653A74;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 14 Dec 2026 09:11:52 +0100
Subject: [PATCH v2 2/8] hwmon: surface_temp: Add support for the KIP
 thermal sensors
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
Message-Id: <20261214-surface-sb3-dptf-v2-2-7d845d21032c@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=1559;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=sOehWZebrmcMy1e89MMFyLP6E7ECrPueyArxWRQhlAM=;
 b=glElSJ0uyOmbdznVh9z8dGpvRyHVrTHiuSC+yM8zPbBvQudCLkikMx5YKw0WLwX9g3xuyd0bP
 Wozm42YCrxLAEdiJATU7UcNj+Mferzyw3qgMuuo1LZi8imrEayOkjxD
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

On the Surface Book 3, the base (keyboard and peripheral controller, KIP)
has its own set of thermal sensors behind the same TMP interface as the
ones on the main controller (SAM). Add a match entry for the KIP target
so that the driver can bind to such a node.

Devices only get a TMP node on the KIP target if the registry lists one
for them, so this does not change anything for other devices.

Tested on a Surface Book 3 (15", i7-1065G7) with the registry node from
the next patch, registered from an out-of-tree module: the driver binds
and exposes the nine base sensors (I_RTS1 to I_RTS8 and I_VTS1, names
reported by the EC).

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/hwmon/surface_temp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/surface_temp.c b/drivers/hwmon/surface_temp.c
index 8510bfa60..078c1adb2 100644
--- a/drivers/hwmon/surface_temp.c
+++ b/drivers/hwmon/surface_temp.c
@@ -216,6 +216,7 @@ static int ssam_temp_probe(struct ssam_device *sdev)
 
 static const struct ssam_device_id ssam_temp_match[] = {
 	{ SSAM_SDEV(TMP, SAM, 0x00, 0x02) },
+	{ SSAM_SDEV(TMP, KIP, 0x00, 0x02) },
 	{ },
 };
 MODULE_DEVICE_TABLE(ssam, ssam_temp_match);

-- 
2.43.0


