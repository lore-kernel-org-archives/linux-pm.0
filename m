Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918489;
	b=hnJtbaWLkZIQP80xygznzik7DGYkg6819iS10mAo4bpblYEAcyE4vRtIPWowVG+D2pmc
	 s+FGqswk6bA4idF9yJx4WnBdkXH7mf8MeM2wEsSvqa1pMuOl6/D80cbpHfqWfL+EunrQ7
	 PM4INkDV2ET/2aaCkQJ/dazCJ/C2kmFUDpaMLo7pMg29YmZrRrCKqDD2lxrGT6BDfLMLv
	 vnkuWunYuxxAn28vY0ZRvDStQV4Cw1BGsRCiM10q2Omcqc43xDP/P0VxoCTPyig+TgAs7
	 Olx89UqcxYJqgzqG+U4FEeuQveLhn3nvawZ3NdCT80IQHsXrQiH0O2dUrOExAbHYY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918489;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=IMC8oLwDFUQKs+0vrWRC2Apma7gPfKNMJ+cEUHjaL/k=;
	b=YuspPMzOdQH2WO5wKH9KNNF3a0Oup5lBoKHdGeLSWzTZiOywgAhd9w3j22JDjPSS4m7H
	 3IzP46tPIg4WvdXQeLfegfuE3LxFvKWhTSnzgJbYVrRfo5V6br/QkNj2g8PnRKV4O1ExJ
	 j6Bcu5qcOGJvFgD9vsCf0p4jhZKRz3fphpfb2d+QwwMUB93TPKLd+ZNPrAMNVJC1+P66F
	 DtiKmmRbwv2ij7lm5ZishTSYl1Wn9wbmRH5wNv6fubadHopIkCzJCDfvtssxAsUwsEXxV
	 wXc+gEvq7EofYpYJUzIvVBlheNYTQxLvfwV3CDyKpFFpttv7yLqhdc66C3q7wiao3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=09HdR+Kv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TrWUU1IE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A80606A33A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A80606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=09HdR+Kv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TrWUU1IE
Date: Thu, 10 Dec 2026 16:01:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918487;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IMC8oLwDFUQKs+0vrWRC2Apma7gPfKNMJ+cEUHjaL/k=;
	b=09HdR+KvEqmM51HMtkRb6zz72sv7rmUKd0C3wgsKX6cJdENYsVIVz1wtzuiQH7mAzf//Wn
	Ne/sogHt7djE3wEtwsmmbJKxcuB0l9Ry9FLOQeer0f7y65DH+K9TNmvAKTUmKSoqEOMZg3
	WT6JunL9ny+h3RVJi8VGSTTpLKDfeyeM5a2ChHctupJWBL9ID/StMoBYgKnzguPtpP9SxD
	pJfVT5bWfaTtrbv+pz5CyZlu0I0wY76oGfhjAGCYrzcIcKCdoQvXYzdpES/W/dPebkITG2
	W/oBQR5K7++kC6pfbGlJ1BGOtb8byuY38wwcYKHF1We0w16Umq11d237h9x8ow==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918487;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IMC8oLwDFUQKs+0vrWRC2Apma7gPfKNMJ+cEUHjaL/k=;
	b=TrWUU1IEPbRb5sLU1U3fxWTia0joGHfEjyB5U4LMSCbKB8VL9X5P/CHbUwY7CD6uF/TsBJ
	DWuK3oPJVhlcSgDw==
From: "thermal-bot for Samuel Wu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] freezer: Check frozen() before
 freezing() in freeze_task()
Cc: Samuel Wu <wusamuel@google.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261115003113.1852160-2-wusamuel@google.com>
References: <20261115003113.1852160-2-wusamuel@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691848482.3153827.10176135943193136381.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0589f51fe4871a50b045c5b4a96ed203ddd90b54
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0589f51fe4871a50b045c5b4a96ed203ddd90b54
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Sat, 14 Nov 2026 16:31:14 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:29:29 +01:00

freezer: Check frozen() before freezing() in freeze_task()

During the freeze stage of suspend, there are multiple passes over the
same list of tasks. Each pass tries to freeze non-frozen tasks, meaning
that the number of frozen tasks increase monotonically, and that each
subsequent pass will mostly be iterating over frozen tasks. Therefore,
it is faster to *first* check that a task is frozen before other checks,
especially since the frozen check is computationally trivial.

Check frozen(p) before !freezing(p) to short circuit the more expensive
freezing_slow_path() calls, while retaining identical return semantics.

On a v7.3 Pixel 9 device, this consistently reduces freeze_processes
latency by ~10% (~4.5 ms).

Signed-off-by: Samuel Wu <wusamuel@google.com>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Link: https://patch.msgid.link/20261115003113.1852160-2-wusamuel@google.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/freezer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/freezer.c b/kernel/freezer.c
index a76bf95..1adf093 100644
--- a/kernel/freezer.c
+++ b/kernel/freezer.c
@@ -166,7 +166,7 @@ bool freeze_task(struct task_struct *p)
 	unsigned long flags;
=20
 	spin_lock_irqsave(&freezer_lock, flags);
-	if (!freezing(p) || frozen(p) || __freeze_task(p)) {
+	if (frozen(p) || !freezing(p) || __freeze_task(p)) {
 		spin_unlock_irqrestore(&freezer_lock, flags);
 		return false;
 	}
