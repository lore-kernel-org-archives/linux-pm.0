Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168800;
	b=CoPVsw789LPZNG/6Y+otQTW8sU+0Ro1JSoj3CXA/QQrUn9tT912gjgFwHiJCdgE9b5+q
	 IJtHM3j0eHMM+5l7zC6MSGol8XfaI2kG1EFn6ZC2k1j15sFORcie1h0tMGDoRwjvwtOyr
	 wYojB8pmCcH557bq144twcC2L1Sjaa7fk3tDJhrzUOcilTdCn0KKvfNPZfYY229IY3exc
	 cRbz/PHhUJOig9EXs3gqUUUI9WnuJDonunpXAM+zxE0vNFxgLr5OlTOPH2KajCn+qgT7G
	 dHjBMjRkP7zEotM/X3urxH+ZXNYwD5d8/rjfBwoZ6OJe0JkkBuY1q0obeCCgJtfLrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zAzL0Pr5nVRo15nr7H2ZWR1eoMR+RXI+oobx6dXuhCs=;
	b=Gw9pfGJwl9GQY+QLTqAh7RGUk+eGmjjyTLVzhVxV1m6N4zWf31QfCRdvKTd5IaDbibVK
	 fmK/yxNjNCJij0CNZLQ7RERF86JAKvAdBZvWtdi391uCiUplwiAwxSnc0XurRtlKkY7XX
	 BXJLkL941WM8NfIagcN+gAEadIGbhlXZ5HmBTUI3OsJOxecrpjBcsjEu032aSevENgFeU
	 gzepKglWSBNGpAaz3ILsLQ7cCFsQEhhlPyoh1wh2BM0LqBPx9d53VzMNIcNpSeQ5EJn39
	 9K/ts1SHZDLu9L8TCjKlkJDD/X7CQ7usCUyeGjcCTplO5ALdg+F/ZF1wWLO69TRN1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXJK8XJE;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7110F606A31D
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 13:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7110F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXJK8XJE
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so39341a91.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 05:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168800; x=1797773600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAzL0Pr5nVRo15nr7H2ZWR1eoMR+RXI+oobx6dXuhCs=;
        b=uXJK8XJE2Bttn4zBYifPdu6drxUvFCnscO3alPseBip04arPAD8fusQpFqEuOKvDHV
         j8PJJMTx+fIoO8Em2q+JUmSn7hEys1rW5oxb2uVaxMQfEcBTxvtepouCethMisSbwGjY
         AXiqoZsIkd6oxaf1i/LSfd5mD37SApJLvGgxwHqCDkI0qxobwtXz1jm5xQ81iB0O6bYI
         FZF76qRjZER+uIGin3ew0J9ujuDqjbUv/XUxITtabdmvJwomsUW8YM3QE9J4zsL2cUFw
         MwYX0n3qwrq6wRRUlbJ/nX00N+NHu5Dw4r8Px6Fk0N7oDLvxhblrDZ96N6h7OTDGeQYl
         n00Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168800; x=1797773600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zAzL0Pr5nVRo15nr7H2ZWR1eoMR+RXI+oobx6dXuhCs=;
        b=gdNUIFKSWYoJ+nmG4UY/nv+SZChjxhqhohhReh8aLKzlI2/YrdGDSikUh1RzwhZnX5
         ayu804cHv/YChIhu7bzo2Tq3gDThGu/uxzA7xkEjNKCSDWBYoMxdmeu7efqlp87SKztp
         acUdlSm5SqNjkAyhy6oFi/qyy+DwzRrGZeidk02vWkvJmE3hB8C/ZCDnL7+LAAU6AZu+
         dr6iVYyeIne58KCbRtHK9p2e3X0Tjl0zSowhn028zS5HdiN1z9+4Tp4V1Ijkh0tyzKhM
         kZglA2u9ePjBU5bNPCwXZHbTuZohxwPw2w/KP/sxqjYocXZHjZTf5oaiTVG8/vQ06gey
         4pEw==
X-Forwarded-Encrypted: i=1; AL+hErEl9WjKtcQj6IOBZNMAkjdiomLtGYfJAFRMH6UfodnINWnM4qJYBJWiinwauekbEDC71s+7ys1LNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRI8ROz/7tLouDrdCD07L6dVlhHmK+qOlPQmzc3vGTspovh+tw
	aFrNWFNzu5Z/X8vOc/1k83HQTx20FlqHM6UdaQrwcNyj+WcLYD05kdNoV6zLlWxQaCY=
X-Gm-Gg: AZFdTZepb8x6/gqFCpWL+UYNcv472u4nTAKogEPdiJlY0l6Xfyt+de1pgTAUvci/a2M
	lz3d/zJviIhvbz8Qu2hLgtu8wnPJePzYTQJd4JGHg2lZp04nnE0TvKC43Y6Z86TJtwRlDM/fqMi
	gKa6ECP5DktnXMxkFyGA3vnxqO2scp9yCE/qWfxWRi4AJKUHXKvq44WHHsD1fVdsH7JiGdIAy7R
	mhPK5VgtOEe7Kb6xPtj5CfMaWLAO9cEGoe/gEBvwZfzt3WG+YPicsZN0M+BxxbxNOPPOihP6sJJ
	BqdUTGOvuf6Afz5lFQ0Y04qLsxBeXqqE6waq6RBr8fSIYor6mQ+jhbEjrYO5IJDEbSRvCK7uH6Y
	QOL/CtUpbgwq/+ipIdlBqcrNGVzCSCjCYHhGeRlxKIOfz7FWP7TgKX+22CZ8JpfxlbH3dtvldSz
	gkp6uc0ritGxQ4KpmWH+55FVdn4x0vp/Ia08qhln2sWI6OQuDcWNwsFE4oW4/k84128YmTkbFvY
	1mSLAZv/y5ysajx1i41vj4i4c3qVjtzIVfMTLYBXeXEZLqOqOmaHNP60el8t2Q7x4wEWJeewONX
	dWx6+J/O9G1L5tCzGDZekZbi3P6LFuE7GfBT7ywgWQTQWObL1Y9i2uS99ocI/Akgvt55wJyvW4P
	GGmE6iyrsyS1bVbcMycSV3tUkq6STO+PFxhJQKW37czX1cBXbh228NJzTjYWOBOnrEFduh/hJQx
	Nh2cNK9mjYRhvgGW0AofSZTes=
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr2504591a91.30.1797168799621;
        Sun, 13 Dec 2026 05:33:19 -0800 (PST)
Received: from localhost (d206-75-30-114.abhsia.telus.net. [206.75.30.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b4b05sm18088405ad.37.2026.12.13.05.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:33:19 -0800 (PST)
From: Brett Tegart <bretttegart@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org,
	Karan Shukla <karzshukla@gmail.com>,
	Brett Tegart <bretttegart@gmail.com>
Subject: [PATCH] intel_idle: Add a C-states table for Wildcat Lake
Date: Sun, 13 Dec 2026 07:33:05 -0600
Message-ID: <20261213133305.14439-1-bretttegart@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com>
References: <CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com>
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

Measurements below put the worst observed C10 wake at about a seventh
of the firmware-advertised latency (152.8 vs 1048 us), core-side and
timer-originated, and show that C1E-class execution already happens on
this platform through hardware promotion. Add a measured table:

  State  MWAIT  Measured p50/p99/max (us)       exit/res (us)  Current
  C1     0x00   executed as C1E (see notes)      1/1           1/1
  C1E    0x01   1.85 / 3.04 / 6.37               10/10         absent
  C6S    0x21   deep-cluster max 89.75           90/381        127/381
  C10    0x60   47.5 / 95.4 / 152.8              160/3144      1048/3144

Published latencies round the worst observed wake up to the nearest
10 us (89.75 -> 90, 152.8 -> 160). Target residencies are deliberately
left at today's effective values until power-break-even (pbe)
measurements exist; nothing here chooses a residency.

Holding the residencies constant leaves residency-driven election of
deep states unchanged, but not all election: the menu governor also
skips a state whose exit_latency exceeds the active latency
constraint, so a PM QoS requirement between 160 us and 1048 us used to
exclude C10 and will not once this table lands (likewise for C6S
constraints between 90 and 127 us). That is the behavioral change this
patch makes beyond exposing C1E, and it rests on the published figures
bounding the states' exit costs - see the caveats below.

Setup: wult 1.12.71, hrt delayed-event device (the tdt backend
rejects every event on this platform), kernel 7.3.6, CPU0 (P-core),
launch distances 1-4 ms, one cpuidle state enabled per run via sysfs,
C1E autopromotion active, zero SMIs/NMIs recorded. Each phase
collected ~300k datapoints; in the C10 phase the governor logged
257,290 POLL selections besides, leaving the 42,710 deep entries
cited below. The C10 figures reproduce across two independent runs
(p50 47.5 vs 47.7 us).

Evidence per state:

- C1E: clean unimodal distribution. Hardware promotes every C1
  request to C1E here, so unpromoted C1 could not be isolated; the
  C1 row stays at 1/1, copied rather than measured.
- C6S: bimodal. 94% of requests (n=224,694) woke below 5 us with
  CC6% ~ 0.01 despite SilentTime/LaunchDistance median 0.97: the core
  did not reach a deep state in those cycles although the window
  allowed it. The deep cluster (n=13,974) carries CC6% ~ 98.6 with
  SilentTime/LaunchDistance median 1.00 and wake max 89.75 us; the
  published latency comes from that cluster alone. Why most requests
  degrade to shallow entry is unknown (hint demotion? package-side
  agents?) and merits investigation.
- C10: unimodal; SilentTime/LaunchDistance median 0.96; wake max
  152.8 us over 42,710 deep entries. This platform has no CC10
  counter; CC7 is the deepest core-residency counter and includes
  MWAIT 0x60 time, so C10 residency is attributed through CC7, whose
  mean across those 42,710 deep entries is 99.1%.
- Package-side counters are unreadable on this platform (PC2/PC6/PC10
  are zero throughout; the reporter separately notes turbostat cannot
  read package residency on this model). All wake figures are core-
  side hrt timer wakes and may not include a device wake from package
  C10; ACPI's 1048 us is itself a padded firmware latency, which is
  why replacing it with the measured core-side figure is still
  reasonable.

Limitations:

- CPU0 only; the LP E-cores were not measured.
- No pbe break-even measurements; residencies are current effective
  values held constant, not chosen.
- Published latencies bound the sampled timer-wake exits, not
  guaranteed upper bounds for device-originated wakes.
- The table has not been booted natively. The latency/residency
  semantics were smoke-tested by retuning the enumerated ACPI states
  (C2_ACPI, C3_ACPI) via intel_idle.table= on the same machine, which
  exercises the governor with these numbers but not the match entry,
  the static table replacing _CST enumeration, or C1E.
- CPUIDLE_FLAG_ALWAYS_ENABLE is kept for parity with the Panther Lake
  table; it only takes effect where _CST is consulted, which a native
  table does not (use_acpi unset).

This is a different DX13260 unit than the reporter's: his report names
BIOS 1.3.0 under Fedora, this machine runs BIOS 1.6.0 under Omarchy,
yet both enumerate identical _CST values, so the fallback behavior
looks stable across BIOS versions for this SKU.

The table values and this changelog were drafted with AI assistance (an
OpenCode CLI session); the inputs were the wult datasets summarized
above and the adjacent Panther Lake table as the structural model. The
submitter collected the measurements on the hardware named above,
reviewed the resulting code, and takes responsibility for the
submission per Documentation/process/coding-assistants.rst.

Reported-by: Karan Shukla <karzshukla@gmail.com>
Link: https://lore.kernel.org/all/CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com/
Signed-off-by: Brett Tegart <bretttegart@gmail.com>
---
 drivers/idle/intel_idle.c | 42 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index 9f5e1c4..673ea08 100644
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
+		.exit_latency = 90,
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

