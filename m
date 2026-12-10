Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903925;
	b=PsA2nbdKUldPnEh8P7zYR0Bd7QxVR3GF1z7KjvjQIltZXDmKaS1p1zvpPeFyDKqujI4p
	 OVOEL8aj7xlwWehLP5Qn9DKKnunELs1YATXQKIeGBg/lB29iK7fxArl61lAMB4AMUktie
	 18s7/GlWJhrazk0hXlQ8bvQ+rCmq+jO4+mGEOLgAgm+w3Yls+ggXJdhjAyKcMnRwF4z80
	 kfm1IgDxOq4q0sBFp5+14HCEmdJWqzmwb3NsxvENArUmzP4H0e7o9ZIzb1kUwORKr/lwj
	 zjQ9U3nTHXXWIOrbDajHVERb+er9+PltoXFbf3Gu4AtvEK/851ai+hT/wa0MjDf9VdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903925;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=eaHcjKWTHlznFQ7mZvaGu9Zk8hf+NSfNtsKz8wtlHeU=;
	b=5kixs6rkzzG21L/fQT9WFRi1qaadfsjilo+K5lcDFVILjP9Uk4xOmm05qSfsNPm+SGnP
	 cVsadHlZ4v0tjpkrqju0y3s3Ab5cWCChADSyjH0rXkH9AX+CJgiPwgS+HuxuAz7QJnTQD
	 d4C07b47kq+p3CiP/fmjOWw6DvE5Qt6kXbzlSEjLBNGh53J4HKyGPurqNPdeTIq97r3Yr
	 FMCgNiHrZt15sc4Gu3bU8JplfDg2QP2gyNmRumnSQkYrY8vkwmUAdpdCR2O9tn8sgHOHY
	 CSy5myIXjvnzqCu6LKquhX2T94UJdUsV7eiMVsXhB9HJfcg12OFq1bxX/WR0SKJk9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j5qYDufk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SDzXiQqp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A86606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A86606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j5qYDufk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SDzXiQqp
Date: Thu, 10 Dec 2026 11:58:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903923;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eaHcjKWTHlznFQ7mZvaGu9Zk8hf+NSfNtsKz8wtlHeU=;
	b=j5qYDufkTDJsYNC9u8V0SUenZr2cDhxx9zy7UY/9XGPR/hBHtg0xrxWAkmq26l1cMJkJt1
	QZ2UxScNkfAsoNgGIYaKpFiqO/v8O/gtv2drxP6Tays8pDs1LiCVlUxoZVDxu6ase81aDV
	iWLv5TGivaKSVL95uvzOGVRfsCCWDtVTsyd8e/dAbPYtbDDBB3J6Qzj4SINS1VMUwgVJSH
	eZF29K75gT9ZOJyryQEHRSADvXJdjj8ChFvfBFillhXnLE5EXT/vOQM2xaxR3vx+sdM7tL
	ST7ohqMMb7amO9fzS7ryQ6dvT115wfGu14kiUyv3/FjeTgq3GlRH0KBiIIRgqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903923;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eaHcjKWTHlznFQ7mZvaGu9Zk8hf+NSfNtsKz8wtlHeU=;
	b=SDzXiQqpnzmHvTkOnfDolwuMlHSYaC9OEzUm1wPWnNP+wFg7b8DZo5TjqPyMP5saq7LyUW
	2t+rtVVzlBfwNdDw==
From: "thermal-bot for Sumeet Pawnikar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] powercap: idle_inject: Fix overflow in
 duration calculations
Cc: Sumeet Pawnikar <sumeet4linux@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261128182323.7294-1-sumeet4linux@gmail.com>
References: <20261128182323.7294-1-sumeet4linux@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392150.2286038.7349349498934219942.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     56772523a7bb8654bd4086682d028cbda6df9c8f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//56772523a7bb8654bd4086682d028cbda6df9c8f
Author:        Sumeet Pawnikar <sumeet4linux@gmail.com>
AuthorDate:    Sat, 28 Nov 2026 23:53:23 +05:30
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 21:43:27 +01:00

powercap: idle_inject: Fix overflow in duration calculations

The idle injection API accepts run and idle durations independently
as unsigned int microseconds. Their sum can exceed UINT_MAX. For
example, a run duration of 1 and an idle duration of UINT_MAX wrap
the sum to zero, causing idle_inject_set_duration() to discard both
values. Other sums wrap to a short period, so the timer can wake the
threads much sooner than the requested interval.

Test the durations individually for zero and use u64 for the sum before
converting it to a timer interval. The full sum of two unsigned int
microsecond values fits in ktime_t after conversion to nanoseconds.

The multiplication used to pass idle duration and latency to
play_idle_precise() also overflows on 32-bit systems because it is
performed before conversion to u64. Widen both operands first.

Backport notes: On trees using ns_to_ktime(), retain that helper and
widen the sum before multiplication in idle_inject_start(). Changing
the callback accumulator to u64 also widens its multiplication. On
trees without c7cd6f04c0df, keep the existing requirement that both
durations be nonzero and omit the two guard changes. Neither the 100%
idle support change nor the us_to_ktime() cleanup is a backport
prerequisite.

Fixes: cd4c0763064f ("powercap: idle_inject: Use higher resolution for idle i=
njection")
Fixes: c7cd6f04c0df ("powercap: idle_inject: Support 100% idle injection")
Fixes: 333cff6c963f ("powercap/drivers/idle_inject: Specify idle state max la=
tency")
Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
[ rjw: Trimmed and edited the changelog ]
Link: https://patch.msgid.link/20261128182323.7294-1-sumeet4linux@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/powercap/idle_inject.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/powercap/idle_inject.c b/drivers/powercap/idle_inject.c
index 24646b8..1750c1f 100644
--- a/drivers/powercap/idle_inject.c
+++ b/drivers/powercap/idle_inject.c
@@ -127,7 +127,7 @@ static void idle_inject_wakeup(struct idle_inject_device =
*ii_dev)
  */
 static enum hrtimer_restart idle_inject_timer_fn(struct hrtimer *timer)
 {
-	unsigned int duration_us;
+	u64 duration_us;
 	struct idle_inject_device *ii_dev =3D
 		container_of(timer, struct idle_inject_device, timer);
=20
@@ -162,8 +162,8 @@ static void idle_inject_fn(unsigned int cpu)
 	 */
 	iit->should_run =3D 0;
=20
-	play_idle_precise(READ_ONCE(ii_dev->idle_duration_us) * NSEC_PER_USEC,
-			  READ_ONCE(ii_dev->latency_us) * NSEC_PER_USEC);
+	play_idle_precise((u64)READ_ONCE(ii_dev->idle_duration_us) * NSEC_PER_USEC,
+			  (u64)READ_ONCE(ii_dev->latency_us) * NSEC_PER_USEC);
 }
=20
 /**
@@ -176,7 +176,7 @@ void idle_inject_set_duration(struct idle_inject_device *=
ii_dev,
 			      unsigned int run_duration_us,
 			      unsigned int idle_duration_us)
 {
-	if (run_duration_us + idle_duration_us) {
+	if (run_duration_us || idle_duration_us) {
 		WRITE_ONCE(ii_dev->run_duration_us, run_duration_us);
 		WRITE_ONCE(ii_dev->idle_duration_us, idle_duration_us);
 	}
@@ -227,7 +227,7 @@ int idle_inject_start(struct idle_inject_device *ii_dev)
 	unsigned int idle_duration_us =3D READ_ONCE(ii_dev->idle_duration_us);
 	unsigned int run_duration_us =3D READ_ONCE(ii_dev->run_duration_us);
=20
-	if (!(idle_duration_us + run_duration_us))
+	if (!idle_duration_us && !run_duration_us)
 		return -EINVAL;
=20
 	pr_debug("Starting injecting idle cycles on CPUs '%*pbl'\n",
@@ -236,7 +236,7 @@ int idle_inject_start(struct idle_inject_device *ii_dev)
 	idle_inject_wakeup(ii_dev);
=20
 	hrtimer_start(&ii_dev->timer,
-		      us_to_ktime(idle_duration_us + run_duration_us),
+		      us_to_ktime((u64)idle_duration_us + run_duration_us),
 		      HRTIMER_MODE_REL);
=20
 	return 0;
