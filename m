Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737223;
	b=FhDxEU6hzLI2+hHdyTm6rzn6nVFTQ1GWQ0SQ/rEy7Y/351LtnPkjyLz+dFCgQhA1DuAK
	 B5mInYtrbx5Vk4GG2H4GxgD4m5yRT00p2TEYH9oe+dsmStSglM9WCgRFkSqikO5N4Pbxi
	 EvasESmlyhOlk+u0JuxtHwW8lUh2yxib33lYGJryt5KATPdjRrVS04wxXYlNq0xSJpVsS
	 6MLOXqtyz5BPgLtunGJVJCvUFmWxQQPou3STctI270HIkzaSaH95EHHDQm5UyvDgF4uZf
	 1hhBGTQjnZI74eeDYu/awjf2/j4bpzFaGL+1PNcZVwSRsSdMao4Dk6wrVG+ecaTYtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nWlWdXBlm5ExxzI9I6bIebevpqCPJzZ3/nLzNm6YJYw=;
	b=cHQJKcaGI9tTxNNNt7Zq6dJi5AEa0wvOlXV6HBQI52OaGO03a6QnDl7Sw4dT76FCvzST
	 RVzxUfjwEgZCjHR0GpH3GE0he4qNz+jQ+ZmytFuMqB1BE+Crxcu5CZaTDCJq95w2brkB8
	 Cig4f6WH7e8URw6tJ/AJhEYZEz1N6oB91qxeqH/tDTU9chk2bFKrslTEOMn8QWss3c34R
	 SLc5xyzNCasgoSSA/lqbdzO8jz0XJl/1HqegO9f0ahECaXAIYJ1egakH88xeh4/cg7WKD
	 XM4pg45PmSFhyol179DcqoKM3HeBNalVnExTto3zIVYpCxkMOwj0lcdnExSbAJ+NTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVfQEgrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D57B606A31D;
	Tue,  8 Dec 2026 13:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVfQEgrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67D81F00A1B;
	Tue,  8 Dec 2026 13:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737222;
	bh=nWlWdXBlm5ExxzI9I6bIebevpqCPJzZ3/nLzNm6YJYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVfQEgrAdnbHCmmrrooReIUa3WlVKcRKncvQivRAb6MiPSybm2czoVnB035hDOIzl
	 Q41vnwi8xS+jCugQOy5MxWAMQHEVHtiN1kiiMIP4vNqDBVrN7kb5UzeBDghnOkRapA
	 sU3KWTM8h9i61zPkYiSiZVxTpLEA6P9due3kT6BtE4wy4S8zTNQBukGDKd6Bwx5B4E
	 jdBCUWuq1/ObP882+Yb3rIUADUTldEJutekBk63vON2otO2NlKyRV0pqblL2nZPbb8
	 I6gl79yjpm2tNUjEz6qm4x49etqBNeKqn2UnIcQoFe5XHqRCTfUjZC+imlpNZW/6oI
	 PDj6cnHuzjj+g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jez Ng <jez@sfcompute.com>,
	Aubrey Li <aubrey.li@linux.intel.com>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Len Brown <len.brown@intel.com>,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/7] thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
Date: Tue,  8 Dec 2026 13:39:02 +0000
Message-ID: <20261208134006.225299-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208134006.225299-1-lee@kernel.org>
References: <20261208134006.225299-1-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
---

v1 => v2:
 - Rebase onto thermal/linux-next on top of commit e1b6fcb8ddf1
 - Keep info->hfi_instance linked so a DPTI handler CPU can recover if a sibling CPU later initialises the package instance
 - Initialise work and raw spinlocks before init_hfi_instance() and publish hfi_instance->hdr via smp_store_release()/smp_load_acquire()
 - Clear hfi_instance->hw_table after free_pages_exact() on local_table allocation failure and guard hfi_syscore_resume()

 drivers/thermal/intel/intel_hfi.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
index 19355679c1df..ddecb2901ac3 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -272,8 +272,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_val)
 	 * when receiving an HFI event.
 	 */
 	hfi_instance = info->hfi_instance;
-	if (unlikely(!hfi_instance)) {
-		pr_debug("Received event on CPU %d but instance was null", cpu);
+	/* Pairs with smp_store_release() in init_hfi_instance(). */
+	if (unlikely(!hfi_instance || !smp_load_acquire(&hfi_instance->hdr))) {
+		pr_debug("Received event on CPU %d but instance was not ready", cpu);
 		return;
 	}
 
@@ -345,12 +346,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *info)
  */
 static void init_hfi_instance(struct hfi_instance *hfi_instance)
 {
+	void *hdr;
+
 	/* The HFI header is below the time-stamp. */
-	hfi_instance->hdr = hfi_instance->local_table +
-			    sizeof(*hfi_instance->timestamp);
+	hdr = hfi_instance->local_table + sizeof(*hfi_instance->timestamp);
 
 	/* The HFI data starts below the header. */
-	hfi_instance->data = hfi_instance->hdr + hfi_features.hdr_size;
+	hfi_instance->data = hdr + hfi_features.hdr_size;
+
+	/* Publish hdr last; pairs with smp_load_acquire() in intel_hfi_process_event(). */
+	smp_store_release(&hfi_instance->hdr, hdr);
 }
 
 /* Caller must hold hfi_instance_lock. */
@@ -484,12 +489,12 @@ void intel_hfi_online(unsigned int cpu)
 	if (!hfi_instance->local_table)
 		goto free_hw_table;
 
-	init_hfi_instance(hfi_instance);
-
 	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
 	raw_spin_lock_init(&hfi_instance->table_lock);
 	raw_spin_lock_init(&hfi_instance->event_lock);
 
+	init_hfi_instance(hfi_instance);
+
 enable:
 	cpumask_set_cpu(cpu, hfi_instance->cpus);
 
@@ -510,6 +515,7 @@ void intel_hfi_online(unsigned int cpu)
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table = NULL;
 	goto unlock;
 }
 
@@ -621,7 +627,7 @@ static void hfi_syscore_resume(void *data)
 	struct hfi_instance *hfi_instance = info->hfi_instance;
 
 	/* No locking needed. There is no concurrency with CPU online. */
-	if (hfi_clients_nr > 0)
+	if (hfi_clients_nr > 0 && hfi_instance && hfi_instance->hdr)
 		hfi_enable_instance(hfi_instance);
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

