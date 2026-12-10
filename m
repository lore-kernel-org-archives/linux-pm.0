Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918523;
	b=lYLFHxX5YKqwIYZ2vMPMEjeYobTDWX208eOZAyZBn4tjInW8H6k3XDucncGOwsppGlx0
	 qNdlqSSkKxthBGT9H1rteNCQmGK1M0a7oL+BQ3mfXxewDyi/fjGBtuwRxxA5FPPSbIyFP
	 qmN424BFraLXIvD3LnrS/2elmfNZVa4kfrwiBMtyuyqg1RPoCO2xmYn53Lj1dDmpG/VES
	 TK7QlPen6/BDmS2dA2YfxRi0keW3Oe1wXM+se0hrhlYrHRrOUTMyR8YkBce/5Zs6rSgPN
	 Mb0RXDgZsoIJdGTSqIM9JM5Mimf5VeQ0WbtwG28KYsrBLTaGyXzci/wFzMMzgEr6ziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918523;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RJu+en43mOfByGjw+zXDfahNMHgeRChINYt8gS3ns3w=;
	b=Pofn4md62/eU5/oVTHJGqtOMWU3oHSdBNh0fegjlUr/5x7TZu1iFVA23dyhE1R3I2dAw
	 s+jBx07PL+t9XRCDmUN9xw6Xn8EueHQb0kvg5vSEiTANyiQmQDgSmhMkhOIeoECANbl+g
	 Kh4u0NQ2Sd3gjPu/lCEaE0G0Glz8MNFWoCUewb5jmJQ+AZ9pxC8Nqk2R0egjJ3A6Mf579
	 nQLjq/8/yyhGXzcuYytSpJdDYRAtSPZ+YrlgPXjKk+mgPDMM+T7sPRd2P6iI0N05gMOxf
	 9JxFbwfqNZI7jbdmKbad47kh5yd/PheCsYS9rnB+JmtSgl5PMv5jJtVSknhPl1Smakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yyfqg3em;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kjHfYsOQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ACD606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ACD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yyfqg3em;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kjHfYsOQ
Date: Thu, 10 Dec 2026 16:01:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918517;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RJu+en43mOfByGjw+zXDfahNMHgeRChINYt8gS3ns3w=;
	b=yyfqg3emfasVMC273J0R6qrKP59oGngZgV7p3MzIK0PmBnBTnR2x92AD9Jcx3RNj8tdEq+
	6Z+9Y2pkHnLjDamLMblb1TBkpmZRJQHrsPhBTkF+oiLXOX2VJt42c9iV5dWvhlpLaLl3/a
	pGObuIMOJoyTTH5tD5jXJ4Ecd+5ogqKZ2odPzM8amNgOVYkYoJPHmubkiJDh904ELnp/DX
	PYIufykUTrOYxaWuMSDTKsiH0sbd7DXsJ6a+FedHC4ngLxfJU9iAw2WrK/vv3dOCdu/36M
	pdL5xoMtbGmBOtPHO9mpGeZgf+QJ2h3NH9tHHB8r3sjTfNFRH4MhnVez2HXNQw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918517;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RJu+en43mOfByGjw+zXDfahNMHgeRChINYt8gS3ns3w=;
	b=kjHfYsOQunnAVkDLBUU3H87y4wmgWiMeXmIh4LLsJVUrVGvlNZZ6gbi9EXVZ4eDzV9notm
	XoPY9ZXAEt/lqiCA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Tear down DPTI
 only during boot
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-5-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-5-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691851512.3153827.14143603295693009240.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7a4e7c6047c9abac68f5ed08c9a7bfa9f14b239a
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7a4e7c6047c9abac68f5ed08c9a7bfa9f14b239a
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:32 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Tear down DPTI only during boot

An unacknowledged DPTI setup on a CPU coming online tears DPTI down on all
packages, at any time. During boot, the hotplug online callback runs on
every online CPU. The teardown keeps each of them from spending its own ack
timeout on the same failure.

Add a flag that tells boot apart from later CPU hotplug. Clear it once the
hotplug callbacks are registered. By then at least one CPU has attempted
the setup. If DPTI is still up, that attempt succeeded. From then on,
assume the hardware works and prevent a complete teardown from other code
paths.

The flag is system-wide. This assumes that if DPTI works on the boot
package it will work on others too. This assumption is reasonable since all
packages are identical in hardware and firmware.

Skipping the teardown after boot is safe because a failure leaves the
hardware in a working state: failures in the migration of the interrupt to
another CPU fall back to broadcasting the interrupt to all CPUs in the
package.

Name the failing package in the message and whether it alone or every
package reverts to broadcast. Raise the message to a warning, like the
offline path's.

cpuhp_setup_state() releases the CPU hotplug lock before returning.
Clearing the flag outside the lock means a CPU could come online in that
window, see the flag still set, and hit the boot-teardown path on failure,
even though the initcall has already finished verifying the CPUs to which
"boot" refers. Use cpuhp_setup_state_cpuslocked() under cpus_read_lock()
so the flag is cleared while no CPU can come online.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-5-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 47 ++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index a170dcc..ac719e2 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -529,6 +529,13 @@ static unsigned int *dpti_owner_cpus;
  */
 static bool dpti_shut_down;
=20
+/*
+ * Cleared once the hotplug callbacks are registered: at least one CPU
+ * attempted the setup by then, and the hardware is assumed sane from that
+ * point on.
+ */
+static bool dpti_in_boot __ro_after_init =3D true;
+
 static bool dpti_supported(void)
 {
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
@@ -595,11 +602,7 @@ static int dpti_online(unsigned int cpu)
 		return 0;
 	}
=20
-	/*
-	 * A failure indicates faulty hardware. Roll back completely so that
-	 * no other CPU tries. This is especially important during boot as all
-	 * CPUs may come online and would otherwise keep trying.
-	 */
+	/* Roll back on failure so the package reverts to broadcasting mode. */
 	enable =3D false;
 	dpti_config(&enable);
=20
@@ -681,8 +684,7 @@ static void dpti_syscore_resume(void *data)
 {
 	/*
 	 * We can't do anything to handle errors. If direction fails for CPU0,
-	 * another CPU will take over or disable direction entirely during CPU
-	 * hotplug.
+	 * another CPU will take over during CPU hotplug.
 	 */
 	dpti_online(0);
 }
@@ -825,8 +827,16 @@ static int thermal_throttle_online(unsigned int cpu)
 	intel_hfi_online(cpu);
=20
 	if (dpti_online(cpu)) {
-		pr_info_once("Failed to direct package thermal interrupts. All CPUs will r=
eceive it\n");
-		dpti_cleanup();
+		pr_warn_once("Failed to direct the thermal interrupt of package %u; revert=
ing to broadcast on %s\n",
+			     topology_logical_package_id(cpu),
+			     dpti_in_boot ? "all packages" : "this package");
+
+		/*
+		 * A failure during boot indicates faulty hardware, so no other
+		 * CPU should try.
+		 */
+		if (dpti_in_boot)
+			dpti_cleanup();
 	}
=20
 	/* Unmask the thermal vector after the above workqueues are initialized. */
@@ -871,11 +881,22 @@ static __init int thermal_throttle_init_device(void)
=20
 	intel_hfi_init();
=20
-	ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "x86/therm:online",
-				thermal_throttle_online,
-				thermal_throttle_offline);
-	if (ret >=3D 0)
+	/*
+	 * A CPU coming online before dpti_in_boot is cleared would treat a DPTI
+	 * failure as faulty hardware and tear DPTI down. Hold the CPU hotplug
+	 * lock across the registration and the clear, so that the flag changes
+	 * only while no CPU can come online.
+	 */
+	guard(cpus_read_lock)();
+
+	ret =3D cpuhp_setup_state_cpuslocked(CPUHP_AP_ONLINE_DYN,
+					   "x86/therm:online",
+					   thermal_throttle_online,
+					   thermal_throttle_offline);
+	if (ret >=3D 0) {
+		dpti_in_boot =3D false;
 		return 0;
+	}
=20
 	dpti_cleanup();
=20
