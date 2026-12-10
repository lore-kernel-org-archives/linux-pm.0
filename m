Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918496;
	b=U72EHKEz/7Ob43s4dJhPfC/9hC/4YFJnd/DxPAyTyAYmSAohFqWgeCdRVf7aoH//1QZp
	 PcfFFNcEdoRmDEZkNn3SOvvQij2QFLO8XImIb7dhnnByDs3Y2VtH0qAVBCgDY4hc2aAWX
	 OcVvAGN3v9kqaIO/4EhCqZk/1D/IZUmQmRjKHrnYv2Onoj9Pdg/M+IBUM2UY+jTKXAocy
	 jjhQtH02Dn9+5/WAy/oj3/YrO6dNytoqGyrz7EwFlmwhmeA/M3O3/Lw0KI1S/SxCSjAps
	 W7fHSgZTvOqfSPfxQhPVg9I/JlElVNdweajRbC7C70/VxO0Ds2P04BOGlVB3enEgJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918496;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=IIyYCLNlTCPjz9tYGdHBRoH61YplYjFjE9aU8UQQfoY=;
	b=TjI/zQR5tRtZ0ppL/seZOUOogPqMAQ+Vy7kp8lfm3q6dKPuZEn8YLJPY+O/w20Qj3qGO
	 D3qa+DYhZ9S/Thr4U4MxV7B5f5TfLh7+ZhClcvHVnepFQ8Od/Eq+5ooJw8G8U5HPHIZUi
	 28garzO0W+wnPeJGmnfgRt06SXtHsuph7kXLaJJgvhL1/REwqNnz7a1PorOVRV1JTScmK
	 jT4WxNosStyF1mhs1OipkF1qhL02IQdLEgxqgxReX5RkXZUK0yrSrxbGSzMWb3lotnX1F
	 OG2X2NyXlPTLQMc7e56CC6Qv/bpxKffOOJktZsc1tcqny6u4w95CID5qgQZcZZq0aiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vrcZqe+1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kTO+zc3U;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7741F606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7741F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vrcZqe+1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kTO+zc3U
Date: Thu, 10 Dec 2026 16:01:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918494;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IIyYCLNlTCPjz9tYGdHBRoH61YplYjFjE9aU8UQQfoY=;
	b=vrcZqe+1kpln1ofrc+j1N/xxf1d7xVuViXp2Um1B7U47dUZ0BCYYFLGQbHaBkzuRo3CbfO
	deejp/RGcdjnsUd3MatcsvxrPfJnPcNnsRTRusyFxtjeKy8zJuNhssCGjzNay05Iir2MD2
	w0ha0dl0m+0I7L3hkF2NUzjV3+zTkSa6WnbqTaU0xTbqyCjerNsgUe6RAodbcr1itO8K2M
	odrw3URR3C3Kw7B6iuafTFPu+wpfop13bEpfrTdGF5IIWhuq13LZB8xx2YIGBJrPCEa81J
	mFpMTtNxhceV9dcIeLhEfiKkTsa1bYwnS9WNTwoRiA54uzw62MdqC7cxk4u8Rw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918494;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IIyYCLNlTCPjz9tYGdHBRoH61YplYjFjE9aU8UQQfoY=;
	b=kTO+zc3ULsk50TXu66RQ31a39mpx3/29egvV7WxMIUjIMdx+uMNsVE/MKwtnCYQXgdryOR
	6NlWsy2mKctf/WCg==
From: "thermal-bot for Li RongQing" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: acpi-cpufreq: report
 filtered-out P-states in extract_msr()
Cc: Sashiko <sashiko-bot@kernel.org>, Li RongQing <lirongqing@baidu.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261114140724.2336-3-lirongqing@baidu.com>
References: <20261114140724.2336-3-lirongqing@baidu.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849191.3153827.4206553965227563218.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     412eedf70ba56bc1abf34ece84938e382f1e1579
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//412eedf70ba56bc1abf34ece84938e382f1e1579
Author:        Li RongQing <lirongqing@baidu.com>
AuthorDate:    Sat, 14 Nov 2026 22:07:24 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:15:44 +01:00

cpufreq: acpi-cpufreq: report filtered-out P-states in extract_msr()

extract_msr() maps the status value read from the hardware to a
frequency by walking policy->freq_table.  freq_table[] is built by
filtering out _PSS entries that are not lower in frequency than the
previous one, so firmware may autonomously switch the CPU to a P-state
that has no freq_table entry.  The status of such a P-state cannot be
matched and extract_msr() falls back to freq_table[0].frequency.

get_cur_freq_on_cpu() is the ->get() callback for the
ACPI_ADR_SPACE_FIXED_HARDWARE case.  When firmware has changed the
P-state behind the OS's back, it sets data->resume so that the next
->target() call rewrites the control register even if the requested
P-state equals perf->state.  However, acpi_cpufreq_target() is reached
only if the cpufreq core sees a difference between the requested
frequency and policy->cur, because __cpufreq_driver_target() and
__target_index() return early when target_freq =3D=3D policy->cur.
policy->cur is resynchronized from the ->get() value by
cpufreq_verify_current_freq(), so the frequency returned by ->get()
has to differ from policy->cur for data->resume to be acted upon in
the ->target_index() path.

If the OS is at the P-state corresponding to freq_table[0] and firmware
switches the CPU to a filtered-out P-state, the fallback makes ->get()
return the same frequency as policy->cur and cached_freq.  data->resume
is left clear, policy->cur is not updated, and the CPU stays at the
firmware-selected P-state while the cpufreq core believes it is at
freq_table[0].

Look the status up in all of perf->states[] instead and return the
frequency of the matching ACPI P-state.  For P-states retained in
freq_table[] this returns the same value as before, because the
frequency of each freq_table entry is perf->states[driver_data]
.core_frequency converted to kHz.  For a filtered-out P-state whose
frequency differs from policy->cur, get_cur_freq_on_cpu() now sets
data->resume and the cpufreq core updates policy->cur through
cpufreq_out_of_sync(), so the next request for the expected P-state
reaches acpi_cpufreq_target() and rewrites the control register.

The fallback to freq_table[0].frequency is kept for a status that
matches no _PSS entry at all, since returning 0 from ->get() makes
cpufreq_online() fail and triggers a warning in cpufreq_update_policy().
A filtered-out P-state with the same frequency as policy->cur is still
not detected through the ->target_index() path, but in that case the
CPU runs at the frequency the cpufreq core expects.

extract_io() is not changed: for ACPI_ADR_SPACE_SYSTEM_IO no ->get()
callback is registered and extract_io() is only used by check_freqs().

Fixes: e56a727b023d ("[CPUFREQ] Make acpi-cpufreq more robust against BIOS fr=
eq changes behind our back.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260910111329.2220-1-lirongqing%40bai=
du.com
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Link: https://patch.msgid.link/20261114140724.2336-3-lirongqing@baidu.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/acpi-cpufreq.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/acpi-cpufreq.c b/drivers/cpufreq/acpi-cpufreq.c
index 2d7d147..3dc7ee4 100644
--- a/drivers/cpufreq/acpi-cpufreq.c
+++ b/drivers/cpufreq/acpi-cpufreq.c
@@ -210,8 +210,8 @@ static unsigned extract_io(struct cpufreq_policy *policy,=
 u32 value)
 static unsigned extract_msr(struct cpufreq_policy *policy, u32 msr)
 {
 	struct acpi_cpufreq_data *data =3D policy->driver_data;
-	struct cpufreq_frequency_table *pos;
 	struct acpi_processor_performance *perf;
+	unsigned int i;
=20
 	if (boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD)
 		msr &=3D AMD_MSR_RANGE;
@@ -222,9 +222,9 @@ static unsigned extract_msr(struct cpufreq_policy *policy=
, u32 msr)
=20
 	perf =3D to_perf_data(data);
=20
-	cpufreq_for_each_entry(pos, policy->freq_table)
-		if (msr =3D=3D perf->states[pos->driver_data].status)
-			return pos->frequency;
+	for (i =3D 0; i < perf->state_count; i++)
+		if (msr =3D=3D perf->states[i].status)
+			return perf->states[i].core_frequency * 1000;
 	return policy->freq_table[0].frequency;
 }
=20
