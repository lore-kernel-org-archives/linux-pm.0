Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507877;
	b=VqtKbhXLcyZDQpGa5uwa4O09sfBKLNCHlIbWwF2oR2ruF2fj1DZrMUDFR3UiX+sxAUmA
	 YhX1g53UXy4SsDk+DIkF4jPszVey6E+tY9NRIVVQ7y8PUnebKqCdlT+Sl1obXqW0Ki2Ni
	 gyKLTSRp6A5wo69Y8d+wn/TsW24ukNIPI6VHIbtN6fuCZzuBVQhi8iCj3TGD5B5uqSo0r
	 MxZXT/t2iMhUYEPI/upkGl+xh5Dge9XtMNqWm4MrTFJg/a5JCcsGpTGl64vmbnSveZzT6
	 NSn8j1wyJkTDk5gqBnEpyWNTaHsj3O9QeI8+eket8AMpgn3GlCLj+5m3GENR17L2QxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QNZDMr3AlWfLhYYwZ+d4G9PNdYYtbwwE8od/w/vWq/Q=;
	b=inPOpISv3u2nPLr7xbMP6/RIsPcAggbHlZ0j39S+S6kjoX7B8pOyVxA+2d70RujS4Fyu
	 ftI3JlL3oAaOHvRVxjRLB46omFRzPTen3rLEp83ibDjcVC6Y/WLU6ne5FOD/Che3IyxV/
	 aS6Qdo/m0qNprZ1cMl6O3H4iZjJYTHcAV/mm/0LcJtvzpriKXN6jVIquMvkjW+vjX4sQM
	 7XgbySmYNj1LqUwc00Rc9rfslyuxZmSIwk47+Vae4ORF89DLNs8R/jy5pUuUQZB79yGdN
	 S7Jnh3VjIGHTK9jT2DGtM9Sh5xh+NstX0Y10DRkS89Z4q0mLPoZPLbOYEfVbGEq+RYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR140sNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D4F606A68A;
	Tue, 29 Dec 2026 01:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR140sNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FABB1F000DA;
	Tue, 29 Dec 2026 01:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507877;
	bh=QNZDMr3AlWfLhYYwZ+d4G9PNdYYtbwwE8od/w/vWq/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FR140sNiEtLKoBOJuYKwQNcLf3u/pzpoMPVxB+LUMLhc0oQz9t0KCzyiOkrBXb4l+
	 pSBh/jOH8BgGd9KbIYTM+CWRfyMocB3Am4SmYJNREUtmnQuUYATWYr6aa5unZXQriL
	 zDe26PZ1D2HfsP64eMCyQvli4POs4Ev6h4g57ofrk8Lca00N98/MlMuqiuzgCsIUu4
	 er8SBb9tlATbEZ46AGzFkEcCrZFObBPi2SUeoXjAnrfZgfw2raY8hOC4Kw+J9rPKf8
	 HOuJHo7kFUk1ooJzadYMJ+lZzgzvTD91ZrvzmgQP8TKf1Wp0p3cISJBQuGWK9VzFao
	 tLuBDRoc+x89Q==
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
Subject: [PATCH v3 16/19] sched/topology: Avoid redundant O(N^3) group capacity walks and unused allocations in build_sched_domains()
Date: Mon, 28 Dec 2026 20:30:16 -0500
Message-ID: <20261229013019.4014719-17-tatashin@kernel.org>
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

During sequential CPU hotplug on large systems, build_sched_domains()
runs on every offline and online step and hits two scaling bottlenecks:

1. Groups on non-overlapping levels share a single circular ring, and
   groups with identical spans on overlapping NUMA levels share a
   sched_group_capacity. Even so, group capacity initialization walks
   the whole ring for every CPU and recomputes group weights, core
   counts, and balance masks over and over (O(N^3) bitmap work per
   hotplug step).

2. Domain setup allocates a sched_group, sched_group_capacity, and
   sched_domain_shared up front for every CPU at every topology level,
   even though only the first CPU of each child domain or shared LLC
   uses one. Everything else is immediately freed unused.

Skip already-initialized groups and reuse shared capacities. On
overlapping NUMA levels without asymmetric packing, cache group weights
and core counts in a temporary, lazily allocated build-time array
instead of enlarging sched_group_capacity on runtime hot paths, using
kvcalloc() to avoid high-order allocations and keying entries by the
capacity pointer to prevent ID aliasing across NUMA levels. Allocate the
group, capacity, and shared-domain structures lazily on demand, aligning
the capacity and shared-domain allocations to SMP_CACHE_BYTES so
distinct LLCs or groups do not share a cacheline and introduce false
sharing.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   8.87 s ->  4.90 s (-44.7%)
  Online:    7.64 s ->  3.83 s (-49.9%)
  Total:    16.51 s ->  8.73 s (-47.1%)
  build_sched_domains() (cpu479 offline / online):
    34.72 ms -> 11.69 ms (-66.3%) / 34.89 ms -> 11.78 ms (-66.2%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   4.63 s ->  3.50 s (-24.3%)
  Online:    3.15 s ->  2.12 s (-32.8%)
  Total:     7.78 s ->  5.62 s (-27.8%)
  build_sched_domains() (cpu511 offline / online):
    10.08 ms -> 5.06 ms (-49.8%) / 11.12 ms -> 5.74 ms (-48.4%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # boot
---
 kernel/sched/topology.c | 274 +++++++++++++++++++++++++++-------------
 1 file changed, 188 insertions(+), 86 deletions(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 6b9f8292f641..016b061848d3 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -1206,6 +1206,33 @@ int group_balance_cpu(struct sched_group *sg)
  */
 
 
+/* Find the group_balance_cpu() */
+static int find_group_balance_cpu(struct sched_domain *sd, struct sched_group *sg)
+{
+	const struct cpumask *sg_span = sched_group_span(sg);
+	struct sd_data *sdd = sd->private;
+	struct sched_domain *sibling;
+	int i;
+
+	for_each_cpu(i, sg_span) {
+		sibling = *per_cpu_ptr(sdd->sd, i);
+
+		/*
+		 * Can happen in the asymmetric case, where these siblings are
+		 * unused. The mask will not be empty because those CPUs that
+		 * do have the top domain _should_ span the domain.
+		 */
+		if (!sibling->child)
+			continue;
+
+		/* If we would not end up here, we can't continue from here */
+		if (cpumask_equal(sg_span, sched_domain_span(sibling->child)))
+			return i;
+	}
+
+	return nr_cpu_ids;
+}
+
 /*
  * Build the balance mask; it contains only those CPUs that can arrive at this
  * group and should be considered to continue balancing.
@@ -1215,17 +1242,19 @@ int group_balance_cpu(struct sched_group *sg)
  * can fully construct this using the sched_domain bits (which are already
  * complete).
  */
-static void
-build_balance_mask(struct sched_domain *sd, struct sched_group *sg, struct cpumask *mask)
+static void build_balance_mask(int first_cpu,
+			       struct sched_domain *sd,
+			       struct sched_group *sg,
+			       struct cpumask *mask)
 {
 	const struct cpumask *sg_span = sched_group_span(sg);
 	struct sd_data *sdd = sd->private;
 	struct sched_domain *sibling;
-	int i;
+	int i = first_cpu;
 
 	cpumask_clear(mask);
 
-	for_each_cpu(i, sg_span) {
+	for_each_cpu_from(i, sg_span) {
 		sibling = *per_cpu_ptr(sdd->sd, i);
 
 		/*
@@ -1276,32 +1305,61 @@ build_group_from_child_sched_domain(struct sched_domain *sd, int cpu)
 	return sg;
 }
 
-static void init_overlap_sched_group(struct sched_domain *sd,
-				     struct sched_group *sg)
+static struct sched_group_capacity *alloc_sched_group_capacity(int cpu)
+{
+	struct sched_group_capacity *sgc;
+
+	sgc = kzalloc_node(ALIGN(sizeof(*sgc) + cpumask_size(),
+				 SMP_CACHE_BYTES),
+			   GFP_KERNEL, cpu_to_node(cpu));
+	if (sgc)
+		sgc->id = cpu;
+	return sgc;
+}
+
+static int init_overlap_sched_group(struct sched_domain *sd,
+				    struct sched_group *sg)
 {
 	struct cpumask *mask = sched_domains_tmpmask2;
 	struct sd_data *sdd = sd->private;
-	struct cpumask *sg_span;
+	struct cpumask *sg_span = sched_group_span(sg);
+	struct sched_group_capacity *sgc;
 	int cpu;
 
-	build_balance_mask(sd, sg, mask);
-	cpu = cpumask_first(mask);
+	cpu = find_group_balance_cpu(sd, sg);
+	if (WARN_ON_ONCE(cpu >= nr_cpu_ids))
+		return -ENOENT;
 
-	sg->sgc = *per_cpu_ptr(sdd->sgc, cpu);
-	if (atomic_inc_return(&sg->sgc->ref) == 1)
-		cpumask_copy(group_balance_mask(sg), mask);
-	else
-		WARN_ON_ONCE(!cpumask_equal(group_balance_mask(sg), mask));
+	sgc = *per_cpu_ptr(sdd->sgc, cpu);
+	if (sgc && atomic_read(&sgc->ref)) {
+		atomic_inc(&sgc->ref);
+		sg->sgc = sgc;
+		return 0;
+	}
+
+	if (!sgc) {
+		sgc = alloc_sched_group_capacity(cpu);
+		if (!sgc)
+			return -ENOMEM;
+		*per_cpu_ptr(sdd->sgc, cpu) = sgc;
+	}
+
+	build_balance_mask(cpu, sd, sg, mask);
+
+	sg->sgc = sgc;
+	atomic_set(&sgc->ref, 1);
+	cpumask_copy(group_balance_mask(sg), mask);
 
 	/*
 	 * Initialize sgc->capacity such that even if we mess up the
 	 * domains and no possible iteration will get us here, we won't
 	 * die on a /0 trap.
 	 */
-	sg_span = sched_group_span(sg);
-	sg->sgc->capacity = SCHED_CAPACITY_SCALE * cpumask_weight(sg_span);
-	sg->sgc->min_capacity = SCHED_CAPACITY_SCALE;
-	sg->sgc->max_capacity = SCHED_CAPACITY_SCALE;
+	sgc->capacity = SCHED_CAPACITY_SCALE * cpumask_weight(sg_span);
+	sgc->min_capacity = SCHED_CAPACITY_SCALE;
+	sgc->max_capacity = SCHED_CAPACITY_SCALE;
+
+	return 0;
 }
 
 static struct sched_domain *
@@ -1404,7 +1462,10 @@ build_overlap_sched_groups(struct sched_domain *sd, int cpu)
 		sg_span = sched_group_span(sg);
 		cpumask_or(covered, covered, sg_span);
 
-		init_overlap_sched_group(sibling, sg);
+		if (init_overlap_sched_group(sibling, sg)) {
+			kfree(sg);
+			goto fail;
+		}
 
 		if (!first)
 			first = sg;
@@ -1506,6 +1567,23 @@ static struct sched_group *get_group(int cpu, struct sd_data *sdd)
 		cpu = cpumask_first(sched_domain_span(child));
 
 	sg = *per_cpu_ptr(sdd->sg, cpu);
+	if (!sg) {
+		sg = kzalloc_node(sizeof(*sg) + cpumask_size(),
+				  GFP_KERNEL, cpu_to_node(cpu));
+		if (!sg)
+			return NULL;
+		sg->next = sg;
+		*per_cpu_ptr(sdd->sg, cpu) = sg;
+	}
+
+	if (!*per_cpu_ptr(sdd->sgc, cpu)) {
+		struct sched_group_capacity *sgc;
+
+		sgc = alloc_sched_group_capacity(cpu);
+		if (!sgc)
+			return NULL;
+		*per_cpu_ptr(sdd->sgc, cpu) = sgc;
+	}
 	sg->sgc = *per_cpu_ptr(sdd->sgc, cpu);
 
 	/* Increase refcounts for claim_allocations: */
@@ -1561,6 +1639,8 @@ build_sched_groups(struct sched_domain *sd, int cpu)
 			continue;
 
 		sg = get_group(i, sdd);
+		if (!sg)
+			return -ENOMEM;
 
 		cpumask_or(covered, covered, sched_group_span(sg));
 
@@ -1576,6 +1656,12 @@ build_sched_groups(struct sched_domain *sd, int cpu)
 	return 0;
 }
 
+struct sgc_size_cache {
+	struct sched_group_capacity *sgc;
+	unsigned int weight;
+	unsigned int cores;
+};
+
 /*
  * Initialize sched groups cpu_capacity.
  *
@@ -1586,7 +1672,8 @@ build_sched_groups(struct sched_domain *sd, int cpu)
  * group having more cpu_capacity will pickup more load compared to the
  * group having less cpu_capacity.
  */
-static void init_sched_groups_capacity(int cpu, struct sched_domain *sd)
+static void init_sched_groups_capacity(int cpu, struct sched_domain *sd,
+				       struct sgc_size_cache *cache)
 {
 	struct sched_group *sg = sd->groups;
 	struct cpumask *mask = sched_domains_tmpmask2;
@@ -1594,27 +1681,42 @@ static void init_sched_groups_capacity(int cpu, struct sched_domain *sd)
 	WARN_ON(!sg);
 
 	do {
-		int cpu, cores = 0, max_cpu = -1;
+		int i, cores = 0, max_cpu = -1;
+		int id = sg->sgc->id;
+
+		if (sg->group_weight)
+			goto next;
+
+		if (cache && cache[id].sgc == sg->sgc) {
+			sg->group_weight = cache[id].weight;
+			sg->cores = cache[id].cores;
+			goto next;
+		}
 
 		sg->group_weight = cpumask_weight(sched_group_span(sg));
 
 		cpumask_copy(mask, sched_group_span(sg));
-		for_each_cpu(cpu, mask) {
+		for_each_cpu(i, mask) {
 			cores++;
-			cpumask_andnot(mask, mask, cpu_smt_mask(cpu));
+			cpumask_andnot(mask, mask, cpu_smt_mask(i));
 		}
 		sg->cores = cores;
 
-		if (!(sd->flags & SD_ASYM_PACKING))
-			goto next;
+		if (sd->flags & SD_ASYM_PACKING) {
+			for_each_cpu(i, sched_group_span(sg)) {
+				if (max_cpu < 0)
+					max_cpu = i;
+				else if (sched_asym_prefer(i, max_cpu))
+					max_cpu = i;
+			}
+			sg->asym_prefer_cpu = max_cpu;
+		}
 
-		for_each_cpu(cpu, sched_group_span(sg)) {
-			if (max_cpu < 0)
-				max_cpu = cpu;
-			else if (sched_asym_prefer(cpu, max_cpu))
-				max_cpu = cpu;
+		if (cache) {
+			cache[id].sgc = sg->sgc;
+			cache[id].weight = sg->group_weight;
+			cache[id].cores = sg->cores;
 		}
-		sg->asym_prefer_cpu = max_cpu;
 
 next:
 		sg = sg->next;
@@ -1888,7 +1990,8 @@ static void claim_allocations(int cpu, struct s_data *d)
 {
 	struct sched_domain *sd;
 
-	if (atomic_read(&(*per_cpu_ptr(d->sds, cpu))->ref))
+	if (*per_cpu_ptr(d->sds, cpu) &&
+	    atomic_read(&(*per_cpu_ptr(d->sds, cpu))->ref))
 		*per_cpu_ptr(d->sds, cpu) = NULL;
 
 	for (sd = *per_cpu_ptr(d->sd, cpu); sd; sd = sd->parent) {
@@ -1897,10 +2000,12 @@ static void claim_allocations(int cpu, struct s_data *d)
 		WARN_ON_ONCE(*per_cpu_ptr(sdd->sd, cpu) != sd);
 		*per_cpu_ptr(sdd->sd, cpu) = NULL;
 
-		if (atomic_read(&(*per_cpu_ptr(sdd->sg, cpu))->ref))
+		if (*per_cpu_ptr(sdd->sg, cpu) &&
+		    atomic_read(&(*per_cpu_ptr(sdd->sg, cpu))->ref))
 			*per_cpu_ptr(sdd->sg, cpu) = NULL;
 
-		if (atomic_read(&(*per_cpu_ptr(sdd->sgc, cpu))->ref))
+		if (*per_cpu_ptr(sdd->sgc, cpu) &&
+		    atomic_read(&(*per_cpu_ptr(sdd->sgc, cpu))->ref))
 			*per_cpu_ptr(sdd->sgc, cpu) = NULL;
 	}
 }
@@ -2694,8 +2799,6 @@ static int __sdt_alloc(const struct cpumask *cpu_map)
 
 		for_each_cpu(j, cpu_map) {
 			struct sched_domain *sd;
-			struct sched_group *sg;
-			struct sched_group_capacity *sgc;
 
 			sd = kzalloc_node(sizeof(struct sched_domain) + cpumask_size(),
 					GFP_KERNEL, cpu_to_node(j));
@@ -2703,24 +2806,6 @@ static int __sdt_alloc(const struct cpumask *cpu_map)
 				return -ENOMEM;
 
 			*per_cpu_ptr(sdd->sd, j) = sd;
-
-			sg = kzalloc_node(sizeof(struct sched_group) + cpumask_size(),
-					GFP_KERNEL, cpu_to_node(j));
-			if (!sg)
-				return -ENOMEM;
-
-			sg->next = sg;
-
-			*per_cpu_ptr(sdd->sg, j) = sg;
-
-			sgc = kzalloc_node(sizeof(struct sched_group_capacity) + cpumask_size(),
-					GFP_KERNEL, cpu_to_node(j));
-			if (!sgc)
-				return -ENOMEM;
-
-			sgc->id = j;
-
-			*per_cpu_ptr(sdd->sgc, j) = sgc;
 		}
 	}
 
@@ -2761,23 +2846,10 @@ static void __sdt_free(const struct cpumask *cpu_map)
 
 static int __sds_alloc(struct s_data *d, const struct cpumask *cpu_map)
 {
-	int j;
-
 	d->sds = alloc_percpu(struct sched_domain_shared *);
 	if (!d->sds)
 		return -ENOMEM;
 
-	for_each_cpu(j, cpu_map) {
-		struct sched_domain_shared *sds;
-
-		sds = kzalloc_node(sizeof(struct sched_domain_shared),
-				GFP_KERNEL, cpu_to_node(j));
-		if (!sds)
-			return -ENOMEM;
-
-		*per_cpu_ptr(d->sds, j) = sds;
-	}
-
 	return 0;
 }
 
@@ -2948,7 +3020,7 @@ static void adjust_numa_imbalance(struct sched_domain *sd_llc)
 	}
 }
 
-static void
+static int
 init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 {
 	struct sched_domain_shared *sds = NULL;
@@ -2970,6 +3042,13 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 	 */
 	for_each_cpu(cpu, sched_domain_span(sd)) {
 		sds = *per_cpu_ptr(d->sds, cpu);
+		if (!sds) {
+			sds = kzalloc_node(ALIGN(sizeof(*sds), SMP_CACHE_BYTES),
+					   GFP_KERNEL, cpu_to_node(cpu));
+			if (!sds)
+				return -ENOMEM;
+			*per_cpu_ptr(d->sds, cpu) = sds;
+		}
 
 		if (!sds->alloc_flags ||
 		    sd->span_weight == 1 ||
@@ -2994,6 +3073,8 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 	 */
 	atomic_set(&sd->shared->nr_busy_cpus, sd->span_weight);
 	atomic_inc(&sd->shared->ref);
+
+	return 0;
 }
 
 /*
@@ -3009,25 +3090,24 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
  * degenerate into a single-capacity group. The relevant edge cases are instead
  * covered by the caveats above.
  *
- * Return true if this CPU's asym path claimed sd->shared, false otherwise.
+ * Return 0 on success or if not claimed, -ENOMEM on allocation failure.
  */
-static bool claim_asym_sched_domain_shared(struct s_data *d, int cpu)
+static int claim_asym_sched_domain_shared(struct s_data *d, int cpu)
 {
 	struct sched_domain *sd = *per_cpu_ptr(d->sd, cpu);
 	struct sched_domain *sd_asym;
 
 	if (!sd)
-		return false;
+		return 0;
 
 	sd_asym = sd;
 	while (sd_asym && !(sd_asym->flags & SD_ASYM_CPUCAPACITY_FULL))
 		sd_asym = sd_asym->parent;
 
 	if (!sd_asym || (sd_asym->flags & SD_NUMA))
-		return false;
+		return 0;
 
-	init_sched_domain_shared(d, sd_asym, SD_ASYM_CPUCAPACITY);
-	return true;
+	return init_sched_domain_shared(d, sd_asym, SD_ASYM_CPUCAPACITY);
 }
 
 static int __sched_domains_alloc_llc_id(void)
@@ -3093,8 +3173,11 @@ static int
 build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *attr,
 		    bool *multi_llcs)
 {
+	struct sgc_size_cache *sgc_cache = NULL;
+	struct sched_domain_topology_level *tl;
 	enum s_alloc alloc_state = sa_none;
 	bool has_multi_llcs = false;
+	bool sgc_cache_tried = false;
 	struct sched_domain *sd;
 	struct s_data d;
 	struct rq *rq = NULL;
@@ -3111,7 +3194,6 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 
 	/* Set up domains for CPUs specified by the cpu_map: */
 	for_each_cpu(i, cpu_map) {
-		struct sched_domain_topology_level *tl;
 		int lid;
 
 		sd = NULL;
@@ -3173,8 +3255,8 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 		if (!sd)
 			continue;
 
-		if (has_asym)
-			claim_asym_sched_domain_shared(&d, i);
+		if (has_asym && claim_asym_sched_domain_shared(&d, i))
+			goto error;
 
 		/* First, find the topmost SD_SHARE_LLC domain */
 		while (sd->parent && (sd->parent->flags & SD_SHARE_LLC))
@@ -3186,8 +3268,9 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 			 * on this very domain; claiming it again overwrites
 			 * sd->shared and leaks the first reference.
 			 */
-			if (!sd->shared)
-				init_sched_domain_shared(&d, sd, SD_SHARE_LLC);
+			if (!sd->shared &&
+			    init_sched_domain_shared(&d, sd, SD_SHARE_LLC))
+				goto error;
 
 			/*
 			 * In presence of higher domains, adjust the
@@ -3204,15 +3287,34 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 	}
 
 	/* Calculate CPU capacity for physical packages and nodes */
-	for (i = nr_cpumask_bits-1; i >= 0; i--) {
-		if (!cpumask_test_cpu(i, cpu_map))
-			continue;
+	for_each_sd_topology(tl) {
+		for (i = nr_cpumask_bits-1; i >= 0; i--) {
+			struct sgc_size_cache *cache = NULL;
 
-		claim_allocations(i, &d);
+			if (!cpumask_test_cpu(i, cpu_map))
+				continue;
+
+			sd = *per_cpu_ptr(tl->data.sd, i);
+			if (!sd || !sd->groups)
+				continue;
 
-		for (sd = *per_cpu_ptr(d.sd, i); sd; sd = sd->parent)
-			init_sched_groups_capacity(i, sd);
+			if (IS_ENABLED(CONFIG_NUMA) &&
+			    (sd->flags & (SD_NUMA | SD_ASYM_PACKING)) == SD_NUMA) {
+				if (!sgc_cache && !sgc_cache_tried) {
+					sgc_cache = kvcalloc(nr_cpu_ids,
+							     sizeof(*sgc_cache),
+							     GFP_KERNEL | __GFP_NOWARN);
+					sgc_cache_tried = true;
+				}
+				cache = sgc_cache;
+			}
+			init_sched_groups_capacity(i, sd, cache);
+		}
 	}
+	kvfree(sgc_cache);
+
+	for_each_cpu(i, cpu_map)
+		claim_allocations(i, &d);
 
 	alloc_sd_llc(cpu_map, &d);
 
@@ -3240,7 +3342,7 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 
 	ret = 0;
 error:
-	*multi_llcs = has_multi_llcs;
+	*multi_llcs = ret ? false : has_multi_llcs;
 	__free_domain_allocs(&d, alloc_state, cpu_map);
 
 	return ret;
-- 
2.98.0.rc2.307.g244b56dba8-goog

