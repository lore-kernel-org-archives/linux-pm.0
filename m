Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903929;
	b=5KCf3t+3iI0ElUq2I5AhBinPzWWRXrmb/WyaXrO3WGZSMgb0yF4xMpzquK6JuQcgFkd8
	 38RDMz+15AAurMkxuPULd/WtKksQV4aVppt+Q7C3YcSa3xygCNrQUiZqi+14Ny/kEsqy+
	 ULpIGw2U3L0rZcL51C4t5P6Th25Z8HOVxeWHRgWCpHs2qaF8Nzb6vVwz3PUyFdup4wip0
	 T+uvXXvnuXjvBzCBwhX/pvsfqLyc62sfXTBcCZ8bNW+bh8A5+jWFhpgFi9eBLMEhimwRA
	 krjo/YUYJC9nmEWm7Kxklqw+9MExaXCPNxoraxqhrzGTLVOgSX8VKeYBHIKha/7WzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903929;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OwDwR6BKdQB6zx+Dv2VkoUR6+yIVpnzjC8DuFNA29S0=;
	b=GKFZBAcXWHWMTIxaPykjcUUIcXNea7osuXvcidLJNfBdhhpiJqsLgh1dAKS2Qbt7k70/
	 JOEJApkros189BiVzubkwo/yK8lDSeXvpnmVKkdkoEOmiU2A32iTvdptjs2J1qJLpoa2W
	 3wIbrtdC/NIPpJJ1m30qhlFdw9aZdZvaYMKy2I5KOBreAGGKb8tUv1mfgrw/3mO1A4pD3
	 ICsACAcjWlUD+sZiEdNquTmwsK9sYDhJeHjHwczHx5kK+ObObmhoCSeKH7juqeVqURxGp
	 48HQhdlCiVbeaTpRXsQAF+BTyLXzE2Lk9ZppSr0h5a2Dnovq+CCfWqoIXLQuK2g4CaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iJ77ouYl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S2aW5W4v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88D606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F88D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iJ77ouYl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S2aW5W4v
Date: Thu, 10 Dec 2026 11:58:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903927;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OwDwR6BKdQB6zx+Dv2VkoUR6+yIVpnzjC8DuFNA29S0=;
	b=iJ77ouYlCRHjlJaYqS6Tf90BaKd/WT5d9L7upRs5BgUMHMoQ5/MOtEF5fLxSKg/+Ov8cYx
	O8tGGM0pGV3YOS6UtXGfRmDl8qphGAKsipe1B91k7UG95NUQ9Eu/eIYn73HmsLBqUaq5lR
	C9IfLfPjiCI291+olRDpg9FZcdTsQa477YYOymsZFma9iZE7pfDlMPr3SoGL6n4ot3FURS
	NhQ1VA6ocf9VV0moaB8W6qvmjq0cJ1PcdeoyurjJXGPnezIxdJrmbRsMdvKJJTOr4BCWk9
	yarSTqB1TSTQMXO4dtsouDCtqbNAM7RCstuMHRW9hQgpSjr5hIBe4bUWZiqaAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903927;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OwDwR6BKdQB6zx+Dv2VkoUR6+yIVpnzjC8DuFNA29S0=;
	b=S2aW5W4vqI46hOeNjIllNqsTAQW+nPxg894zzQGc8fz5H2LVc7qxf2HHqGPVu/KPa/TpJJ
	PvC7ij54VgygGiCQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Drop redundant last_busy
 update from rpm_resume()
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Ulf Hansson <ulfh@kernel.org>, Brian Norris <briannorris@chromium.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <2294698.irdbgypaU6@rafael.j.wysocki>
References: <2294698.irdbgypaU6@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392618.2286038.12385654295495900057.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8fab8039553f29766867297d79ab772bdec8c7de
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8fab8039553f29766867297d79ab772bdec8c7de
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Mon, 30 Nov 2026 16:04:55 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 21:30:17 +01:00

PM: runtime: Drop redundant last_busy update from rpm_resume()

Since rpm_idle() updates the last_busy timestamp of the device
unconditionally and rpm_resume() calls it after resuming the
device successfully, the direct last_busy update after changing
the runtime PM status of the device to RPM_ACTIVE is redundant.

Drop it.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/2294698.irdbgypaU6@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index bdcf1f1..148a2b5 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -1004,7 +1004,6 @@ static int rpm_resume(struct device *dev, int rpmflags)
 	} else {
  no_callback:
 		__update_runtime_status(dev, RPM_ACTIVE);
-		pm_runtime_mark_last_busy(dev);
 		if (parent)
 			atomic_inc(&parent->power.child_count);
 	}
