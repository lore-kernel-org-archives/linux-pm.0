Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903954;
	b=SH6Q1/uk0CR8IHHPZiLkTCrXseQFv21WZ0ECojDkzlRnm9rkjCNa1c2oaAJqbqfqAgjr
	 EwKD4yawzZrtzU6aKunTj2qqJO9nlhPy70BSdpPHk00HMQS4lTn1japl4v44CgGqky0UK
	 InRdDd+0O5bys9VqB9oOyh1FkYLLc1FBDVD+m6EPiPxiFAT9xqWV1ya7koi3IVb1TGhN5
	 Mi8aJWj5qCrWV6u9VmNtv14XWJ/cz8FmR7zbSOWK8rpU7T8qj3afMqgg0+9Nv+wag/CKC
	 vq2io1zy1vwWGhUwOL38vFTKQzXpJ993pq1WQvri16/n03S0njwrD6k9V//7mcG+KlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903954;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=13UYQdypKIts7Ajuk8eGuJCKSGYjQzgT4iGW5OPQz0I=;
	b=gVuUq979SZg+DC5/8cunkcX2qItmkXvO3d035m9tQPhcdCdBRuj/1ujEwcgwbWvU+JKO
	 4YDPIFuvtzYjhjRBfOJRrykgcjzfxAeaXWyxIZD/7L170eEnWmcKIsnF/2VuFqxKHBACH
	 DtLxC1E8LqTwlUFmv0joEjeOPhM0H1JG5fAaXYGwqoltb+e5HZfWTyTjv+Hdd/vZegOBI
	 cNN/PtDjr1oKgXl5NfpI5YOXeVEtVHTUKwyLSDCt+vEk81sznE3ro7IAAeb7o3Hxkk9m5
	 /QBR+JWz41lY+GuIeviwXfyD/uboZTuliSeUVGOcF50WWDaQ+b5thrgeLlJlgGd31hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XWMB6UWp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=50pMIPdh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95168606A334
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95168606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XWMB6UWp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=50pMIPdh
Date: Thu, 10 Dec 2026 11:59:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903952;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=13UYQdypKIts7Ajuk8eGuJCKSGYjQzgT4iGW5OPQz0I=;
	b=XWMB6UWpwKV4JjWBC4p7EKPihlNjp3U3OrWErAv+XPLOb0zgvKHR7SdoddAmUxhjiP2fzS
	H3D4k7ZJ06xRdSCKN88pD/S6lodbaw6bCYQ/OjMzAy2+71oMuv7/phq4AGw+4sjjTM0dFF
	y2o04ZKeExk6P291SWqkpB+biJKt31STCkyrGP8SnLjBN/2KarpWyMPmtTvbk3NddOZhf2
	VsJ2mxpzvQsFK2zDmh79hiRmiOsbxE00Qj6FKbxbN3yHIrQAMf8HLMc9msEiRMDTT7fwUM
	GuAxRj3DT9+h2A0kJ6aZpb3cGvMsMAj2qQwLIXLKNPquNp306zPoUw9ATOokxA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903952;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=13UYQdypKIts7Ajuk8eGuJCKSGYjQzgT4iGW5OPQz0I=;
	b=50pMIPdhkCUjFROALAMcpyxxd1Mwo/ylhEd7sLBHMNk3dtQwZaTNpGWHipoY6mqFa9wOmS
	SMpA3f4XK7vsZhDA==
From: "thermal-bot for Christian Loehle" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate: Keep minimum
 requests within policy limits
Cc: Christian Loehle <christian.loehle@arm.com>,
 "Mario Limociello (AMD)" <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: <20261029121945.854675-2-christian.loehle@arm.com>
References: <20261029121945.854675-2-christian.loehle@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395068.2286038.15397243470586519416.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e1737a75a580a1f1fa3e546e97c0d33204848880
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e1737a75a580a1f1fa3e546e97c0d33204848880
Author:        Christian Loehle <christian.loehle@arm.com>
AuthorDate:    Thu, 29 Oct 2026 12:19:44=20
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:13 -06:00

cpufreq/amd-pstate: Keep minimum requests within policy limits

The minimum performance hint can exceed the policy maximum, e.g.
for schedutil when an RT task requests full CPU capacity. After
converting that hint, amd_pstate_adjust_perf() raises max_perf to
min_perf. This replaces the policy cap with the scheduler's minimum
request, and the subsequent Desired clamp uses the expanded interval.

Clamp min_perf to max_limit_perf instead of raising max_perf, to
enforce the policy's upper-bound again.

Fixes: 3f7b835fa4d0 ("cpufreq/amd-pstate: Move limit updating code")
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Acked-by: Mario Limociello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20261029121945.854675-2-christian.loehle@arm.c=
om
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 4bedfbf..28df850 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -866,8 +866,7 @@ static void amd_pstate_adjust_perf(struct cpufreq_policy =
*policy,
 		min_perf =3D perf.min_limit_perf;
=20
 	max_perf =3D perf.max_limit_perf;
-	if (max_perf < min_perf)
-		max_perf =3D min_perf;
+	min_perf =3D min(min_perf, max_perf);
=20
 	amd_pstate_update(policy, min_perf, des_perf, max_perf, true,
 			policy->governor->flags);
