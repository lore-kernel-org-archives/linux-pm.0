Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235922;
	b=RAwuZ5R7YtqamHQSQhzXJWYscdqbzUdPqgbX0HUeeLab6hx+arrO6q+7JbG9lUcauE4M
	 A5zm/O9fK6DFZpc804+BpRiM3NiPWTH+S0yPUqWTLy30wX0TBDe6gs+x/STCvu9rzo95D
	 4LqGfj0Ld3gsnWAdPJYNnNfjNF5RqzHx25GQ7DcgddpOHEV11pm9oKVJYQUclO3MkSXXD
	 r+nxUGg3grJaD8rnGQMaQbkuuWz3AEivEdCLs/Idj7gi4xWeQ5jTij9eCMI5r5uX2G/2Z
	 IzJ2YdwLVqN3QTDfY+kNxbse5qsIOhClWbASB4J5Uu8wbKV4k+0W5qfdY89rmU3TdVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=noKjCfCFG7km5P4HdUB3Hc/+s+XuDMS2eNmfeBj3w6k=;
	b=uePveGG6pDctlzjGdxf5+9bzZ1CAJK7/Qgha9/c91rwtxxAIIrpvLfAz9gjMsZYoQJCo
	 UUtPQw+kR5G/45Iu303k4J1I1JijNwF0qJ4j7hEKJewDF9ud5AePPAMGq+V4wpcZeAURa
	 Ovk/OjCwRjauwnUrRQRHle7PzwWT3E5YilJePhH/QoRPTi/nsD09ZecT6KDPxQq2L2MUP
	 7OJ3KQxTLVhYdrRfwQ2T1bt5IiqlVvZXOjrzmUqR3o89YdC2F000SUvq1htGhETy5jlum
	 Ch4fHGJL8gz+cKdB99eBsJtIfKSGUvUz9ad4etIsHLzmFJg4243+33B6kzlcn6WXlgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2JDlApH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F624606A32F;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2JDlApH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235921;
	b=oqXJ2tvWWy/4p2gYLx4iR9ACTJU6KzJRoHyfzw8nrMW91MBVVwguBRL9yBoCyhG1hapz
	 L0xcg2/sCXgG0LN2ohktnEpmqzLXvdcf+3Ge9HULoOj6CUCqkrO6EYGF8nMkVoLauQ1o1
	 ng5rOknI9X+tOj9s92RR2fafr0cq7l4wrDKjIFIK8n8K5NlMYHYVsAYM9A8G9yCFUJ3JC
	 1mtgG0bfwdJKxYT1IrB1LTlsVMoowxm5uYVWCatm4g34i8dCykA6mqNkOappAtQtjNFzQ
	 A4vJYw613Pz6snXP78zoCjljOIYs9F9WhskhnHw2EclCgvhU9vo5GkHKVUrxysqtUdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=noKjCfCFG7km5P4HdUB3Hc/+s+XuDMS2eNmfeBj3w6k=;
	b=DXH8IATgaABLK3OHTgrSmjCUEjgoo+t/0WeQEE+wDUtlTS0P2mykVeSzCosK8UkpTvb8
	 oFDkOueiUiSND+sQ9lHZV/BFJky26+T8i0nfytcn7yWSxcAt8CYmhO5xKgjaswb/Vdb9G
	 /ZFHu6OGPAfMsYGP2M1bistk64TaS8KatBh4RTZZeB6a3m/1RzgsnhZYNfMV6smzkuMCN
	 /pdI9x3yjXb81CSR31WLlnDEoEKhzh4vIXhaN5qx3PjaVCHEG8rYRzTVyLaYCL6XMQVJk
	 ABhGYbZsUHyN9qi5WJSp6QAFydqYoUqTSApVoYoEM7FU9d0+xB0aJz6vvsGXOPAiAnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FC561F01563;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235921;
	bh=noKjCfCFG7km5P4HdUB3Hc/+s+XuDMS2eNmfeBj3w6k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O2JDlApHal+rfzuHtdneeObIY5GJemnrKSyMU+H8e48pc1A98Su56KGMUJ0bmdDm/
	 iXn8nd4RMfnIkscNLZEz4I4Bl2AxNwdyqUjtQphRbdM/98bZarjsdcB+yz6GxJVEmG
	 fsdh1lB/ZCfKuDbiscF+nzaaUQJ4cfeceSelLlJyGAGe03tJL6pUAsbVvwulhTrrVS
	 z7Mp4QpIEDgDK1ZEddPFFyUEUWv+s2jO/cEZOERGKz6sZ0j0+DxhFg2YMHGYkaENed
	 AWUjJJ1K0n6HDBO3sWfLOoipuX2meDkfV8Ti+Fc6yUCEtkwbcpEUqZEpbirOUJI6bK
	 pmfcq6xt6zBAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C525F53A78;
	Mon, 14 Dec 2026 08:12:00 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 14 Dec 2026 09:11:51 +0100
Subject: [PATCH v2 1/8] platform/surface: aggregator_registry: Add thermal
 sensors for Surface Book 3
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
Message-Id: <20261214-surface-sb3-dptf-v2-1-7d845d21032c@schellhasconsulting.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=1751;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=Ar8QCRlfmcQEjpJlSr1VM77ye+aRzE7hpuW8bbQJaHY=;
 b=o0z3nCgyotieVd/BL85m5XlJRdERFdJLxAanQM5tqfkdY0KYGl9AZQ/NyvZlKpMIR5E+EYrQG
 tXMamT3OKUEDqz+IYaWrgSJueFFrR5bnbc/C2PIsULnl7ScWz742Qel
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 EC provides the same thermal sensor interface (TMP,
function 2) as the newer devices that already list it, but the Surface
Book 3 node group does not include it. Add the node so that surface_temp
can bind.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same node
from an out-of-tree module: surface_temp exposes the nine EC sensors
(I_RTS1 to I_RTS8 and I_VTS1, names reported by the EC). The values
match the raw EC readings obtained through the SSAM cdev.

The 13.5" Surface Book 3 has the same ACPI ID (MSHW0117) and therefore
gets the same node. It has not been tested. Its Windows power management
configuration reads sensors 5 and 9 of this set.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/platform/surface/surface_aggregator_registry.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 088bfc4bd..606615047 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -241,6 +241,7 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	&ssam_node_bat_main,
 	&ssam_node_bat_sb3base,
 	&ssam_node_tmp_perf_profile,
+	&ssam_node_tmp_sensors,
 	&ssam_node_bas_dtx,
 	&ssam_node_hid_base_keyboard,
 	&ssam_node_hid_base_touchpad,

-- 
2.43.0


