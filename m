Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903866;
	b=wYVuSDr/WnsfN75eVf37R30nKhK9zzJZ9Q2kYQpb4TRX7Wzu2eUZLJrLW8UL5B+uUuys
	 AdTfSb/8w5YS85RAg4N3iLAmRjfqtcRg0EQrwND0DnZzhbHdTYOhMgYZtpJjNEdPQ8Gf0
	 luK1RAz3/qEBaD6q1dp1nMKz4wUdP3HhiUHB21zv5cXPi5getG/G+yaImhiDDTmpYfI0Z
	 pfJNjEoXXQ5x6ItNX518gIo1GLBkcV5dH5/M6SkDsNuSCCXFlFxMJLVNs8IvDHMfwd9YJ
	 L6XxvOTUG2Xs7nNn+EVy9yPzCoU4M/+oj2mKXiXZyQQWnFtNuqyfUtHDsHQBfYGeKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903866;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=CRp0b+n3Wxw9hsZJu+ZzSlONBalStwTEI4+BO4li57I=;
	b=g+nRG92pE5Z0J4kmbnqnlMWh+qqLjhl7J0OM34iVc/babu6lcp8+MDZFyUN8bGqGUl8a
	 Wiv6SGYbxvBAxBrUsWnCCdeL2TUsqfQ12T8KRbwf/ccjWctnJ2FJxaizr+AExbGg7xjL/
	 npBCJrB69LjkmTO182ZdWqOsz89/3o11NjlPM63fW3sBc0ubn3eooxtZ1m2F5IVgoy7Uu
	 0VftTL5YDU1cq4qq/3qm8inImpZ99csguuwijwsVuUskkG2AXpyAJ2B87+51FTTSoofRF
	 WdyWP/iCKvQeiXwYx5wC/+OyrKK7BKXKLFqxnyXY+hunEt2CEsOHgPm1fg+duH77EEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OzdltPuq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mzL+irmz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B68A606A6A8
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B68A606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OzdltPuq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mzL+irmz
Date: Thu, 10 Dec 2026 11:57:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903863;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CRp0b+n3Wxw9hsZJu+ZzSlONBalStwTEI4+BO4li57I=;
	b=OzdltPuq/VeoRtnmj+N0yxrV/EnRAQS/gYJFypV4Jz0DWLCwhHJZAov04RqQJ9fknNuSyl
	gZu8qHpMCb8HF5V2FBKkHRDoCJIfhnGWPNLWhDkvGZcR9GbrDJ0AhcDFlV/IacI/g1QEVT
	MsHaAFpHwciXJPHOqXTeOOsOlEjItA58u6+sqKVXIlSURjbBGKDVNZvOU5NM9L5rvskL0x
	DaCPjCd048dl2JKdY3djJ3L5pSDHxXdjhzVs1PtbR7nuQCrBOQQ0bOP0+QaFPo4g24bWss
	+K3grprrS0STwCcWLx+fBFGhnpgOqjuRpQ9whJSR22B+nyENrVvSKMi44yorsA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903863;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CRp0b+n3Wxw9hsZJu+ZzSlONBalStwTEI4+BO4li57I=;
	b=mzL+irmz0NSwXp+6iKANIcljyMSI6VaQ5mhi9v7DY9agd09/5d1KsC0PjI+BItnAzziRQb
	ni1mrxoeK+DASzAg==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Annotate lockless sensor->enabled access
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-8-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-8-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690386165.2286038.1358148785409050898.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8785e70f5ad02f2939bd585913a7fc099f975571
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8785e70f5ad02f2939bd585913a7fc099f975571
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:25=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Annotate lockless sensor->enabled access

acpm_tmu_get_temp() reads sensor->enabled outside sensor->lock as a fast
path before resuming the device via runtime PM, while
acpm_tmu_op_tz_control() updates sensor->enabled under sensor->lock.
Because both accesses are plain C accesses, concurrent execution is a
data race.

Pair READ_ONCE() on the lockless fast-path read with WRITE_ONCE() in
acpm_tmu_op_tz_control() to prevent compiler misoptimizations and KCSAN
data-race warnings.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-8-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 5aa1c46..f1533da 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -7,6 +7,7 @@
=20
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/compiler.h>
 #include <linux/device/devres.h>
 #include <linux/err.h>
 #include <linux/firmware/samsung/exynos-acpm-protocol.h>
@@ -148,7 +149,7 @@ static int acpm_tmu_op_tz_control(struct acpm_tmu_sensor =
*sensor, bool on)
 	if (ret)
 		return ret;
=20
-	sensor->enabled =3D on;
+	WRITE_ONCE(sensor->enabled, on);
=20
 	return 0;
 }
@@ -199,7 +200,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *=
tz, int *temp)
 	 * concurrent disabling is caught by the second check under the lock
 	 * after PM resume.
 	 */
-	if (!sensor->enabled)
+	if (!READ_ONCE(sensor->enabled))
 		return -ENODATA;
=20
 	ret =3D pm_runtime_resume_and_get(dev);
