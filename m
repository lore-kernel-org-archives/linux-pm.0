Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918515;
	b=vkU+dovZwiwDx1e+Dix0x06HEyhDmrgplxJb+GWh/Y41BvnNHBOIhG3hj3dFXY4v//xy
	 Tz+z5OqDd/oJ4vUIVGSCat6USRo+U2OdtavijMMATgC9+jmmk5BztMswnx3AQ7CcNgAm1
	 ZZVNbCQFtT8tqOsEabLn3phtqWE7q/Dl545HAp4Ol5ehK4GT4hgFOBz/QSVCI7R+tOSFN
	 DsC0eS3eCqEb7QA1h6bnNPzDN7SWgzRj+IdubvFiSFTLJiX/j+qRzxca9Q5IH2p+iNSsV
	 gpm2KuKMwNIzxPY/JLpO6tKTxxc7KRKpmVX+Yv73ZsD6mykeNwoP36A367uM7wKY7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918515;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TFR0GN/QGbWpMFUSxuYFXnTIihVuky7PTJC8rb265ag=;
	b=xaE4t3o6e8pn7CFRY6TrETQKYisWpBzuKldlg07HETbBm9GBo0nY4lEpQZqvFJqqZAKk
	 4mVEoxiEZL4P3kdFaXFql0iT/I+2bCp20A3njpWBS17EjEEhtXMD6yAwc5BS/2afck2Ug
	 g1ezKnutNruQFoRb+8YO3IJdTLLJgU25wkTm58kxMj92rDBu7TFY+a1Psthf6RNvJlhxR
	 aPgwGMbxBLDvtWGWpK9IiZmqDKpQOdrVSUKikEpNucnkOU30ioQGoAIsuv8OCHTp8q7OF
	 jv6rmzG7rnLT5F/5ufyQsj43HQqniw13HzRciII/irapibcaLJMYAKryxoKCxTNPLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WBRGfEou;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YK0A7O+R;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D2D606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D2D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WBRGfEou;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YK0A7O+R
Date: Thu, 10 Dec 2026 16:01:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918513;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TFR0GN/QGbWpMFUSxuYFXnTIihVuky7PTJC8rb265ag=;
	b=WBRGfEouGjvDJjgVWsoBGSAyV32tnKiKAj8Ytis9Aniia3Am2Arae5LXYPH+EOIbyNIPnv
	O6f8ooRlU5U2fXGhCFKJ0JpFt8ZJjMsdXFWZddREzt7HQgiYXHxWuMF/eZpHWvh6hXDfJA
	/Pru381wZ+9vDhnrSOyEeZk54bDXkw5H1ENka9CaAAtfXk2O/pjKS70iRK5R/8KWAek97w
	l98CGZ13Rn9zaGsHNZOE807V8MWQimrQ2blyqVgDdlH0NonO0PpSDvXtRgQauUFLHGF/M4
	gzuith51JFaPDUMiKprAKe66YM2iDT7PGFIxA0feLQdj1hxDdaJd1KKtQbrTYg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918513;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TFR0GN/QGbWpMFUSxuYFXnTIihVuky7PTJC8rb265ag=;
	b=YK0A7O+R/qP3BJapqBvuKkbZ3ic//Svk4y4Txi7UoaTOIA5pk3dRbqencjG2JccG4ju/7p
	eC5YxfUsHd1bB6AA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Configure the
 local CPU by value
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-7-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-7-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691851185.3153827.11665313979027406786.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     91a568157da2e4c87f6ef2389ca76273df4bec42
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//91a568157da2e4c87f6ef2389ca76273df4bec42
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:34 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Configure the local CPU by value

dpti_config() enables or disables the directed package-level thermal
interrupt (DPTI) on the CPU that runs it. It takes its argument by
pointer because it also serves as an smp_call_function_single()
callback. A caller that only programs its own CPU therefore has to
declare a scratch bool and track which value it holds at each call site.

Rename it to dpti_config_this_cpu() and let it take the setting by value.
Only the callers that reach another CPU need the callback signature;
unmarshal the argument for them in a thin dpti_config_ipi() trampoline.
The scratch bool then exists only where an SMP function call is made.

This also prepares for factoring the hardware programming sequence into a
helper that runs on the local CPU and configures the interrupt the same
way.

No functional change intended: the MSR read-modify-write is unchanged, and
the scratch bools held a known value at every converted call site.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-7-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index a0a3842..36cdbe0 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -500,9 +500,8 @@ static int dpti_wait_for_ack(void)
 	return 0;
 }
=20
-static void dpti_config(void *info)
+static void dpti_config_this_cpu(bool enable)
 {
-	bool enable =3D *((bool *)info);
 	u64 msr_val;
=20
 	rdmsrq(MSR_IA32_THERM_INTERRUPT, msr_val);
@@ -515,6 +514,11 @@ static void dpti_config(void *info)
 	wrmsrq(MSR_IA32_THERM_INTERRUPT, msr_val);
 }
=20
+static void dpti_config_ipi(void *info)
+{
+	dpti_config_this_cpu(*((bool *)info));
+}
+
 /**
  * struct dpti_pkg - Per-package DPTI state
  * @owner:	CPU currently programmed to receive the package-level
@@ -578,14 +582,13 @@ static void dpti_clear_all(void)
 		if (dpti_pkgs[i].owner =3D=3D nr_cpu_ids)
 			continue;
=20
-		smp_call_function_single(dpti_pkgs[i].owner, dpti_config,
+		smp_call_function_single(dpti_pkgs[i].owner, dpti_config_ipi,
 					 &enable, true);
 	}
 }
=20
 static int dpti_online(unsigned int cpu)
 {
-	bool enable =3D true;
 	u16 pkg_id;
=20
 	if (!dpti_supported())
@@ -605,15 +608,14 @@ static int dpti_online(unsigned int cpu)
 	thermal_clear_package_intr_status(PACKAGE_LEVEL,
 					  PACKAGE_THERM_STATUS_DPTI_ACK);
=20
-	dpti_config(&enable);
+	dpti_config_this_cpu(true);
 	if (!dpti_wait_for_ack()) {
 		dpti_pkgs[pkg_id].owner =3D cpu;
 		return 0;
 	}
=20
 	/* Roll back on failure so the package reverts to broadcasting mode. */
-	enable =3D false;
-	dpti_config(&enable);
+	dpti_config_this_cpu(false);
=20
 	return -ETIMEDOUT;
 }
@@ -657,7 +659,8 @@ static void dpti_offline(unsigned int cpu)
 		 * but it does not reach this path because all the secondary
 		 * CPUs are offline.
 		 */
-		smp_call_function_single(new_cpu, dpti_config, &enable, true);
+		smp_call_function_single(new_cpu, dpti_config_ipi, &enable,
+					 true);
 	}
=20
 	/*
@@ -668,7 +671,8 @@ static void dpti_offline(unsigned int cpu)
 	 */
 	enable =3D false;
 	if (new_cpu < nr_cpu_ids && dpti_wait_for_ack()) {
-		smp_call_function_single(new_cpu, dpti_config, &enable, true);
+		smp_call_function_single(new_cpu, dpti_config_ipi, &enable,
+					 true);
=20
 		pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to C=
PU%u; reverting to broadcast\n",
 			     cpu, new_cpu);
@@ -680,7 +684,7 @@ static void dpti_offline(unsigned int cpu)
 	 * Clear the directed interrupt on @cpu. Hardware acknowledgment can be
 	 * ignored since @cpu is going offline.
 	 */
-	dpti_config(&enable);
+	dpti_config_this_cpu(false);
=20
 	dpti_pkgs[pkg_id].owner =3D (new_cpu < nr_cpu_ids) ? new_cpu : nr_cpu_ids;
 }
