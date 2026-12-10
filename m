Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903886;
	b=Kz+A2EEbOHx8Skn7Ny69YO5A2uvwswVOJjdlBBnK+dsVwITiBtWC1Zj3qa3C8rLhRPAF
	 C1+AFSqj7NpRkOR0xgTVNCYk5oDSVO0cEk74zR9uBcgKMC2uuKObtIDmk8bfsl2TIECal
	 b9IPUcdzLX0NLPODc37XYmczULy/3dJ8tF0cgUuF3WhY1fO7M0ux1WTSxAZJJr/NUoXFR
	 CNpdwTRcxx7SvkLSzLd3ULP452JD/kW7P7TRPttM51W4tgf1ABCnZaT01f6M6hsp2qTC6
	 bBhSocHNSRUP2CRPK+N62jiO6O2LTolSUGQgHoRbcyPMGxNQSWkrar4hPi6o57BOwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903886;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=MH9YfrQiHjqBf7b2fwCmUVJJpceRSv/kiGeUt7gX5jg=;
	b=slV0aKdxPYU8DIWzfde5/77awNd1fkaokouK/fmY9/Th2tW4tIc3fRecQqO82WX/JMAH
	 7E1Xos8GrrdyQMJi2TqDAUw5bY4U6LM1ZjX6OJrQ4bswbEcnwc3XpEdN2Vtl60USLD5EC
	 9B7bj5n6Ik+0qODoYnC5bGtbEN9Kqsmz3wXxFPHqVA1k8wC3eFUyZnlta3J5JE4CEBL5z
	 O9uNV/KfPUjMPI2AJHGooGXOk72XwQEBOT+cgo1Y5vX9lMybTc+BhDRI3A01g58w+knf5
	 IMY3Rg7e8owcSTkl+z2pFMSawnW5taHHg9oAYI54Co1Y/WDLmQ8L8nyMfpE5IPjJziQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0qMHqM0N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frFkYoAp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6706F606A699;
	Thu, 10 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6706F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0qMHqM0N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frFkYoAp
Date: Thu, 10 Dec 2026 11:58:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903883;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MH9YfrQiHjqBf7b2fwCmUVJJpceRSv/kiGeUt7gX5jg=;
	b=0qMHqM0NNNS2us7RThc/A28QSDtZ59kH7QWHck4HpGMAxFM12yz9ym9ztDX236FwIGNqU+
	cPW6KtqcdoanjYOClkhr1zvMZletnAZ0IoSB1d1XJ2trxQ5RObalGMelAeLXZWZMa2ZAzw
	7z0tUyUX3kxOg6bfz3eDhOP/lfIafaWyPG0CBhFKbPP5ztuUlMisESGvotTrC+5p6l9+Yv
	Jyg8+5L9Ae3OIcXP8hZcWa4Xf5uEoJwgJTLBgLVqTJ9py2dUc0M2sVbwK2RD8SE3CSjTVK
	hcaZPv5Vxa3EXGUC1I1C5SLVs0IZdDvJGR2MnPXIphyc2LWOPzufNBaks1hZxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903883;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MH9YfrQiHjqBf7b2fwCmUVJJpceRSv/kiGeUt7gX5jg=;
	b=frFkYoAp9Wv7oL+vyw7cZwvEUJ4bz2yt00+ZN8tJnBBGX9VcfSxZ0xo69WTHU3vrfULMT3
	VtyDCdqSFXRHyUCQ==
From: "thermal-bot for Lee Jones" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: hfi: Guard against
 uninitialised hfi_instance on allocation failure
Cc: stable@vger.kernel.org, Lee Jones <lee@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261208134006.225299-2-lee@kernel.org>
References: <20261208134006.225299-2-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388172.2286038.12839419988507028084.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8a578fc474fc74d3934a67ecbaaf81e22b2554f4
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8a578fc474fc74d3934a67ecbaaf81e22b2554f4
Author:        Lee Jones <lee@kernel.org>
AuthorDate:    Tue, 08 Dec 2026 13:39:02=20
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Tue, 08 Dec 2026 21:25:28 +01:00

thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation f=
ailure

intel_hfi_online() links per-CPU hfi_cpu_info to the package's
hfi_instance before allocating hw_table and local_table, and fails to
clear hfi_instance->hw_table after free_pages_exact() when local_table
allocation fails.  Because the thermal LVT is still unmasked,
intel_hfi_process_event() and hfi_syscore_resume() can then dereference
NULL or freed pointers or operate on uninitialised locks.

Keep info->hfi_instance linked so a DPTI handler CPU can still service
events if a sibling CPU later succeeds in initialising the package
instance, initialise the work item and spinlocks before publishing
hfi_instance->hdr with smp_store_release(), clear hfi_instance->hw_table
after freeing it on error, and check hfi_instance->hdr in
intel_hfi_process_event() and hfi_syscore_resume().

Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
Closes: https://sashiko.dev/#/bug/linux-02550489-11c2-419c-9a5f-9dfad590b556
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208134006.225299-2-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/intel_hfi.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_=
hfi.c
index c15484c..c0c63ff 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -271,8 +271,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_v=
al)
 	 * when receiving an HFI event.
 	 */
 	hfi_instance =3D info->hfi_instance;
-	if (unlikely(!hfi_instance)) {
-		pr_debug("Received event on CPU %d but instance was null", cpu);
+	/* Pairs with smp_store_release() in init_hfi_instance(). */
+	if (unlikely(!hfi_instance || !smp_load_acquire(&hfi_instance->hdr))) {
+		pr_debug("Received event on CPU %d but instance was not ready", cpu);
 		return;
 	}
=20
@@ -344,12 +345,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *inf=
o)
  */
 static void init_hfi_instance(struct hfi_instance *hfi_instance)
 {
+	void *hdr;
+
 	/* The HFI header is below the time-stamp. */
-	hfi_instance->hdr =3D hfi_instance->local_table +
-			    sizeof(*hfi_instance->timestamp);
+	hdr =3D hfi_instance->local_table + sizeof(*hfi_instance->timestamp);
=20
 	/* The HFI data starts below the header. */
-	hfi_instance->data =3D hfi_instance->hdr + hfi_features.hdr_size;
+	hfi_instance->data =3D hdr + hfi_features.hdr_size;
+
+	/* Publish hdr last; pairs with smp_load_acquire() in intel_hfi_process_eve=
nt(). */
+	smp_store_release(&hfi_instance->hdr, hdr);
 }
=20
 /* Caller must hold hfi_instance_lock. */
@@ -470,12 +475,12 @@ void intel_hfi_online(unsigned int cpu)
 	if (!hfi_instance->local_table)
 		goto free_hw_table;
=20
-	init_hfi_instance(hfi_instance);
-
 	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
 	raw_spin_lock_init(&hfi_instance->table_lock);
 	raw_spin_lock_init(&hfi_instance->event_lock);
=20
+	init_hfi_instance(hfi_instance);
+
 enable:
 	cpumask_set_cpu(cpu, hfi_instance->cpus);
=20
@@ -495,6 +500,7 @@ unlock:
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table =3D NULL;
 	goto unlock;
 }
=20
@@ -601,7 +607,7 @@ static void hfi_syscore_resume(void *data)
 	struct hfi_instance *hfi_instance =3D info->hfi_instance;
=20
 	/* No locking needed. There is no concurrency with CPU online. */
-	if (hfi_clients_nr > 0)
+	if (hfi_clients_nr > 0 && hfi_instance && hfi_instance->hdr)
 		hfi_enable_instance(hfi_instance);
 }
=20
