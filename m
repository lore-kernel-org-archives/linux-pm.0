Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656969;
	b=rUATGmWoROeJiuW64yzDmSBYmKlopwPLE/AXTb7u0Iy0DH71uJzexFrv6cZ4QKiNjSnR
	 +x/LegFbXQ2YHC7iCNPgeZvVh+NIGcMcpr349PlvblmV4hyKUbdLjiJwcEK7Mf/Wwwt4a
	 Rr2i/cZTT74FC91LwekBwusRTdHFQ8CYZosE6xe01EAJ2PETasc2Fo50tgCwNCvB3I4jI
	 apep09VKX6dj/JZNZWvBMBZ+8FOc0l2kygHr8tFvb6JMxKUAIGjnbH+i4hjKBlMZlkPDN
	 t6vDqDjCh3g4Pie/89O5fOfYtxmiqkPTIuUmUv0/F06odlAmaO6l6qVLBrzeBwsaYug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L20E2dM4rFazclyyz7rVdmibReUpWV97sRJTta+emcM=;
	b=TTFuhAQN8xg2ywywjF2IYDyAuyX7mhJtuHARFZW9mq0jZiJsoOHiMzJBwETVflQov8gH
	 rTJ9VW1JdIwLpigpwjd31EsEq42rNRhJo1ULaNI28XJsnBXGvepKMaa/IxR48rySGZuOz
	 LuTXCN4zB9yN29madfDUlTN/NndEbNSpMMx+bh4dgkBcjvphZp4G9lxBQXIwUIXlb7A/a
	 E4HG2bdAe4Ng5eigcv8KFHVI11h1jle12K3Fs/X7VN/ISLh0m2Hf7jUQVSpwZ2U+YJI4p
	 5Ss51x/eM0rbmUmHm0O09+CIzkMiLohUZi1uQgERGJDE3VTGY81GF4vrS5w0awaeYeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdCRSw4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A87606A69B;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdCRSw4R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656968;
	b=jsRuGjija99VUcpxA1k7P9S66c87EUjlOj8ft2SPVHEx6B0cwpfTF+jY1pzpcEM8iR5M
	 oZylzK+NyxUe2EgthvrWrBsNHDwcpYMYkzdOFdhCUVQZ5J6XK13wj8vpjOLaKQt/IrGyd
	 jdIpAAKKwdEjy7mxXSrx+GUzJx/LFMDXxLbLydvFkkz7gWQwyGixcEj6Vx8mF3snt0Zen
	 xk7S5qHdfIcu0IkglPQoMCihXPVysQSLiwszTU7EP7CjdlsEfgzlAF1DIy5pD99KRT0mJ
	 LUaF04b8udya2yIkCJmOBKzIQCQ6284lqHtzDkeU3Y1TjdtmhqPOWkRmq8LHn7ACS1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L20E2dM4rFazclyyz7rVdmibReUpWV97sRJTta+emcM=;
	b=MRGRic5B5frrqO+ksmCS2gpI8YKbfxbUNpFzmedgzfUsKIegESxIPhBptwN1IisfyYGH
	 esJPmxBrjmm67Ii2In1uH1yEXqspBBBgKDLT7WVbVYXxKakSFz7hFz18O53cFMr7jAt03
	 GtIekuKUPT7JHDBdQJUlaz27OUFCKGnmaJiXWzRHfoJInIzL5gjrj5pr/p9wOVFFlThbb
	 eWk2wkrWFdpYJ/15l4mHU19ER2/qllcNbSr0gq3Fn148JpXp9k7Pt8g7ezqkRe1NlIjP6
	 nr9kLyml6LI2qi5saxoUyR/SwQpiDOgGimauyRNZ4dNaiacOx7bndK59ebRDvkLFK9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 209641F00A1C;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656968;
	bh=L20E2dM4rFazclyyz7rVdmibReUpWV97sRJTta+emcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UdCRSw4R5EmaHp4ETqWSbxWXHB9jnrGmF48THSOTUiFJ+MzaUOvXA82yhCP+TLJJv
	 3dBbyPHlxwNTksV8Oify9eC7tReMTkAHty6zRI3gZzpQ6dj275YtcniJBZ7g3go58X
	 Ycff4+8tad2qxQWJZCNMpkTVLZ8HZLKbSQgFj0h5bkQaNASAfwk2/tUfj0nnntaNHp
	 B1cIXu2mRmNMZbdleskuxhHUkeAXgVS8JAP9eDGWo0fvGQuMBnaW5N4m/+0vkmSnED
	 A9dSWcaReUcaxqMfqVdfwqir3rwy8thQyjBT6f9fGo55HPyBeh6Yc6kgAc3dR1Y7Il
	 VuV91g02CytXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C13350DCB;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:11 +0100
Subject: [PATCH 5/8] platform/surface: aggregator_registry: Add base fans
 for Surface Book 3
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
Message-Id: <20261207-surface-sb3-dptf-v1-5-491025abc4f8@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=2453;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=uNsXzbL8EXvgLMjieTOh4olNE0rgoSGw1sfBpfLZog8=;
 b=3Kz+2D+Ng2N3boN8Ovtv6SM0d1iGknBmR3+SUB+vgBB0wzDAg1SllXKkRoWvgjR3iYEb31t16
 djMPAmAxPmgBYZIMZwsgS+D0MuALrAz+5ikAz1SXz0gVnuGaLpGUXdD
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 base has two fans on the KIP target (instances 1 and
2), which start up under dGPU load. Add their fan speed nodes below the
base hub, like the other base devices, so that surface_fan can bind to
them.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same
nodes below the base hub from an out-of-tree module, together with the
surface_fan match entries from the previous patch: two more surface_fan
hwmon devices appear for the base fans.

The 13.5" Surface Book 3 shares the ACPI ID (MSHW0117) and has not been
tested. surface_fan sends no request at probe time, so should a variant
have no fan in the base, only reading the fan1_input of that node is
affected.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/platform/surface/surface_aggregator_registry.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 24cee5a72..1967376ae 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -107,6 +107,17 @@ static const struct software_node ssam_node_fan_speed = {
 	.parent = &ssam_node_root,
 };
 
+/* Fan speed functions of the Surface Book 3 base (KIP, two fans). */
+static const struct software_node ssam_node_fan_speed_sb3base_1 = {
+	.name = "ssam:01:05:02:01:01",
+	.parent = &ssam_node_hub_base,
+};
+
+static const struct software_node ssam_node_fan_speed_sb3base_2 = {
+	.name = "ssam:01:05:02:02:01",
+	.parent = &ssam_node_hub_base,
+};
+
 /* Tablet-mode switch via KIP subsystem. */
 static const struct software_node ssam_node_kip_tablet_switch = {
 	.name = "ssam:01:0e:01:00:01",
@@ -250,6 +261,8 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	&ssam_node_tmp_sensors,
 	&ssam_node_tmp_sensors_sb3base,
 	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_sb3base_1,
+	&ssam_node_fan_speed_sb3base_2,
 	&ssam_node_bas_dtx,
 	&ssam_node_hid_base_keyboard,
 	&ssam_node_hid_base_touchpad,

-- 
2.43.0


