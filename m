Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903910;
	b=yE1JmhoRKGefU1/+8iys5FpoDMGDLzqt6PAs+gnFAsZ0+VCGBn5oFhPTUNuGGuxUSYyh
	 N/7f3efkyXf+0bpcF47r3DR16cLpjrvcEDoAnKFu0PbPHJp5SSiUYNsKv8rlhmt2T0aXf
	 96Yjx/nDuwUIxjPn4RGkPjN1l5r0amuczAEzfMr8R7w5HepAYwhV8B7R55gX+nEbv/l+/
	 Hox7kzseLOTlGCOfZxWt+tPHr3p6kDTLdZNm88HIRWcw/B32+H0wjO2DyIxSz2+kU24X9
	 iYl3iG0moJMjSCvtYN9XZ4g3GW05rEN0CWeXpFCPaw5COKIvt+cYvQxZlIzIgDyRorw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903910;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=BO18PZpsqTJhNrB0y7xSfVb16xlstEC/iB0gQPaGUyU=;
	b=f7CaFfOusWcMvHlVaHVqv9SWQ357mfvFupF+ZK9UTfhO3nEg5Lv5yOja2Juzsa61KubM
	 XSK1xm1i8paPeTidHr8bW0xQkW3KZQhdX/CwSn+QYbRqJrw8Vx4VS4MymJk+hJTZNsZvL
	 Ek6vM/nhC4TA5epKcSlnd/UVACznc/fbW2FN4EQsFl7dQFRp+QiorBqHG05S805XOi92A
	 lPPcfxI+gm8Mn6UYkUokZ51gz+G1La4uVo8sitF0fDg2ilz+J2qV1FhU+etPvrkcnhkSg
	 QqhmkBULpSN0nUXGu7b5Lw1iIiIzf/43DpMX5ce+gVLgvXFngHqlEHyyiNUCZxcL8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H0QPJxtG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8K9ZuVbC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFD7606A687
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFD7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H0QPJxtG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8K9ZuVbC
Date: Thu, 10 Dec 2026 11:58:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903908;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO18PZpsqTJhNrB0y7xSfVb16xlstEC/iB0gQPaGUyU=;
	b=H0QPJxtGLPnYvBH1nRk0PObodLL0twvuiAesfg16EF7Ax8WVaURj4C7jJYpcRGUK2VknxT
	/v2StKtZi/bncSMLoN+8/MD17k3QLLsz4kB7tTCzpTlrFASrUo+XRMJXYIpg7xdoQyYH0T
	cWqD8NmxDI9hDnbVgx/RkAjR5UMqKc3FPyg0bMlZ6uRGuuMMt7PmEjmO5fWDHh3k0wkJj0
	CORwC0QtyqeWsspH9Ownta5OYkXjOoyZ7r2FIZ7s20gchYl9xoPDVtVzeJRWh6CIY4WtNc
	/YEP4bWabE38HoMkaHCYczck0bwPrwUdArZzgk5kCb531VhZngvSbfjZ5xXllg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903908;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO18PZpsqTJhNrB0y7xSfVb16xlstEC/iB0gQPaGUyU=;
	b=8K9ZuVbC6TTvwYOrfQqLDjuimfG9WSNmNUIjw1Oi9Eun3sVM1PLjcU95/9OkZRUFjBr1Zd
	MfmvEXTSGWyAw5Cw==
From: "thermal-bot for Haoxiang Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: gx-suspmod: Drop the PCI
 device reference on init failure
Cc: Haoxiang Li <haoxiang_li2024@163.com>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261201154646.3553617-1-haoxiang_li2024@163.com>
References: <20261201154646.3553617-1-haoxiang_li2024@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390676.2286038.9613420293570631455.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     25b17cc1a05990472d5c41e024cb012ec0eabfb8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//25b17cc1a05990472d5c41e024cb012ec0eabfb8
Author:        Haoxiang Li <haoxiang_li2024@163.com>
AuthorDate:    Tue, 01 Dec 2026 23:46:46 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:19:52 +01:00

cpufreq: gx-suspmod: Drop the PCI device reference on init failure

gx_detect_chipset() returns a referenced PCI device. If allocating
the driver parameters or registering the cpufreq driver fails,
cpufreq_gx_init() returns without dropping that reference. Put the
PCI device on both error paths.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261201154646.3553617-1-haoxiang_li2024@163.c=
om
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/gx-suspmod.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/cpufreq/gx-suspmod.c b/drivers/cpufreq/gx-suspmod.c
index d40c9e0..308ef31 100644
--- a/drivers/cpufreq/gx-suspmod.c
+++ b/drivers/cpufreq/gx-suspmod.c
@@ -459,8 +459,10 @@ static int __init cpufreq_gx_init(void)
 	pr_debug("geode suspend modulation available.\n");
=20
 	params =3D kzalloc_obj(*params);
-	if (params =3D=3D NULL)
-		return -ENOMEM;
+	if (params =3D=3D NULL) {
+		ret =3D -ENOMEM;
+		goto err_put_pci;
+	}
=20
 	params->cs55x0 =3D gx_pci;
 	gx_params =3D params;
@@ -474,12 +476,16 @@ static int __init cpufreq_gx_init(void)
 			&(params->off_duration));
=20
 	ret =3D cpufreq_register_driver(&gx_suspmod_driver);
-	if (ret) {
-		kfree(params);
-		return ret;                   /* register error! */
-	}
+	if (ret)
+		goto err_free_params;               /* register error! */
=20
 	return 0;
+
+err_free_params:
+	kfree(params);
+err_put_pci:
+	pci_dev_put(gx_pci);
+	return ret;
 }
=20
 static void __exit cpufreq_gx_exit(void)
