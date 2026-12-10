Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918466;
	b=eLtV1P+0Ho3Uk9R2DghgKESxLvvmWrYIuutoe1dBrejRqUaJdpgw/fFfUegSwFgCVX+P
	 vogs0tY/L/05TFVcwO4LR6UY3dDXQjZxkLc+vKkIZotx5a0o13K4NmV6RGKtk4QnctRHG
	 0l0m6Z2qnXvR76BOxOc61tfAGEU3suoiBX0gZYnIpL/FcDf5lo3i1GHLq3o3N3fNB192J
	 dOPnzp/JZC6kU0U1At6p0YE/vjJF08io5hlIy9gP88WQoM96qrZyaTINiOV0sFPOgtDLN
	 wJfBtBiqL4Yo0mOoLtT1XQ4sXDrT+ZBaXUHE3ACWTqTH13qMd1QiwmUacm6bGaAg7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918466;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=YgN/K/R1hzwQ5EUOpfPoSaYNvLNoWAOHtb/kDp52PP8=;
	b=iykOoBrIcW+B3oi+kbIVL8s4jRcAZ/5Wf6hycJ3SN7PUMAxSZgx61duYg2gBo1ccnV7X
	 lAIKKFH2Fe8BxdO71/qXNs776ojXLGpD256zP2MA98MJnFah+o1qAxyu17d9L1gS4B9n+
	 AsPP0Uy0L3X86afAE3FOX2xc0pURl4OAe2sjdNda4XUUx7wMmYfoC2ivNzRk53XWmOhms
	 hM+9QXB/i9PXAx9mZZtLq/H9Z8MyXm0eK+pjZIgrWr2G3EEx1W8Ld1TNWxQgAOqvfn9jj
	 xmgav+Jy16jdP2nouYt8u+sd/Dwlf69JJzwASPxKnMaYv+lNf0nIYrLsHju0i7v9IVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mxeTlVi+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=omzDKaKu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F80606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mxeTlVi+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=omzDKaKu
Date: Thu, 10 Dec 2026 16:01:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918464;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YgN/K/R1hzwQ5EUOpfPoSaYNvLNoWAOHtb/kDp52PP8=;
	b=mxeTlVi+Jau7F7fWKqD4eJkodcTjOHrTDYF615xih3Q2Ry3Mvq6Aox+3vpSyGyWhAx99Co
	EHAqxioKhTOJNKPK/HAz3d1MTVjEesM0fMz7JEpcBmrY6YbedYahnzXlHuPXgw1M0LWUJc
	YVdBKJ6gGJFpHjeYgp70KV4kaYKDV1cJyQkbDzayzeK/5YOjuZCm/SlrnuONpMpTg5apFT
	jqTTGH4vgDggAIrhMg5caRQprShBzHJIN81JfxFBisW5ykK0cQth/peMjgm4Us2YnepYww
	pLrYU41kUscFW5BjSCrp5PONG1XDm/1SJQJLfGLN6ce1GBLSPwZJgQrZ8RwMvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918464;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YgN/K/R1hzwQ5EUOpfPoSaYNvLNoWAOHtb/kDp52PP8=;
	b=omzDKaKuS6WIgGbxX4ENwAOJGhQLz9sGJSeRJGAM9yRuPcxikSdVlx/iLzucgtRg5KtFSs
	fYbSB+wtVs/ZhNBA==
From: "thermal-bot for Sebastien WALD" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] powercap: intel_rapl: Restore power
 limits after hibernation
Cc: Sebastien WALD <contact@sebastien-wald.fr>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261120153039.33744-1-contact@sebastien-wald.fr>
References: <20261120153039.33744-1-contact@sebastien-wald.fr>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691846189.3153827.10209641304099913051.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     a41dba949a2e604bcc2d035bc07600a674b19830
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//a41dba949a2e604bcc2d035bc07600a674b19830
Author:        Sebastien WALD <contact@sebastien-wald.fr>
AuthorDate:    Fri, 20 Nov 2026 16:30:39 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 20:27:31 +01:00

powercap: intel_rapl: Restore power limits after hibernation

rapl_pm_callback() saves the package power limits on PM_SUSPEND_PREPARE
and restores them on PM_POST_SUSPEND, but does nothing for hibernation.

When the system resumes from hibernation, the boot that loads the image
goes through the firmware again, which reprograms its default power
limits. The values set from user space before hibernating are lost.

On an MSI GS76 Stealth 11UH (Core i9-11900H), thermald sets PL1/PL2 to
45 W/64 W. After resume from hibernation, PL2 reads 120 W, the firmware
default, and stays there; thermald does not re-apply an unchanged
target. Suspend-to-RAM is not affected, because of the existing
save/restore.

Handle PM_HIBERNATION_PREPARE and PM_POST_HIBERNATION in the same way as
their suspend counterparts. The saved values live in kernel memory, so
they are part of the hibernation image and available when
PM_POST_HIBERNATION is delivered after the image has been restored.

The problem was analysed, and this change written, with the help of an
AI coding assistant (Claude); the analysis was checked against the
driver source and against the behaviour of the machine above.

Fixes: 52b3672c1354 ("powercap: add suspend and resume mechanism for SOC powe=
r limit")
Signed-off-by: Sebastien WALD <contact@sebastien-wald.fr>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Link: https://patch.msgid.link/20261120153039.33744-1-contact@sebastien-wald.=
fr
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/powercap/intel_rapl_common.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/intel_ra=
pl_common.c
index f58649f..eb8c02a 100644
--- a/drivers/powercap/intel_rapl_common.c
+++ b/drivers/powercap/intel_rapl_common.c
@@ -1878,9 +1878,11 @@ static int rapl_pm_callback(struct notifier_block *nb,
 {
 	switch (mode) {
 	case PM_SUSPEND_PREPARE:
+	case PM_HIBERNATION_PREPARE:
 		power_limit_state_save();
 		break;
 	case PM_POST_SUSPEND:
+	case PM_POST_HIBERNATION:
 		power_limit_state_restore();
 		break;
 	}
