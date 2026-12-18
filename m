Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797637890;
	b=pRV9GbGYT9nlVHb6nwUJ6cf6KZYxt2206WB5WZf5P7HPvGLfpJaeY/ao5uGYRBnlblOO
	 FCBmh1L/hbttVSlq03DZ63XioewrVlF8asmB4KV5sjDJwklo+RUcq4Q3tBNSbkM+elS2w
	 OJ7VRK6qPtxdWvZrH0aSSSsj/uDJC4OtIaVMEXdoFFrzNRuWkrnvBaJkjuVV3xTsOuel+
	 /g1HbJJ8gEEyvFeDHe7riB9+lAMah/bJrkIT7Z+1aKQCULexmqFZF4ZYu/qpF3s2SJV71
	 Ow4wj4PCRp2vpOjhTSCeWJg8DYWXQJP+OejX8j+t4zFGoiI+zjoTPtBZbPzm0+g1Ueg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
	b=JAUw9zMEHFWF5+xoygY9La7abM5D2NMCECIu4oJFewEbK4Sdnf3CqQoQ1erLs7S54rbb
	 uIwa6smVAOpTS2kQyYFTcYoHUGgcW5kEJ/iBR3Xk6f/g2Qe9/QBctm++oX+bX7q57pPyz
	 o+jk6qqcHyNf5CJXjQ562pZ44gG837bvo5rbgo4qEOqUoyi/HE/W0ORWNFvRbtycLrtg5
	 uzmS+zyHU/Cn/k/L/9wq/FNefvS4UptUxd6a+5ViEt/KkKCLLavt2oCJRG559xyDtiSGi
	 qkRz2AbU1eRfsDtGvu1URZKciWIBFeKeDN9CQA9Hi4SoxufF0XKhZQ1Xs0TEJQFv6ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p213QpIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF31606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF31606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p213QpIg
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so15810821fa.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:51:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797637887; cv=none;
        d=google.com; s=arc-20260327;
        b=H2f0NaYh0gSxujmHHEfKB+O6QubYp0O5eKtG6OW6Xe/GlSOpnXCBnlhqvGC6GnEQUt
         J8jFDa4282uKddQQd5R/l7tBLMtId5vkR+ajgW3BS+fwTKH7zQ4t9R8G6NDvYK8YzinY
         VLkRXNT6MC8+DAqZoSTCAcfdCN1tXlXPX+atd33d97bFCnDucSfB5c99CGnU5B/zg3ez
         tXmpWXTqsf19p39h0pg+53fxCPsNP7BtVr+t5BWDvSwwXO4MJrkNTQhIAguLiYa37p5d
         awsCCyZ5spsR6qmC3V2Y6Rc0c81SgQcpepE9b+AigRvUjmMdbqJA3ummkce8hbMu9e+Q
         OkGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        fh=sUzYmtQ3HvTkl0IVEHOJ0hIVLaP6qXUW0Oj3cP712xw=;
        b=l1Jkeb3SQC9+KD0nLQJI04Pz4Xn+kwD2E0whz4VdZOnrsGiDt24T6158uu1GlYwCpY
         VR8yM25tjNdT3uEeuwMccyPa+aMSSFnvUM/vEvhJBMR+uvpCkHPj01c5bvSUlfMH8Jiu
         8LbXJHxtRz6HkyZeBX8j5hAFjYqc+n81GoDtPSmG0uVYUrQbsWhHoTsW7gRjUjMRfPBM
         TPVvZ7ssByWklrkqlZKfT/cueyJRMHki3njTKEDPjirNu2Vwdq2L3GinzpNXzZCbYAXa
         dJYmYULTK1G/sQHt6xmtNK91kVu+c8yuhNvbSjy22klSNdHSmNxzSVxux/buSi/HXK1e
         5gGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797637887; x=1798242687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        b=p213QpIglTFMNoi9PrLHNf1nLPYLJ/kJx0nXRqRFWCkCFfAzmLS/dY09hoKG6VffT0
         m1/unnkO2+ty+gcKsowGQ4d+QCQbtiZY1b1h2uSHnu4kduiRksfE0yIllyj5iYU6n7wr
         qv+6IEZiXMCma6C5kURi7wzLrXKB3tl/s9/pqGQdJga6pkvWCkFbe5DA5fZTDo45Vhfo
         RPKPn3flzrbLxf1EFHPvqL5NWSHwbvERj7wOGY85pWl84BWghoecJkNECBrhM6oyoHHo
         bOE7kqYssw3X34uRayI+UmuJFRlvY43TvYLglHxzYb45zRyFwZliktMaCO0ikyr77Gek
         cghw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637887; x=1798242687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        b=IPLsMvqwhIW/INrelYt9PCoSWOr7HVlQy8XTmhkekAFcgRYmgJ9xbuPqSiYglEnGQN
         rm95XyaXCWws7Z9zHBOeXM+u2O4DxkorrQXQpPwzvktq1aOsWYWsMFuHsmKIS38WuYYd
         IQt7Q+xN15e+Lo9r5oxRT8X6/04UVLpeNCduYKo+N0kRcx0n0UXUjjyJC2YXfC6JDR+J
         6HnUYjTAkjL9Cr6M+8xIW/LIPd+oLskW6HmSmRu3OPGgYi6mCrVK/LNJxX1ZyVw86oHP
         U8ZkN8GtuDnd+awBQSa+tI2UzXaiOYdgmkF7ZwGWC4Giq6eFHkZweO8knYUw5rmT7TUQ
         3W3Q==
X-Gm-Message-State: AB4q+uFEMQAsmdH1lG2OtHJxiipBN1VhjvNrl9FvQ6KFECiwL3KVNBax
	WjLf2eju6Mj/tk4ChZ/HcyEaPvL0mHf2jFEFhITdwvhVpCgU4Hn7KoOFQAuGlnyycY94P05TDvj
	8/xxWvDsH20j/quxlrik/jC+1k1Z6MzM=
X-Gm-Gg: AZFdTZcS6pPK9BFUBQY7xWQwYbZGN8cvtwpNBjIwiwu2VIXUn61yk9MOJo+XLPJfLKT
	5uxqbzlLb/whgoVBtlV6WCuEeoo4ECG7G370ll/D5Oisgl5kJ+Rp6G+wnvWVlYqlKhT6q4pPgrw
	EkbLNhUXYBZhXUhIZ1WxxvDGE3Kj5b6Wl4JW8QvAbJz5Gr5dKMA/Bk+eNFGKTRyMOfGod8/rE1Z
	WaGfrrZ966g74Kx39dViNpY0Lm5zJVP1d3Q1pjrisk7KUoKA8euVh3gmum69csItI1P14XbYNs0
	HlW7Immz2R6SpvbBn4Vu1S2vLNsCJH8RgTgRywBqMvXBqvWwWGwiY7ZNZZKQXwj5qmL/5C0URAq
	hFZzrAfVq6lj0Fz20iSaniA7I4q14fAm5JjqZy7KHdFaR4Eah7/dblrDJ9YPl
X-Received: by 2002:a2e:ac05:0:b0:3af:e24a:38e5 with SMTP id
 38308e7fff4ca-3bba6c7ac6amr16753061fa.26.1797637886978; Fri, 18 Dec 2026
 15:51:26 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Rafa=C5=82_Wysocki?= <rjwysocki@gmail.com>
Date: Sat, 19 Dec 2026 00:51:11 +0100
X-Gm-Features: Aa3M54p6xnHIpsAqXcWY5g6eaNY2pOuB3P9kqzm12_y7Vj5u3DxwygQR5HTqOgY
Message-ID: <CAJZ5v0gD31cgcbQJtQSoBDD8JyzMmB5xUygzBWZ7OGt4m3f_yw@mail.gmail.com>
Subject: [GIT PULL] Thermal control updates for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

This is sent early because I will be mostly offline for the next two
weeks.

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 thermal-7.5-rc1

with top-most commit d07087a96e3c6b823f7257ab162401fba4537682

 Merge branch 'thermal-intel-dpti'

on top of commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

 Linux 7.4-rc7

to receive thermal control updates for 7.5-rc1.

The largest single set of changes here is the Intel Direct Package-level
Thermal Interrupt (DPTI) support update to allow the target CPU for
package-level thermal interrupts to be selected instead of always using
the first CPU in the given package as the target one.  It also adds
a sysfs interface for user space to select target CPUs.

The Samsung acpm-tmu driver fixes and cleanups are also quite
significant in size, but they are more or less assorted updates.

New chips, RK3308 and RK3572, are now supported by the rockchip
thermal driver and there are new CPU models (Meteor Lake and Lunar
Lake) for intel_tcc_cooling.  Also there is a new device ID, 200
series PCH-H, for intel_pch_thermal.

The rest is fixes and cleanups, mostly in drivers, but also in the
core and tools.

Specifics:

 - Allow user space to select target CPUs for package-level thermal
   interrupts in Intel processors via sysfs and update automatic
   selection of the target CPU to avoid CPUs isolated at boot through
   the nohz_full and isolcpus=3Dnohz command-line options (Ricardo Neri)

 - Avoid cur_state underflow in the Step-wise thermal governor (Andr=C3=A9
   Draszik)

 - Fix truncated cooling state transition labels in thermal debugfs
   output (Sumeet Pawnikar)

 - Fix trip restore on resume in the processor_thermal part of the Intel
   int340x thermal driver (Weidong Wang)

 - Apply balanced params while balanced profile is active in the
   soc_slider part of the Intel int340x thermal driver (Srinivas
   Pandruvada)

 - Add a hidden choice to the platform profile interface in the
   soc_slider part of the Intel int340x thermal driver (Srinivas
   Pandruvada)

 - Add Meteor Lake and Lunar Lake CPU models to the intel_tcc_cooling
   thermal driver (Dennis Chen)

 - Add 200 series PCH-H device ID to intel_pch_thermal (Magnus Leatti)

 - Use clamp() in pkg_temp_thermal_device_add(), use guard(mutex) to
   simplify the code in the Intel powerclamp thermal driver and return
  -ENOMEM on allocation failure in that driver (Thorsten Blum)

 - Make the Intel HFI thermal driver disable HFI on shutdown and kexec
   to prevent firmware from corrupting memory (Jez Ng)

 - Do not log an error on unsupported CPUs in the Intel powerclamp
   thermal driver (Breno Leitao)

 - Fix missing NULL checks in configuration_default_init() and in
   configuration_init() in the thermometer thermal utility (YanLong Dai)

 - Prevent the tmon thermal utility from allowing a local attacker to
   clobber files via a symlink in /var/tmp (Lee Jones)

 - Add Rockchip RK3308 and RK3572 TSADC support along with the
   corresponding DT binding compatibles (Christopher Hoover, Cunhao Lu)

 - Document the Qualcomm Halliday TSENS compatible in the DT bindings
   (Stanislav Aleksandrov)

 - Document the Amlogic C3 CPU thermal compatible as a T7 variant in
   the DT bindings (Xianwei Zhao)

 - Replace the hardcoded CPU-to-cluster node mapping in the Qualcomm
   LMh driver with per-SoC match data to support asymmetric cluster
   layouts such as the 6+2 topology on SM7250 (Sreeshankar K)

 - Fix spurious CPU throttling on GS101 by programming the ACPM TMU
   hardware throttling slot from the lowest active hot trip instead of
   leaving it zeroed (Christian Loehle)

 - Fix the Exynos ACPM TMU system resume error handling, disable the
   IRQ across system suspend/resume, implement the .change_mode()
   callback to keep the hardware sensor state in sync with the thermal
   core, and rely on devres for the probe error and remove teardown
   (Tudor Ambarus)

 - Fix IRQ locking and error handling in the Exynos ACPM TMU threaded
   handler, return -ENODATA for disabled sensors to avoid an endless
   retry loop, and annotate the lockless sensor->enabled access
   (Tudor Ambarus)

 - Add the missing REGMAP_MMIO and PM Kconfig dependencies for the
   Exynos ACPM TMU driver and use the linux-pm mailing list in its
   MAINTAINERS entry (Tudor Ambarus)

 - Rename the Exynos ACPM TMU platform driver to "exynos-acpm-tmu",
   disable regmap locking for the INTPEND reads, and clean up the
   Makefile, probe error logging and runtime PM error checks
   (Tudor Ambarus)

 - Release parent-bound resources on probe failure, validate the sensor
   count read from the DT, and disable the hardware on probe failure in
   the QCom TSENS driver (Daniel Lezcano)

 - Do not arm QCom TSENS thresholds outside the hardware trip range to
   prevent interrupt storms when there is no trip on one side of the
   window (Julius Bairaktaris)

 - Write the never programmed LVTS_CALSCALE register and fix a 32-bit
   overflow in the MT7988 temperature-to-raw conversion in the MediaTek
   LVTS driver (Ilia Snezhkov)

 - Serialize the MediaTek LVTS set_trips() per controller, recompute
   the shared thresholds across sensors, mask the interrupts before
   updating the threshold registers, and skip sensors without a thermal
   zone in the IRQ handler (Ilia Snezhkov)

 - Fix the Tegra114 SOC_THERM shifted_cp sign extension which broke the
   GPU and memory thermal zones (Svyatoslav Ryhel)

 - Avoid the Tegra114 SOC_THERM intermediate calculation overflow, which
   capped the readable temperature range, by using a lower precision
   mode (Patrick Fischer)

 - Fix the teardown ordering in the Amlogic, i.MX8MM, Renesas RZ/G2L
   and Broadcom Northstar drivers so the sensor is not disabled, clock
   gated, held in reset or unmapped before the thermal zone is
   unregistered (Arina Kharlamova)

 - Use pm_runtime_resume_and_get() in the i.MX91 .change_mode()
   callback so the registers are not accessed before the device has
   resumed and the usage count is balanced on error (Lee Jones)

 - Check for sensors before reading the calibration fuses in the
   Renesas R-Car Gen3 driver to prevent a NULL pointer dereference
   (Yaohan Li)

 - Fix a device_node reference leak on the Airoha EN7581 probe error
   path (Xiangwu Lai)

 - Select REGMAP_MMIO for the Armada, QCom TSENS and Allwinner sun8i
   drivers to fix build failures (Pengpeng Hou)

 - Use signed integers for the thermal zone coefficients property in
   the DT bindings since the slope and offset can be negative
   (Daniel Lezcano)

 - Remove the dead thermal-fw.c and thermal_fw.c files which were added
   by accident (Julian Braha)

This material had a merge conflict in linux-next with the tip tree:

https://lore.kernel.org/lkml/awW15Y9UfTqy_AyB@sirena.org.uk/

Thanks!


---------------

Andr=C3=A9 Draszik (1):
      thermal: gov_step_wise: avoid cur_state underflow

Arina Kharlamova (4):
      thermal/drivers/amlogic: Disable the sensor after the zone is gone
      thermal/drivers/imx8mm: Keep the clock on until the zones are unregis=
tered
      thermal/drivers/rzg2l: Release the TSU after the thermal zone is gone
      thermal/drivers/broadcom: Unmap PVTMON after the zone is gone

Breno Leitao (1):
      thermal: intel: powerclamp: Do not log an error on unsupported CPUs

Christian Loehle (1):
      thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling

Christopher Hoover (2):
      dt-bindings: rockchip-thermal: Add RK3308 compatible
      thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver

Cunhao Lu (2):
      dt-bindings: thermal: rockchip: Add RK3572
      thermal/drivers/rockchip: Add RK3572 support

Daniel Lezcano (4):
      thermal/drivers/qcom/tsens: Release parent resources on probe failure
      thermal/drivers/qcom/tsens: Validate the sensor count before
initialization
      thermal/drivers/qcom/tsens: Disable hardware on probe failure
      dt-bindings: thermal: Use signed integers for coefficients

Dennis Chen (1):
      thermal: intel: intel_tcc_cooling: Add Meteor Lake and Lunar
Lake CPU models

Ilia Snezhkov (5):
      thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in
lvts_ctrl_configure()
      thermal/drivers/mediatek/lvts: Fix 32-bit overflow in
lvts_temp_to_raw_mt7988()
      thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per control=
ler
      thermal/drivers/mediatek/lvts: Recompute shared trips and mask first
      thermal/drivers/mediatek/lvts: Skip sensors without thermal zone
in IRQ handler

Jez Ng (1):
      thermal: intel: hfi: Disable HFI on shutdown and kexec

Julian Braha (1):
      thermal/drivers: Remove dead thermal_fw files

Julius Bairaktaris (1):
      thermal/drivers/qcom/tsens: Do not arm a threshold outside the trip r=
ange

Lee Jones (2):
      tools/thermal/tmon: Open log file with O_NOFOLLOW before
validating and truncating
      thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
imx91_tmu_change_mode()

Magnus Leatti (1):
      thermal: intel: intel_pch_thermal: Add 200 series PCH-H device ID

Patrick Fischer (1):
      thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on Tegra1=
14

Pengpeng Hou (3):
      thermal/drivers/sun8i: Select REGMAP_MMIO
      thermal/drivers/qcom/tsens: Select REGMAP_MMIO
      thermal/drivers/armada: Select REGMAP_MMIO

Ricardo Neri (13):
      thermal: intel: Keep directed package interrupts off after
syscore shutdown
      thermal: intel: Prefix log messages via pr_fmt()
      thermal: intel: Move the sysfs device helpers next to their callers
      thermal: intel: dpti: Adopt the dpti_ prefix and the owner terminolog=
y
      thermal: intel: dpti: Tear down DPTI only during boot
      thermal: intel: dpti: Introduce struct dpti_pkg for per-package state
      thermal: intel: dpti: Configure the local CPU by value
      thermal: intel: dpti: Factor the programming sequence out into a help=
er
      thermal: intel: dpti: Program the directed interrupt on the target CP=
U
      thermal: intel: dpti: Add rank-based owner selection
      thermal: intel: dpti: Serialize updates to the directed interrupt sta=
te
      thermal: intel: dpti: Avoid nohz_full CPUs when possible
      thermal: intel: dpti: Add sysfs control of interrupt owner

Sreeshankar K (1):
      thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings

Srinivas Pandruvada (2):
      thermal: intel: int340x: Add 'quiet' to hidden choices of SoC power s=
lider
      thermal: intel: int340x: soc_slider: Apply balanced params while
balanced is active

Stanislav Aleksandrov (1):
      dt-bindings: thermal: qcom-tsens: Document the Halliday Temperature S=
ensor

Sumeet Pawnikar (1):
      thermal/debugfs: Fix truncated cooling state transition labels

Svyatoslav Ryhel (1):
      thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension

Thorsten Blum (3):
      thermal: intel: powerclamp: Return -ENOMEM on allocation failure
      thermal: intel: powerclamp: Use guard(mutex) to simplify the code
      thermal: intel: Use clamp() in pkg_temp_thermal_device_add()

Tudor Ambarus (15):
      thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMAL
      thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL
      thermal/drivers/samsung: acpm-tmu: Fix acpm_tmu_resume() error handli=
ng
      thermal/drivers/samsung: acpm-tmu: Disable IRQ across system
suspend/resume
      thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callback
      thermal/drivers/samsung: acpm-tmu: Rely on devres for probe
error and remove teardown
      thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is dis=
abled
      thermal/drivers/samsung: acpm-tmu: Annotate lockless
sensor->enabled access
      thermal/drivers/samsung: acpm-tmu: Fix IRQ locking and error handling
      MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM
thermal driver
      thermal/drivers/samsung: acpm-tmu: Rename platform driver to
"exynos-acpm-tmu"
      thermal/drivers/samsung: Drop redundant composite object in Makefile
      thermal/drivers/samsung: acpm-tmu: Disable regmap locking for
MMIO INTPEND reads
      thermal/drivers/samsung: acpm-tmu: Clean up probe error logging
      thermal/drivers/samsung: acpm-tmu: Simplify
pm_runtime_resume_and_get() error checks

Weidong Wang (1):
      thermal: int340x: processor_thermal: Fix trip restore on resume

Xiangwu Lai (1):
      thermal/drivers/airoha: Fix device_node leak in en7581_thermal_probe(=
)

Xianwei Zhao (1):
      dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible

YanLong Dai (2):
      tools/thermal/thermometer: Fix missing NULL check in
configuration_default_init()
      tools/thermal/thermometer: Fix missing NULL check in configuration_in=
it()

Yaohan Li (1):
      thermal/drivers/rcar_gen3: Check for sensors before reading the fuses

---------------

 Documentation/ABI/testing/sysfs-devices-system-cpu |  40 ++
 .../bindings/thermal/amlogic,thermal.yaml          |   4 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |   1 +
 .../bindings/thermal/rockchip-thermal.yaml         |   3 +
 .../devicetree/bindings/thermal/thermal-zones.yaml |   2 +-
 MAINTAINERS                                        |   2 +-
 drivers/thermal/Kconfig                            |   2 +
 drivers/thermal/airoha_thermal.c                   |   4 +-
 drivers/thermal/amlogic_thermal.c                  |  25 +-
 drivers/thermal/broadcom/ns-thermal.c              |  25 +-
 drivers/thermal/gov_step_wise.c                    |   8 +-
 drivers/thermal/imx8mm_thermal.c                   |  17 +-
 drivers/thermal/imx91_thermal.c                    |   2 +-
 .../int340x_thermal/processor_thermal_device_pci.c |   5 +-
 .../int340x_thermal/processor_thermal_soc_slider.c |  77 ++-
 drivers/thermal/intel/intel_hfi.c                  |  50 +-
 drivers/thermal/intel/intel_pch_thermal.c          |   3 +
 drivers/thermal/intel/intel_powerclamp.c           |  90 +--
 drivers/thermal/intel/intel_tcc_cooling.c          |   3 +
 drivers/thermal/intel/therm_throt.c                | 739 ++++++++++++++++-=
----
 drivers/thermal/intel/x86_pkg_temp_thermal.c       |   2 +-
 drivers/thermal/mediatek/lvts_thermal.c            | 220 +++---
 drivers/thermal/qcom/Kconfig                       |   1 +
 drivers/thermal/qcom/lmh.c                         |  63 +-
 drivers/thermal/qcom/tsens.c                       |  98 ++-
 drivers/thermal/renesas/rcar_gen3_thermal.c        |   9 +-
 drivers/thermal/renesas/rzg2l_thermal.c            |  35 +-
 drivers/thermal/rockchip_thermal.c                 |  54 ++
 drivers/thermal/samsung/Kconfig                    |   2 +
 drivers/thermal/samsung/Makefile                   |   3 +-
 drivers/thermal/samsung/acpm-tmu.c                 | 308 +++++----
 drivers/thermal/tegra/soctherm-fuse.c              |  17 +-
 drivers/thermal/tegra/soctherm.c                   |  21 +-
 drivers/thermal/tegra/soctherm.h                   |   6 +
 drivers/thermal/tegra/tegra114-soctherm.c          |   4 +-
 drivers/thermal/thermal-fw.c                       |  12 -
 drivers/thermal/thermal_debugfs.c                  |  11 +-
 drivers/thermal/thermal_fw.c                       |  97 ---
 tools/thermal/thermometer/thermometer.c            |  21 +-
 tools/thermal/tmon/tmon.c                          |  36 +-
 40 files changed, 1420 insertions(+), 702 deletions(-)
