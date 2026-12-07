Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662389;
	b=E3GRy6RwDqBgv74bRY2MTIl8TZ5WhZE3YC9qN3AFDWAHK33wd11NgN7IBVS7WopQ2fri
	 ZF3pZGUhn++fXHqEEYwyFmCAuerH87/24lU8s+jxDfo5p3R/HZp78JOaonPF5t+qoV1cx
	 GoLnLK+4VJluR/nwB93ZPDaHCUT+zncBtC/ecQuXFTVyyjWGR7KjV0z0fv6F8wjfSgMV9
	 4/1QSFdkCluNYokZWW89dM3L1EcWeyOSXfm+nyjI2uwuiqs4JROM81LNB+hOciCAghWyI
	 Or44TKfeorhUTszITM7lW0IqbircWkm24H0HicV5d88Dh1gQYQlyCmnUy4VVAT+tSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ihuSslTlOYG0wgPdhu6hDQksN71ePibb1f9xxdQxM54=;
	b=FJsHuA90s5AnuA+R4UQ7SthvPBydnmUGYjNllTcomzAu389HJ+TcIqQ89hbUOQeNYFq8
	 a/pUZRF/xVucxFyYaYrkR06LAE7dIrDcn8619SyZekngJqQ22MHrmAP5kf+Bxf0aFPBlV
	 /iDg/vPzg1d1LQayjfBeki1KTJF3CGGUBn8QKNjSfajZbs66ZesPC4EpFSTeZU+3T4qQG
	 lzcIx45uXIDQ3WJNE93Hn7Cddv7Smb8K4zwCvT8NIl2UETTTlKKAWTwxwrNhsfaaIR32n
	 116ZNfFrVK94H4VBRrw5gJEzlj80lFHIGqsteHJWYK8LdxfFBi1PcGtpTT4N0mAPVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0XVs1bN;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DE7606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0XVs1bN
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4041447a12.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662387; x=1797267187; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ihuSslTlOYG0wgPdhu6hDQksN71ePibb1f9xxdQxM54=;
        b=t0XVs1bNvLt40TAAkz1p1KLTBsmXBg8ygWhrpI9uyI0H0tbz5Wlc+MfzynP3A0K9EC
         PQe/Zt/VYe534tY2XXFe8AYvsp0BYrCPiCqBZ2Iw033o1oj8+4QS47wRxz3bTkGc30LB
         jJE5hh9asHN5w0OezjED8VNPKbDcXwrEMnc3u+S9hR6ZXlPpzyP/XqPZ4KsLib5LGKuE
         2XgAv6AJHryVMcs3EMAyvqVpaYPS9bFHx1NhhajJWjQkB7KD85PrQQVxxNE7Jbxmssyx
         7GcSLGIN6PNlAX1UX0Bmmded/kyrKOc9pARfAY8sKiK5nFx7zevZhSa+gDEE+NR3JvQh
         Vr9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662387; x=1797267187;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ihuSslTlOYG0wgPdhu6hDQksN71ePibb1f9xxdQxM54=;
        b=r1Gv2po3h/2YEX5Anvfo1NsmVBSzBWjhgcCwVPxoB232woBBjopzW3VKUvOPQTHLck
         4DWMfNl/D+0yRG6VNfWD09e4Uck5xI+SULg9WY7X6cQmaM9yKEOmKbcE6bFVZRPn1BLx
         U8ZbZA4ukqivWFugB9UZj615Voo8Q62yCp6LKKVusAXShg5vokO2d6/TvIgQZYB8G6RG
         vbOpRLV8w8wIF10VcoudCev/vw5Eu1L1qjRArHvV20tcTroLfSkR9gGe3bEeVrmPZD/o
         JFNFq38tRJ+kP9cvWAG53qopW28Bh1iZ7VOjVsjrJbuxkW3TeowyNyLcisZsfli7epPL
         ancg==
X-Forwarded-Encrypted: i=1; AL+hErFhHeS1EmQ0VGr5v4/G78JfcK5/W5002p22y4YhGNR50pANpgtYLwDHJXm47kdtu1lhMmxJ9OONWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnos5ZZJlJx4ZLhW9/DYwmh89aAH+5MQGk7ZRkifh2OWnml/7E
	BNma84HFtrVAEhhZiGoTExSANowd3+1vcU55Q4KTac6MbOCOHFgspQNRj1gKi8AKKPA=
X-Gm-Gg: AZFdTZfuewvIJqymFFj1qQ1/muB3yVEsJu3LzPmJFPKQgL5f0iXKW8p3qTPlHBheP/H
	hFl2PIWJ1gRpVPickG9YwPlUQmQ8E8HswmAlKCLCxXIybylLs5nLVzTWzT3uuWHdk5hKMx6+1Hf
	23i906/XwNQLOU+IA0sgvt7WWcgYkDVmEKOTOASjDBj80zRjlxM/UzqIvuGO6RR986qVaiuzOLf
	ZPbU9K6VgwTYhEMDKO7NPY0yCXpztV4uahQIscWtDks8BxvoIqLRiNHj1uweNBBwXUOWnRJNYEF
	nzidqv1du012myBP6OR7dkM7l8tRweXBshJPhg0XkYMBls0TYmJ7q/8kOwFNFjkMCLlYnPZDrE/
	bybOlORxrNMjhpdhtR+p/r1UuF4zDJtty7lKCMP0JRChVXCRlC1d66CDSZr8cIoHc1LPzSSCQRX
	St/tX0VZD5kEu5sib/8BhjVRybBy6VLv66FrkjbJMKbp7LbdiY0nPPgD0ZVHHutU0odiPIPD68m
	df+fGJGatRMXNdeZXH9IO87w0+PicpakNNSFWpquX2SSzsOuTqKe/vwLtHCy95oegmrncglyqmg
	hchWUnUPKd2Pk7UZG2+FYgCmeAV0AULUyTX3FZY1tm23AAv1aYmTPJ3cbUb3WqX/7Bjfzc8Ya4F
	jS9AxvWEcAQm8reGO8w==
X-Received: by 2002:a05:6402:1f01:b0:6ba:7bee:e100 with SMTP id 4fb4d7f45d1cf-6bcc1f3094amr6022474a12.36.1796662386911;
        Mon, 07 Dec 2026 08:53:06 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
 and tune GS101 DT
Date: Mon, 07 Dec 2026 16:53:00 +0000
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGzkFmsC/3XPwW6EIBAG4FcxnIthQETMptn3aHpAGFcSkV1wT
 ZuN7151e2gPe/wnmW/+eZCMyWMmbfEgCReffZy2IN4KYgczXZB6t2XCGa8BuKJdRY29BjqHO/X
 pRvMcU6DOst50nUTRKLLtXhP2/utwPz6fOeHtvvHzc0g6k5HaGIKf20Jp7ZwWtZQCGu56qRRzD
 lUvGqcr2wihXK+k2emAOZujV1ucfmtJUEJLXXLQDUBNgdoh+Tx7M5VjxGHEs0mh3M69k73O4Pf
 a38fXCxx9DokzePHgApRRXksmNCIXTp5HP5kUy5guB7nwv0z1iuEbU0PVo9BQMYv/mHVdfwAZN
 yvzkQEAAA==
X-Change-ID: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Hi,

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep; next-20261123 with the prerequisite below
and unrelated pending fixes) did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the GS101 CPU thermal zones sit only 5 K above
the hot trips, at which the hardware throttles the CPUs. A non-debug
kernel comes within 3 K of the critical trips: with all eight cores
loaded under step_wise, the big cluster reaches 101-102 °C within 22 s.

Looking into this showed that the acpm-tmu driver also wakes the
thermal core in a storm of interrupts whenever a GS101 CPU thermal
zone is inside its trip window or at its hot trip: on Pixel 6 that is
up to 330 interrupts per second while power_allocator throttles the
two Cortex-X1 cores.

This series raises the critical trips, stops the storm and adjusts the
thermal zones in gs101-tmu.dtsi. With it, the big cluster stays at
91-94 °C under load on both kernels (numbers below).

- Raise the critical trips from 105 °C to 115 °C.
- Poll the CPU zones every 10 ms while throttling, give them
  sustainable-power, and align switch-on and little-mitigate with the
  vendor DT.
- Add the ACPM TMU set_hysteresis op, which the storm fix needs.
- Collect the pending bits of all probes of a sensor group and stop
  the interrupt storm (patches 4-5).
- Keep the lower bound of the trip window working by interrupt while a
  zone is not polled (patch 6).
- Report the trend of a zone relative to its trip, so that step_wise
  does not depend on the storm (patch 7).

Merging across maintainer trees:
The series is ordered so that patches 1-2 (DT) and patches 3-7
(firmware + thermal) can be merged in parallel for the same merge
window:

- Patches 1-2 via the Samsung SoC DT tree: no build dependency on
  patches 3-7; gs101-tmu.dtsi is only in linux-next so far, not
  v7.4-rc1. Alone, patches 1-2 match or improve on base across all three
  tables below and saw 35 boot TMU interrupts at 120 s uptime vs 91 at
  110 s and 113 at 62 s on base. The only trade-off while waiting for
  patches 3-7 is noisier moderate load in 70-79 °C as switch-on drops
  to 70 °C: 30 s mid-cluster load peaking at 75 °C saw 91 interrupts and
  259 ms kworker time vs 26 and 7 ms on base.
- Patches 3-7 together via the thermal tree, with an Ack on patch 3 from
  the Samsung/ACPM maintainers or via an immutable branch; patch 5 does
  not build without patch 3, and without patch 4 it builds but does not
  stop the storm. Patches 3-6 are therefore all marked for stable.
  Alone on the unmodified DT, patches 3-7 stop the storm (3 boot
  interrupts at 105 s uptime, 0 during 30 s mid-cluster load), while
  power_allocator stays throttled hard until patch 2 lands.
- Patches 1,3-7 without patch 2: step_wise is no worse than base with
  the 115 °C critical margin, and power_allocator keeps throttling hard
  until patch 2 lands.
- Patch 6 completes patch 5 for zones that are not polled and should
  be merged with it. It carries the same Fixes: tag, so that stable
  takes both.
- Patch 7 (.get_trend()) changes step_wise behaviour and can be taken
  or discussed separately, as patches 3-6 do not depend on it; without
  it, step_wise overshoots more once the storm is gone (numbers in
  patch 7).

Prerequisites:
- thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling (v3)
  https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com
  Patch 5 builds on its slot 7 handling. It is not in next-20261202.

This series is based on next-20261202.

Measurements:
Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. "base" is
next-20261123 with the prerequisite applied, as ranges over
several boots ("patches 1-2" and "patches 3-7" are from a single boot
each). The tables and the numbers under "Merging" were measured without
patch 6, which keeps the falling comparator parked in all of these
runs.

Both Cortex-X1 cores loaded for 8 s:

                 step_wise                   power_allocator
  base           49-694  99-100 °C 1.02-1.23 0-2650  58-85 °C 0.23-0.72
  patches 1-2    187-223 99-100 °C 1.14-1.22 125-142 88 °C    1.05
  patches 3-7    3-5     96-99 °C  1.07-1.18 28      81-83 °C 0.49-0.52
  patches 1,3-7  2-6     96-99 °C  1.01-1.12 29-30   81-89 °C 0.48-0.52
  patches 1-7    3-4     93-95 °C  1.08-1.18 4-6     89-91 °C 1.03-1.14

(In one base power_allocator run the big cluster stayed at 500 MHz and
58 °C for all 8 s, below the 80 °C switch-on trip, with 0 interrupts.)

First 110 s after boot: 91 TMU interrupts on base, 7 with patches
1,3-7.

All eight cores loaded for 60 s, step_wise:

  base           101-102 °C within 22 s; the test stops the load there
  patches 1-2    598-793 99 °C      0.84-0.89
  patches 3-7    8       98 °C      0.81 (run 0); 101-102 °C in 0.9 s*
  patches 1,3-7  11-75   100-101 °C 0.68-0.74
  patches 1-7    5       91-93 °C   0.70-0.79

* Two warm back-to-back runs stopped at the 101 °C safety limit (32
  and 30 interrupts), 3 K below the unpatched 105 °C critical trip.

All eight cores loaded for 60 s, power_allocator:

  base           165**   75 °C    0.46
  patches 1-2    44      92 °C    0.75
  patches 3-7    272     82 °C    0.44
  patches 1,3-7  368     84 °C    0.42
  patches 1-7    4-5     91-92 °C 0.69-0.77

** Single base run: the big cluster stayed at 984 MHz (<=75 °C, below
   the 80 °C switch-on trip) for 59.98 s and the mid cluster only hit
   80 °C for ~6 s before staying at 799 MHz (67-71 °C). On patches 3-7
   and 1,3-7, the 272 and 368 interrupts are repeated 80 °C crossings
   without sustainable-power (~4.5-6/s), not a comparator storm.

The vendor kernel polls these zones every 50 ms; 50 ms suffices for
step_wise, but power_allocator oscillates at 50 ms and 20 ms with its
default gains (see patch 2 for numbers).

The comparison tables above are from next-20261123, while this series
is based on next-20261202; the acpm-tmu driver, thermal_core.c, the
step_wise and power_allocator governors, the ACPM TMU interface and
gs101-tmu.dtsi are identical in the two. The three driver patches were
measured one after the other in one boot on next-20261202 (non-debug,
with patch 1 only in the DT); the before/after numbers are in patches 5
and 7.

The full v3 series was tested on Pixel 6 (Oriole) on next-20261202 with
step_wise and power_allocator (8 s dual-X1 and 60 s all-core loads,
.set_trip_temp(), .change_mode() and hwmon reads):
- Non-debug kernel: 5 TMU interrupts in the first 120 s after boot;
  3-5 interrupts per load run, peak big-cluster temperature 91-94 °C
  (0 hot-trip crossings), 1.13-1.19 M iter/s (step_wise) and
  1.02-1.03 M iter/s (power_allocator) on dual-X1; 0.81 and 0.76 M
  iter/s on all-core.
- Debug kernel with KASAN and lockdep (debug_locks: 1, no reports):
  4-6 TMU interrupts per load run, peak big-cluster temperature
  91-93 °C (0 hot-trip crossings). Patch 6 was exercised there with
  the hot trip moved below switch-on (numbers in patch 6). The debug
  kernel needs these pending series on top:
  - usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and vbus regulator
    fixes (v3)
    https://lore.kernel.org/r/20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org
  - phy: samsung-ufs: fix gs101 OOB read and use counted config tables
    https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org
  Without them, a lockdep report in tcpci_maxim or a KASAN report in the
  UFS PHY driver switches lock debugging off during boot. On
  next-20261123 the debug kernel also needed "pinctrl: samsung: keep bus
  clock enabled", which is in next-20261202.
- s2idle, 3 cycles each on the non-debug and the debug kernel (on the
  non-debug kernel one of them entered with FALL[0] armed): TMU
  interrupts, trips and user-space thresholds work after resume; no
  KASAN or lockdep report. User-space thresholds via thermal netlink:
  numbers in patch 6.

Not tested: suspend to RAM (deep), Pixel 6 Pro (Raven) and a parked
FALL[0] with probes colder than 10 °C. The firmware neither
programs nor reports temperatures below 10 °C, so a lower bound below
10 °C is never reached (see patch 6).
Known limitation: while a zone sits at its hot trip, the TMU still
raises about 100 interrupts per second (see patch 5); they no longer
wake the thermal core.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- New patch 6: use FALL[0] for the lower bound of the trip window
  while no passive trip can be crossed, and tell the thermal core only
  once the zone itself is at or below it. Without it, a trip that is
  moved below the lowest passive trip stays crossed after the zone
  cools down. It also keeps struct acpm_tmu_sensor::enabled away from
  the comment about the thermal zone lock. Both were reported by the
  Sashiko AI review.
- Patch 5: no code change; name what the thermal core misses while a
  zone is not polled.
- .get_trend() is patch 7 now, rebased onto patch 6.
- Patch 6 carries the Fixes: tag of patch 5, so that stable takes both.
- Patches 3-6: Cc stable, as patch 5 needs patches 3 and 4 (without
  patch 4 it builds, but every interrupt still wakes the thermal core).
- Patch 1 and cover letter: start with the thermal shutdown that led
  to this series.
- Cover letter: move the merging notes and the prerequisites before
  the measurements.
- Link to v2: https://lore.kernel.org/r/20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org

Changes in v2:
- Rebase onto next-20261202 and update the prerequisites.
- Split the driver fix (v1 patch 4) into three: OR the pending bits
  (patch 4), fix the storm (patch 5), add .get_trend() (now patch 7),
  with tightened comments and no functional change to the combined
  code. Each state was measured on its own (before/after numbers now
  in patches 5 and 7).
- Patch 5: the TMU raises an interrupt once per threshold crossing of
  each probe, not for as long as a probe is beyond a threshold; correct
  the commit message and two comments accordingly.
- Patch 5: state that the BIT(8) interrupts at the hot trip remain, and
  that user-space thresholds below the current temperature rely on
  polling.
- Patch 2: say that power_allocator recomputes its power budget on
  every zone update instead of claiming that its control loop runs at
  the polling period; give the heating rate per sensor reading instead
  of "within 8 ms".
- Refer to the other patches of this series by subject instead of by
  number in commit messages, as the patches go through different trees.
- Link to v1: https://lore.kernel.org/r/20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org

---
André Draszik (7):
      arm64: dts: exynos: gs101: raise critical trips
      arm64: dts: exynos: gs101: tune CPU thermal zones
      firmware: samsung: acpm: add TMU set_hysteresis op
      thermal/drivers/samsung: acpm-tmu: OR pending bits
      thermal/drivers/samsung: acpm-tmu: fix IRQ storm
      thermal/drivers/samsung: acpm-tmu: honour low if unpolled
      thermal/drivers/samsung: acpm-tmu: add .get_trend()

 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  23 +--
 drivers/firmware/samsung/exynos-acpm-tmu.c         |  29 ++-
 drivers/firmware/samsung/exynos-acpm-tmu.h         |   3 +
 drivers/firmware/samsung/exynos-acpm.c             |   1 +
 drivers/thermal/samsung/acpm-tmu.c                 | 200 ++++++++++++++++-----
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |   3 +
 6 files changed, 196 insertions(+), 63 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
prerequisite-message-id: <20261125173959.2198116-1-christian.loehle@arm.com>
prerequisite-patch-id: e76cca78612886c74f766e2724c499e67208fcae

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

