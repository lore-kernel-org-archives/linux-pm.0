Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903945;
	b=yX8G1iF7R8cXZx56WJFnRRAzqsYmUwUijoKbYdyTeQc9MqhTU0LKXV6Ithg8RDV/foXo
	 5+t8LJgfLxjeMvXHSX47O6RbH1C5IRBFeLcMEQtm+9MhajE6KRQLsIsQwIAKTPsBhgpjS
	 RoGAmWTUH6TXLLwIxoo3/sdENCiGzxsTXLBIUJpkjK9AA7yRw2VHPVZp6y8Hge1sf/Mro
	 mOWUPzvvxTDcq9PBBJk9qRlI2x9zezVwrbhMIo62LKMtY+Szc+ufCatIn6WTenHTOfZT5
	 AC6LpSVU8AlERKDyETuEMgSLmy6qseDt/ABjZVuEQ8KGyu8AYtExBCg/DJeRG1W0yTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903945;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=2d7Qu0g7H1L/QMo5+1J14CHCKYAGh8YMCu+PlneJT2M=;
	b=x1XJx6VNdSPhdO9+wo89vNkisr/YFlPvFPAD25FT4KGEkOqp6BwwuvSBydtz2thoa6kD
	 TRwpAok4UX0gAKpy5Hk7l82VIyYygUpZITZOkb9q9ctbv0wzcwhT+HuOxmWg0ftCi9JBL
	 WO6XubuzYwB/CUjewv2bNn2gYkwd5O+7834QvAaDom6F6U5CthsIArZr2eIOLmpFmBzZ/
	 MldHW2Y7u0wbtbCznU5FdnBlWbuqat5J+wQP955FuKjoezZx81QR5hsAw875OUg1qJ93t
	 yvB36J4SZKIPMY4dgdP8Ip5Lzzj7uweNEdf7KA+X9EBRZEg+HFv/6N9NQ7b6kNqWhQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i1tV3FRy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7xA6EGeI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACB1606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i1tV3FRy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7xA6EGeI
Date: Thu, 10 Dec 2026 11:59:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903943;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2d7Qu0g7H1L/QMo5+1J14CHCKYAGh8YMCu+PlneJT2M=;
	b=i1tV3FRyzA5dt7ql2M/6jFLRNFsXizK+BnKE9DAg7O9cJpn9Aa6A/KOMMmn0YfKYgoEnJ1
	eYurzuiiFhCg3i+LoRhJFdOX42gBbEBJGD8BjHaSuVdMIsT0Kk/LuyQgfHeZyfxmrinyKL
	gpGIn2s5yuXPZ4wwD6bHGUwVzrCL8q4abEm6TEcB9TNuwBEcdSAcywyaSmrgd/2GLu63aJ
	LmWLIMf4QCpMb/gf0jB+M0GWRL0G12mm6J/vB3452xAxqK8wLkrDaoYIWkHpcNSAzgfqp2
	keNTTtHoeE8A9eV+t5eunAxPhBx/uofEutsx4zkWU0EIUFSSvTLOyWimLUwsRA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903943;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2d7Qu0g7H1L/QMo5+1J14CHCKYAGh8YMCu+PlneJT2M=;
	b=7xA6EGeINliI6sqTynErKngj572HLRGgs2Tv6FtWkgA7qqpA7rC57izl7pi3tRdm2UR7B/
	UshGzuyWm0qvQCDg==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate-ut: Restore EPP
 state at end of amd_pstate_ut_epp()
Cc: Sashiko <sashiko-bot@kernel.org>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-5-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-5-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394162.2286038.14381308197719926874.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9c78da1adf502a96a704a8cb19419930d2d50f6d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9c78da1adf502a96a704a8cb19419930d2d50f6d
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:51 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq/amd-pstate-ut: Restore EPP state at end of amd_pstate_ut_epp()

amd_pstate_ut_epp() records whether dynamic EPP was originally enabled,
but nothing about the original static EPP, and only restores state when
dynamic EPP was originally on.

If the system started with dynamic EPP disabled, the test's "dynamic"
write allocates a platform profile device and enables dynamic EPP. The
exit path then skips restoration entirely, leaking the platform profile
device and leaving the CPU in whichever mode was written last (dynamic
on early failure, or the last tested static preference).

Capture the original EPP preference string via
show_energy_performance_preference() while holding the policy rwsem for
read, so it can't change underneath. If dynamic EPP was enabled, trim the
"(profile:...)" suffix so that "dynamic" is written back. On exit, when
the driver was originally in active mode, write the saved string back
with store_energy_performance_preference(). This restores dynamic EPP,
or a static value (tearing down any dynamic EPP state) and raw_epp.

Fixes: d61c1ad39026 ("cpufreq/amd-pstate-ut: Add unit test for "dynamic" EPP =
mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-e7023df1-8e55-46ee-a161-01320e6a4082
Suggested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-5-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate-ut.c | 46 +++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate-ut.c b/drivers/cpufreq/amd-pstate-ut.c
index 506d7bb..bc696f4 100644
--- a/drivers/cpufreq/amd-pstate-ut.c
+++ b/drivers/cpufreq/amd-pstate-ut.c
@@ -311,13 +311,13 @@ static int amd_pstate_ut_epp(u32 index)
 		EPP_INDEX_BALANCE_PERFORMANCE,
 		EPP_INDEX_PERFORMANCE,
 	};
+	char *orig_epp __free(cleanup_page) =3D NULL;
 	char *buf __free(cleanup_page) =3D NULL;
 	struct cpufreq_policy *policy =3D NULL;
-	unsigned long orig_dynamic_epp =3D 0;
 	enum amd_pstate_mode orig_mode;
 	struct amd_cpudata *cpudata;
 	unsigned long orig_policy;
-	int ret, cpu =3D 0;
+	int ret =3D 0, cpu =3D 0;
 	u16 epp;
 	int i;
=20
@@ -325,14 +325,36 @@ static int amd_pstate_ut_epp(u32 index)
 	if (!policy)
 		return -ENODEV;
=20
+	/* Prevent any changes. */
+	down_read(&policy->rwsem);
+
 	orig_mode =3D amd_pstate_get_status();
 	if (policy->driver_data) {
 		cpudata =3D policy->driver_data;
-		orig_dynamic_epp =3D cpudata->dynamic_epp;
-	}
=20
+		if (orig_mode =3D=3D AMD_PSTATE_ACTIVE) {
+			orig_epp =3D (char *)__get_free_page(GFP_KERNEL);
+			if (!orig_epp) {
+				ret =3D -ENOMEM;
+				goto early_fail;
+			}
+
+			ret =3D show_energy_performance_preference(policy, orig_epp);
+			if (ret < 0)
+				goto early_fail;
+
+			if (cpudata->dynamic_epp)
+				strreplace(orig_epp, '(', '\0');
+		}
+	}
+early_fail:
 	/* Drop reference before potential driver change. */
+	up_read(&policy->rwsem);
 	cpufreq_cpu_put(policy);
+
+	if (ret < 0)
+		return ret;
+
 	policy =3D NULL;
=20
 	buf =3D (char *)__get_free_page(GFP_KERNEL);
@@ -424,17 +446,11 @@ static int amd_pstate_ut_epp(u32 index)
 out:
 	if (policy) {
 		cpudata->policy =3D orig_policy;
-		/*
-		 * If the driver had enabled dynamic_epp to begin with,
-		 * restore it here before dropping policy reference.
-		 */
-		if (orig_dynamic_epp) {
-			const char * const dynamic_string =3D energy_perf_strings[epp_modes[0]];
-			int ret2;
-
-			ret2 =3D store_energy_performance_preference(policy,
-								  dynamic_string,
-								  strlen(dynamic_string));
+		/* Restore the original EPP */
+		if (orig_epp) {
+			int ret2 =3D store_energy_performance_preference(policy,
+								       orig_epp,
+								       strlen(orig_epp));
 			if (!ret && (ret2 < 0))
 				ret =3D ret2;
 		}
