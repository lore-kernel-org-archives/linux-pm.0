Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903892;
	b=pErFIrU7NSVG1cNd1YnpGeBZFci8w7WaybbSrAqqv2tk0BhSpQnN25vPlg2Z+vdaGQvC
	 ScqfQay6TIdk+xOhoAZQZisGNztn8A9ZiNe6EZZDJUr/jJf19In4JWnXONWbSfyMzmicb
	 i9b+Y4dRS62a2fyJ3Y3JwjSlFwQqbKm4Ssj7OFlsDkKi8uPDS6KGL6zWwxiICEWfliy7J
	 DqeBSofbJUcFVMi6HUX46KX+S6DacWp0Q5LYyZxPOYRi0YM2Tp0spqXsYQHv7pUIFth1m
	 xTNeTUKdRQd5fK62nX7EjBHqSsm5orltJXOG3rWf1dDIRNvFpVDF1mBgQcQR+LmLY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903892;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HqR4KDP6z1aV27p3Un1olhFittPHINGvHEEYCE0tmZo=;
	b=jvJ/1gVLGLe8lrHTrlPBx8dGTJV4L/23HjMsrHpk42upUrko5bcc7PBHU6HVBTqcU3Tt
	 06WKcD+mpVJQ/TFky7DV2rQnYKu6/7Jhh23DgIW7iBrqD04j9b3OmhIZ7fT8i8Q+/1JZh
	 WhFadyTkftke+g6RO9g6Z94XjA/5bLat9ullQP+dSv8cvz8+zYI3WHmNWXobdeEkvDphT
	 +iLXw8wxX2EKCivwK+muoB8hK/0rCAqjSDt7iCnRNW/NGsJSLDW/feLkxf6gQX8cJfk3O
	 au1a5Jjs0lqvHDo9EcApUwKAFb/NvXyfGhlXKXDq4ZmXdcv4i6GYnIpw44EcA0viKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CpWrugMe;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kVUu3V20;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CDC606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CDC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CpWrugMe;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kVUu3V20
Date: Thu, 10 Dec 2026 11:58:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903889;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HqR4KDP6z1aV27p3Un1olhFittPHINGvHEEYCE0tmZo=;
	b=CpWrugMeQHC2PorSz+bhFqnJqB9Jcuwd0se0kbeFn3sdMy5dTqxYhNos32AQJwW/APKKqh
	ZCwEfFY4AjovA7ijnP9LgOcw+p8TIOBKOtXE0odIspHvxInjIsVZ0Mwc4bkszpAOokhNgy
	kUvyDXODxWlxARmRJydjjqrdSX4vHzaEfCCCVvUuPZ+pUHcru6yYWas+yP4oZHTtY5vERd
	j0AdoKOD0RBeeBxJe1NqsJ/pLr3IbGEdaQnZxLPWtEZkbY+wLUciTO1+nv7jnqZdv2lhoT
	ySTdoLWujPsL8eyB6iQMB4zMO74qKedDFfb6GmumNJ9KGGZSiA/f1Tgxf7lkcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903889;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HqR4KDP6z1aV27p3Un1olhFittPHINGvHEEYCE0tmZo=;
	b=kVUu3V20K7B/zY8BnH/uRAR0AhQrq+uE7ZurAjM846JABHHb+wAJxnybHTfBNhyG/2Y7a1
	H3I86rmOLqgS1LAg==
From: thermal-bot for =?utf-8?q?Lo=C3=AFc?= Minier <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] selftests: cpufreq: Propagate do_test()
 exit status
Cc: loic.minier@oss.qualcomm.com,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
References:
 <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388793.2286038.10667914506511505661.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9860baa89c2261c2561bdfff5004751b59684c23
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9860baa89c2261c2561bdfff5004751b59684c23
Author:        Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
AuthorDate:    Fri, 04 Dec 2026 15:45:36 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:41:04 +01:00

selftests: cpufreq: Propagate do_test() exit status

main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
has already been overwritten by the [ test, so the script exits 0.

The exit status of do_test() has been lost since commit 40d70d4d6097
("selftests: cpufreq: Write test output to stdout as well") moved it
into a pipeline, so that its exit no longer terminates the script.
Commit c7e84706fd3b ("selftests: cpufreq: conform test to TAP") added
the PIPESTATUS check to propagate it, but the check never worked.

As a result, when do_test() bails out, e.g. with "No cpu is managed by
cpufreq core, exiting", the test is reported as passing:

  # Bail out!  No cpu is managed by cpufreq core, exiting
  # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
  ok 1 selftests: cpufreq: main.sh

This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=3Dy but
without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.

Save the pipeline status before testing it, so that the failure is
reported:

  not ok 1 selftests: cpufreq: main.sh # exit=3D1

Fixes: 40d70d4d6097 ("selftests: cpufreq: Write test output to stdout as well=
")
Signed-off-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
Link: https://patch.msgid.link/20261204-kselftests-cpufreq-exit-status-v2-1-d=
7ce1f091383@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 tools/testing/selftests/cpufreq/main.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/selftest=
s/cpufreq/main.sh
index f12ff74..03163cd 100755
--- a/tools/testing/selftests/cpufreq/main.sh
+++ b/tools/testing/selftests/cpufreq/main.sh
@@ -207,8 +207,9 @@ prerequisite
 # Run requested functions
 clear_dumps $OUTFILE
 do_test | tee -a $OUTFILE.txt
-if [ "${PIPESTATUS[0]}" -ne 0 ]; then
-    exit ${PIPESTATUS[0]};
+ret=3D${PIPESTATUS[0]}
+if [ "$ret" -ne 0 ]; then
+    exit "$ret"
 fi
 dmesg_dumps $OUTFILE
=20
