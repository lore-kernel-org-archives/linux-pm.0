Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347145;
	b=fIa1J0U9NVTgoB/3nR6OPR49oazSO4QKPcZpt8K24D2njucN6cbPzETy799QEiupXgdn
	 CWswU2ehyKRlp8+c6dQ9LehII6gvz8Y5iCPGSha38dobnsbz/8PfOw9RYp2XIKR7vs1wV
	 U7BE+Yon6D9qMVt9WZX0LoaY+xtbJJt8IeOpDs5sBpCPF1scAh+WEwG44g563wmYBi8gr
	 b0o4oSgaBUha+V/YJdUof14quUYDwzblwomxYzmw4iWqyvqnczWRpGjzXAzfHQyuXTD6g
	 gkjvjGCncGx2gPTPewso+LhcrCNg1R3xPPhIpYZSBkgSTTSrPajBEtQ18WXpTOT8Yig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347145;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9mr8V3qV1IBGmNGTD3am0hkus1zDFrXCmY5RSfJWoag=;
	b=oygnHN+7fcF6JSLCIL9ubtxQDz0hgoPqgLsQF/APpL69OO05R60+FvU8s5e+bW4IMRj8
	 M4UtAGdI0KcHL7Gwv/mvT7YBha/Msl2crRxX7S//0dRviT1Js2ICKZMDjoeloibvi1RpR
	 PvYH+IIWQBUvmva6oYGInhI2tnV96348dbIz/+6RVB01zI8WKslk2nMdWz/YWmmSa3U4V
	 xg7r1DrZ0weOvjYo+5iOvblkAbKbUJnDCIpiOJbHMbsW9QtWPvGydH92QpMA+RGWlPuds
	 5owWsE7ocYqu1XyJ8zmkVwEkGVIC5OaeLsDBM9vgo1OGENWVaWe51mLICNMZuMaLmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sDCMn2s4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D29A4606A690;
	Tue, 15 Dec 2026 15:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29A4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sDCMn2s4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 900801477;
	Tue, 15 Dec 2026 07:05:40 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.22.48])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F1D7B3F632;
	Tue, 15 Dec 2026 07:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797347143; bh=fo4v/qhnvbPKC5tSuR/CfXbLMs3KWQz1ScW0rsT5Zis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sDCMn2s4TbaNuTlDyby89VoWjo56k15Yg/jiT06/m/+xrMd96s4yZJjAbdLmPuLmD
	 R3IsBx2iDuT31E3BrfvSEB4eDl+8MkrxXX7Mhyg7A5m1jgMwDYsc45iN3Lu6wzw3lD
	 pTSFLiOfFp1VYCym9D0PGwmnBeU+qsQGrkka3o4c=
From: Lukasz Luba <lukasz.luba@arm.com>
To: rafael@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org
Cc: dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Documentation: EM: Explain how EAS estimates energy
Date: Tue, 15 Dec 2026 15:05:29 +0000
Message-Id: <20261215150529.304774-3-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215150529.304774-1-lukasz.luba@arm.com>
References: <20261215150529.304774-1-lukasz.luba@arm.com>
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

Placing a task on one CPU can change the performance state of all
CPUs in its performance domain. This is why Energy Aware Scheduling
(EAS) uses the maximum CPU utilization to select a state and the
aggregate utilization to estimate the energy of the domain.

Move the derivation from em_cpu_energy() to the Energy Model (EM)
documentation. Explain how the EM computes the cost of a performance
state, including the scaling used for integer division, and how an
artificial EM can supply the cost directly.

Refer to the derivation from struct em_perf_state and clarify that
EAS uses one table per domain when comparing placements, even though
the EM can replace the table at runtime.

No functional change.

Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
---
 Documentation/power/energy-model.rst | 53 ++++++++++++++++++++++++++--
 include/linux/energy_model.h         | 45 ++---------------------
 2 files changed, 52 insertions(+), 46 deletions(-)

diff --git a/Documentation/power/energy-model.rst b/Documentation/power/energy-model.rst
index 0d4644d72767..11d74878179c 100644
--- a/Documentation/power/energy-model.rst
+++ b/Documentation/power/energy-model.rst
@@ -97,6 +97,52 @@ is an exponential curve) can be changed according e.g. to the workload
 or system property.
 
 
+1.1 How EAS estimates energy
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+Energy Aware Scheduling (EAS) estimates the extra energy needed to run a
+task on a CPU by comparing the energy of its performance domain (PD) with
+and without the task. A placement can raise the frequency of every CPU in
+the PD, changing the cost of work already running on the other CPUs.
+
+For each estimate, EAS uses the highest CPU utilization in the PD to select
+a performance state, subject to the applicable performance limits. The EM
+scales CPU capacity linearly with frequency. Let :math:`C_{\max}` be the
+capacity returned by arch_scale_cpu_capacity() and :math:`f_{\max}` the
+highest frequency in the EM table. At frequency :math:`f`, the capacity is
+
+.. math::
+
+   C(f) = C_{\max} \frac{f}{f_{\max}}.
+
+For a CPU with utilization :math:`u_i`, the estimated fraction of time
+spent running is :math:`u_i / C(f)`. If :math:`P(f)` is the active power of
+one CPU at that frequency, its average power, ignoring idle power, is
+
+.. math::
+
+   \overline{P}_i = P(f) \frac{u_i}{C(f)}
+                  = \frac{P(f) f_{\max}}{f C_{\max}} u_i.
+
+All CPUs in the PD share the same performance state, so the cost per unit
+of utilization is common to all of them. Summing their contributions gives
+
+.. math::
+
+   \overline{P}_{\mathrm{PD}} = \frac{P(f)}{C(f)}
+                                \sum_{i \in \mathrm{PD}} u_i.
+
+The EM stores :math:`C(f)` in ``ps->performance``. By default, it computes
+``ps->cost`` as ``(10 * ps->power) / ps->performance``. Multiplying by 10
+before integer division reduces the loss of precision. An artificial EM
+can supply the cost directly through ``get_cost()``.
+
+For a domain with aggregate utilization ``sum_util``, EAS computes
+``ps->cost * sum_util``. For costs derived from power, the result is a
+scaled estimate of average power. Over a common time interval, comparing
+average power gives the same ordering as comparing energy.
+
+
 2. Core APIs
 ------------
 
@@ -190,9 +236,10 @@ pointer as an argument. It depends on the subsystem which interface it is
 going to use, but in case of CPU devices both functions return the same
 performance domain.
 
-Subsystems interested in the energy model of a CPU can retrieve it using the
-em_cpu_get() API. The energy model tables are allocated once upon creation of
-the performance domains, and kept in memory untouched.
+The EM can replace a domain's table of performance states at runtime (see
+Section 2.4). During a placement decision, EAS uses the same table for
+all estimates in a given domain (see Section 1.1). The selected state can
+differ between estimates.
 
 The energy consumed by a performance domain can be estimated using the
 em_cpu_energy() API. The estimation is performed assuming that the schedutil
diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index e7117b617dac..ff853498aeab 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -17,8 +17,8 @@
  * @frequency:	The frequency in KHz, for consistency with CPUFreq
  * @power:	The power consumed at this level (by 1 CPU or by a registered
  *		device). It can be a total power: static and dynamic.
- * @cost:	The cost coefficient associated with this level, used during
- *		energy calculation. Equal to: 10 * power * max_frequency / frequency
+ * @cost:	Cost per unit of CPU utilization at this performance state.
+ *		See Documentation/power/energy-model.rst for the derivation.
  * @flags:	see "em_perf_state flags" description below.
  */
 struct em_perf_state {
@@ -296,47 +296,6 @@ static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
 	i = em_pd_get_efficient_state(table, pd, max_util);
 	ps = &table[i];
 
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
 	return ps->cost * sum_util;
 }
 
-- 
2.34.1

