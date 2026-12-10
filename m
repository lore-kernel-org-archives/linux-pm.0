Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918507;
	b=30Xgh3pfpVKlBqK6VDnSvVCgds1D1CGT+z97r5t/i6idM7idgp5IWcsyB739I7QpFl99
	 m0ZlZgoe+ItUqaUKT30U8piYC+ewilEOUO9aTxJBtauiHBX5BwkV+r6AWjhb94ba6murG
	 BdzCsqIKCuftHIAZomWfnUh6vRV2Wvfcw3infO/QFRlVEyRl1eWCvTY93FAl8rRlGtBhw
	 beWNCNYBe0WOC6MIzixSk2xdvWTfoNcg6XFNqbZxqmgPzghPxMKNrpi37mqWfOiT/UFVg
	 g+v0lHb0tr/Tzq3qZ7ENEQU6dqfo3tA5VS+nLx8OKJC3qOM0NvJ9lAmc8dvhHJznOUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918507;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Wv7hp50+rsB7VuMA9lsuvRdkZhewf7VL8iw8+g71ywE=;
	b=12tnNSWWecFJ5djNX1KF3a48xiwRdXL/4GWRUVwTaU8SQ4j+yDMEX/fnmJ9e/mwv5n54
	 oUy5NIaqFztzmp1dgFdA0SmhoDhAZTRg2YFfPK62ys1MFWokm7YAn0xXcAq6JAGNMkV26
	 U1x+mxP7sH9BqG690Wl9YDKccg8elUFKTXjHsXo6UuWRV6Zn9uDyJZeFayctMh5tSDrkx
	 VFYPxFgjY3CDgJ3y2q8lsjkT2DjA8hFM3ROTa5xk8O1bYnIV3u3kJtuQpyujseC8svHRS
	 Yddwvext99bfsIRWP46JoU1KfoEM4hxxuwC0CyAU8PxFVaTwwDS+b92vApezEtru1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwZXSUMA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=B66fu8fB;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C19606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwZXSUMA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=B66fu8fB
Date: Thu, 10 Dec 2026 16:01:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918505;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wv7hp50+rsB7VuMA9lsuvRdkZhewf7VL8iw8+g71ywE=;
	b=fwZXSUMA/krDZl0k+ggjNveomIvoTvhfho13yWgKM7rGO4FiXCxLKxnQjpM/BEFbx1hYiJ
	/YHBDIp0XXJesAtEBgII6Mf/Q+1TRyq6s4HQ5eCwvcFgLDQ8zqoMeHfilTxtH/qg4PMyu2
	UumzGAj0hY1o0JsKERJ15B7OctfH8f0oHTKhlZp1O/gHWQHiOZDEEp4rxF7BOQSgtFQh0N
	rITAVHUxtl0pLGskwoDqh7/kc8NuMcyYYWRuIG0jOIIPE/Rw/kWAey4b3MXXqoXBc2QXSY
	zNzCoIXVJebbb+LZcBf3uz8yCovQhgmfPArtm/pIpCocfGZmgu5SDXDJK1mj9Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918505;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wv7hp50+rsB7VuMA9lsuvRdkZhewf7VL8iw8+g71ywE=;
	b=B66fu8fBDJsul+yviA8mApBT8cfIf8oLM2ODG3yKxqIUUdItMR+qpekyLmWi0Fo09G2THO
	5DjNBE+WYS8ZmmDQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Avoid nohz_full
 CPUs when possible
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-12-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-12-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691850322.3153827.4058445363419839982.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5a3721a21e5bd95079d1bc9e5148f5cb3715b870
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5a3721a21e5bd95079d1bc9e5148f5cb3715b870
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:39 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:52 +01:00

thermal: intel: dpti: Avoid nohz_full CPUs when possible

A single CPU of each package owns the directed package-level thermal
interrupt (DPTI). Automatic selection ranks every online CPU of the
package equally. Consequently, the package thermal interrupt could be
directed to a CPU isolated via the nohz_full=3D or isolcpus=3Dnohz
command-line parameters.

Directing the interrupt to a nohz_full CPU degrades its tickless isolation.
Make the automatic ranking isolation-aware: split DPTI_RANK_ONLINE into
DPTI_RANK_HOUSEKEEPING for CPUs in the HK_TYPE_KERNEL_NOISE mask and
DPTI_RANK_ISOLATED for the nohz_full-isolated ones.

The CPU hotplug online callback reselects and migrates the DPTI on rank
improvement: a housekeeping CPU that comes online later takes over from an
isolated one that claimed the package earlier in boot.

A migration that the hardware does not acknowledge leaves the current owner
in place. Warn once about it rather than failing the online callback, whose
message would report the package as broadcasting. This cannot happen during
boot, so the boot-time teardown is unaffected.

Warn once when a package has to fall back to an isolated CPU.

Isolation changes at runtime via cpuset isolated partitions are not
tracked.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-12-ead8e2d2067e@li=
nux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 47 ++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index c418471..c8c91a6 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -17,6 +17,7 @@
=20
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
=20
+#include <linux/sched/isolation.h>
 #include <linux/syscore_ops.h>
 #include <linux/interrupt.h>
 #include <linux/notifier.h>
@@ -672,7 +673,8 @@ static void dpti_clear_all(void)
 /**
  * enum dpti_rank - How suitable a CPU is as a DPTI owner
  * @DPTI_RANK_NONE:		No eligible CPU.
- * @DPTI_RANK_ONLINE:		An online CPU of the package (automatic choice).
+ * @DPTI_RANK_ISOLATED:		nohz_full-isolated (last resort).
+ * @DPTI_RANK_HOUSEKEEPING:	Not isolated (ideal automatic choice).
  * @DPTI_RANK_PINNED:		Explicitly requested by the user; overrides any
  *				automatic choice.
  *
@@ -681,14 +683,21 @@ static void dpti_clear_all(void)
  */
 enum dpti_rank {
 	DPTI_RANK_NONE,
-	DPTI_RANK_ONLINE,
+	DPTI_RANK_ISOLATED,
+	DPTI_RANK_HOUSEKEEPING,
 	DPTI_RANK_PINNED,
 };
=20
 static enum dpti_rank dpti_cpu_rank(unsigned int cpu)
 {
-	/* No concept of isolation yet: every online CPU ranks the same. */
-	return DPTI_RANK_ONLINE;
+	/*
+	 * Prefer a HK_TYPE_KERNEL_NOISE CPU to avoid disturbing nohz_full
+	 * isolated CPUs. The mask is boot-static. No locking needed.
+	 */
+	if (housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE))
+		return DPTI_RANK_HOUSEKEEPING;
+
+	return DPTI_RANK_ISOLATED;
 }
=20
 /*
@@ -731,9 +740,10 @@ static unsigned int dpti_select_cpu(unsigned int pkg_cpu=
, unsigned int skip,
 			best_rank =3D cpu_rank;
 			best =3D cpu;
 			/*
-			 * Nothing outranks an online CPU in automatic selection.
+			 * Nothing outranks a housekeeping CPU in automatic
+			 * selection.
 			 */
-			if (best_rank =3D=3D DPTI_RANK_ONLINE)
+			if (best_rank =3D=3D DPTI_RANK_HOUSEKEEPING)
 				break;
 		}
 	}
@@ -743,6 +753,13 @@ static unsigned int dpti_select_cpu(unsigned int pkg_cpu=
, unsigned int skip,
 	return best;
 }
=20
+static void dpti_warn_if_isolated(unsigned int cpu, enum dpti_rank rank)
+{
+	if (rank =3D=3D DPTI_RANK_ISOLATED)
+		pr_warn_once("Package %u thermal interrupt directed to nohz_full-isolated =
CPU%u; no housekeeping CPU available\n",
+			     topology_logical_package_id(cpu), cpu);
+}
+
 /*
  * Reselect the owner for @cpu's package and migrate to it, but only on a
  * strict rank improvement.
@@ -771,13 +788,18 @@ static int dpti_update_owner(unsigned int cpu)
 		return 0;
=20
 	ret =3D dpti_program_on_cpu(new_cpu);
-	if (ret)
+	if (ret) {
+		if (old_cpu < nr_cpu_ids)
+			pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to =
CPU%u; keeping CPU%u\n",
+				     old_cpu, new_cpu, old_cpu);
 		return ret;
+	}
=20
 	if (old_cpu < nr_cpu_ids)
 		dpti_clear_on_cpu(old_cpu);
=20
 	pkg->owner =3D new_cpu;
+	dpti_warn_if_isolated(new_cpu, new_rank);
=20
 	return 0;
 }
@@ -801,9 +823,14 @@ static int dpti_online(unsigned int cpu)
=20
 	/*
 	 * A CPU coming online may be a better owner than the one currently
-	 * programmed.
+	 * programmed. If the hardware does not acknowledge it, the current
+	 * owner keeps the interrupt: a valid outcome, already reported.
 	 */
-	return dpti_update_owner(cpu);
+	ret =3D dpti_update_owner(cpu);
+	if (ret && dpti_pkg_of_cpu_nocheck(cpu)->owner < nr_cpu_ids)
+		return 0;
+
+	return ret;
 }
=20
 static void dpti_offline(unsigned int cpu)
@@ -841,6 +868,7 @@ static void dpti_offline(unsigned int cpu)
 			     cpu, new_cpu);
=20
 		new_cpu =3D nr_cpu_ids;
+		new_rank =3D DPTI_RANK_NONE;
 	}
=20
 	/*
@@ -850,6 +878,7 @@ static void dpti_offline(unsigned int cpu)
 	dpti_config_this_cpu(false);
=20
 	dpti_pkgs[pkg_id].owner =3D new_cpu;
+	dpti_warn_if_isolated(new_cpu, new_rank);
 }
=20
 /*
