Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656968;
	b=ofxzMNAIR+c1sC6BYoWTZfFOY9AUTts3XmgG577HLvEtaldxaBfa6zbmbSTwctgUeMDs
	 pS9ykUCTX6+OmS4xfoio6ARXGsu76UymFxQ+if5m5wkYOMHjk2FwmIyBWWhHJdj1UAXVh
	 8GpWh2UTva0mRCJ31KnBxOpWXDzmua0DNi6i1M0sgcFJhsRQ3CpVW7O6SzDgrZM8Kkb/o
	 YX2dJyDeddCEGppCSdy9GAvp6Zti1z62Vf+yKfkoCmVU1mDY5L1MJbf8xaMqFc55V6VLg
	 L8JFVsKODgbOFGc3CUu52MB6szA1JbTD5X0j++/kxa8cvHKeuFlc1hrXGwuthKktZrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SoNZDuoQ+2qPqD8WjswJvY9A3wPYpGYY6FTpzxh08Es=;
	b=iWBVKrGLUthQc+I4PISacfx+bm51YrOsX5MkjIkhmqnYBcPCwwmjqwF2BDnB5qtkv4xb
	 Is7BqpdEXqwbm/hpIqwiH3GFkx7EdIOVrNnP1QMRBA9wQaMeAXZBqWzAAER9iPhTTRNL6
	 pLkKWerZjKKYY2+AtgqoW71izYg/oXRqtfIFPH4KAI073gqqoznwipQwhoWzKnRBjv/iZ
	 dAPqPiqD9xnngTXEo4w1VtYjeX8Vu7ebmZvNlJE3VYiz2qNnOcZ+RADeR8J9rIXVHfHCh
	 GlfpRK+uGTXIu73+jJQJd89yYZq9nKk7TBTTyhKZjmSw5JNUZdL+uM5CRGCFaJ05EIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtJcYtxj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11101606A6BF;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtJcYtxj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656967;
	b=R2bGVHD2lKTepGXaKRTO8XD09sbTJ20MZTgiWSa8GP5k4TgDVEY9EbU9ZfQy1cLy8f2D
	 dvP7z7ZLMdGeFf756/ImJtkeJRwQ1nkvX4RD91l98wczT05s01c+2v+Gsnoq5fMpZg19N
	 ezi2tMIi0XEBqjgC8jG9E8gM17EvMexgamPk2S/8hLCtZIevFhzkhUaG1l3Pmsj2WCjd6
	 xGxjvx1+A+nE2oZ0sKSzON49umpPJLzKgpIQgUcCe3LQzrsRjhf51h987lunMUgFLh21y
	 dkQlG1Gk0Pa6puKkT6Ysj3tfm2oJyVvJgKyLsC3cPuuyCox/85F3J9dhNEKqw3jVcSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SoNZDuoQ+2qPqD8WjswJvY9A3wPYpGYY6FTpzxh08Es=;
	b=rlyMWvICzCZLMoD4sM4oFvrD3jSpAUcPmIgiaM7fA6OHVzPb6l1OZc1b4akFhfs9pzDU
	 4wF4us8Mu8Qt4yAXsir4gWnvcqnqvn0EiETyVvvTocO/m6lM1kw8mBGjihGU0+BAwMjc0
	 kl1of/5u+ppOOnG2ijLT2M0NtrLqBrwO+0K2hymajxJQb/ACJJxYznzjPnMs/aMGR4URt
	 Jf6PP7J+4DpDVNCdkEmbsRMz2/N/JmdR5gWzktyuvncskpXLDhM8ZPiwXeIPluGjLMYVY
	 o6tswp1LClXqiCMoy+kRUdbrhM5L12PwAaSb98cVjQC7HTXRVq6Kv1H3GpXoIhi+OVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47B1A1F00A11;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656967;
	bh=SoNZDuoQ+2qPqD8WjswJvY9A3wPYpGYY6FTpzxh08Es=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RtJcYtxj6v4TzP2cfNiJ7KHcl/fbugbcMdOckClGpud+hSC9iw+Jk3y1gNSSLo92j
	 2RwNNYb4teTLb2svGXNAJXyB2e4rts3lbDe27nPyFGrXjl2ubQqBj9EFmzhHhCboxN
	 OkZd/hn6Ll17fFaeYb6EiXAy21TVK5iM5SKkw0UgblnFAee3FUi1F6kbJK6p/qyh6z
	 ScJEjUkjDTkEk+0Xq1uv9wf6H4Im5lPTNrb4tPVG73XaATCfkgN2hcXW5Ls4Btgz32
	 b7C4DXJMX8jLpuEkspSeEscfDC3pFLiHEuYjXRI1B9O9M/fNP62Zx8y6opx5S3/IMo
	 SKlRThEQ05nZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C432050DAC;
	Mon,  7 Dec 2026 15:22:46 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:07 +0100
Subject: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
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
Message-Id: <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=2184;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=xiyyQAAEiYk1KCtR9uQAfYe5Nz2vVt2q2PA70rt0LNk=;
 b=Y6TZa4MMh/+7QgeFMNcFHUcglaLQ7yXwafq0h9m22MmbWRl+TklbCE2FZPftg0F3yyDB8i8xG
 bE2K5rA4Rx/BMQ3M4S2ZRtVE5Iw8m3WOvJb4foJwop/WhCOf+DS9GlV
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 EC provides the same thermal sensor (TMP, function 2)
and fan speed (FAN, instance 1) interfaces as the newer devices that
already list them, but the Surface Book 3 node group does not include
them. Add both nodes so that surface_temp and surface_fan can bind.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same two
nodes from an out-of-tree module: surface_temp exposes the nine EC
sensors (I_RTS1 to I_RTS8 and I_VTS1, names reported by the EC) and
surface_fan reports the fan speed. The values match the raw EC readings
obtained through the SSAM cdev.

The fan maximum already follows the platform profile on this device
(about 6000 to 8000 rpm from low-power to performance), so keep the
platform profile node without the has_fan property.

The 13.5" Surface Book 3 has the same ACPI ID (MSHW0117) and therefore
gets the same nodes. It has not been tested. Its Windows power
management configuration reads the same sensors, and surface_fan sends
no request at probe time, so should a variant have no fan, only reading
its fan1_input is affected.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/platform/surface/surface_aggregator_registry.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 088bfc4bd..c292ca26d 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -241,6 +241,8 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	&ssam_node_bat_main,
 	&ssam_node_bat_sb3base,
 	&ssam_node_tmp_perf_profile,
+	&ssam_node_tmp_sensors,
+	&ssam_node_fan_speed,
 	&ssam_node_bas_dtx,
 	&ssam_node_hid_base_keyboard,
 	&ssam_node_hid_base_touchpad,

-- 
2.43.0


