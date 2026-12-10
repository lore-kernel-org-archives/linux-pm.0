Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903854;
	b=p8D7bGBAaO3CR0lKSs7AHzfQxifuGT5eVkGRMv8TLKM3SAPoiwWCJaMUPv82CCg1WxRu
	 xlQO27OL/ps6KPjJ8EUvZECCQGi5jCAmZEUEERjTVaE9BTQBp8R+Tr94/B/UDFqoJWjUo
	 dXk6wppeQYXmd7B7kR3XWWH0DIewOEo5PZZHxB5yxQZgogxo8Mf6YsrMsiRpDHqddY2hd
	 GodfU7VWNFf2vlH11JqCdUQYfqdr94MFkl+byhJJfV//tGNE7IWBM7nBrVk0aFirqxiWg
	 RIu+UfVGliEz+mZ+ARBOrjyPCpIMjR40sH2FNwl00q0QCHOVv2TJd2jRXzStnrUe1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903854;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KfAZOKlN1hk+osvndXBsVNjyTB2vlDOigPw3cn9Uuck=;
	b=j+oP1/uvsYS2Jbtclj04CXlgslAq/rWYoVg2MFTDKfVBmoeTHLI9/4NEQQPmfLe+5qXv
	 3SWfUTkiADR1yIWY+prRmhT89Num+JYmlxok9TxhkMNONBOH/iAQPHgP6ISo4vlUhPaUW
	 AUOlp51C1hrejXodWXg4mJ0Bn9TP7YkPFQwfxD4mxReIZf6AxcK0yobKIkeiEKFT5kv9S
	 1NRVZprKGT/2Xpx1USvt3ZSiIrHer8CHnCzjR6XpHpAvuP1wtQmPoVQmL9GWktLHnOdCm
	 f0ofPbNnHSamM9qYuPEbu+NhoraOuQtcG79nnQz6Ws5JGcN2h1B8iTpjjhLBd1yQ7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pZg5PdX0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sRgoallf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A892606A68D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A892606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pZg5PdX0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sRgoallf
Date: Thu, 10 Dec 2026 11:57:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903852;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfAZOKlN1hk+osvndXBsVNjyTB2vlDOigPw3cn9Uuck=;
	b=pZg5PdX0mM3/M1nYFWGGiDG+UDVrkYbKVza/PLg7hfxqPtNLHx6ZbiiLlEVi0CtNf/1M9u
	H08JVnezSSu2+ke94WC96camQLiv50gkr+20de64f+KkEUC6tQm90ZFg+/w5K0fKdV4nuN
	TBK+z5cPppxvSdq+QvDqDpmEVOsocJBl1LH8IhU2N6H/RzH2lRbLtwQEa+l4ax29I/g1tM
	KVHxyTSuJI+4+WPWpbRMK6IZazByBTjSGsS+YNCdccjuVcUkvHqwLSgMHmlGBrepl2GBH0
	9NYLOSrELcZ3hN32nZcrpjTnv7mkuJBTcauZKFp/vsP3SKTcCnI6KMoXrUMSLg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903852;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfAZOKlN1hk+osvndXBsVNjyTB2vlDOigPw3cn9Uuck=;
	b=sRgoallfWosVRJrU46eac+u4lPJ42XwSCAB1GmZyI/EOrEL8GpYGetn9DYq04OOD4tbMQX
	4BPU61Ohrx+zX/DA==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Simplify pm_runtime_resume_and_get() error checks
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-15-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-15-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385062.2286038.12408367116585199401.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9d5ba8d2b82e5162a85f45c43b06355467eaf4fc
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9d5ba8d2b82e5162a85f45c43b06355467eaf4fc
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:32=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Simplify pm_runtime_resume_and_get() error=
 checks

Unlike pm_runtime_get_sync(), pm_runtime_resume_and_get() returns 0 on
success or a negative error code on failure. Check "if (ret)"
consistently across all pm_runtime_resume_and_get() call sites in
acpm-tmu.c.

Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-15-0637431b7268@lin=
aro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index df3af00..4799ef5 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -161,7 +161,7 @@ static int acpm_tmu_control(struct acpm_tmu_priv *priv, b=
ool on)
 	int i, ret, err =3D 0;
=20
 	ret =3D pm_runtime_resume_and_get(dev);
-	if (ret < 0)
+	if (ret)
 		return ret;
=20
 	for (i =3D 0; i < priv->num_sensors; i++) {
@@ -205,7 +205,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *=
tz, int *temp)
 		return -ENODATA;
=20
 	ret =3D pm_runtime_resume_and_get(dev);
-	if (ret < 0)
+	if (ret)
 		return ret;
=20
 	scoped_guard(mutex, &sensor->lock) {
@@ -461,7 +461,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
=20
 	ret =3D pm_runtime_resume_and_get(dev);
-	if (ret < 0)
+	if (ret)
 		return dev_err_probe(dev, ret, "Failed to resume device\n");
=20
 	ret =3D acpm_handle->ops->tmu.init(acpm_handle, priv->mbox_chan_id);
