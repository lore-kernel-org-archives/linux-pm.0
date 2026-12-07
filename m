Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656968;
	b=X99TF4EYQnMmJZtlbcbssWqgP+X90FLKAymsHoBU4Yd1fkS3jcJrLTC2uUlV3AbdG1EJ
	 M74zDCaM/pd/ylA43sP9OtL/VtMHUReOqMV54GyC1Kk1UWqGs+0VmNH4A8rJJCTHttslj
	 PsHF2feXjxsvnJVNMzXcdOEaewSo+OcS4jQjLGAA5NYiLUdtD9tEcxkXVvEfgE0aG3cTA
	 6+lsfKUoQNvQDmK5v61L1I2CYdhG3jFyGEa9lDwz0h/ICK64bUGlm0wjvVLDpFhteFT/Z
	 PqdnoBURlnPm9JD80jh05mbV8c0uPrXTStIHt4sxkh/BqOEmRTVbdo0956xWk0nrFfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	b=tLrZBl1fy7HxLkfudNwBOJrCZK1Qa2XBdLpre57sRXArAPRUPA4MMAd8Dddt2rPcOvmZ
	 ClDGHY1E8Ut8Fnl5QZmi2PYwGG42SzreuVrPTJleykGwO6gvIppT1PfW+zNi0kGMykPhI
	 2i2KGkuuFA5sU3lX9rnXIE3Kvzbo40r7mpUDVgMN3d/K83XWKfl4yev+HBVnzycs4Dixw
	 56r2oYn9Cfy7SRsAAgH1jw8oklYZMPOqX0kMkeCQc6N5JrDWHbQ9LmtXKMleARut1hzLD
	 lPavDg4+btcm5CfD0312vojAUFU2yJnTKKamcruGuSqp4Ba4s8m5UP/BwqgIpq5fuuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXgwZT0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5F1606A6B5;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXgwZT0j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656968;
	b=SEtLdHEJBjHOQkdERWjuZOHhobtVk1bXMPw9YcHF7lp7Ryf3jnYay+k6zp7eMhr4PlFI
	 FrleVXwJITAzP9ZOyXMaXCuddib8c3HlhJgDizcskc4TngDo4WvPDFdbuX9/iGNWmhgx+
	 8IqK5mNSzMqc4bsERQolmE5WnV5cPu+xFUEZKA4jfzYs2Edd3wlpL1VKdZqxEBg8J0m3g
	 Ik1kSXW+KrGABu0Olptw+gCn5J9lVsl23Uit87EJkyGi85d/r5clHWbVKG55ODlEUsn4Q
	 q0QAecXvtusz7Ejo45wwAtoKsaE00vlASH0+km0SqDjPj9O6CDRP05c9mwZdkRTehGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	b=0tT2Mxfjj9ByZjq5fzAsiLfVEvJQro4+knZh5bzmY8IK1bMdYs2c1DPtTFaxDkg8hmOU
	 UChog2FRfirR8lmoBfeykYtwHlpyI7wIBIeBJzdsV1+IJRacd0yyOEO5ZwmvxEWBCEh2D
	 kL9Y5A9ax2eehJ79Xs2eDfcewAeOYlAoLqNmNTG4jZBQoH9pn0NJSbXqQtwIdXw4H6CBl
	 hrLJvKtks69Ld02GtfGPRhe4AAn/6BrqWtg41QQdihIBUg7Ukkip/Gpyg2+ti2EMzk5Iq
	 UduyiRAalnqO1lC/64MndCbTEQO1LZXzg7lTjf1uhZvmxiqyH8vMJFvAGBLuyGkYpCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71A941F00A17;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656968;
	bh=As6X0ikbcgVxJ7voGg+fT5ueuugfHK3xQTBIb7gvXqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MXgwZT0j7DPGe+vosAr1bUui6ccegSqvoAeSSQ3g4dmqNM02w9bMwiKK/AnRb7dpd
	 Kt8vnS6fhjGlDC7rMJJYxVDUT+7wzA5vdQWV0WnI3sI+pquhvn9qmrjTTulDQsk/uX
	 +wkTjCGwQOwHYwlrQZuGbtj6lTswV3yqRZmtYAYi+AUjcmOFyBEN4xplyy0V2iSC5e
	 +K0xvX3Q4pzyM1gBcMeYZ6/IIGkAKDLC8IxEUS6WbUBh7JLM5FoUiCQ2Q09a03wp53
	 eokLpd8IT0CfHC85jBJIUp8DJaXNxUQBqUy07mg1PlETKxvT6zo6FTshKvdQv8RyMH
	 Lwhc1hk1nXydQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE97F50DBF;
	Mon,  7 Dec 2026 15:22:46 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:08 +0100
Subject: [PATCH 2/8] hwmon: surface_temp: Add support for the KIP thermal
 sensors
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
Message-Id: <20261207-surface-sb3-dptf-v1-2-491025abc4f8@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=1559;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=sOehWZebrmcMy1e89MMFyLP6E7ECrPueyArxWRQhlAM=;
 b=FjzAer7d5gXMvfXfhiHjPUz8eumiXStC7ryZxi12J0pJGx7KApzAy0hos391gTUxroZ4Ie1t6
 mfxwKS0f4FLD05gtwvccmiuia3b76K7wDnzG2LY+5ieN+WHFTsnvOIB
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


