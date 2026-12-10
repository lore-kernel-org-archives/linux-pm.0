Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903847;
	b=JfAMTzKeNKhGnEwzhqXR+bX/T1fepdyFzIG95D6xGqpZ0hqupTk20BuUqJU3+XaiNTHU
	 Jb3xQHCU2Go32pGSiMP9Q28LA7udLQsfeP6QS5IqyRMV+ipH8pit+lO0S7w4hOsb+JnbM
	 dHigyDnx9gzPaOL9z0Enk73hMsMxVlbCGEO2u629TdiWlodLJrSnszxcESpx0meG8dA6c
	 GzJwbLv6dXtp1otdXNS6Dxf4+2NL6IJjeT1cp8Su+a1PU67sOSC7T64VZq2Jdy5qzQy0P
	 vQ/KEJbUoVU85zvtPRI+AyISL+KuP9zduUDHCWju0lDcWwPH51e+MejdDc4ZR0W/CXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903847;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uTLfb5Hr+hlDHR91iYZqNfjtdnEaTOWttym0B6L9Qf8=;
	b=akr+C6DeKYJ/DEPpQUjFLPzsoz9yQChv9q/befjDzINcHAp3oGRHS420xKeCVli3zhsE
	 tT+giMWkbOUuVUkh/BxwOVEdDuERYcwxYo7LPi9K6JUbAnFCE66ga4Wu8qpUz8+e2HqJO
	 zJVUz5IjOxkIORM9pCIaVnWI8zF2asFnZUx1fYZ+gYTmKKHqPak9h90ehGiXE7ZxFRGbU
	 cohr92D2DHsTXSw8h+eJ/4pxM5uBzbfG9LWdCfCrqFHLTODPc4GbnOhSeBS6Nsi3CglwV
	 NEhiEjq1co9PJreJg36U16AXpi5Lcxpk8lVYm9QdfaLKOZpjJiso0FERUTZJhfZNGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dEzV0ER7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6T5uM5j6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F80B606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F80B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dEzV0ER7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6T5uM5j6
Date: Thu, 10 Dec 2026 11:57:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903846;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTLfb5Hr+hlDHR91iYZqNfjtdnEaTOWttym0B6L9Qf8=;
	b=dEzV0ER7eswO3lE1rGYbybKsWYLGF+/g0neIuZU1sr+6TY3qPiBf2kS11DS6+fUYeDyG/G
	CkGTVkhijg7lANzmMnTvHMa0JKPkLhD5lXKifch3fbnMOKZRjYvamNkjgSFLHaTmDj4FW+
	KvFSTLDTY8sXmsmb6xfjFvdX5xvtOejF3gLVA9jbwjMXS2ZKsMjzviY9J97zSq/QNeYRUi
	llsq0u8TXqr+TGMfYfZNB7cvQVewhZNHno47BMNIZdabDS8CBPT9ahCs5IiZHjCbGG8OOs
	aW9m4fr5Mxmlack7XIZktkA27HiphOnLq8PJCMEt1Hm1vv2alCK0F0KqzZ7bgQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903846;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTLfb5Hr+hlDHR91iYZqNfjtdnEaTOWttym0B6L9Qf8=;
	b=6T5uM5j6/v+PAHU0bAylT5oCKRTnK2eqYtR7d/RMgG9DinegsrLraRM2yyAVd7AWkzSR4Y
	NVyKIeD0wkEmARDQ==
From: "thermal-bot for Christopher Hoover" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] dt-bindings: rockchip-thermal: Add
 RK3308 compatible
Cc: Christopher Hoover <ch@murgatroid.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 "Rob Herring (Arm)" <robh@kernel.org>
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>
References: <20261130060147.4048953-2-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384423.2286038.9617975977733388449.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8e0eddaf500fe465c936feb47da9a69fbf834ced
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8e0eddaf500fe465c936feb47da9a69fbf834ced
Author:        Christopher Hoover <ch@murgatroid.com>
AuthorDate:    Sun, 29 Nov 2026 22:01:44 -08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

dt-bindings: rockchip-thermal: Add RK3308 compatible

The RK3308 has a TSADC with two channels, compatible with the RK3328
TSADC apart from the channel count.  It needs no GRF.

Add the rockchip,rk3308-tsadc compatible.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/20261130060147.4048953-2-ch@murgatroid.com
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml =
b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index 9fa5c4c..f623f1f 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -17,6 +17,7 @@ properties:
       - rockchip,px30-tsadc
       - rockchip,rk3228-tsadc
       - rockchip,rk3288-tsadc
+      - rockchip,rk3308-tsadc
       - rockchip,rk3328-tsadc
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
