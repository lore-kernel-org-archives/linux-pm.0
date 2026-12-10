Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918517;
	b=Mv69rrPwrtg6NnrQr4ztJtbAOl6VA3xscDR6zSdwG1HLAgWU6LEhNdqSA5zt6+BQJ3yY
	 ZRe4ITRoBXxLZZnSPkVXi422Ofji3eX30HzWRe6wBMeJvC6R05Xxu5h3zhZSdwlvMDXq1
	 ePBbv7KtMgcidI3BhgPOOA32+4aAAqzYs9cClF1TtIr4+pTFznUufnYaCh1xBYc8I6Prd
	 9rDHBS7qNs2doOxJ4Txwf9RT0OPacwu6ONz4unepQzf9t9CMSnhLS1ZihPj64dDe0pesu
	 +vsbbHjeZB49B48brESXyQoKHM14jZHd2XE2HIz2CTsGxjkwGvsP6zv4im5DoE/VVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918517;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RMdj7onI0r14RcJcIF+8sbVm7jppfwQFvmHHeCQcJXE=;
	b=i+miu1FrI0ENlyihDWG+ljht0KLdru7MshBLRlf0CBhuBB9BaZiwIVWeQ6EZlxdLPqRG
	 fINWhfCAdcmSLy84wR+qtkZt8hMARv077dXo5xXX+8sSPW4lxzPN6z3+mJcR2e2znCfyl
	 6iziiLZ2ynIQ0CzNoNg01suFzYe5PZFxOO/Or7X6HDnf2KhWCzn1LGhxjM1LPxB3U4w/c
	 sQgTPUcaSZkhs3iP7D+OAD9jx8YkgQehev8wcZski5hKzFSIxX4eQFRk7u+EG2UtQYF5U
	 vv520Hm/tlm46q2MptD1WRQkemksSeqZBEs66WKxXsNYUdh8QozAGLVVtOMN9xYeIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GpqsDZBS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0BAVlMU1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AA1606A68A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AA1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GpqsDZBS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0BAVlMU1
Date: Thu, 10 Dec 2026 16:01:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918515;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RMdj7onI0r14RcJcIF+8sbVm7jppfwQFvmHHeCQcJXE=;
	b=GpqsDZBSoJ3XEqoA9FTzlIkRudcpr75rx4d1fu0AjVs0onNjp/Y+cAvwTuH+HHuU1uNZ9C
	VSMk6QReQ+Z/z/XMlw4SNB4WYzIQpzR8ZcVPFyl0bpebja+TlWSYu3DjvVoIet50uiXQ5K
	FJjbTx+KnwWq/ejku6y9Gcir0JYAH0WQhlyKOVnphpzOu59OsyAhoSTh/9D1eBsbD+BL+P
	NsF7Yyc9xqFQsL+t7DwHHog4pVGwcQE8vzJnj0ZPv+G+FLzb1wM+9jKhr2p7uUAgeezI6s
	bJpm40eNadwA2znbOI82f4b7Q7Glep9S/D8yCw4fXNUMbST8reQ9a/MV+ZivJw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918515;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RMdj7onI0r14RcJcIF+8sbVm7jppfwQFvmHHeCQcJXE=;
	b=0BAVlMU1QLm/1URsQOOH+oWsxvrkxoFprZ92BMcqnCYlSuMn72iVokxnbBOXASd26rvlhz
	4JAmT0NA3pZXu9AQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Introduce struct
 dpti_pkg for per-package state
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-6-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-6-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691851349.3153827.16047906855691598268.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e50872e86b35935c19ded437ed05b40f760c6c5f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e50872e86b35935c19ded437ed05b40f760c6c5f
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:33 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Introduce struct dpti_pkg for per-package state

The array dpti_owner_cpus[] tracks the CPU that owns the directed
package-level thermal interrupt (DPTI) for each package.

A sticky, per-package owner CPU that the user selects through sysfs will
need a field of its own. Rather than adding a second parallel array, wrap
the state in a struct. Future members can be added in one place without
churning every call site again.

No functional change intended.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-6-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 38 ++++++++++++++++------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index ac719e2..a0a3842 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -515,12 +515,21 @@ static void dpti_config(void *info)
 	wrmsrq(MSR_IA32_THERM_INTERRUPT, msr_val);
 }
=20
+/**
+ * struct dpti_pkg - Per-package DPTI state
+ * @owner:	CPU currently programmed to receive the package-level
+ *		interrupt, or nr_cpu_ids when the package has no owner.
+ */
+struct dpti_pkg {
+	unsigned int owner;
+};
+
 /*
  * Accessed from CPU hotplug callbacks and from code that runs while CPU
  * hotplug is inactive: the init and cleanup paths as well as syscore callba=
cks.
  * No extra locking needed.
  */
-static unsigned int *dpti_owner_cpus;
+static struct dpti_pkg *dpti_pkgs;
=20
 /*
  * Set by the syscore shutdown callback before it disables the directed
@@ -541,7 +550,7 @@ static bool dpti_supported(void)
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
 		return false;
=20
-	if (!dpti_owner_cpus)
+	if (!dpti_pkgs)
 		return false;
=20
 	return true;
@@ -562,14 +571,14 @@ static void dpti_clear_all(void)
 		return;
=20
 	/*
-	 * No need to reset the owners: callers free dpti_owner_cpus or have shut
+	 * No need to reset the owners: callers free dpti_pkgs[] or have shut
 	 * DPTI down.
 	 */
 	for (i =3D 0; i < topology_max_packages(); i++) {
-		if (dpti_owner_cpus[i] =3D=3D nr_cpu_ids)
+		if (dpti_pkgs[i].owner =3D=3D nr_cpu_ids)
 			continue;
=20
-		smp_call_function_single(dpti_owner_cpus[i], dpti_config,
+		smp_call_function_single(dpti_pkgs[i].owner, dpti_config,
 					 &enable, true);
 	}
 }
@@ -590,7 +599,7 @@ static int dpti_online(unsigned int cpu)
 		return 0;
=20
 	/* Another CPU in this package already owns the directed interrupt. */
-	if (dpti_owner_cpus[pkg_id] !=3D nr_cpu_ids)
+	if (dpti_pkgs[pkg_id].owner !=3D nr_cpu_ids)
 		return 0;
=20
 	thermal_clear_package_intr_status(PACKAGE_LEVEL,
@@ -598,7 +607,7 @@ static int dpti_online(unsigned int cpu)
=20
 	dpti_config(&enable);
 	if (!dpti_wait_for_ack()) {
-		dpti_owner_cpus[pkg_id] =3D cpu;
+		dpti_pkgs[pkg_id].owner =3D cpu;
 		return 0;
 	}
=20
@@ -626,7 +635,7 @@ static void dpti_offline(unsigned int cpu)
 		return;
=20
 	/* Not the owner of the directed interrupt. */
-	if (dpti_owner_cpus[pkg_id] !=3D cpu)
+	if (dpti_pkgs[pkg_id].owner !=3D cpu)
 		return;
=20
 	/*
@@ -673,7 +682,7 @@ static void dpti_offline(unsigned int cpu)
 	 */
 	dpti_config(&enable);
=20
-	dpti_owner_cpus[pkg_id] =3D (new_cpu < nr_cpu_ids) ? new_cpu : nr_cpu_ids;
+	dpti_pkgs[pkg_id].owner =3D (new_cpu < nr_cpu_ids) ? new_cpu : nr_cpu_ids;
 }
=20
 /*
@@ -720,13 +729,12 @@ static __init void dpti_init(void)
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
 		return;
=20
-	dpti_owner_cpus =3D kmalloc_objs(*dpti_owner_cpus,
-				       topology_max_packages());
-	if (!dpti_owner_cpus)
+	dpti_pkgs =3D kmalloc_objs(*dpti_pkgs, topology_max_packages());
+	if (!dpti_pkgs)
 		return;
=20
 	for (i =3D 0; i < topology_max_packages(); i++)
-		dpti_owner_cpus[i] =3D nr_cpu_ids;
+		dpti_pkgs[i].owner =3D nr_cpu_ids;
=20
 	register_syscore(&dpti_syscore);
 }
@@ -738,8 +746,8 @@ static void dpti_cleanup(void)
=20
 	unregister_syscore(&dpti_syscore);
 	dpti_clear_all();
-	kfree(dpti_owner_cpus);
-	dpti_owner_cpus =3D NULL;
+	kfree(dpti_pkgs);
+	dpti_pkgs =3D NULL;
 }
=20
 /* Add/Remove thermal_throttle interface for CPU device: */
