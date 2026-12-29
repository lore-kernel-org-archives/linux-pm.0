Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507887;
	b=iL3wH/mSTNZK8rrd4gMCg8SsbZfeiPznTHC11S3UDC3jRHpvOBDMal4N+vV5Fbm2iiF3
	 2aepvE9wd+ouftG5cz3s3Z5/VO1vMjmlHOSvPHxQiH7e/yC4pUdg0X3pOL0DzKDxMCs5T
	 ZKDqpWmVrGHAMXKkbsndBiipZ3/aGhVeXxhk3SxNItmGMvvko+ZFIie3bRjhIQqZrIRi8
	 3964bv3GBS0TiWet9dJsHDRKYJjMbPOkkm01nmlfJrYf3phiakYvOpkNVdbRK+78H6D7J
	 ThZ2tOTIK2fIRbABuZ4rEaDwQk7cE/z92LmpCIwK0FoBpGwXseqp8PcN3oas6b4cPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=;
	b=q13aai+/5ph1lJmzFz8UBZDIW3mWHcPWofkOoGxUMzx7AUujgDNBtryBSFRIhkcjw5DW
	 /m1Xz4AlaF34iv/t8NRJSFEYxkgHE0WFwpZ1k8hHs+OG8KtOk7zlg/pj15J2sr78jhyt2
	 BQHBfpcyEo5LHSEZFvaatoVhCBabQrVr6ylq1+uDPc5GtqQl1rIHX9yvJNsob1i5sbGBw
	 lUGNjUCPjpv2nfi45brTmMCA5h8UOOlRxi25yYYdytZrjZF+bBqvwZP/Gk4UZd2j71U6g
	 cFoc3TUneT2IbsJ2fIGwxBvESwMzCuEGRHWSzksyYSVzDvT1CMqwlNJggknz+e0UmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2xyqDiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6F9606A69A;
	Tue, 29 Dec 2026 01:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2xyqDiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3257E1F008B5;
	Tue, 29 Dec 2026 01:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507887;
	bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2xyqDiHVbQAUp2FMugeUfjdQeHQeG27GLrhzQMZeE3UojWgWhHCeVeUYXdEvS1Ed
	 FlustK9f5fMXUCnA5KrW+7G7KHePrB9hTQiaNz0wRSoHJQgkMWR00Cf/AeF39UYDB9
	 8+ugmzxYfwCuJ6tOLJcyoWk5gFgizlmKVmOhAbgaMeuUQr/9go8LX7le7MhPgZrFhY
	 F2dX6DANTjwZAMQgaPQdtOyowOrbv/szJvV6dXiT6MXrgD1zPxatJVcoV8HVVJruXk
	 xdBFMgw+hZ0d9kxL00b6YUVgLzXRxgbuoaNVJeTxwMYX0rP41iUdIOx+HBizNUVHC1
	 M+Is1gLhnBcBg==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 19/19] mm/vmstat: Avoid redundant per-CPU stat_threshold writes in refresh_zone_stat_thresholds()
Date: Mon, 28 Dec 2026 20:30:19 -0500
Message-ID: <20261229013019.4014719-20-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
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

Every CPU online and offline step refreshes vmstat thresholds by first
zeroing every online CPU's per-node threshold across all nodes and then
unconditionally rewriting every zone and node threshold inside the zone
loop.

In practice, the threshold only changes when the online CPU count
crosses a power of two, and on large normal zones (>= 16 GB) it stays
clamped at 125 once 64 or more CPUs are online. Rewriting it every time
needlessly dirties remote per-CPU cachelines with the same value and
briefly exposes a zero threshold on live CPUs.

Compute each node's threshold across its populated zones first, update
per-node thresholds once outside the zone loop, and write a CPU's
threshold only when it actually changes (using READ_ONCE/WRITE_ONCE
against concurrent kswapd updates).

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   3.36 s ->  2.96 s (-12.0%)
  Online:    1.97 s ->  1.84 s (-6.7%)
  Total:     5.33 s ->  4.80 s (-10.0%)
  refresh_zone_stat_thresholds() (cpu479 offline / online):
    1,312.7 us -> 80.2 us (-93.9%) / 1,456.2 us -> 87.5 us (-94.0%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   2.57 s ->  2.48 s (-3.7%)
  Online:    1.24 s ->  1.23 s (-0.5%)
  Total:     3.81 s ->  3.71 s (-2.6%)
  refresh_zone_stat_thresholds() (cpu511 offline / online):
    56.9 us -> 26.1 us (-54.1%) / 38.9 us -> 28.6 us (-26.5%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/vmstat.c | 62 ++++++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 29 deletions(-)

diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..668c6f6a6937 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -280,41 +280,45 @@ void refresh_zone_stat_thresholds(void)
 	int cpu;
 	int threshold;
 
-	/* Zero current pgdat thresholds */
 	for_each_online_pgdat(pgdat) {
-		for_each_online_cpu(cpu) {
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold = 0;
-		}
-	}
+		int pgdat_threshold = 0;
 
-	for_each_populated_zone(zone) {
-		struct pglist_data *pgdat = zone->zone_pgdat;
-		unsigned long max_drift, tolerate_drift;
+		for (int z = 0; z < MAX_NR_ZONES; z++) {
+			unsigned long max_drift, tolerate_drift;
 
-		threshold = calculate_normal_threshold(zone);
+			zone = &pgdat->node_zones[z];
+			if (!populated_zone(zone))
+				continue;
 
-		for_each_online_cpu(cpu) {
-			int pgdat_threshold;
+			threshold = calculate_normal_threshold(zone);
+			/* Base nodestat threshold on the largest populated zone. */
+			pgdat_threshold = max(threshold, pgdat_threshold);
 
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			for_each_online_cpu(cpu) {
+				s8 *pz = &per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold;
 
-			/* Base nodestat threshold on the largest populated zone. */
-			pgdat_threshold = per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold
-				= max(threshold, pgdat_threshold);
+				if (READ_ONCE(*pz) != threshold)
+					WRITE_ONCE(*pz, threshold);
+			}
+
+			/*
+			 * Only set percpu_drift_mark if there is a danger that
+			 * NR_FREE_PAGES reports the low watermark is ok when in fact
+			 * the min watermark could be breached by an allocation
+			 */
+			tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
+			max_drift = num_online_cpus() * threshold;
+			if (max_drift > tolerate_drift)
+				zone->percpu_drift_mark = high_wmark_pages(zone) +
+						max_drift;
 		}
 
-		/*
-		 * Only set percpu_drift_mark if there is a danger that
-		 * NR_FREE_PAGES reports the low watermark is ok when in fact
-		 * the min watermark could be breached by an allocation
-		 */
-		tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
-		max_drift = num_online_cpus() * threshold;
-		if (max_drift > tolerate_drift)
-			zone->percpu_drift_mark = high_wmark_pages(zone) +
-					max_drift;
+		for_each_online_cpu(cpu) {
+			s8 *pn = &per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
+
+			if (READ_ONCE(*pn) != pgdat_threshold)
+				WRITE_ONCE(*pn, pgdat_threshold);
+		}
 	}
 }
 
@@ -333,8 +337,8 @@ void set_pgdat_percpu_threshold(pg_data_t *pgdat,
 
 		threshold = (*calculate_pressure)(zone);
 		for_each_online_cpu(cpu)
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			WRITE_ONCE(per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold,
+				   threshold);
 	}
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

