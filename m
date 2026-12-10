Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903942;
	b=llCZ3d+qY5WvjXcUDDm5qpFQckjaXiXvKGsCf+9Q3lZooLo5uTicshdqnwjPF8sZKGYd
	 FWELVTFx26J7ebox+x3FdLnwqm5hI3yvdbRPcAsKzl3FQY726S4/XaAs+gaAGhTo0793N
	 MxQmY379P9z9kJy4rltp3YhatQsvGihaFuvIz6EwbSD1LNlLdfu0UUVszcEcgGPZDeC5v
	 +KFQvnPMxVEdLONJUCbm713OCrPWWkgBep5gum0+gV/nd4CgdQ+RoUUcOEC5EqDEyo46B
	 l+/HJCMBBfJx+hPASXAxlDlg2ixtdNYW1BgWzOej4spwclBOvVRauzL+5qPDwh7rD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903942;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=9XcfiscjGiQ+ReVRtcongFEys9dM4DBq8AKCjSGMIGE=;
	b=Q1zKrr2FL7dNQfb1tNyaYDeBs/PHk0oy4OobbZFRC+2bxigPkQrUtws0+FB1S2RKynUy
	 ePl/Mvo96dObh9zOwCXHrsPBaxCuYIbOvZVh1elo/ckqnFtLZQbeDnkUT7O0t7nrhRa+k
	 8pDWmWlusrsSU9L0YtcclanWFkJipN1CSaiEyj2Aqb2DNrcNyCIVJyKme7UU7zsccoPwB
	 OifuL0ybbMUsxHKuvnEZwhqvIuQiDKpJiaT/1FlYvdpp7AM4YbnO0wD5HDr7ZA6L7tmYG
	 hMTSiGSf7T9mn9VgIVrErGpt+SfbfiFFHDfaWQvIR9G6Dp0++jVtOwD0RclOFJGbXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EAof8XCg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=67RhbUod;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D757606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D757606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EAof8XCg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=67RhbUod
Date: Thu, 10 Dec 2026 11:58:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903940;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9XcfiscjGiQ+ReVRtcongFEys9dM4DBq8AKCjSGMIGE=;
	b=EAof8XCgx2Wy7iJcBaGqTVEvJvZPlvwh0tNe8qTCHVGMmz6dj4k5bwqgPZTam4MEiURCC5
	0ND7pcqmntMKHezHE1kvjpw+xQ/1sRmtkDQIokIaqnkS7bzajD8VThuyfeEj33muYnvA44
	7qsJ4bk4WkRqd+0WTDf1r0X1UpK40vZtCE0XNvAAZ8LGKD7rfrehKFPmw9vPobtGy6rAr/
	aaY9D0nrmRKTLz6wKJsWogOjKjMhOdHyYvPEGvmS2nCsPOuGqSaDs5Nn/caQuOD6C93UfV
	nK5Fcb/65e36TM7pHjXK1SZDenAS8LzpDhVAq8C2crD9EnTaRbWRqfU7ybxSoA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903940;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9XcfiscjGiQ+ReVRtcongFEys9dM4DBq8AKCjSGMIGE=;
	b=67RhbUodTYCqz9tcU2MbPuZlhbkN06ZtACkYV5/m4mR8DMzmOK9mYvHMJGvpUgHrT8uvlG
	OhyRZ6V5kOYGJtAQ==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: amd-pstate: Preserve names for
 aliased EPP values
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-7-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-7-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393846.2286038.7396143556890238401.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     320d3b0a3b950c87c555333965895bb368b0bc06
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//320d3b0a3b950c87c555333965895bb368b0bc06
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:53 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq: amd-pstate: Preserve names for aliased EPP values

Zen6 low-power cores use the same numeric EPP value for the
balance_performance, balance_power, and power preferences. The show
callback currently scans the numeric values and returns the first matching
name, so writing balance_power or power reads back as
balance_performance.

Instead of initializing epp_index to EPP_INDEX_MAX and checking a range
plus value equality in the show callback, initialize epp_index to the
correct index during CPU init. The store callback sets the index on all
successful paths via a common success: label. The show callback then
simply checks if epp_index !=3D EPP_INDEX_MAX to derive the string.

This approach is cleaner and more direct: the index is set to the
correct value at boot time based on the ACPI power profile, and updated
whenever the user writes a named preference via sysfs. Raw EPP writes
leave epp_index at EPP_INDEX_MAX, falling back to the existing numeric
lookup.

Make the unit test require exact string round-tripping again.

Fixes: 52763c00945a ("cpufreq: amd-pstate: Update Zen6 client EPP tuning valu=
es")
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261012205559.3421297-1-mario.limonciello@amd=
.com
Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-7-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate-ut.c | 17 +----------------
 drivers/cpufreq/amd-pstate.c    | 23 +++++++++++++++++------
 drivers/cpufreq/amd-pstate.h    |  4 ++--
 3 files changed, 20 insertions(+), 24 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate-ut.c b/drivers/cpufreq/amd-pstate-ut.c
index bc696f4..cbb09c7 100644
--- a/drivers/cpufreq/amd-pstate-ut.c
+++ b/drivers/cpufreq/amd-pstate-ut.c
@@ -414,26 +414,11 @@ early_fail:
 		strreplace(buf, '\n', '\0');
 		/*
 		 * "dynamic" mode reports the EPP as "dynamic(profile:X)"
-		 * Trim at "(" and just compare tie the epp string.
+		 * Trim at "(" and just compare the EPP string.
 		 */
 		strreplace(buf, '(', '\0');
=20
 		if (strcmp(buf, energy_perf_strings[epp_modes[i]])) {
-			u8 epp =3D FIELD_GET(AMD_CPPC_EPP_PERF_MASK, cpudata->cppc_req_cached);
-
-			/*
-			 * The preference read back may legitimately differ from the one
-			 * written: some platforms (e.g. Zen6) program the same raw EPP
-			 * value for more than one named preference, so show() reports the
-			 * first name that matches that value.
-			 *
-			 * If strings mismatch, confirm the CPU is programmed with the correct
-			 * EPP value for the mode. This verifies hardware programming while
-			 * tolerating such aliasing in driver.
-			 */
-			if (epp =3D=3D amd_pstate_cpu_epp_values(cpudata->cpu_type)[epp_modes[i]])
-				continue;
-
 			pr_err("String EPP value mismatch: %s !=3D %s\n",
 			       buf, energy_perf_strings[epp_modes[i]]);
 			ret =3D -EINVAL;
diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index a374cb9..d82370a 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -118,7 +118,7 @@ static_assert(ARRAY_SIZE(epp_values) =3D=3D TOPO_CPU_TYPE=
_LOW_POWER + 1,
  * Non-hybrid systems use TOPO_CPU_TYPE_ANY; hybrid systems use the CPU's
  * actual type (PERFORMANCE/EFFICIENCY/LOW_POWER).
  */
-u8 *amd_pstate_cpu_epp_values(enum x86_topology_cpu_type cpu_type)
+static inline u8 *amd_pstate_cpu_epp_values(enum x86_topology_cpu_type cpu_t=
ype)
 {
 	switch (cpu_type) {
 	case TOPO_CPU_TYPE_PERFORMANCE:
@@ -129,7 +129,6 @@ u8 *amd_pstate_cpu_epp_values(enum x86_topology_cpu_type =
cpu_type)
 		return epp_values[TOPO_CPU_TYPE_ANY];
 	}
 }
-EXPORT_SYMBOL_FOR_PSTATE_UT(amd_pstate_cpu_epp_values);
=20
 /**
  * struct amd_pstate_epp_values - EPP values for the four named preferences
@@ -1478,6 +1477,7 @@ ssize_t store_energy_performance_preference(struct cpuf=
req_policy *policy,
 {
 	struct amd_cpudata *cpudata =3D policy->driver_data;
 	u8 *values =3D amd_pstate_cpu_epp_values(cpudata->cpu_type);
+	u8 epp_index =3D EPP_INDEX_MAX;
 	ssize_t ret;
 	bool raw_epp =3D false;
 	u8 epp;
@@ -1501,20 +1501,22 @@ ssize_t store_energy_performance_preference(struct cp=
ufreq_policy *policy,
 			 * Nothing to do.
 			 */
 			if (cpudata->dynamic_epp)
-				return count;
+				goto success;
=20
 			cpudata->current_profile =3D PLATFORM_PROFILE_BALANCED;
 			ret =3D amd_pstate_set_dynamic_epp(policy);
 			if (ret)
 				return ret;
=20
-			return count;
+			goto success;
 		}
=20
-		if (ret)
+		if (ret) {
 			epp =3D values[ret];
-		else
+			epp_index =3D ret;
+		} else {
 			epp =3D cpudata->epp_default_dc;
+		}
 	}
=20
 	if (epp > 0 && epp !=3D values[EPP_INDEX_PERFORMANCE] &&
@@ -1535,6 +1537,8 @@ ssize_t store_energy_performance_preference(struct cpuf=
req_policy *policy,
 		return ret;
=20
 	cpudata->raw_epp =3D raw_epp;
+success:
+	cpudata->epp_index =3D epp_index;
=20
 	return count;
 }
@@ -1552,6 +1556,11 @@ ssize_t show_energy_performance_preference(struct cpuf=
req_policy *policy, char *
 	if (!cpudata->dynamic_epp && cpudata->raw_epp)
 		return sysfs_emit(buf, "%u\n", epp);
=20
+	/* Several named preferences may share the same numeric EPP value. */
+	if (cpudata->epp_index !=3D EPP_INDEX_MAX)
+		return sysfs_emit(buf, "%s\n",
+				  energy_perf_strings[cpudata->epp_index]);
+
 	/*
 	 * Map the cached EPP value back to a named preference. Skip the
 	 * "default" slot (index 0) so an EPP of 0 reports as "performance".
@@ -2033,6 +2042,7 @@ static int amd_pstate_epp_cpu_init(struct cpufreq_polic=
y *policy)
 		policy->policy =3D CPUFREQ_POLICY_PERFORMANCE;
 		cpudata->epp_default_ac =3D cpudata->epp_default_dc =3D default_epp;
 		cpudata->current_profile =3D PLATFORM_PROFILE_PERFORMANCE;
+		cpudata->epp_index =3D EPP_INDEX_PERFORMANCE;
 	} else {
 		u8 *values =3D amd_pstate_cpu_epp_values(cpudata->cpu_type);
=20
@@ -2040,6 +2050,7 @@ static int amd_pstate_epp_cpu_init(struct cpufreq_polic=
y *policy)
 		cpudata->epp_default_ac =3D values[EPP_INDEX_PERFORMANCE];
 		cpudata->epp_default_dc =3D values[EPP_INDEX_BALANCE_PERFORMANCE];
 		cpudata->current_profile =3D PLATFORM_PROFILE_BALANCED;
+		cpudata->epp_index =3D EPP_INDEX_BALANCE_PERFORMANCE;
 	}
=20
 	ret =3D amd_pstate_set_epp(policy, cpudata->epp_default_dc);
diff --git a/drivers/cpufreq/amd-pstate.h b/drivers/cpufreq/amd-pstate.h
index 422188c..e42ea81 100644
--- a/drivers/cpufreq/amd-pstate.h
+++ b/drivers/cpufreq/amd-pstate.h
@@ -101,6 +101,7 @@ struct amd_aperf_mperf {
  * @dynamic_epp: Whether dynamic EPP is enabled
  * @raw_epp: Whether the last EPP write was a raw numeric value rather than a
  *	     named preference
+ * @epp_index: Index of the last static named EPP preference
  * @power_nb: Notifier block for power events
  * @current_profile: Currently selected platform profile option
  * @ppdev: Device registered with the platform profile handler
@@ -142,6 +143,7 @@ struct amd_cpudata {
 	u8	epp_default_dc;
 	bool	dynamic_epp;
 	bool	raw_epp;
+	u8	epp_index;
 	struct notifier_block power_nb;
=20
 	/* platform profile */
@@ -204,8 +206,6 @@ static const char * const energy_perf_strings[] =3D {
 };
 static_assert(ARRAY_SIZE(energy_perf_strings) =3D=3D EPP_INDEX_MAX);
=20
-u8 *amd_pstate_cpu_epp_values(enum x86_topology_cpu_type cpu_type);
-
 static inline u8 freq_to_perf(union perf_cached perf, u32 nominal_freq, unsi=
gned int freq_val)
 {
 	u32 perf_val =3D DIV_ROUND_UP_ULL((u64)freq_val * perf.nominal_perf, nomina=
l_freq);
