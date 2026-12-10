Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918452;
	b=OQ5AYdmsMoZLQnH5qKq6hU8yU7/nmXO29fmvU4+6JUBHlmKx+YlGo7ycSH+3cP9YMx8V
	 wEeq7h1HWlFe7mCOVJXIlu/oJG364dNWsPZbhZOAgdMBUjT3FKl2OLUVlRzlOr/5msJ5F
	 WMPJ+ZJ/UukzytuijtURR6CrBlfc9x3NnX4DHeMDy+OlrcK87wPZRauj0iW62fKFoUFp6
	 jFGtDXAtW/v8R+tyems8qOP48Gli6wDeHlkgfpgLanpNnQa/D1rY0mvr/GNawf7CRMQsU
	 /7v7jwHAEffqE2DTeGn9DmggNBG2oArEfpZ2RYsqQWcWC0YD62NkjIdG2KNtL6oFs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918452;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Z7cb5RWch0Hp/UtV0s9hAKQH4A9aGuWDROU6gpydnVI=;
	b=3ggIUHCncqpwWnzCvxYBX8SOTCnjuyq3ORscsYAdPBOKsbEHsx495VYwQPGHNOS0LgsI
	 g0USMJFvsJ3DqlTB+uX9OP6iCz91xo04xZUvjRa93DC/keqavsJBsDU9hbrurLvM7/kTt
	 JX6kv9Y40qhE4u3lt1B+Mmc+fKRMX1lYUBylD1U54B/QibulS7dIsPRHF9DrRbfXUQmOv
	 mFBDSC0sZ+M5GFvK6HHwTnJYI8roXmuJLIuWEfCXVbTPZiwyCSzcCyn0XG+GOWbXG2bRV
	 JhYJ4eax4cjDsBgEdT6Viq+Bbo48vtUP79MAHdmtkoT9O7tZUlIJEsZGS+GViYD+JwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BchkY0C6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sInreGYd;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C058A606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C058A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BchkY0C6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sInreGYd
Date: Thu, 10 Dec 2026 16:00:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918450;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7cb5RWch0Hp/UtV0s9hAKQH4A9aGuWDROU6gpydnVI=;
	b=BchkY0C6qscexSXN+9ph8Ijbfc4CABsk6TPSAZHVRg/AFxxbhgld0RQx4VfXo11RSyDYkj
	5IR7vaYXpaS/qQCo71SaAkTssIJ6iDbozL9UMeWpI4q+tDhtUunpMTXoUwaTvSCHiuTZJ3
	9OjmTnsnTgHVTCdhqCwO2i7+8Q+lCGz5872jn9doTaePfy/3fPZn+z5itl47hmBJkGEveb
	aa/uo+QVRXeprt9jVRdBXbUcqjnQ48k1BwXsUuQ67klXfdSg6QyDurWbpZtO8KNkNsJ5ua
	KyvqOTV0qNMaDNx5FJaDDJKlOgADkOTaYDC7iDbyEQIbFOZYEu6NL7a6lmoCcw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918450;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7cb5RWch0Hp/UtV0s9hAKQH4A9aGuWDROU6gpydnVI=;
	b=sInreGYdyY5BqXOychpa0IX2BnT3CD2G3Ulr5vaSwH/qvL9xjbbJFmekVtr9iadXOPSg5H
	ZYDaQ4o2BQW2RLBw==
From: "thermal-bot for Colin Ian King" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: components: Fix typo: "numer"
 -> "number"
Cc: Colin Ian King <colin.i.king@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cc47bf6dd3586e8a447a22545ae740e90debf27df=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cc47bf6dd3586e8a447a22545ae740e90debf27df=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691844724.3153827.12431373131464812844.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     159a04eb400d0859d78ed3e8e35e8fae59dce64d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//159a04eb400d0859d78ed3e8e35e8fae59dce64d
Author:        Colin Ian King <colin.i.king@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:23 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: components: Fix typo: "numer" -> "number"

There is a typo in a comment. Fix it.

Link: https://github.com/acpica/acpica/commit/5c8d1e7129f0
Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/c47bf6dd3586e8a447a22545ae740e90debf27df.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/extrace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/acpica/extrace.c b/drivers/acpi/acpica/extrace.c
index 4a6c7fb..27a8e81 100644
--- a/drivers/acpi/acpica/extrace.c
+++ b/drivers/acpi/acpica/extrace.c
@@ -152,7 +152,7 @@ acpi_ex_trace_point(acpi_trace_event_type type,
  * FUNCTION:    acpi_ex_trace_args
  *
  * PARAMETERS:  params            - AML method arguments
- *              count             - numer of method arguments
+ *              count             - number of method arguments
  *
  * RETURN:      None
  *
