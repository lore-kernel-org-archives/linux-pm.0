Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365785;
	b=rrn1Wvo4cpjePw83zsdkYY4O5fRa0cu02ZWyWX7ITGQy4IWjZ908ysJV3IeWE76swdMU
	 vD5sy2WFtMNA8N1Z/rNySdFa1jZ8wY6Su8orvAdqLmpNw3iJY+qDwdleQ7noHZvaYaqHn
	 fpmfy0nqPvxGWTyJcvVOoOgjJnuGJ7LqMj41xPnNZVDqraO2I/Q4lmyRrt+OK9wxTq+Ei
	 o31POSVOg7K0/XDQw858vbTVwj4futdNMi71q2SKg+4jKgibp2eZSAI3oXGL718Una3Q2
	 R8zbNbhS7vHkCeMbeyIyLsNmuFy0u2O80OrnNAwd4RxX+hIf0D+SAIrwR1zKxk9wzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365785;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LWUW1m0DavdEpkWM31fCq9F58VppvwsqX7RpwEl2rnw=;
	b=DzO9dCCW7q2OlxXsrzZlDj4v40WSW8wXKf/72Ig4/7uxF6itaC9m1kny4tpg52k7hOFY
	 2svZuQLI6RPMsWH4/sE/s/TO8QvB2Qj+clobcFySSNKhKlM+RiTCwbIdrjywzl1CSNvx+
	 BrB1EXGh5s1zLdpww/Gu4h+3Of9EDAOWst6mrlF7SfrWcWw+n8aYY6I+lfsnCTsxAjtmg
	 h0m/O6GLmEHZyixrVGYB65NUgt4elsr2sYBw8GVKhDvi/I5avLAcnRALlRTqvSAz8ngDS
	 zpKJ24ih2sdHF8aqm8Vw5q7iT31Lb5jeDIdP6ZlWV/tsDQsE4CMq8jdMNai18SIoZ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LpKwW/yI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2494B606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 20:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpKwW/yI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBF11F01564
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 20:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365784;
	bh=LWUW1m0DavdEpkWM31fCq9F58VppvwsqX7RpwEl2rnw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LpKwW/yIDE9qzUc2uVEoAJfSgC7v7T4m+qDqFDiYhRph0UgE6S5JvbtquGbCzjYPi
	 pdRclOdNugjAOJdwFUnZREMCyLiDfIreUrTy0s7th1+Sm5BRLUI8jRNJLMXcXXNtNQ
	 LnKF6xSKP8jJiW4yymfTocg8VVKs+6/bGsdA90DU1/+80xC/Z45zu6rYn8ypeYfco+
	 O23RaYRFKWle+b8nq++WL9UuajkR97Q/rL9xkaQSOEe66HtglxQcmFfKpM6OnLCbLb
	 TU9iET/ptl5KBxl2RQzvhkwc2FzBRymwiLJwNZ8AElgSMH9KjR9RVetxQtcNrva17p
	 1GLA4owyjcLew==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b22635df33so12445551fa.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:16:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGXgMHQP9y7vKS2LlBxNRmYqaOTEMOQkFyPxhKVtdN9llbqnyDd/3D9N/yNybWpQyFjB8ZISxvYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFj53I0gm/RVjLJD/5aoqb3xDtV1+SmSzaSLNKK0PyOU91gcQPO
	WzaWu0UFWoc8zOMP4d23pU+1mekHbDOE5Gz1MCUsoxFjXU4VXvMOwXssWcQ4ylWl0lzHx3cb96H
	3xE1L0KFX4gJQy6K4uWldoM5JbB+VN9Q=
X-Received: by 2002:a05:6512:a81:b0:5c3:9cdc:ede1 with SMTP id
 2adb3069b0e04-5c54bedf91fmr107579e87.25.1797365782988; Tue, 15 Dec 2026
 12:16:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8c5df025-fd25-48b4-ba6e-a5159ccaee08@oss.qualcomm.com>
In-Reply-To: <8c5df025-fd25-48b4-ba6e-a5159ccaee08@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 21:16:10 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jeQuDQVDyCqZeFLh=_p5NL7tSf5FSdmxwbVdMFGa4VsA@mail.gmail.com>
X-Gm-Features: Aa3M54o-QkDLyDCAiYuCNmiHqDxDCh18qbWywY3PQ8VDhdNyzUhCo63ezcSEiAc
Message-ID: <CAJZ5v0jeQuDQVDyCqZeFLh=_p5NL7tSf5FSdmxwbVdMFGa4VsA@mail.gmail.com>
Subject: Re: [GIT PULL] thermal drivers for v7.5-rc1
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Lukasz Luba <Lukasz.Luba@arm.com>, 
	Zhang Rui <rui.zhang@intel.com>, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>, 
	Christian Loehle <christian.loehle@arm.com>, Christopher Hoover <ch@murgatroid.com>, 
	Cunhao Lu <1579567540@qq.com>, Ilia Snezhkov <iasnezhkov@gmail.com>, 
	Julian Braha <julianbraha@gmail.com>, Julius Bairaktaris <julius@bairaktaris.de>, 
	Lee Jones <lee@kernel.org>, Patrick Fischer <admin@tsv-stahl-riesa.de>, 
	Pengpeng Hou <hppiscas@163.com>, Sreeshankar K <sreeshankar0910@gmail.com>, 
	Stanislav Aleksandrov <lightofmysoul@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Xiangwu Lai <laixiangwu@cmss.chinamobile.com>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Yaohan Li <shunsheng1218@gmail.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux PM mailing list <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

On Tue, Dec 15, 2026 at 8:16=E2=80=AFPM Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com> wrote:
>
> Hi Rafael,
>
> please consider the following changes since commit
> 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:
>
>    Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)
>
> are available in the Git repository at:
>
>    git://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.git
> tags/thermal-v7.5-rc1
>
> for you to fetch changes up to b5766b1c196edb117fc9b36701a93d50393beb14:
>
>    dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible
> (2026-12-15 15:53:52 +0100)
>
> ----------------------------------------------------------------
> - Add Rockchip RK3308 and RK3572 TSADC support along with the
>    corresponding DT binding compatibles (Christopher Hoover, Cunhao Lu)
>
> - Document the Qualcomm Halliday TSENS compatible in the DT bindings
>    (Stanislav Aleksandrov)
>
> - Document the Amlogic C3 CPU thermal compatible as a T7 variant in
>    the DT bindings (Xianwei Zhao)
>
> - Replace the hardcoded CPU-to-cluster node mapping in the Qualcomm
>    LMh driver with per-SoC match data to support asymmetric cluster
>    layouts such as the 6+2 topology on SM7250 (Sreeshankar K)
>
> - Fix spurious CPU throttling on GS101 by programming the ACPM TMU
>    hardware throttling slot from the lowest active hot trip instead of
>    leaving it zeroed (Christian Loehle)
>
> - Fix the Exynos ACPM TMU system resume error handling, disable the
>    IRQ across system suspend/resume, implement the .change_mode()
>    callback to keep the hardware sensor state in sync with the thermal
>    core, and rely on devres for the probe error and remove teardown
>    (Tudor Ambarus)
>
> - Fix IRQ locking and error handling in the Exynos ACPM TMU threaded
>    handler, return -ENODATA for disabled sensors to avoid an endless
>    retry loop, and annotate the lockless sensor->enabled access
>    (Tudor Ambarus)
>
> - Add the missing REGMAP_MMIO and PM Kconfig dependencies for the
>    Exynos ACPM TMU driver and use the linux-pm mailing list in its
>    MAINTAINERS entry (Tudor Ambarus)
>
> - Rename the Exynos ACPM TMU platform driver to "exynos-acpm-tmu",
>    disable regmap locking for the INTPEND reads, and clean up the
>    Makefile, probe error logging and runtime PM error checks
>    (Tudor Ambarus)
>
> - Release parent-bound resources on probe failure, validate the sensor
>    count read from the DT, and disable the hardware on probe failure in
>    the QCom TSENS driver (Daniel Lezcano)
>
> - Do not arm QCom TSENS thresholds outside the hardware trip range to
>    prevent interrupt storms when there is no trip on one side of the
>    window (Julius Bairaktaris)
>
> - Write the never programmed LVTS_CALSCALE register and fix a 32-bit
>    overflow in the MT7988 temperature-to-raw conversion in the MediaTek
>    LVTS driver (Ilia Snezhkov)
>
> - Serialize the MediaTek LVTS set_trips() per controller, recompute
>    the shared thresholds across sensors, mask the interrupts before
>    updating the threshold registers, and skip sensors without a thermal
>    zone in the IRQ handler (Ilia Snezhkov)
>
> - Fix the Tegra114 SOC_THERM shifted_cp sign extension which broke the
>    GPU and memory thermal zones (Svyatoslav Ryhel)
>
> - Avoid the Tegra114 SOC_THERM intermediate calculation overflow, which
>    capped the readable temperature range, by using a lower precision
>    mode (Patrick Fischer)
>
> - Fix the teardown ordering in the Amlogic, i.MX8MM, Renesas RZ/G2L
>    and Broadcom Northstar drivers so the sensor is not disabled, clock
>    gated, held in reset or unmapped before the thermal zone is
>    unregistered (Arina Kharlamova)
>
> - Use pm_runtime_resume_and_get() in the i.MX91 .change_mode()
>    callback so the registers are not accessed before the device has
>    resumed and the usage count is balanced on error (Lee Jones)
>
> - Check for sensors before reading the calibration fuses in the
>    Renesas R-Car Gen3 driver to prevent a NULL pointer dereference
>    (Yaohan Li)
>
> - Fix a device_node reference leak on the Airoha EN7581 probe error
>    path (Xiangwu Lai)
>
> - Select REGMAP_MMIO for the Armada, QCom TSENS and Allwinner sun8i
>    drivers to fix build failures (Pengpeng Hou)
>
> - Use signed integers for the thermal zone coefficients property in
>    the DT bindings since the slope and offset can be negative
>    (Daniel Lezcano)
>
> - Remove the dead thermal-fw.c and thermal_fw.c files which were added
>    by accident (Julian Braha)
>
> ----------------------------------------------------------------
> Arina Kharlamova (4):
>        thermal/drivers/amlogic: Disable the sensor after the zone is gone
>        thermal/drivers/imx8mm: Keep the clock on until the zones are
> unregistered
>        thermal/drivers/rzg2l: Release the TSU after the thermal zone is g=
one
>        thermal/drivers/broadcom: Unmap PVTMON after the zone is gone
>
> Christian Loehle (1):
>        thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling
>
> Christopher Hoover (2):
>        dt-bindings: rockchip-thermal: Add RK3308 compatible
>        thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
>
> Cunhao Lu (2):
>        dt-bindings: thermal: rockchip: Add RK3572
>        thermal/drivers/rockchip: Add RK3572 support
>
> Daniel Lezcano (4):
>        thermal/drivers/qcom/tsens: Release parent resources on probe fail=
ure
>        thermal/drivers/qcom/tsens: Validate the sensor count before
> initialization
>        thermal/drivers/qcom/tsens: Disable hardware on probe failure
>        dt-bindings: thermal: Use signed integers for coefficients
>
> Ilia Snezhkov (5):
>        thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in
> lvts_ctrl_configure()
>        thermal/drivers/mediatek/lvts: Fix 32-bit overflow in
> lvts_temp_to_raw_mt7988()
>        thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per
> controller
>        thermal/drivers/mediatek/lvts: Recompute shared trips and mask fir=
st
>        thermal/drivers/mediatek/lvts: Skip sensors without thermal zone
> in IRQ handler
>
> Julian Braha (1):
>        thermal/drivers: Remove dead thermal_fw files
>
> Julius Bairaktaris (1):
>        thermal/drivers/qcom/tsens: Do not arm a threshold outside the
> trip range
>
> Lee Jones (1):
>        thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
> imx91_tmu_change_mode()
>
> Patrick Fischer (1):
>        thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on
> Tegra114
>
> Pengpeng Hou (3):
>        thermal/drivers/sun8i: Select REGMAP_MMIO
>        thermal/drivers/qcom/tsens: Select REGMAP_MMIO
>        thermal/drivers/armada: Select REGMAP_MMIO
>
> Sreeshankar K (1):
>        thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mapping=
s
>
> Stanislav Aleksandrov (1):
>        dt-bindings: thermal: qcom-tsens: Document the Halliday
> Temperature Sensor
>
> Svyatoslav Ryhel (1):
>        thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension
>
> Tudor Ambarus (15):
>        thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMA=
L
>        thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL
>        thermal/drivers/samsung: acpm-tmu: Fix acpm_tmu_resume() error
> handling
>        thermal/drivers/samsung: acpm-tmu: Disable IRQ across system
> suspend/resume
>        thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callba=
ck
>        thermal/drivers/samsung: acpm-tmu: Rely on devres for probe error
> and remove teardown
>        thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is
> disabled
>        thermal/drivers/samsung: acpm-tmu: Annotate lockless
> sensor->enabled access
>        thermal/drivers/samsung: acpm-tmu: Fix IRQ locking and error handl=
ing
>        MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM
> thermal driver
>        thermal/drivers/samsung: acpm-tmu: Rename platform driver to
> "exynos-acpm-tmu"
>        thermal/drivers/samsung: Drop redundant composite object in Makefi=
le
>        thermal/drivers/samsung: acpm-tmu: Disable regmap locking for
> MMIO INTPEND reads
>        thermal/drivers/samsung: acpm-tmu: Clean up probe error logging
>        thermal/drivers/samsung: acpm-tmu: Simplify
> pm_runtime_resume_and_get() error checks
>
> Xiangwu Lai (1):
>        thermal/drivers/airoha: Fix device_node leak in
> en7581_thermal_probe()
>
> Xianwei Zhao (1):
>        dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible
>
> Yaohan Li (1):
>        thermal/drivers/rcar_gen3: Check for sensors before reading the fu=
ses
>
>   .../bindings/thermal/amlogic,thermal.yaml          |   4 +
>   .../devicetree/bindings/thermal/qcom-tsens.yaml    |   1 +
>   .../bindings/thermal/rockchip-thermal.yaml         |   3 +
>   .../devicetree/bindings/thermal/thermal-zones.yaml |   2 +-
>   MAINTAINERS                                        |   2 +-
>   drivers/thermal/Kconfig                            |   2 +
>   drivers/thermal/airoha_thermal.c                   |   4 +-
>   drivers/thermal/amlogic_thermal.c                  |  25 +-
>   drivers/thermal/broadcom/ns-thermal.c              |  25 +-
>   drivers/thermal/imx8mm_thermal.c                   |  17 +-
>   drivers/thermal/imx91_thermal.c                    |   2 +-
>   drivers/thermal/mediatek/lvts_thermal.c            | 220 +++++++++-----=
-
>   drivers/thermal/qcom/Kconfig                       |   1 +
>   drivers/thermal/qcom/lmh.c                         |  63 ++++-
>   drivers/thermal/qcom/tsens.c                       |  98 ++++++-
>   drivers/thermal/renesas/rcar_gen3_thermal.c        |   9 +-
>   drivers/thermal/renesas/rzg2l_thermal.c            |  35 ++-
>   drivers/thermal/rockchip_thermal.c                 |  54 ++++
>   drivers/thermal/samsung/Kconfig                    |   2 +
>   drivers/thermal/samsung/Makefile                   |   3 +-
>   drivers/thermal/samsung/acpm-tmu.c                 | 308
> +++++++++++----------
>   drivers/thermal/tegra/soctherm-fuse.c              |  17 +-
>   drivers/thermal/tegra/soctherm.c                   |  21 +-
>   drivers/thermal/tegra/soctherm.h                   |   6 +
>   drivers/thermal/tegra/tegra114-soctherm.c          |   4 +-
>   drivers/thermal/thermal-fw.c                       |  12 -
>   drivers/thermal/thermal_fw.c                       |  97 -------
>   27 files changed, 596 insertions(+), 441 deletions(-)
>   delete mode 100644 drivers/thermal/thermal-fw.c
>   delete mode 100644 drivers/thermal/thermal_fw.c

Pulled, thanks!
