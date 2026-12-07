Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656968;
	b=vS1MTZ4vU7ow58nJJHmdh2u32sAtq2NaC5zDjEl2m2XZo5l9ovEdJ2XlsuwX1rmM4vQM
	 8nl5QmMSxrORx3LYdct0HFR94mMgUWQiGvyZbZuJTNgvnn0OOieJakHn0u5lKm1AgCAyd
	 3kcCapg4eGzBshEXyo5RVLjImp60tEIw4gqaNsSEztfaKVeyD9NrMKyvVWJjddI2EZ0xi
	 M6tckSc/cBxXJ1ID+QTd2+kyXDzOhOqtot6Z4vNyqMXj4P/QHdUcmwrPWuYFq+MdQncIi
	 Wb7EAzH+Ca9kTy8sZEWd5Kijz6+0bJwiuZ9MdMfjEcEy+GpZmBeYtDj/EzerIXmZN3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pIgviQzg1cKVzXr/yuHgarU5EqHrf1FKxfdrmaeu3aM=;
	b=WfT87VjyKFiPapffAjyySqL1nVfj6kQK1o3T5S2kVDFIXIjtPtHUsX3fowoMQk1/wQt6
	 5EXmo0CT2DAn2xT+yLQk/XDw1KQF3zcvFlduV83p22OPaWjKvxj+pQQwpf+i3Zpp/+YNd
	 FCmCAmHOPjbFMS4PbkJyFtPkLzyHsFi45kvMu57xf5BDDCztft1Y+cVen23i29X9GvtvY
	 hI5CTqPTlaMAl1RMKlhwPD5BJSYD2OIJTNEadlN7R0MrpfPm0Q2l+CEnxk2i111GvFGy+
	 UOS5fxlQAn6LfJvM74Aq62+SnMmBy/mE7VhCb7PiabD3+8TvIQMf0IwPUc2rFqmZOSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeVaUgFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3683606A6BD;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeVaUgFd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656968;
	b=18lUvHTCRwZ5HQ4hUHoIExfK5epDVp7aOFU6NRDY0Zz0OvLqVChCjmjm9zlCKMJPTj/T
	 NFkqzIX5a+LF5ycGM8OeXcfpOXEV8x6ve4oXUSsZzYc0Maw5sHQSCzxN3KI+rlNB8xftf
	 jpESwVIktudk2Y9z0cOpkDKsee1yJpgy5ZBp6U0nf6otUXgc7howiCcQZ0SN4QzOFGJgA
	 NKBrYVKbav7Xi3ba3nZMLuyyJP+AZ7kzJe3TtwvBVqF7p2ayfXe6hEFrkw2aNfCGxQQ7W
	 1VnA2+Oy9xVZQx+CfZ9VmEeWMuV1jKZdSZBsHu2lx1V7IFX6Mr8/vq57z14SQlTOxjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pIgviQzg1cKVzXr/yuHgarU5EqHrf1FKxfdrmaeu3aM=;
	b=r2ymrrgFJlfdL6pIQylicOLOb2Uwe5ZTxoVKaVPkIPPEjyvwGrBF832KEC5oaq3/uQs3
	 BcuAZoFYjpNH022RcnUtCscnrFwtPiHO6bPcspb8yOC5n4mDfzMtX7p+OPzPQ1ULN8wH9
	 bKbpmZA6sueNXWPCbJ9cUDA7gAvTV713AqeQRQwQqsv0dzLTEAXKK4qdePIK9mpwEKpC9
	 51oe529ZadelbDtletkF0hDQBECyMBgOSrkQwahjBF7gCyR5psoBNcOcGQ72UPx2Swh18
	 gJ1ric1LN1ekOiRG+fBlHNJ7ixfvpmOU7QyQsvStLZzJuK4P4QQwdej6VyyyKrpbLOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E7E01F00A1B;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656968;
	bh=pIgviQzg1cKVzXr/yuHgarU5EqHrf1FKxfdrmaeu3aM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IeVaUgFdVB704XWCpyHjXx9RYLdARux8qdblDpizc2hNRRgSY9VLAJW+iJbRtAoHp
	 HRr5rIwWHWTN2zBUgZaKLJD60KyHWF+4hWQfg4Hw3WEjNMvStbEETQKvDntc/C9XqX
	 vo19DDJgx8nPNGh7UAdEvhaJVQ3HMKJW5WqfE3iKcmtpUrZj057DlrYV2v4EWJVOB8
	 b9bif47mzDsd0fbWWES7C5AtVraZZvMRVn0DMxbGQm0tIOyTVZNbdGXEngfH6WGPi8
	 +U/b/H2Yc+VvTZ3BrgHIsaWyTrVmTzKIp458ODhTpG/avG8MSoJq6z1O31k/+RV4pa
	 aoEcp+QOPvB5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2599750DC3;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:09 +0100
Subject: [PATCH 3/8] platform/surface: aggregator_registry: Add base
 thermal sensors for Surface Book 3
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
Message-Id: <20261207-surface-sb3-dptf-v1-3-491025abc4f8@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=2291;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=88/uf4WkTEqqxRQSOq8Qp6Lh3ba2BoA5C7KMP4fuyqI=;
 b=IDmTQfH3glcdgfyL0Gim5SMyN2IAzBIgn4F7UGEKEvzLfQAnrd9A+hzyUQDoBl1smAbQB/5m4
 qNbmWyMVg9tAa3SoLHPB+jPOkSaCeG8xO7J/euWsMgR5arRb0uniRg0
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 base provides a second set of thermal sensors on the
KIP target. Add the node below the base hub, like the other base
devices, so that it is removed when the clipboard is detached and added
again on attach, and so that surface_temp can bind to it.

On Windows, the skin temperature of the base (I_VTS1 on KIP) is the
input of the power management loop that limits the dGPU.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same node
below the base hub from an out-of-tree module, together with the
surface_temp match entry from the previous patch: a second
surface_thermal hwmon device appears with the nine base sensors. Both
hwmon devices report the same sensor names, as provided by the EC; they
can be told apart by their device path.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/platform/surface/surface_aggregator_registry.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index c292ca26d..24cee5a72 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -95,6 +95,12 @@ static const struct software_node ssam_node_tmp_sensors = {
 	.parent = &ssam_node_root,
 };
 
+/* Thermal sensors of the Surface Book 3 base (KIP). */
+static const struct software_node ssam_node_tmp_sensors_sb3base = {
+	.name = "ssam:01:03:02:00:02",
+	.parent = &ssam_node_hub_base,
+};
+
 /* Fan speed function. */
 static const struct software_node ssam_node_fan_speed = {
 	.name = "ssam:01:05:01:01:01",
@@ -242,6 +248,7 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	&ssam_node_bat_sb3base,
 	&ssam_node_tmp_perf_profile,
 	&ssam_node_tmp_sensors,
+	&ssam_node_tmp_sensors_sb3base,
 	&ssam_node_fan_speed,
 	&ssam_node_bas_dtx,
 	&ssam_node_hid_base_keyboard,

-- 
2.43.0


