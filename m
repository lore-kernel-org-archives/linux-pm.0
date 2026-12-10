Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918524;
	b=2/xN7BPYoyScqWRe0NOMwqY8xTJ0skcVKbkeg2xPNX5fNjm1zrQYkfYiuugnYfKZ/uRR
	 g2/VRNDOWOnt+F8vQirm2s/FCvQZMUELJuLC5dEwwbMbbMplSpkaOa9g9G9B/ZaktD5Jh
	 rAPTeQsJmfpjB6g1HX5HOALQLjq54zqAQPpMhqCjNvpH6BLwKX0USrTxhVR9el1I985WM
	 eGQhUNoHl3froSdxHhiyp8nWi3xRuDCiek/l8Ow99jK2xEojMxdu1onAs9E+aYvieOI8l
	 rmOHM0AYPifiAeQ8UFfoCUUVpAZHXlpd2taOW84F2IfSK7F6zBZj74C9nNQ7pdC873A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918524;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rrkc8zePDptOp26EwpL5UK2kVGAj39S3OHgNKEJSyX4=;
	b=ZoqqyDxGFORXAFnqiY93ltUVwtTJBWQr4pmXcOxAjbHD3EXlPRuScNFqZFUrJOY1tZjI
	 l/g2gXVCDuhmW7i5HcJC35zoKbtXz7ZDECOLXLTuQZ0kcC+0keIwN17iMDdBR1irF7mMG
	 WAzkLKvl+Afd6wQHKrKC5CNjKcUBWNZgQ/nXU/D6rzCF/h3mBne6dMRmw02eG8tUyQsP9
	 vJtwjiOwlzNEbirzFTmUhxvGKAnwjt+QN7a2NZF9HbuE2iWAJnxhcld0fV5M2gu+QTGWY
	 5182A8BD6PARHVlZdCqpaalunLkSQixmgqvOSXnL4SaBkakadkCHcMcfNVngLlZslQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ONSorajq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vGtJJBIX;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C169C606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C169C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ONSorajq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vGtJJBIX
Date: Thu, 10 Dec 2026 16:02:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918522;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rrkc8zePDptOp26EwpL5UK2kVGAj39S3OHgNKEJSyX4=;
	b=ONSorajqaWhZ+wRbcetcJjgPqiw7y/8+wcoW2heMf2NVVtOc772y8sgg+MRoMqYHzdaz69
	BpeG2kvRWgRhuMW+JQuOnt0vElYccxyR5dfItojIz4NGiVqREAnIF5UI+7GOB5FWpGZ18t
	GDPFkiTibRA6jNEiGAfPIZKNTX4BSVSIMsrJaiHV5u+wu9Hw1cnSG4MSzBL8QPtqqA0qG/
	WDCjpQpIDDdP/8UskFaxCX22dKBzl2no1R43MnEFG/FweeDW7AD6vxwDAipGIlB4fET+rX
	DRABrVelg2NUSOvZiRNZNDcGnLIzRRm1L8fj39MhXdUDq0y9EElmfgurcYGgOg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918522;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rrkc8zePDptOp26EwpL5UK2kVGAj39S3OHgNKEJSyX4=;
	b=vGtJJBIXgS1oCWsPg0nTWBeIO94zfXZBU48+ji1pXyBMvP4KnrlEUJlqoAFldv/vtYXNqU
	z5lIXliM2pNHqiBQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: Prefix log messages via
 pr_fmt()
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-2-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-2-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691852013.3153827.4513445548002427129.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     096eb549c9a35cad1f54bd20ad576e22a1839b93
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//096eb549c9a35cad1f54bd20ad576e22a1839b93
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:29 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: Prefix log messages via pr_fmt()

therm_throt.c emits several log messages, but no pr_fmt() is defined, so
dmesg carries no subsystem hint about which file produced a given line.

Define pr_fmt() to prepend KBUILD_MODNAME, matching thermal_core.c and
most Intel-thermal neighbors (intel_powerclamp, x86_pkg_temp_thermal,
intel_soc_dts_thermal, etc.).

While at it, drop the trailing periods from the two DPTI messages that
have them. No other message in this file uses one.

No functional change intended beyond the log message text.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-2-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index 1ed604b..afbccd3 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -14,6 +14,9 @@
  * Credits: Adapted from Zwane Mwaikambo's original code in mce_intel.c.
  *          Inspired by Ross Biro's and Al Borchers' counter code.
  */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
 #include <linux/syscore_ops.h>
 #include <linux/interrupt.h>
 #include <linux/notifier.h>
@@ -717,7 +720,7 @@ static void disable_directed_thermal_pkg_intr(unsigned in=
t cpu)
 		smp_call_function_single(new_cpu, config_directed_thermal_pkg_intr,
 					 &enable, true);
=20
-		pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to C=
PU%u; reverting to broadcast.\n",
+		pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to C=
PU%u; reverting to broadcast\n",
 			     cpu, new_cpu);
=20
 		new_cpu =3D nr_cpu_ids;
@@ -825,7 +828,7 @@ static int thermal_throttle_online(unsigned int cpu)
 	intel_hfi_online(cpu);
=20
 	if (enable_directed_thermal_pkg_intr(cpu)) {
-		pr_info_once("Failed to direct package thermal interrupts. All CPUs will r=
eceive it.\n");
+		pr_info_once("Failed to direct package thermal interrupts. All CPUs will r=
eceive it\n");
 		cleanup_directed_pkg_thermal_intr();
 	}
=20
