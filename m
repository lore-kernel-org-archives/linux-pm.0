Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918512;
	b=ksHlvXTk2Ceh8RxdjiCR+DhAwxJtRqeNEajKmJzDIH+uiqQV1HovFRm2+DVsKnigT9b6
	 7FnD4N3fqfLcVwwZueBw28Xc4DV7UWK3Nqx0BpsETyLzcLUjcRBosAH1w0ktmv6J5IbtN
	 su7Lj59fxwlBPbDfd0UJuw1OG4FQsEtRkX4SoSP0ezGIpZQqKny1tPx7knRfMqYzuCx3h
	 DsuU4oeT6+DsYUZs6cNla0kpJt8/Two48cIxnHkwy+zMczP9iW2pQpHyZBydRuVqsuojc
	 xQRd4GIZh7dCEmTE8eZUvg53INb6t6491IvYz69iAv/b4fJgjhHAFVTV8mwweerdaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918512;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=t5eqzRtN5vzYaTVN8r+/vn9JOBn05ocvqVzEGdh7oBc=;
	b=SrnXWC2M/bB8AlEJrc40c84xjNU96ovWp3rfU65Xn4qZNmuq9JAqZFkLkP1D5gnJdINs
	 Z5lva6frkTNi2jZ4XUZ+fPB6VpIIkiO6lFikhZLbU7FcCcoTp8n6sMl4QE8dctook/Ca+
	 J7RbPsAabdJEK5SnTsoVaOm1LJziyJg/Okd8lxV0KmzztpG5f+IR8dVapD1D9Eh85doj1
	 T7iE2h+zhFXnNSno+ZJ0AmUfeqM5FZjsTF2GQRcsJ8Qu5i0sJD4ir/AnRlcivCZlzl4PL
	 F55JaPm5uXrZ62lzjuV41w3fCvhrXH5v6dQx2b+OzU3+ejhJNY/itrE3wLyJCCgLiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=atIVQIGg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JznVkgFh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D772D606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D772D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=atIVQIGg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JznVkgFh
Date: Thu, 10 Dec 2026 16:01:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918510;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t5eqzRtN5vzYaTVN8r+/vn9JOBn05ocvqVzEGdh7oBc=;
	b=atIVQIGgGOJvN185JeHiZPV3HClmIsZVhfrAdGcgofTQ6CfE5jXw/Q1NNgI9Cg+bGabgjP
	dN6r6BpW5WULBo3mL964WTR4tGXgAa9m0EG2XqG6/gF1Oiil1/LKr3Tfkzh2mdvF7FqcWL
	TSyD9Y35X4D1APMEFxJN6K3XHEHJP+gL76GyKFdF0ZE4Nau2FnAHuaTNeFGSsqtuKgYx3N
	c8Uh+2mgNc6J9aGGZtggspwLYBznsXnhLIvwsdgDtx+ewkgSetoLA744Q9dEx5YnCCC4t7
	1TzFYvrohjxRMAaX1qcjyAW7uG0hWbCZNUk5bQiXEAh+/k0Jlx4nVsryr3khrg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918510;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t5eqzRtN5vzYaTVN8r+/vn9JOBn05ocvqVzEGdh7oBc=;
	b=JznVkgFhYWgJlfldhk5rVBsI9OdPpCd/UeZPUZx0oy9EPmDcOXZatb/XjCI6HitrZc5zqH
	CuWn3EEeEqm2YfBQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Program the
 directed interrupt on the target CPU
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-9-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-9-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691850854.3153827.16857155304412259900.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     86e693286dcac2398cb7adae2388d8edb641fa41
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//86e693286dcac2398cb7adae2388d8edb641fa41
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:36 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Program the directed interrupt on the target CPU

The CPU online and offline paths of the directed package-level thermal
interrupt (DPTI) both perform the same hardware programming sequence: clear
the acknowledgment status, enable the interrupt on a target CPU, wait for
the hardware to acknowledge the setup, and roll back the enable if the
acknowledgment times out.

MSR_IA32_PACKAGE_THERM_STATUS is package-scoped, but both paths clear and
poll it on the CPU that runs them while enabling the interrupt on the
target CPU. This setup works because every caller today targets a CPU in
its own package. A sysfs interface that programs an owner on behalf of any
package will lift that restriction.

Run the full sequence on the target CPU instead.
smp_call_function_single() cannot be used for the sequence: it would wait
for up to 15ms in interrupt context. Instead, use smp_call_on_cpu(), which
can wait and cannot migrate to another CPU.

Keep using smp_call_function_single() to clear the directed interrupt on a
CPU. It does not wait for acknowledgment and can therefore run in interrupt
context. Clearing is then the only remote configuration left. Replace
dpti_config_ipi() with dpti_clear_ipi(), which takes no setting.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-9-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 63 ++++++++++++----------------
 1 file changed, 29 insertions(+), 34 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index 72dabff..e6ce443 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -514,9 +514,14 @@ static void dpti_config_this_cpu(bool enable)
 	wrmsrq(MSR_IA32_THERM_INTERRUPT, msr_val);
 }
=20
-static void dpti_config_ipi(void *info)
+static void dpti_clear_ipi(void *unused)
 {
-	dpti_config_this_cpu(*((bool *)info));
+	dpti_config_this_cpu(false);
+}
+
+static void dpti_clear_on_cpu(unsigned int cpu)
+{
+	smp_call_function_single(cpu, dpti_clear_ipi, NULL, true);
 }
=20
 /* The unused argument matches the smp_call_on_cpu() callback signature. */
@@ -538,6 +543,18 @@ static int dpti_program_this_cpu(void *unused)
 	return ret;
 }
=20
+/*
+ * MSR_IA32_PACKAGE_THERM_STATUS is package-scoped, so the acknowledgment mu=
st
+ * be polled on the same package. Run a worker bound to @cpu: it cannot be
+ * migrated and may wait for the acknowledgment for as long as 15ms.
+ */
+static int dpti_program_on_cpu(unsigned int cpu)
+{
+	lockdep_assert_cpus_held();
+
+	return smp_call_on_cpu(cpu, dpti_program_this_cpu, NULL, false);
+}
+
 /**
  * struct dpti_pkg - Per-package DPTI state
  * @owner:	CPU currently programmed to receive the package-level
@@ -619,7 +636,6 @@ static bool dpti_cpu_is_owner(unsigned int cpu)
  */
 static void dpti_clear_all(void)
 {
-	bool enable =3D false;
 	int i;
=20
 	if (!dpti_supported())
@@ -630,11 +646,12 @@ static void dpti_clear_all(void)
 	 * DPTI down.
 	 */
 	for (i =3D 0; i < topology_max_packages(); i++) {
-		if (dpti_pkgs[i].owner =3D=3D nr_cpu_ids)
+		unsigned int owner =3D dpti_pkgs[i].owner;
+
+		if (owner =3D=3D nr_cpu_ids)
 			continue;
=20
-		smp_call_function_single(dpti_pkgs[i].owner, dpti_config_ipi,
-					 &enable, true);
+		dpti_clear_on_cpu(owner);
 	}
 }
=20
@@ -657,7 +674,7 @@ static int dpti_online(unsigned int cpu)
 	if (dpti_pkgs[pkg_id].owner !=3D nr_cpu_ids)
 		return 0;
=20
-	ret =3D dpti_program_this_cpu(NULL);
+	ret =3D dpti_program_on_cpu(cpu);
 	if (ret)
 		return ret;
=20
@@ -669,7 +686,6 @@ static int dpti_online(unsigned int cpu)
 static void dpti_offline(unsigned int cpu)
 {
 	unsigned int new_cpu;
-	bool enable;
 	u16 pkg_id;
=20
 	if (!dpti_supported())
@@ -691,35 +707,14 @@ static void dpti_offline(unsigned int cpu)
 	 * offline.
 	 */
 	new_cpu =3D cpumask_any_but(topology_core_cpumask(cpu), cpu);
-	if (new_cpu < nr_cpu_ids) {
-		enable =3D true;
-		thermal_clear_package_intr_status(PACKAGE_LEVEL,
-						  PACKAGE_THERM_STATUS_DPTI_ACK);
-
-		/*
-		 * We are here via CPU hotplug. Since we are holding the
-		 * cpu_hotplug_lock, @new_cpu cannot go offline and interrupts
-		 * are enabled, so the SMP function call is safe.
-		 *
-		 * The syscore suspend callback runs with interrupts disabled,
-		 * but it does not reach this path because all the secondary
-		 * CPUs are offline.
-		 */
-		smp_call_function_single(new_cpu, dpti_config_ipi, &enable,
-					 true);
-	}
=20
 	/*
-	 * If hardware does not acknowledge the directed interrupt setup on
-	 * @new_cpu, disable the redirection. Since no other CPU is configured
-	 * to receive the package-level interrupt, all CPUs in the package will
-	 * receive it.
+	 * dpti_program_on_cpu() undoes a setup that the hardware does not
+	 * acknowledge on @new_cpu. With @cpu cleared below, no CPU is then
+	 * configured to receive the package-level interrupt: all CPUs in the
+	 * package receive it.
 	 */
-	enable =3D false;
-	if (new_cpu < nr_cpu_ids && dpti_wait_for_ack()) {
-		smp_call_function_single(new_cpu, dpti_config_ipi, &enable,
-					 true);
-
+	if (new_cpu < nr_cpu_ids && dpti_program_on_cpu(new_cpu)) {
 		pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to C=
PU%u; reverting to broadcast\n",
 			     cpu, new_cpu);
=20
