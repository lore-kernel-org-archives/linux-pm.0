Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339452;
	b=FmzhOIlM9+Cgbkao/S1TLQALusyTCLUuXi2Z6ATUlS7Dbu11iK+AcXjoZ717GSkggA23
	 6rIQBlbUh5FKq476k+mKyACSSIw3WkvCIc0HL0buu3djRv/pxd9g3QHLn4lck0IzNDOGf
	 MBV3XXXtYic2Sl0ucT4m7gxaWnw2ozVoZFEwtj6hXiEQPGBeBFomIyFbfe2bo+ZPMvD0Q
	 u3Mn+Qy6hfoBXV0W0h9tWExisLnApN391w301u1xrMLI65JczoLjpg9WkwB/e2teHk3ZW
	 4iHtg+hIRHgyY8NDvsny+Pmdqt0v8EsSZ8PptKrG3M8JfQywl0FEwtKIiUnnPyR+zuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=;
	b=5HJ/r5x53602+NUc7JL+dqwzPjJO05WQplQrQXVQ57MLjVd4W/GGUZ+2FKn41cUSnr9n
	 Lb1BUe+E3UvxfdLVoWkBvS+qVnViyAIaWgL8j8TMEdlWNW+QixSOnHAs0KaWngqMjj2wW
	 F5iNaighJCXVWwPpQEnQBGi5WwIFO0OsRFGGMkD6F4Sv+m8pdeIcxRsp1UK/N198lxrmT
	 /5JJD3md7KGbqAR9QzI63pY5cDRYtxD2YFmKDM0CuX+Ucsnz9wOdVgiy8UYv/IeMsCjws
	 6gJF8dXufKzbMKnFoluZ/iQmxpnc47yDF6zbdvxDteLmIF/QoijiAQDeT0u8cDgKX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="ahbTU/q7";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0352606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0352606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ahbTU/q7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1124304a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339450; x=1797944250; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=;
        b=ahbTU/q7NZwnlD3HclvKINIe34U5k8OgXAs00k0pF7zOtcqpMgtdawP+g7oBWEHBju
         QzSxtKKOTuVkcZLPZkq7PXbTbpKXJbZDh3ySIEjNk/n79EavCrCemXdGZHUz1K8T6EHe
         gHsHQOaxS+ukTbMdgLG17DP5cYzkAU2bBTSV4LFx9GQTVtr5eSkUMKHJfCenIbIAE0Ln
         1c2vk7Oeq+8epnzvBl8ZVS+a7UsZPfi86zbID/cnIHRtNWKYG7Fr29hCbK+JfxO3wG8q
         WzdjDdITmJE50nGHjszrZQQ/iNdk82qCWXtbOhKdFoGMBK8qoO99Wa69FgpjhVFrEEAT
         L8hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339450; x=1797944250;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=;
        b=HlGTE0nwdEAG/5ENWohfVUZ/aGtt896xDIMRdnIQGCoANRubKMjRZ5mkRGfP1nUPA/
         rWrONLwELbOrYT3GqYPuDWA8KlI715sVz4MONF05sbtDgqY9o0EiFw7eYqCoFjyPYsQe
         mYKQ/jJSI7w3g/nvJpl5pvQ+dhYhVyYl+hYoj/NZFexRXqqkGkUVEDnSuaawFjdUOTkE
         kdiwzwgP62vQLt6Ay8ojmgAg3KRkQx2poYzJ1mgvyooSGuJ07lXmUKpmzL7Dv/tlv6GH
         e04hNGmKWXUSA+cgNGdlpLa5x7vZ13sOInUb71Is9ebaG3vOnS20L2+nB8zm3YjWRJ3R
         HESw==
X-Forwarded-Encrypted: i=1; AL+hErFC2lcBGlx1eb1IwoRbjehBJAT9fAKN3N4H/h3eolqWrJZYmbu5G0EXlsYa6L98pWHtTZZRNi/twQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtRn539lcpcpmgWSdfMo2aUAxz80NThWGsvnL2p9x9jNGlBRQA
	FWQya2npg7xGXsRAjowdZa8EVDvad9nedK1Xh+4zktLiBtdlWMOl8+fEy6+xty3LBec=
X-Gm-Gg: AZFdTZduN/ex799DIFN1IxaUbi2CBevPuviTVpASsV4jMebofqHZZjIF5Z7j3s7M/7S
	Al4Rh6yFxJ8uDbcuLNhiKxq/iIGs2FYOehpgqS/gDYi4iVhZhwMNf//SqP797iSc3Gp+OHCrt78
	TnIxqJjpDQfVOa3Bbe4bsfdm4hvRXEhr6qts4Mi4ZBUXZoAjb3lE5ohmnvVB+t3kAnvXjETeBxI
	1etNuCKnnpiiEPNOTwwXZnqz+ADS8Al2O2YRAZP0MqwX/tysF75L1fldvqczGAXZp6nBdNzGKBX
	PhgtmOM/e7/S3rbSeI1+0xhmwb2z1zIel9SY7q+zAzDTsCkrlMz8HY+seoUmB3Yxz+MdWfH5to9
	eQaLjEAKC4VLdJj36fC43BedZyM7+/XTumWG6MSXKhv36rsVln+syj6dqlwUOt9RwJCAX7C97/X
	iM+KWwyYFi8Ex+680Ag8eKmVVGlqogEnNECeyo/ieZccEg7LWAqNkicR0qpvbEBn19TiP1H+omd
	n3V7+bZRyofUkJHtr2gtdERdkGnhrjv22J5DKhaEgBGHQ/1CSMA2nNzyVTvOcFJ8tBtjjL28pgO
	zob2KPB+TxZCAb545xNPDwOvcAlvqRf1yIkcJuFYXQ3HpdBbcdq0KmF6Eady2ZeQ5q73ME9jv7U
	/DjHpcqJZITBTZ8+9PEdYC74e7+/S70WvzJvNMlw=
X-Received: by 2002:a05:6402:c4c9:10b0:6c3:5e28:16c0 with SMTP id 4fb4d7f45d1cf-6c7f77a680bmr944668a12.1.1797339449738;
        Tue, 15 Dec 2026 04:57:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
 and tune GS101 DT
Date: Tue, 15 Dec 2026 12:57:25 +0000
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADU5IWsC/33Ry2rDMBAF0F8JXneK3rJCKf2P0oUkjxJB/IikO
 C0h/17Z2ST0sRyBDnfuXJqMKWJutptLk3COOY5DHcTTpvF7O+wQYlfnhhGmKGUanADrpx5Kf4K
 YjpDLmHroPAnWOYm81U39OyUM8XN13z9uc8LjqfLl9tg4mxH82PexbDfOoELJhJLeKE1dIERxK
 oig1oQ2dJJpHYyjC91jznbNtd28rLEYFUusXaaEgk+xRG8PUFKcMswCKLQcTQhaSmbo2yEONo3
 PY9q9/suVPaa+OrngBOdY056GDlM4jGeYaVU9c1Io55hx/kFdFt7HpZivtdeZrhvf8Brx9wqrS
 YApSbhBZLyTd+ZKzuyeEX8xrDKKioDc1AY9/mD4PfPXQWdeGR+0ZW3bUe3dA3O9Xr8BmfBDdTo
 CAAA=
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.14.3

Hi,

On GS101, the acpm-tmu driver wakes the thermal core in a storm of
interrupts whenever a CPU thermal zone is inside its trip window or at
or above its hot trip: on Pixel 6 on next-20261208 with 115 °C critical
trips, all-core load under step_wise sees 1555-10789 TMU interrupts in
60 s (up to ~180/s, sitting at 94-97 °C with 13-67 hot-trip hits), and
8 s dual-X1 load under power_allocator sees 208-1304 interrupts (up to
162/s). At the same time, the default 250 ms polling delay and lack of
sustainable-power keep power_allocator throttled at 851-984 MHz.

This series stops the comparator IRQ storm, adds trip-relative
.get_trend() so step_wise stays at ~90 °C without relying on the storm,
exposes the core polling state so acpm-tmu does not duplicate DT
parsing, and tunes the GS101 CPU thermal zones in gs101-tmu.dtsi. With
this series, Pixel 6 peaks at 91-99 °C under load (settling at 88-91 °C
with 0 hot hits) and 4-11 TMU interrupts per run:

- Poll CPU zones every 10 ms while throttling, add sustainable-power,
  and align switch-on and little-mitigate with the vendor DT (patch 1).
- Add the ACPM TMU set_hysteresis op, which the storm fix uses
  (patch 2).
- Expose thermal_zone_is_polled() (asserting @tz->lock) and record
  tz->prev_polled in thermal_zone_device_init() and
  thermal_zone_set_trips() so .set_trips() runs on polling transitions
  even if [low, high] is unchanged (patch 3).
- Report trip-relative trend in acpm-tmu (.get_trend(), returning
  THERMAL_TREND_STABLE at equality) so step_wise does not depend on the
  interrupt storm (patch 4, Fixes: 50a2c5d4062a).
- Collect the pending bits of all probes of a sensor group (patch 5).
- Stop the interrupt storm using slot 0 alone with unified INTEN,
  threshold and hysteresis rollback on IPC failure and a post-clear
  check for unpolled zones (patch 6, Fixes: 50a2c5d4062a).
- Keep the lower bound of the trip window working via FALL[0] while a
  zone is not polled (patch 7, Fixes: 50a2c5d4062a).

Merging across maintainer trees:
- Patch 1 via the Samsung SoC DT tree (stacks on "arm64: dts: exynos:
  gs101: raise critical trips"; no build dependency on patches 2-7).
- Patches 2-7 together via the thermal tree (with an Ack on patch 2
  from the Samsung/ACPM maintainers, or patch 2 via an immutable
  branch). Patch 4 depends on "thermal: gov_step_wise: avoid cur_state
  underflow"; patch 6 depends on patches 2, 3, 4 and 5; patch 7
  completes patch 6 for unpolled zones.
Patches with Fixes: carry Cc: stable+noautosel@kernel.org because they
depend on new ACPM/thermal helpers and unmerged prerequisites.

Prerequisites (sent separately):
- arm64: dts: exynos: gs101: raise critical trips (v4)
  https://lore.kernel.org/r/20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org
- thermal: gov_step_wise: avoid cur_state underflow
  https://lore.kernel.org/r/20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org

This series is based on next-20261211 (which includes
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling") plus
the two prerequisites above.

Measurements on Pixel 6 (Oriole):
Columns are TMU interrupts, peak temperature of cpucl2-thermal and busy
loop throughput on the two Cortex-X1 cores (M iter/s). Unless noted as
next-20261123/next-20261202 (earlier v2-v4 sweeps), runs below were
collected on next-20261208 (non-debug kernel):

Both Cortex-X1 cores loaded for 8 s:

  step_wise:
    base (next-20261208)      104-154  100-101 °C*  1.07-1.17
    + critical 115 °C         133-195  101 °C       1.08-1.16
    + .get_trend() (250 ms)   56-123   98-99 °C     1.01-1.11
    + storm/fall (250 ms DT)  2-21     94-100 °C    0.98-1.09
    Full Series (10 ms DT)    4        92-95 °C     0.97-1.08

  power_allocator:
    + critical 115 °C         214-464  83-90 °C     0.27-0.32
    + .get_trend() (250 ms)   208-1304 84-91 °C     0.27-0.52
    + storm/fall (250 ms DT)  28       80-82 °C     0.44
    Full Series (10 ms DT)    4        91-92 °C     0.88-0.90

* One base run stopped early at the 101 °C safety limit (105 °C critical).

All eight cores loaded for 60 s:

  step_wise:
    base (next-20261208)      4259 IRQs, stopped 101 °C at 30.1 s (18 hot)
    + critical 115 °C         1555-10789 102-103 °C 0.76 (steady 94-97)
    + .get_trend() (250 ms)   75-252   95-97 °C   0.61-0.65 (steady 89-91)
    + storm/fall (250 ms DT)  35-65    100-101 °C 0.59-0.63 (steady 89-91)
    Full Series (10 ms DT)    5-11     92-99 °C   0.57-0.61 (0 hot hits)
  power_allocator:
    Full Series (10 ms DT)    5        91-92 °C   0.55-0.57 (steady 88-91)

First 105-120 s after boot (non-debug): 31-77 TMU interrupts before the
storm fix, 6 with storm/fall on 250 ms DT, 19 on full series (10 ms DT).

On KASAN+lockdep (next-20261208 with pending gs101-ufs-phy-oob fixes;
max77759-wait-v3 is already in next-20261208, debug_locks: 1, splats=0):
- Boot TMU interrupts dropped from 2313 (with .get_trend()) to 124.
- Dual-X1 8 s (step_wise): 4-5 IRQs, 92 °C (94 °C trace), cdev_update
  transitions 225/510 and 236/497, 0.95-1.01 M iter/s.
- All-core 60 s (step_wise): 5 IRQs, 91 °C (100 °C initial trace spike,
  steady 89-91 °C), cdev_update transitions 791/3428, 0.54/0.56/0.41 M
  iter/s.
- Dual-X1 8 s (power_allocator): 4 IRQs, 91 °C (93 °C trace), 0.87.
- Live thermal core prev_polled check + unpolled FALL[0] pulses (hot
  69 °C, passive 88/92 °C): raising passive above [low, high] without
  changing the window re-invoked .set_trips(), armed FALL[0], and caught
  cooldown below 64 °C; 3 of 3 unpolled pulses updated 63 <-> 69-71 °C.
- User-space netlink thresholds (52.5 & 55 °C, CONFIG_THERMAL_NETLINK=y
  on non-debug): 3 of 3 cool-downs delivered THRESHOLD_DOWN (52 °C).
- Error paths: 6144 pass/fail firmware IPC combinations (both
  fail-before-apply and fail-after-apply/-ETIME) + prev_polled model
  verified in a host-side test harness.

Earlier v2-v4 sweeps on next-20261123/next-20261202 additionally checked
DT polling delays (250/50/20/10 ms; see patch 1) and 3 cycles of s2idle.
Not tested: suspend to RAM (deep), Pixel 6 Pro (Raven), and a parked
FALL[0] with probes colder than 10 °C (firmware floors at 10 °C).
Known limitation: while a zone sits at its hot trip, the TMU still
raises about 100 interrupts per second; they no longer wake the thermal
core on a polled zone.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v4:
- Split the standalone emergency fixes ("arm64: dts: exynos: gs101:
  raise critical trips" and "thermal: gov_step_wise: avoid cur_state
  underflow") out into separate submissions, and drop Cc: stable from
  this series.
- New patch 3 ("thermal: core: track polling state and expose
  thermal_zone_is_polled()"): expose thermal_zone_is_polled() (with
  @tz->lock asserted and a !CONFIG_THERMAL stub) and track
  tz->prev_polled (initialized to !!tz->polling_delay_jiffies) in
  thermal_zone_set_trips() instead of parsing /thermal-zones delays from
  DT in acpm-tmu.
- Patch 4 (was v3 patch 7, "add .get_trend()"): moved ahead of the storm
  fix and updated to return THERMAL_TREND_STABLE when sensor->temp ==
  trip->temperature to avoid flapping the cooling state on every poll.
  (Thanks Alexey Klimov and Sashiko AI review.)
- Patches 6-7 (were v3 patches 5-6): clear INTEN first when disabling
  interrupts, unify rollback in acpm_tmu_restore_hw_state() (including
  clearing INTEN before restoring a disabled state's thresholds if an
  enabling set_interrupt_enable() fails after firmware applied it),
  gate acpm_tmu_handle_irq() on has_hw_state and hw.inten, check
  !thermal_zone_is_polled(tz), and read temp after clear_tz_irq() under
  one sensor->lock acquisition.
- Rebase onto next-20261211 (which now includes
  "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling";
  all touched thermal/ACPM/DT files are identical to next-20261208).
- Re-verify measurements, prev_polled transitions, FALL[0] pulses, and
  netlink thresholds on Pixel 6 on next-20261208.
- Link to v3: https://lore.kernel.org/r/20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org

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
      arm64: dts: exynos: gs101: tune CPU thermal zones
      firmware: samsung: acpm: add TMU set_hysteresis op
      thermal: core: track polling state and expose thermal_zone_is_polled()
      thermal/drivers/samsung: acpm-tmu: add .get_trend()
      thermal/drivers/samsung: acpm-tmu: OR pending bits
      thermal/drivers/samsung: acpm-tmu: fix IRQ storm
      thermal/drivers/samsung: acpm-tmu: honour low if unpolled

 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  17 +-
 drivers/firmware/samsung/exynos-acpm-tmu.c         |  29 +-
 drivers/firmware/samsung/exynos-acpm-tmu.h         |   3 +
 drivers/firmware/samsung/exynos-acpm.c             |   1 +
 drivers/thermal/samsung/acpm-tmu.c                 | 382 ++++++++++++++++++---
 drivers/thermal/thermal_core.c                     |  21 ++
 drivers/thermal/thermal_core.h                     |   2 +
 drivers/thermal/thermal_trip.c                     |   7 +-
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |   3 +
 include/linux/thermal.h                            |   3 +
 10 files changed, 401 insertions(+), 67 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
prerequisite-message-id: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
prerequisite-patch-id: aeeb0fa4c441f01ab11df02ef05685085f8093d3
prerequisite-message-id: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
prerequisite-patch-id: 2bb50a521fee4e95155076b8a16667b6a4ce5d33

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

