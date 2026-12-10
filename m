Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903890;
	b=r38QcscarYkAMFwH8LcXom4kJENgotGO5GXBhF1Si7pB1NZA5b+9LNlOIHTneE5t1DTh
	 AOgEPa6qg0T5UYfLRwiZkb80x7PouYaM5jgFA48KYGTARh48UpTbRzaiI0qlZatzpG2WF
	 SZ9kVAysA8eEnuYCghjGjQgdVyqnfjDYh0pI9Z2EQwZq8A9DKVy0sCJ8qEaAyyrFFBTba
	 ZsmLlyKNTvJF0Og3EADla/BSIOMkSbsYIrCiulw/qf2yrpgHtzSSeW2AAgZEHhPtNjNn7
	 WBlPrZqYYUFR9/XlBiFDRY2AFr1u+gjTE/RPuqN/fONTICq4XXq1uWGWQothT+lxBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903890;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HQTJBkiQOkLMJwA59L70r+vQHPuIFByFryMQm1j79PU=;
	b=XIl4rx8rjrSraMAj6bk5P6wNFoKKAj2cPXrD7OKtj8MYhkZ/APtKRosJnASe9pxor6dQ
	 SLZqRkHY9nS1R0zdiWzCihqmOZsiR3eDcyKJH0xmUgN6ZCvxCoNASqjQigxXDlM+jP7qv
	 XGtywfZZSR2eohg2jJPuc/EmYaC17XTISBqUKu7ZwhYo/BjqfiSo3QX4njVlOfg0aOhqp
	 9h3XcOUl8MToY6TwmRwlwbTGXYwBumVaTNA86bcBsQVGLFOQIXoYOBMlUiMcyZzyFLN6A
	 Zt/lPbIsl4hk+E1sHjb0jSDYgp0xIv+FUVw2JedtdqbnfunEaw4BTxWwTKGlUFICfvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L4Lif8xg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XzCB9MO3;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38A4606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L4Lif8xg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XzCB9MO3
Date: Thu, 10 Dec 2026 11:58:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903888;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HQTJBkiQOkLMJwA59L70r+vQHPuIFByFryMQm1j79PU=;
	b=L4Lif8xgfoKrIt+/EWn+X0y71Wd/Ll9boZ23JjtvYo/cBQOw/SZEVtib10xEAr5akz9Nlk
	5Ys4caad6Iy/Ghh84Hk6hwT6u+ff7f6NxF3MIX+v7oaFFUp2pyWnfU85/F/wnNJphjOToy
	2bUI7HZPRg8vKp3sTAn0HBP5N4P38CqdKChKMSl4X5n+jy/tpBd1HLBn2DmQVHO5ng1B6z
	PYDmH3Xko8HS+0ohWq8ZnZ2GZdf2mLLzkhoUSveJzNmTAaUIcgsvtQlPS19ExoerkhSXf+
	hWA1zx4rxy9wK6p9nH0V2y2BV2levyn7EG7zI1VUHNhUDoXjyXxAOpypzdZnSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903888;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HQTJBkiQOkLMJwA59L70r+vQHPuIFByFryMQm1j79PU=;
	b=XzCB9MO3ZA6QFNNJmOPulakaF9U9eZM6mOjAycpvKtQ+VFlBSCo8TqaTEMenZzD88COeZX
	FXP6ieG7ijNPpaAg==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Check refcount value in
 pm_runtime_release_supplier()
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Brian Norris <briannorris@chromium.org>, daniel.lezcano@kernel.org
In-Reply-To: <6056379.DvuYhMxLoT@rafael.j.wysocki>
References: <6056379.DvuYhMxLoT@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388639.2286038.10691704450409146300.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9f3289531b9f7ed2c47436f8cc047558f2f04029
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9f3289531b9f7ed2c47436f8cc047558f2f04029
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Fri, 04 Dec 2026 17:05:44 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:43:46 +01:00

PM: runtime: Check refcount value in pm_runtime_release_supplier()

If the device link's rpm_active refcount becomes saturated or
underflows, the loop in pm_runtime_release_supplier() will continue
until the supplier's usage_count goes down to 0, but that may allow
the supplier to suspend when it is in use for reasons other than the
consumer dependency.

To avoid that, check the refcount value, expected to always be greater
than 0 when read as an int, and break out of the loop immediately when
it becomes invalid, instead of checking the supplier's usage counter.

Fixes: d1579e61192e ("PM: runtime: Add safety net to supplier device release")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Brian Norris <briannorris@chromium.org>
[ rjw: Fixes tag added ]
Link: https://patch.msgid.link/6056379.DvuYhMxLoT@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 963b2e3..344e0c4 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -347,13 +347,13 @@ void pm_runtime_release_supplier(struct device_link *li=
nk)
 	pm_runtime_mark_last_busy(supplier);
=20
 	/*
-	 * The additional power.usage_count check is a safety net in case
-	 * the rpm_active refcount becomes saturated, in which case
-	 * refcount_dec_not_one() would return true forever, but it is not
-	 * strictly necessary.
+	 * The rpm_active refcount value check is a safety net in
+	 * case it becomes saturated or underflows, which would cause
+	 * refcount_dec_not_one() to return true forever.  A valid
+	 * rpm_active value cast to an int is always greater than 0.
 	 */
 	while (refcount_dec_not_one(&link->rpm_active) &&
-	       atomic_read(&supplier->power.usage_count) > 0)
+	       (int)refcount_read(&link->rpm_active) > 0)
 		pm_runtime_put_noidle(supplier);
 }
=20
