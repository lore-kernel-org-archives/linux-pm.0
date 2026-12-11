Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998316;
	b=hd79EsOrAFdEYYnS0JjzXkvVF/7svVkUYtInh0YLCZbdOl/b3HqPcN89YAVZo7zpKxei
	 NeTPGLKGwZCXonyT05zI9NnAj6UCKL2p3A7qtTXk4bE+1UfYd/uLQx9JcDup5nJv+zYuX
	 o2v3VmVG0AlqpSK21orb5GeKTQ3QYxKnkLGt71Gm5hnXQOK2E2PG6pLZejA9iu9TIGt7O
	 6szpetnMkkh0lkSv9//zJ7smu9elheGWL7u4EYAKZQmJ0+J89yIFTnzg35yeIK8rEuCO6
	 Tsp3OxwOH/AOQnsjvsI2UkAOop3p+5WgYzGSa7rMNkgIrB2yp2w4hDgjTxSZj+I5U7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
	b=XqugexY0nWciJ9mPOGTFCk8qb4ouGObI7n4lMsBh+BreH1GQWfWPJTyg1Tw9Uq7QUITl
	 ussf+ohcJOFXFhD1JDq5/K0lNOUSgRdRbUYUGB87CbbFRavIkRV4X2TGvEsiHPPavK7bY
	 RIfZXYXtHA3xE24BHkAiOQD9j6KKetgyvXozKU2KfDUrWukYZmllfcW3PoY4SxdZbmok3
	 gIPJp6m+UfE7KxquIbFtKQF5UjGzM1xMokXxiDXFI52kKOe/g9omLaI1RkWJh7273lugB
	 LgpBCSJPQeENT24jyD8hE8QPB18ltMkuq0ujY9lSe/yUytAxnpksTqQlWSlQ/CT1gXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FV8rfAfn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBEA60A3811
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBEA60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FV8rfAfn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso483611f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998314; x=1797603114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=FV8rfAfnVG1FL+Rdca3CHQZc0VvkVigXNBJHBQpCH8QG4g9dguGQZvbgZ6cvlC3FVO
         nivkm8ynHhaolMMfbNnOW+jjcpYZjPnzbxOuRuU8jg0jaPJnXlfr5En67nddOO+Q4sIz
         jGc7OuwE2S3XEKgSMvoaL9fQP+riyVVwb7BUjfFrylinAmJplMhWLnRwJ5K9mHeNOwT2
         rGbHgDByoQeZbdOo03zBDB8aNrTn4vdoqr/hN/URymev5AE+PF7CcGpJa9UxPnBXkzjB
         cWSe1wrYiZm6jKuhstAF+CPXYlhHvNkPtYxxJd46CNyr2x4ahFrh1gpQDcPFpvq3g6FM
         Q0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998314; x=1797603114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=B3jimF13MjWj58tQlLiO6cv2qFW85l8QgkKrvtuBJpQ0JFNJIuxoZwgqUsBRkCvQJg
         U4Pd6r/YgUABFjaqSKT1EjOriEkAaVbLCXn/yfPsx0m9sBxOVfuZsatQf3ffwjWg5sTR
         ST2xgudEoj2PprN9xEW4eXMqR+XNqX2VnyWLvQ1+eRuJRx2Z5CPKBTHO2SS7MEyP4nN8
         p5pltrH6GXEOLO6K9bt29YBFiFmkEb08LEpFYmojc+pSISkHiieKTQlRjVTtF2XXxXBF
         ZfrMDXbzAkQQXO3lBe1r8/XCN5I/p9xl4TTgpPR5LqjhQR2yvK9nmt0Hb/BX3KYUEkfH
         RH3A==
X-Forwarded-Encrypted: i=1; AL+hErExQTvWW3sH7zLLc0NqO/sALNHSkSVh87x1FIQiomBp+CTSvDa77ks83zCLOfIK+VrgbMzHlTjEZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc0aa88a8VcdIfgncJ52pNctadZcJxcwy9InMfLsDtYlO6Vy62
	EGpZs6u7Zkn7K974bWyVM8Avul7DCf62w+k5JcJPZ8hYzqwHfjP5PRYfY/O0le+wWVs=
X-Gm-Gg: AZFdTZe/U/egfrif/Zewa+BQR/jyHvk7oNkdhHzOqkl4ZgfcdDXCJ3JwJWSLLa5D7HX
	FZQtMUsnmZ9tbtOQxqaoozo/r+ukQxtUkZj42WljkisiEKcQydpwWf++htlNL8gKjoy4NCqKGHO
	opCkOGGzWcnuFGi0Y6FIC6vRGekpulKrErWB8jXluDiB5hn91L+cGxlAkRx9L60MRz+U7+FKBGO
	QtqVVq6R0C8ULK8HUf0skP6ir20scVnu+rHr7ZFihWjFnaEoQAs9RhpYduinhg8n6Ib1UXEKIuh
	qSfMRRk9t14eMRq24W/YDLHlFaC3zl0zhLvc8jqOSQNy+oZmYR1tRD2zP9ZDXf13QWAvs5ueFwv
	ULuCzUPkTVPb87u5qoPwtsbakpeBp0hhPkcfcrBnyqimpga/AH0+/WrqR7ugPLOb9fE6JPbI+3m
	FV8WQBR7BzmVR8bOXuOXX1uYzN7hGBdQypokUrIxUBHW2calY/ltq4QXlypBU3XWYmNRS5W+pHv
	Dv/+hXH3aqMfjpBb14WDZ9PfKJcOdvRAWJ07lga6M6fgUN5znPn0fJo+w6M8gq3321/eGG/zKdq
	EYSyRuhgfE6Yew13uGaOub7ZjUEt/oPP1bQbPC1DeQ3x7w==
X-Received: by 2002:a05:6000:2389:b0:49d:f98f:4666 with SMTP id ffacd0b85a97d-4e399546fabmr4147372f8f.11.1796998314156;
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:53 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 19/20 v4] energy model: Remove unused em_cpu_energy()
Date: Fri, 11 Dec 2026 15:11:17 +0100
Message-ID: <20261211141119.1442608-20-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Remove the unused function em_cpu_energy()

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 include/linux/energy_model.h | 97 ------------------------------------
 1 file changed, 97 deletions(-)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index 89cf109cbca6..c4f9558b58d1 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -244,97 +244,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 	return -1;
 }
 
-/**
- * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
- *		performance domain
- * @pd		: performance domain for which energy has to be estimated
- * @max_util	: highest utilization among CPUs of the domain
- * @sum_util	: sum of the utilization of all CPUs in the domain
- * @allowed_cpu_cap	: maximum allowed CPU capacity for the @pd, which
- *			  might reflect reduced frequency (due to thermal)
- *
- * This function must be used only for CPU devices. There is no validation,
- * i.e. if the EM is a CPU type and has cpumask allocated. It is called from
- * the scheduler code quite frequently and that is why there is not checks.
- *
- * Return: the sum of the energy consumed by the CPUs of the domain assuming
- * a capacity state satisfying the max utilization of the domain.
- */
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-				unsigned long max_util, unsigned long sum_util,
-				unsigned long allowed_cpu_cap)
-{
-	struct em_perf_table *em_table;
-	struct em_perf_state *ps;
-	int i;
-
-	lockdep_assert(rcu_read_lock_any_held());
-
-	if (!sum_util)
-		return 0;
-
-	/*
-	 * In order to predict the performance state, map the utilization of
-	 * the most utilized CPU of the performance domain to a requested
-	 * performance, like schedutil. Take also into account that the real
-	 * performance might be set lower (due to thermal capping). Thus, clamp
-	 * max utilization to the allowed CPU capacity before calculating
-	 * effective performance.
-	 */
-	max_util = min(max_util, allowed_cpu_cap);
-
-	/*
-	 * Find the lowest performance state of the Energy Model above the
-	 * requested performance.
-	 */
-	em_table = rcu_dereference_all(pd->em_table);
-	i = em_pd_get_efficient_state(em_table->state, pd, max_util);
-	ps = &em_table->state[i];
-
-	/*
-	 * The performance (capacity) of a CPU in the domain at the performance
-	 * state (ps) can be computed as:
-	 *
-	 *                     ps->freq * scale_cpu
-	 *   ps->performance = --------------------                  (1)
-	 *                         cpu_max_freq
-	 *
-	 * So, ignoring the costs of idle states (which are not available in
-	 * the EM), the energy consumed by this CPU at that performance state
-	 * is estimated as:
-	 *
-	 *             ps->power * cpu_util
-	 *   cpu_nrg = --------------------                          (2)
-	 *               ps->performance
-	 *
-	 * since 'cpu_util / ps->performance' represents its percentage of busy
-	 * time.
-	 *
-	 *   NOTE: Although the result of this computation actually is in
-	 *         units of power, it can be manipulated as an energy value
-	 *         over a scheduling period, since it is assumed to be
-	 *         constant during that interval.
-	 *
-	 * By injecting (1) in (2), 'cpu_nrg' can be re-expressed as a product
-	 * of two terms:
-	 *
-	 *             ps->power * cpu_max_freq
-	 *   cpu_nrg = ------------------------ * cpu_util           (3)
-	 *               ps->freq * scale_cpu
-	 *
-	 * The first term is static, and is stored in the em_perf_state struct
-	 * as 'ps->cost'.
-	 *
-	 * Since all CPUs of the domain have the same micro-architecture, they
-	 * share the same 'ps->cost', and the same CPU capacity. Hence, the
-	 * total energy of the domain (which is the simple sum of the energy of
-	 * all of its CPUs) can be factorized as:
-	 *
-	 *   pd_nrg = ps->cost * \Sum cpu_util                       (4)
-	 */
-	return ps->cost * sum_util;
-}
-
 /**
  * em_pd_nr_perf_states() - Get the number of performance states of a perf.
  *				domain
@@ -407,12 +316,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 {
 	return -1;
 }
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-			unsigned long max_util, unsigned long sum_util,
-			unsigned long allowed_cpu_cap)
-{
-	return 0;
-}
 static inline int em_pd_nr_perf_states(struct em_perf_domain *pd)
 {
 	return 0;
-- 
2.53.0

