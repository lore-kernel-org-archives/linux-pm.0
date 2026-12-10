Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903879;
	b=fIX977XKUE8ednbcKYyZ955U+2F2NsiQyoTXjN1L+flXfaVpZOsfOyKbdKYm6AuejvRw
	 XhC9BXGkEoK3+y/B0j5YgF243xxhjcMLFXwoGsLZXWVBcxbicixIMGPKdP21nZNd5cDUL
	 BMSw6ZiHhqkOZHwVp2k2JGaOoh+45a7Y21rOqm36W3fI1Dgs16YVumOE3Q1V2Zluc/fBl
	 Sn9JGEwyOrJVX4rDBQjE5uYbm5JjhwwTAk7Vir0sK9SBi/PcQnrQSG18KQi5oL4oM1hdC
	 fzBWLHh2QnAjpyZ5FHgXhsKp+0ltaMrqMYgnQRUTsjv9li/bSh4JnFpaITIRm0HK/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903879;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JbCua48R1lqnyFFit5znD0dnDHPasyf25zKJmTlXt4o=;
	b=u3wcQO7UwUDm+oxSPrDDsCPIXHvREb1t96D8X6/ZsMCq9T79+aV5Gk3/gVKLPM6wGHtl
	 ejcRhLp7NcR8S8H6Lanogb0uZKd69mqwJIJpbtN+LrebO9sHsFHJdaDaR4jIG5XEY9hI4
	 0fAv3BuIgmfdakdsMggDgeiQXb7KUlHsOPLLg0+QKuWAUjUKaVK8xSRSYLZgfdFkD3qsj
	 lztxq6WN5bCMrpF2XP7dInMcKUjIT/y3zLJgcUDb4zAKbEqF902YBuZ4cc1vfqgbIfU+U
	 exc5P5iukkOd5AKdiyEnCd/MrLmgOqMn0zQcveMbF+9JdbSP6jerc5vVCWuN0uLx6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nwaonEBK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qcQWQ2Uf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92457606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92457606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nwaonEBK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qcQWQ2Uf
Date: Thu, 10 Dec 2026 11:57:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903877;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JbCua48R1lqnyFFit5znD0dnDHPasyf25zKJmTlXt4o=;
	b=nwaonEBKuU7CcpAFGTXLaI5F5v7ZOijf6FyAWOrPiClQUL8fMK0hDo1chbjf0decxDEqXS
	35HRNWE4fZB41LDZDjvDHjRDsn/skUNwfDc81ygwnW26rxmER8yyDGbjRBjLSMbruAmFi1
	MARI/xlYrvmHVBi9UJcKyziHy2gaDQKBJsc+Fod5PmHI85beXLBbktGv90SIQAlMtofdc9
	dwYbut5U0ssAmD/k2ToihQUc9AKjvbeoamDBahFg3HKdVHlkacC/5JqaEWKK6lPAHEOiJR
	0wogzUgei04lQi6L/csISRvwcaU/O9ho9TXksMwfT4f9vhjVjqpEQRaZ2Njw9Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903877;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JbCua48R1lqnyFFit5znD0dnDHPasyf25zKJmTlXt4o=;
	b=qcQWQ2UfV4FjIY1BhQ/vJLh02NDJ/F7nj7CfAPi5x8jsa+OfFBbH++HGK5nKh+KR2PGSOJ
	bSLCcJj0b//Qy4Aw==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/qcom/tsens: Validate
 the sensor count before initialization
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>
In-Reply-To: <20261021085749.3786101-2-daniel.lezcano@oss.qualcomm.com>
References: <20261021085749.3786101-2-daniel.lezcano@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387570.2286038.10854666947420095408.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     bdec89b78a84d5175e16e4145424d6f0d197f7cc
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//bdec89b78a84d5175e16e4145424d6f0d197f7cc
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 21 Oct 2026 10:57:47 +02:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/qcom/tsens: Validate the sensor count before initialization

The #qcom,sensors property can override the platform sensor count without
an upper-bound check. A count exceeding the IP's maximum causes the
driver to access uninitialized regmap fields when handling interrupts.
Platforms with an explicit hardware-ID table can also read beyond that
table, even when the count remains within the IP's hardware limit.

Reject zero counts and counts exceeding the hardware maximum or, when
present, the hardware-ID table length before allocating the private
structure and assigning sensor IDs. Preserve the existing fallback to
the platform default when the property cannot be read, and document
both the fallback and the sensor-count limits.

Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come f=
rom DT")
Closes: https://sashiko.dev/#/bug/linux-d0867095-c131-491e-a6aa-a81debfd0df5
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>
Link: https://patch.msgid.link/20261021085749.3786101-2-daniel.lezcano@oss.qu=
alcomm.com
---
 drivers/thermal/qcom/tsens.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index 5255bb5..a6a7558 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -1402,10 +1402,20 @@ static int tsens_probe_common(struct platform_device =
*pdev)
=20
 	num_sensors =3D data->num_sensors;
=20
+	/*
+	 * DT may override the platform sensor count. A missing, empty or too
+	 * short property leaves num_sensors unchanged, retaining the default.
+	 */
 	if (np)
 		of_property_read_u32(np, "#qcom,sensors", &num_sensors);
=20
-	if (num_sensors <=3D 0) {
+	/*
+	 * Require at least one sensor and stay within the IP's hardware limit.
+	 * Platforms with an explicit hardware-ID table also limit the count to
+	 * its number of entries, which may be smaller than the hardware limit.
+	 */
+	if (!num_sensors || num_sensors > data->feat->max_sensors ||
+	    (data->hw_ids && num_sensors > data->num_sensors)) {
 		dev_err(dev, "%s: invalid number of sensors\n", __func__);
 		return -EINVAL;
 	}
