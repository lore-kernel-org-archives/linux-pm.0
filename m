Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918498;
	b=dPxtecfsIc/tWb+chVeCTVXPlYlWzrN/eWfv3b/gh7C1jpR7X98q1Qdy8Jp5OZ8L5Vsv
	 CZx5o1fsiQ5QyrPVQ4tux8R0IHd1QiHg6hLLyCleji1o7xX2drytCoLJGcUXZYRSBDLms
	 ADIztALfZl+0XzYnGgvQwpz3tE+WI0JL2kxMx0070zQOUH6ZowbXFK4zzowW+0S/SotMg
	 ns6Zf+bPAEme/dz29PnPbyA8882BbQaFrDMQ6G0cH0EhxXrNMEltFVT4/Powpp8doq/H6
	 Xmz/wnagAedvtvyGhIdo+pVZex5q6O0yriY58rtgTeRa6tG0t8sYud/j0P4mIqyPUmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918498;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ZyRNB1LaCvGxEp6+9jQzAbJCOrHD4Y4jQMYVuLnJVtY=;
	b=22AnShxJc98hBu93BztKR5U9/m7XrUWjyYkSRtvtLf1AdELBieKxS2GCwgSfcBSIY+uH
	 ACzB0pzlXzkJw5owAQtGnOta8BBFFRLQedh60T8gQSemsZcJytti4TqKi4AnfP9MNRzq1
	 NiUeZJMRBiLc2SmUMrkI57G84jvFWe8kDzMqgFKz9WqEA/aRt8EU96m3TqYF0d+dzldDi
	 4L2aRKJELd5o/nmiAfrevFAZCW3fcJMS4pR8B95IcnYPSqrMwNHiZ/9DccfpO/HRBXBuV
	 5tFzw3L6m5WXpfSPrLdnaBM/fNhG2ij1xbQBMiF27vu2r+yV3eZjHoaBCK/omyU4jCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PeCWDgrR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGRt59zA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5B8606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PeCWDgrR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGRt59zA
Date: Thu, 10 Dec 2026 16:01:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918496;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyRNB1LaCvGxEp6+9jQzAbJCOrHD4Y4jQMYVuLnJVtY=;
	b=PeCWDgrRwdqYn098N9R8Q7rkVnGpru3lI8vLspRhfBQ+5L7L3Cm+uXljZvypEPqaty3dMB
	Btp2Oos7pcB3JkGEvPc6JpIG3p6GVMLtm90CMh+wyGvgJ/TI6NkLg3XsP6hW8+fAkdLlSl
	hqwT+m5tVl+Ju3KLSoeC1nTCRaKoxaaZ+sxQ9JJjf62M7Pm+nrG7SUvtneE2A1NEQgG5EN
	c4B3jRMXDnYAxGPGxLaUyahjSW8Ld4AAfvNuZUnug+TlRhFpBQ0QZ5TKgTbRHTqOSKeBKn
	u9g4ycXcYSHuiW5/cIinKs0ApFYSlS8gP7r2QEzi7sIh/0Ia7KGSns7uvkU0eQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918496;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyRNB1LaCvGxEp6+9jQzAbJCOrHD4Y4jQMYVuLnJVtY=;
	b=sGRt59zAoL2gLud8dghIvLd0WKQfUZJUI3gLLNhPzPhKgKsT29FYfPaeqm/WDmodCqJ0ec
	i9hK0I7942z0ULCQ==
From: "thermal-bot for Li RongQing" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: acpi-cpufreq: fix P-state
 index mismatch in get_cur_freq_on_cpu()
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Li RongQing <lirongqing@baidu.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261114140724.2336-2-lirongqing@baidu.com>
References: <20261114140724.2336-2-lirongqing@baidu.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849401.3153827.5435979507125126569.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e59c970aec0c5b84ca77ed932a2c03eecb501554
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e59c970aec0c5b84ca77ed932a2c03eecb501554
Author:        Li RongQing <lirongqing@baidu.com>
AuthorDate:    Sat, 14 Nov 2026 22:07:23 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:15:44 +01:00

cpufreq: acpi-cpufreq: fix P-state index mismatch in get_cur_freq_on_cpu()

get_cur_freq_on_cpu() uses perf->state, which is an index into
perf->states[], to index policy->freq_table[]. However, freq_table[]
is built by filtering _PSS entries that are not lower in frequency
than the previous one, so its index space no longer matches
perf->states[]. The original P-state index for each remaining
freq_table entry is stored in driver_data.

Once an entry has been skipped, using perf->state as an index into
freq_table[] can therefore select the frequency of a different
P-state.

The reported current frequency itself remains correct because it is
obtained from extract_freq(). The mismatch only affects the cached
frequency used by get_cur_freq_on_cpu() to detect a firmware frequency
change behind our back.

If the wrong table entry contains a frequency different from the one
the CPU is actually running at, the check falsely detects a frequency
change and sets data->resume. The next ->target() call then performs a
redundant control-register write even if the requested P-state is
already the current P-state.

Conversely, if the wrong table entry happens to contain the frequency
to which firmware has changed the CPU, the frequency change is missed
and data->resume remains clear. A subsequent ->target() call for the
P-state that the cpufreq core believes to be current can then
short-circuit without rewriting the control register, leaving the CPU
at the firmware-selected frequency until a different P-state is
requested.

Fix this by taking the cached frequency directly from
perf->states[perf->state].core_frequency. perf->state and
perf->states[] use the same P-state index space, and converting
core_frequency to kHz yields the same value stored in the corresponding
freq_table entry during initialization.

Fixes: e56a727b023d ("[CPUFREQ] Make acpi-cpufreq more robust against BIOS fr=
eq changes behind our back.")
Reported-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Link: https://patch.msgid.link/20261114140724.2336-2-lirongqing@baidu.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/acpi-cpufreq.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/acpi-cpufreq.c b/drivers/cpufreq/acpi-cpufreq.c
index f64fa37..2d7d147 100644
--- a/drivers/cpufreq/acpi-cpufreq.c
+++ b/drivers/cpufreq/acpi-cpufreq.c
@@ -353,6 +353,7 @@ static u32 get_cur_val(const struct cpumask *mask, struct=
 acpi_cpufreq_data *dat
=20
 static unsigned int get_cur_freq_on_cpu(unsigned int cpu)
 {
+	struct acpi_processor_performance *perf;
 	struct acpi_cpufreq_data *data;
 	struct cpufreq_policy *policy;
 	unsigned int freq;
@@ -368,7 +369,9 @@ static unsigned int get_cur_freq_on_cpu(unsigned int cpu)
 	if (unlikely(!data || !policy->freq_table))
 		return 0;
=20
-	cached_freq =3D policy->freq_table[to_perf_data(data)->state].frequency;
+	perf =3D to_perf_data(data);
+	cached_freq =3D perf->states[perf->state].core_frequency * 1000;
+
 	freq =3D extract_freq(policy, get_cur_val(cpumask_of(cpu), data));
 	if (freq !=3D cached_freq) {
 		/*
