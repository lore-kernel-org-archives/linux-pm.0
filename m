Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903948;
	b=tyFosumaa5mxO0oel3ipAE0ctInS+exUu7kiCwsTWyQWwsxWS3QrVFbOyDFickZ5R88b
	 JZ8LiB0Zh5J0JzCQP7dP34DC8w/9Hg3CH9uZ9UDkJqWI4red1vL9t2lrER70xqe5L6SYR
	 2at8rjptsQUfxPR9Hj8/ez2VdluCpUFfyCVaYVBibgCLseFXxHgbvsUpUzmNPNs6m8+9m
	 zKhqUDckHjWnS4sT1bAWktiH6iKKvtlkGbIpXIur1yGFG9Y5ClETmgTcSbzSLWhS/88ib
	 xRl+e9wKIICWTctMQ574GtpPiaQx+Kd0psmCKSwWTNgXWaZNWToNairVQpgyIqx9UGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903948;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=6xXBPzuf46o7AHQmpwOMCSb8RV8s5UE8sp97YKkKm9s=;
	b=cU/YAmV1s/87VIhDu5JPjYo7jdCKa5/H9fUfaxibwKeGYXZlkg4Yz71xLAhRvADpBT+V
	 RZipj3VHciTUfmKqu1RZjjVGovfs7uwoabWnWKAf1ibfcMOrGL8GE5sxp8D0yPzmGS7PF
	 s9Jvn8b9eaosScwGVtN/petXgjEilAzuRj3ykWEAaVTM0hSN4odCaY4rWO6hdCJl3qfTd
	 R9yQOl5dzKIwqLWHjP4A36YzmJoXB/q0QlhhNMw1O7YuUV01N+u/KOZGCElHpSD3DbTf2
	 cvlDkYVevxBknrqriosNIIgQk89q4zqX1KTCwBvwl8w7BYBy+sYhXpu+PDGyXv11q+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J3ORg9ZS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HPX7G+5j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A3A606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J3ORg9ZS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HPX7G+5j
Date: Thu, 10 Dec 2026 11:59:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903946;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6xXBPzuf46o7AHQmpwOMCSb8RV8s5UE8sp97YKkKm9s=;
	b=J3ORg9ZSGw3aJoBlyJRU/qPkpKFdtupOO3ZAPSOOfgm7RqJfKTex+KqRb5zxJv1LKbkIjh
	iKAfPEdz3qCmycuKLfmTLFzpCypur8Yu/BzM7EXR1n97YIpAFG1/yD5r8kt70M5Wfr1Rn4
	UuPwVr6yG5b7qf2HYHnDqY1U98JXerbf2+t4dbyMTHTrVWGw6qrturVlMaETBPnNBtegvv
	ocfO1IcjJ4ik3+TC/HloP5HNhX4C/iBOMEJpnkFOemOC00ojRCFueQmUVxenn0Lxun9x0P
	o6hRO/fXL+gYb6HH9SXs8xm0WdUeazQ32BpV2zUhpWNhjeaRY5NB/tbh8m8T2Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903946;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6xXBPzuf46o7AHQmpwOMCSb8RV8s5UE8sp97YKkKm9s=;
	b=HPX7G+5jOv6dNB4hhnCWItvFlvJnoSJN7a6ByZWIjLUi5t2tRlRC4XKheGkRTv7UxGO1GT
	hJo8dQtW7/S3n1Dg==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate: Fix unit mismatch
 in amd_pstate_init_freq()
Cc: Sashiko <sashiko-bot@kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-3-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-3-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394462.2286038.5929046704773201861.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     93126e87a44aa72624af64335e175dbc40a748c2
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//93126e87a44aa72624af64335e175dbc40a748c2
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:49 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq/amd-pstate: Fix unit mismatch in amd_pstate_init_freq()

When cpufreq quirks are present, amd_pstate_init_freq() loads
quirks->lowest_freq in MHz and passes it to freq_to_perf() together with
nominal_freq, which has already been converted to kHz. The conversion of
min_freq to kHz only happens after the call.

freq_to_perf() divides the requested frequency by nominal_freq, so the
off-by-1000 mismatch yields a near-zero value that gets clamped up to 1
and overwrites perf.lowest_perf. This defeats the purpose of the lowest
frequency quirk and exposes an invalid minimum to the cpufreq core.

Convert min_freq to kHz before calling freq_to_perf() in the quirk path,
and do the same for the non-quirk path so both end up in kHz.

Fixes: 009d1c29a451 ("cpufreq/amd-pstate: Move perf values into a union")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-515ed05d-eed1-45b5-82cd-41b86ca2ee88
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-3-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 6585300..8c0c13c 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -1056,13 +1056,11 @@ static int amd_pstate_init_freq(struct amd_cpudata *c=
pudata)
 	nominal_freq *=3D 1000;
=20
 	if (quirks && quirks->lowest_freq) {
-		min_freq =3D quirks->lowest_freq;
+		min_freq =3D quirks->lowest_freq * 1000;
 		perf.lowest_perf =3D freq_to_perf(perf, nominal_freq, min_freq);
 		WRITE_ONCE(cpudata->perf, perf);
 	} else
-		min_freq =3D cppc_perf.lowest_freq;
-
-	min_freq *=3D 1000;
+		min_freq =3D cppc_perf.lowest_freq * 1000;
=20
 	WRITE_ONCE(cpudata->nominal_freq, nominal_freq);
=20
