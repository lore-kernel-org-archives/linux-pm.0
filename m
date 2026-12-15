Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307935;
	b=HmywMxdomTptroluLTN6+EzbfpseFwOxtuihLTyFkrVQ+ep/92QmkUb/D/2H0zgGUium
	 9RtirsjD/RGDj4I/jIFBOfWLkbKKqBMzVYl8OiyG9w85edGDfZtBqyBXHfMP870Ef7OCI
	 COEA49Q4h57sWtTfQrv84249Nwwgy6s3wfvFanuEGFued4dW3ticvTQudW22b+JOsPKo3
	 sVPvhphKCyMVqkpBxCJIw513YrTyP8IS0WSNax/MGeftIPabnMd1vS0yYy8/paKV6Bb68
	 jPQtuu99dIe6O0uWxKuESsnIrbO+kzd00pKcGvyGJuC0Kt1xcaBzgbnbe1ER0Emj22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EbJWnD69kHaUfDBhIwwSHINrqyuFqzTX3oP9slgkENE=;
	b=l/2qzKWhN18UlWL5URqDBvO9iDZUQd68h3i5OqW6ENbGpTkiHVFYX41CLA5oS3g2AKKY
	 moKyLi3zG/8kVZnPWO575uy8Vt3loMVpaqdVJtMmHPFY91k80Xf8xRewbqE04JaJez4He
	 zHux6yEy3Ff+IVhgl9hlmFqbbyNVAB3HRJBcwglZHlIRnqZJx+afWneP4BF+zwxxTzJpX
	 rvBGP6Ag/ufbO63JQNgCxxOye/wlPqBNQNMDNQFPPHQp5CU224rp3NX8gayxZCNsNb2WK
	 hDOA86EdbagB9veK7ykVHZF5tOVO5Jiv/87dlDJyPdz2CVWe0d2SIXyPOoCPIUaUNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP8nXfLH;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044B2606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP8nXfLH
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2678805ad.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 20:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307934; x=1797912734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbJWnD69kHaUfDBhIwwSHINrqyuFqzTX3oP9slgkENE=;
        b=XP8nXfLHV6iY/rVquspJOARzTv/mb+d3ky4Hra/r7FGe+2czvsg+hRQHuDaOj9YZjD
         kgLc660DRsXVqILITK1Ohvmoo+5fW4e01lfIPpwBLHBCQ3YUCv0Xa4Jzi5+4XXdJlzup
         DjOuQ5ZxAiTst5+62HmY4APMf0KJMB2tShfBtJdYSnb2cC6EC4Tq21Ui3S7lAWw5sQV8
         Gb7M8Wc+Be3VULBMuHDzCgHOIx+rQ2JCZNP6ITwDb4cdhSg19taM4t5GEoPg6g150Tnf
         61W1Nd9cRxo7WIQRSyc86JSuMDRTVuxU8wXnudzDWYAEaWn0xNFCLFmXx9PJWc4VG7BY
         WB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307934; x=1797912734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbJWnD69kHaUfDBhIwwSHINrqyuFqzTX3oP9slgkENE=;
        b=MXzCGGGdp3zlO0N3IsgWTt6p2bUjfDSiWXvygnTBE8Qf1EKR1LyBlFGLNJDNS7Yd4b
         0oFs3iyzPuXeaAlFMVL2IlQ0RyYEG/GVl50HJSUAYkVwp1yU/o6BPtmUSejPibc/lGfL
         ygvFPUPChSNUKUPqLEFL+4M2Sfhhd2f8/8A+HP6rBuCmCABNGMCr0MOvykD6MqeX3bPg
         MyRceQFOK+7UsvjJWpvN5SP4W0aDyMDUpqkr5rW4bDERuM7NmZpZLnA0I4E7fmTWP8BO
         g2LOwApmtf+tL5N2uTbNmeyyhhZHAOwWnGnO3GxIVszSnBXhulco1ZPXVvYzVPiRn7Ml
         kb1Q==
X-Forwarded-Encrypted: i=1; AL+hErFJPIwiOppyXZfmV4AJ/Q+paibttn8XdhPKF19POABpNAMYDpHZgCUdIj1NL7huYr4LbnA9ikCfDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNV6lDOn09TR/SCWmvts/1CI+BTNUaaXdCPGaQg+0d5P1Kwfvd
	aGCfbphK9LIs4LvUlw3x7QIE/lEv/SoqyvT161W7NI+qBUUYjfhyRmSv
X-Gm-Gg: AZFdTZdJsv3yLtRrDrkWRKjTfGHYvTUvI2NDhQlCH/g1tYp5s1hUSW/vkooBqAbPjjN
	X9nhRxJ1CHOgbmzV7/D+Jh+jjR1MDVgGUclJet99oX+OEe2BvcvdcADGgS/nyxsk8WE6An+CZ96
	CDtmzwSVNGaoZDtIRR4StWT4Tfj1UOiwG9vPGrM3BQ7Gh1GuXG/VMnC24tnpIr9sip2p4UdsyI8
	ccNT9qkGBgaojn/5pEIwV+DUBIdhBQx/NglKjRtffQd64SG21y7EZDzm762hOIAq4uPnY82RbU8
	1W6uZ1fv9LCvn22WDJbFnqi2BOHdux5a51/M5afBHXkqPl/fcK9VbDOPhhLJr74uphNe3NKXhnx
	dz+CYn/G46mmjOSGyhVC1d4KAo6hwepDhy3dzq2fjlhgJkQJukSmDF3sWPONqBfh5+hH8qq0Nh4
	t/UfCoRDBfBz0ytKB3goMQ6lkASFTD/ysCYNangNjChpR9wYK1V9dV3pc3xbL+tgL6Wt87ZGU+W
	tLsoSROz1qiH0wYEgqlEUAIWdHKR4qITeM30OJm9Q4hcOp+g0zU4OsLtlQV+vT9fgymG7fOBdSS
	U5hN5iSWzWXahG6xvB3xQ8O4IXmsSke+1XBkirpDabfWBqdelo91by+q1Z4RDDJ/ocFo68/5FqD
	zln+IZhhFSd25tq2d+nNz5E4TN7D75CT70T0IT5SGxRnn+uT2w6hi81fXht3833QmehQMa/xeTm
	6sLC8Vv313OkcB38TmP/NlsfU=
X-Received: by 2002:a17:902:db09:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f4a93e3402mr75777515ad.58.1797307934024;
        Mon, 14 Dec 2026 20:12:14 -0800 (PST)
Received: from localhost (d206-75-30-114.abhsia.telus.net. [206.75.30.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfbd50sm4285505ad.73.2026.12.14.20.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:12:13 -0800 (PST)
From: Brett Tegart <bretttegart@gmail.com>
To: rafael@kernel.org,
	artem.bityutskiy@linux.intel.com
Cc: lenb@kernel.org,
	linux-pm@vger.kernel.org,
	karzshukla@gmail.com,
	bretttegart@gmail.com
Subject: [PATCH v2] intel_idle: Add a C-states table for Wildcat Lake
Date: Mon, 14 Dec 2026 22:12:10 -0600
Message-ID: <20261215041210.21502-1-bretttegart@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213133305.14439-1-bretttegart@gmail.com>
References: <20261213133305.14439-1-bretttegart@gmail.com>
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

Wildcat Lake (family 6, model 0xD5) has no entry in the intel_idle
match table, so the driver enumerates C-states from ACPI _CST. On the
Dell XPS 13 DX13260 (Intel Core 5 320, BIOS 1.6.0) that fallback
enumerates C1 (1 us), C2 (127 us) and C3 (1048 us); the firmware
supplies the latencies, and the ACPI-fallback path derives the target
residencies with a 3x heuristic for non-C1 types (381 us and
3144 us). C1E is not enumerated at all. With those numbers the menu
governor reaches the deepest state only for predicted idles above
roughly 3 ms.

Measurements put the worst observed C10 wake at about a seventh of the
firmware-advertised latency (152.8 vs 1048 us, core-side and
timer-originated) and show that C1E-class execution already happens on
this platform through hardware promotion. Add a measured table:

  State  MWAIT  Measured p50/p99/max (us)       exit/res (us)  Current
  C1     0x00   executed as C1E (see notes)      1/1           1/1
  C1E    0x01   1.85 / 3.04 / 6.37               10/10         absent
  C6S    0x21   89.75 max (P-core),             130/381        127/381
                128.3 max (LP E-core)
  C10    0x60   47.5 / 95.4 / 152.8              160/3144      1048/3144

Published latencies round the worst observed wake up to the nearest
10 us, over the combined worst case of both core types: C6S 128.3 ->
130, C10 152.8 -> 160. The rounded C6S figure lands just above the
127 us the firmware advertises; its purpose is to bound the exit cost
on every core type, not to beat the firmware figure. Target
residencies are deliberately left at today's effective values until
power-break-even (pbe) measurements exist; nothing here chooses a
residency.

Holding the residencies constant leaves residency-driven election of
deep states unchanged, but not all election: the menu governor also
skips a state whose exit_latency exceeds the active latency
constraint, so a PM QoS requirement between 160 us and 1048 us used to
exclude C10 and will not once this table lands. That is the behavioral
change this patch makes beyond exposing C1E, and it rests on the
published figures bounding the states' exit costs - see the caveats
below.

Setup: wult 1.12.71, hrt delayed-event device (the tdt backend
rejects every event on this platform), kernel 7.3.6, launch distances
1-4 ms, one cpuidle state enabled per run via sysfs, C1E autopromotion
active, zero SMIs/NMIs recorded. The P-core phases ran on CPU0 and
collected ~300k datapoints each; in the C10 phase the governor logged
257,290 POLL selections besides, leaving the 42,710 deep entries cited
below. The C10 figures reproduce across two independent runs (p50 47.5
vs 47.7 us). The LP E-core (CPU4) figures come from isolated
single-state runs of the same protocol (n=7,073 deep entries for 0x21,
n=6,928 for 0x60), collected after v1.

Evidence per state:

- C1E: clean unimodal distribution. Hardware promotes every C1
  request to C1E here, so unpromoted C1 could not be isolated; the
  C1 row stays at 1/1, copied rather than measured.
- C6S: bimodal on the P-core. 94% of requests (n=224,694) woke below
  5 us with CC6% ~ 0.01 despite SilentTime/LaunchDistance median 0.97:
  the core did not reach a deep state in those cycles although the
  window allowed it. The deep cluster (n=13,974) carries CC6% ~ 98.6
  with SilentTime/LaunchDistance median 1.00 and wake max 89.75 us.
  On the LP E-core the same hint behaves differently: only 2.0% of
  wakes fall below 5 us (p50 58.5, p99 84.7, max 128.3 us; CC6 median
  96.1% of the deep entries). Why most P-core requests degrade to
  shallow entry is unknown (hint demotion? package-side agents?) and
  merits investigation.
- C10: unimodal; SilentTime/LaunchDistance median 0.96; wake max
  152.8 us over 42,710 deep entries on the P-core, 122.7 us max over
  6,928 deep entries on the LP E-core. This platform has no CC10
  counter; CC7 is the deepest core-residency counter and includes
  MWAIT 0x60 time on the P-cores (mean 99.1% across the deep entries).
  On the LP E-cores the same deep time appears in CC6 and the CC7
  column does not appear at all; readers comparing %c7 across core
  types must know this split.
- Package-side counters accrue only during quiet windows: PC10 did
  accumulate (median about 51% of the deep-entry samples on CPU4) when
  the package reached idle, while desktop activity kept it out of
  package C10 in the main runs, which is why those runs read zero.
  Direct MSR reads work on this platform; the defective layer is
  turbostat's Wildcat Lake support. All wake figures are core-side hrt
  timer wakes and may not include a device wake from package C10;
  ACPI's 1048 us is itself a padded firmware latency, which is why
  replacing it with the measured core-side figure is still reasonable.

Verification:

The table was booted natively on the machine above (vanilla 7.3.6 plus
the distribution patches plus this table; CONFIG_RUST disabled,
unsigned kernel, Secure Boot disabled for the test period). The driver
binds natively: all six CPUs enumerate C1, C1E, C6S and C10 at the
posted values under the menu governor; a 60-second idle sample puts C10
at 77-84% of wall time per core with monotonic usage/time counters; two
s2idle cycles (software trigger and lid-edge trigger) resumed cleanly
with zero error-level log entries in the cycle windows. The boot ran
the v1 figures (C6S 90/381); this version changes only the C6S exit
latency, to the value the rounding rule gives for the combined worst
case. These findings retire the v1 changelog limitation that the table
had not been booted natively.

Limitations:

- The LP E-core figures come from isolated single-state runs (~7k deep
  entries per hint), not the ~300k-point full runs behind the P-core
  numbers.
- No pbe break-even measurements; residencies are current effective
  values held constant, not chosen.
- Published latencies bound the sampled timer-wake exits, not
  guaranteed upper bounds for device-originated wakes.
- CPUIDLE_FLAG_ALWAYS_ENABLE is kept for parity with the Panther Lake
  table; it only takes effect where _CST is consulted, which a native
  table does not (use_acpi unset).

Changes since v1:

- C6S exit latency 90 -> 130 us. The isolated LP E-core probe added
  below measured a 128.3 us maximum wake against the CPU0-derived
  90 us that v1 published; the rounding rule over the combined worst
  case of both core types gives 130 us. Residency unchanged. Keeping
  90 would leave a latency-constraint band (90 to 128 us) through
  which the governor admits C6S on the E-cores whose exits the table
  does not bound.
- Package-counter statement corrected (corrected publicly on Dec 13):
  PC* counters do accrue during quiet windows; direct MSR reads work;
  the defective layer is turbostat's Wildcat Lake support.
- Attribution split recorded: deep-state time appears in CC7 on the
  P-cores and in CC6 on the LP E-cores, where the CC7 column does not
  appear.
- Verification section added: the v1 table booted natively on the
  measuring machine. The boot ran the v1 figures; this version changes
  only the C6S latency field.

Open question and next steps:

This driver keeps one table per model, and the adjacent Panther Lake
table does too. Wildcat Lake is hybrid: the two core types showed
different shallow-entry behavior under the same hint, and different
residency-counter attribution (CC7 on the P-cores, CC6 on the LP
E-cores). Whether hybrid parts should eventually grow per-core-type
tables is a fair question for the maintainers. It does not block the
latency fix above: leaving a published latency below the measured
worst wake reopens exactly the constraint band this version closes.

The pbe break-even residency measurements are the next step on my
side. The probe scripts and the raw datasets are available on request.

This is a different DX13260 unit than the reporter's: his report names
BIOS 1.3.0 under Fedora, this machine runs BIOS 1.6.0 under Omarchy,
yet both enumerate identical _CST values, so the fallback behavior
looks stable across BIOS versions for this SKU.

The table values and this changelog were drafted with AI assistance (an
OpenCode CLI session); the inputs were the wult datasets summarized
above, the adjacent Panther Lake table as the structural model, and the
submitter's review feedback on v1. The submitter collected the
measurements on the hardware named above, reviewed the resulting code,
and takes responsibility for the submission per
Documentation/process/coding-assistants.rst.

Reported-by: Karan Shukla <karzshukla@gmail.com>
Link: https://lore.kernel.org/all/CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com/
Signed-off-by: Brett Tegart <bretttegart@gmail.com>
---
 drivers/idle/intel_idle.c | 42 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index 9f5e1c4..2621f9f 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1026,6 +1026,43 @@ static struct cpuidle_state ptl_cstates[] __initdata = {
 		.enter = NULL }
 };
 
+static struct cpuidle_state wcl_cstates[] __initdata = {
+	{
+		.name = "C1",
+		.desc = "MWAIT 0x00",
+		.flags = MWAIT2flg(0x00),
+		.exit_latency = 1,
+		.target_residency = 1,
+		.enter = &intel_idle,
+		.enter_s2idle = intel_idle_s2idle, },
+	{
+		.name = "C1E",
+		.desc = "MWAIT 0x01",
+		.flags = MWAIT2flg(0x01) | CPUIDLE_FLAG_ALWAYS_ENABLE,
+		.exit_latency = 10,
+		.target_residency = 10,
+		.enter = &intel_idle,
+		.enter_s2idle = intel_idle_s2idle, },
+	{
+		.name = "C6S",
+		.desc = "MWAIT 0x21",
+		.flags = MWAIT2flg(0x21) | CPUIDLE_FLAG_TLB_FLUSHED,
+		.exit_latency = 130,
+		.target_residency = 381,
+		.enter = &intel_idle,
+		.enter_s2idle = intel_idle_s2idle, },
+	{
+		.name = "C10",
+		.desc = "MWAIT 0x60",
+		.flags = MWAIT2flg(0x60) | CPUIDLE_FLAG_TLB_FLUSHED,
+		.exit_latency = 160,
+		.target_residency = 3144,
+		.enter = &intel_idle,
+		.enter_s2idle = intel_idle_s2idle, },
+	{
+		.enter = NULL }
+};
+
 static struct cpuidle_state gmt_cstates[] __initdata = {
 	{
 		.name = "C1",
@@ -1608,6 +1645,10 @@ static const struct idle_cpu idle_cpu_ptl __initconst = {
 	.state_table = ptl_cstates,
 };
 
+static const struct idle_cpu idle_cpu_wcl __initconst = {
+	.state_table = wcl_cstates,
+};
+
 static const struct idle_cpu idle_cpu_gmt __initconst = {
 	.state_table = gmt_cstates,
 };
@@ -1717,6 +1758,7 @@ static const struct x86_cpu_id intel_idle_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_ALDERLAKE_L,	&idle_cpu_adl_l),
 	X86_MATCH_VFM(INTEL_METEORLAKE_L,	&idle_cpu_mtl_l),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L,	&idle_cpu_ptl),
+	X86_MATCH_VFM(INTEL_WILDCATLAKE_L,	&idle_cpu_wcl),
 	X86_MATCH_VFM(INTEL_ATOM_GRACEMONT,	&idle_cpu_gmt),
 	X86_MATCH_VFM(INTEL_SAPPHIRERAPIDS_X,	&idle_cpu_spr),
 	X86_MATCH_VFM(INTEL_EMERALDRAPIDS_X,	&idle_cpu_spr),
-- 
2.56.1

