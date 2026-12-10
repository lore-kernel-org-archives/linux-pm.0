Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903944;
	b=X4TAp1Rt3p6LTkKxlsElza8rHnTtw8GoJjv72Q/5gN7hTGsZSrgVgYpCq1QaCBImDRBh
	 6ODmImdiilFwDoCsQJgUiY2QD2Ja83CVrNrft6IC3YG0rvuVEyfVi0plhZ2tpK+GvoXDz
	 GCt8fmhgMaiErCmsbmr89KNP5kOZ5rEDZD2UGTj2fBGiTyP5+DhuontuquG2QQ9xnQowp
	 Kggctn5B+oKG6BByrIctL/niSdanEf9vRJzW1ZWzcXQ7FNeb+WtmFz0UEGtxwPnPw1vJ1
	 8dDK+BXFzqyKAyF1haxMYidbkN6vd66MwLfpPWqCG4buKIdp3U0ZE0vtCGwlulRZjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903944;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VbIf+sCubumtdr7se8vzHsl3lEYW16yhh4tM40pZ444=;
	b=C9hLN5KhwdEGMz+IzYx2b7ZBwqOhIOF17Hwh08TmsBfIIuOGjFwnVNlflPxVchjzFDg3
	 +Quvg1NhBfItCjhobJL1DEyt+3PQAb3/761aijEFeUZhZBiibnKzt3bdFEyOlDfr0Y+50
	 UFh9gCqCnwlzToc/anzxmab2vzNIWueVHroxJ4RR0i+o2Xc6K+WFKw+BxP/aQ1azb2lnu
	 IFUdFyAHa4QQXEX4xpGaUba2bdxeDdqaFU3+hJgDWf8xv7Fanyl7c3Ya0xpHHivuKxlzJ
	 L0Ub8zbo9Tg28X7bx7bIVsGhsQY1aH6dB1fqEm/+q/73Qvd9LxvZ2kTClBs3BqUCRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nTKblote;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cjlm6CtW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AC2606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nTKblote;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cjlm6CtW
Date: Thu, 10 Dec 2026 11:58:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903941;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VbIf+sCubumtdr7se8vzHsl3lEYW16yhh4tM40pZ444=;
	b=nTKblotem4mhsMmRnhpiBXtaH6p/wPmbQTn8rOlwc5agZviSOvIw6CkcXaiqP2VHa9ZR2p
	/vHKE7tub+lmEaScm/vilVyq9TBKPSRAuc6W5vnDI4m4mrPi7AQiBy/7Ms5oSunfKZEkDT
	R6gc49R4h2gz53fFVgbVwEwJ6RaDspeo6U9DZQXStgq63ya7a+YLCukY/dWk0tj4Pzb7Nq
	G+UvopUltMWtB2mcvTOpFYnQKEvZT76NpM6S0hJWXA+oy8iPkUwuDLwMU/tKmsAEUSA/Uy
	QHOQRBzH1TcAag0K9PHD8neYn1GO7ShIMSJnDh/6M7392GsVNp9SGRFvXlB7cA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903941;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VbIf+sCubumtdr7se8vzHsl3lEYW16yhh4tM40pZ444=;
	b=cjlm6CtW7gfYxA43tTcxCoNsCmf4yQQiMH0iQVq9sq8MboL2kZYhrPi6VU90oowvDZ9hLg
	7PSHpO7OTCj6c6Dg==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate: Snapshot policy
 limits in amd_pstate_update_min_max_limit()
Cc: Sashiko <sashiko-bot@kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-6-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-6-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393999.2286038.5844140453294012398.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3d136ec37493b1c09739c7d36fee5fc114fb199b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3d136ec37493b1c09739c7d36fee5fc114fb199b
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:52 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq/amd-pstate: Snapshot policy limits in amd_pstate_update_min_max_limit=
()

amd_pstate_update_min_max_limit() reads policy->max and policy->min
several times. It can run from the scheduler fast path without
policy->rwsem held, so cpufreq_set_policy() can update the limits midway
through the function.

The perf limits can then be computed from the old policy->max while
cpudata->max_limit_freq caches the new one. The cached value then matches
the policy, so later limit updates are skipped even though the perf
values programmed are stale, decoupling the hardware state from the user
policy.

Read policy->min and policy->max once into locals with READ_ONCE() and
use them for all computations and cached values, including the
min_limit_freq cap.

Fixes: 009d1c29a451 ("cpufreq/amd-pstate: Move perf values into a union")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-f43c6bc5-cbcc-4959-af2b-f4e5afa1e3a3
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-6-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 357b54f..a374cb9 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -738,12 +738,18 @@ static void amd_pstate_update_min_max_limit(struct cpuf=
req_policy *policy)
 {
 	struct amd_cpudata *cpudata =3D policy->driver_data;
 	union perf_cached perf =3D READ_ONCE(cpudata->perf);
+	/*
+	 * This can run without policy->rwsem held; snapshot the limits so
+	 * the programmed perf values and the cached frequencies agree.
+	 */
+	unsigned int policy_max =3D READ_ONCE(policy->max);
+	unsigned int policy_min =3D READ_ONCE(policy->min);
=20
-	if (policy->max >=3D READ_ONCE(cpudata->max_freq))
+	if (policy_max >=3D READ_ONCE(cpudata->max_freq))
 		perf.max_limit_perf =3D perf.highest_perf;
 	else
-		perf.max_limit_perf =3D freq_to_perf(perf, cpudata->nominal_freq, policy->=
max);
-	WRITE_ONCE(cpudata->max_limit_freq, policy->max);
+		perf.max_limit_perf =3D freq_to_perf(perf, cpudata->nominal_freq, policy_m=
ax);
+	WRITE_ONCE(cpudata->max_limit_freq, policy_max);
=20
 	if (cpudata->policy =3D=3D CPUFREQ_POLICY_PERFORMANCE) {
 		u8 min_limit_perf =3D perf.bios_min_perf ?: perf.nominal_perf;
@@ -770,10 +776,10 @@ static void amd_pstate_update_min_max_limit(struct cpuf=
req_policy *policy)
 		min_limit_freq =3D perf_to_freq(perf, cpudata->nominal_freq, min_limit_per=
f);
 		perf.min_limit_perf =3D min_limit_perf;
=20
-		WRITE_ONCE(cpudata->min_limit_freq, min(min_limit_freq, cpudata->max_limit=
_freq));
+		WRITE_ONCE(cpudata->min_limit_freq, min(min_limit_freq, policy_max));
 	} else {
-		perf.min_limit_perf =3D freq_to_perf(perf, cpudata->nominal_freq, policy->=
min);
-		WRITE_ONCE(cpudata->min_limit_freq, policy->min);
+		perf.min_limit_perf =3D freq_to_perf(perf, cpudata->nominal_freq, policy_m=
in);
+		WRITE_ONCE(cpudata->min_limit_freq, policy_min);
 	}
=20
 	WRITE_ONCE(cpudata->perf, perf);
