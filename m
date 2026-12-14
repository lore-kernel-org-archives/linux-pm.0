Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232675;
	b=uErGYsMGKRbceN6OpfebECjVJxxOIuE/01VKP5mr2yqKuPpQ7RRtXMeZt2VLkQMc3hnm
	 vCAV1iJMUPxwbKhqj5Y4cgMyZ8rzhp+t2NzcZNKwL6HbKhJrzCGcJNAVFkEYL8QRz2lkM
	 UDntShymhh3y+yzXzoEg38UoZq+BBnjAhXo0Q0u60EWOuyBQ5DhwStN7LZdvvN4tnmalN
	 eQ1oBoKL/FKT8nQ+Z7sfEJF80FNBMj7J+huhf0zpkk1W8jgkfqz0DSQueIZUI6HinyIng
	 EtgbI7/Pt2eV8D6RvwqN0tihpnmQ65krHLcQ72aUDnoYVs9S2/m77T3fxOPScUECt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=n8R81ZE+bhJ4+XPpBAvUEe8Ddyu6ZekZJ6NNXw0C3nE=;
	b=15YkyaZKJoN6ByDF1Q+Q27QiLos4GSYIayfg9nRfunkPrBFxYbQtqg293BVW3/CeRojh
	 7WpTI6neCpD9f7OR0Q0u2omeT2Xwwk+7OaeCC30rJq8qeMjYWJZ8Eu+gOsJNvB/+EGmuw
	 q98F/HD/A0BwTRenXf7JbhquMBiEu7v+MWQSYykdy0CgKxBJoX9U3sjVgaQp54Iv5/vvJ
	 LhUh/Wozigb4vGF6jvmtxNy8JwZEG8X8vfNDX1/2eg9/iJ3bQHtdx6cJOD4MTOjUw6gfA
	 sjTggbqeSornoUP0xB0s9bbRog1CyX7QUq6HEYH+dSm3wgM5AQ2uh6Py6gkUH2/fu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XyS5KPBF;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0395606A32D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 07:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0395606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XyS5KPBF
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1389004b3a.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 23:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797232674; x=1797837474; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n8R81ZE+bhJ4+XPpBAvUEe8Ddyu6ZekZJ6NNXw0C3nE=;
        b=XyS5KPBFsFjeAF8tBWzVT8VzuIMkJ7X8qR/1WqspYvl6frlQO9IFaiguRn9xgjZL3C
         z99k6cFhZSER/1mjxPDhxyyQkLfiUclt8MRnHot9OfHXygFSP8J3HiejrgMIZxIJ2EKu
         TrlrncQ9lb0sbHInl2u04qlWpNRNXzl2Inx/xkCMNDFIEXQyw1PdXrbUW+8OmQbGvFmq
         aEkc1EYWhUEXpikOIupgCmkSeFklhxxL3FoUR54gU+vgLKoymrP4DXLF2AbCwXFxlW6D
         KClyAVEq1gpVNXSeYvLjbx+QtExJmiLZ/nD7Ryg6NKwu2Mui+IOOwAEM5UD38ozMakPG
         Z9sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232674; x=1797837474;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8R81ZE+bhJ4+XPpBAvUEe8Ddyu6ZekZJ6NNXw0C3nE=;
        b=otQP25D4ysYt1S1L9f/u26ieXLsFFSBrSIRcW0j66U8EOz3U+wrJbB5bZG33BeeIAO
         V9diEz8GwrdQNfktRqaZQdhRR94KVd6OxAHywVhFrPRusYU7gnbjHuJiM08+LSe1VeaR
         6PDLoqYT6t5CXTQfPYYnyP14leJRg50OmHFN+5J4yLssP3TSQ2uvhM9q0NDWDRsXh/Sx
         rzxUGAWHiP4Pnhpj3fxkocYTWCHtOWXfRvgJ43w76JgPDT87ji9Qrb5UEWimr/+pkX/j
         labXwo+dOGbD5nLm5KQ7nJPDLO3JlF83jiHbWic6xr4Pi+0TtHcV3g4+15ebDSLwkZmo
         REXQ==
X-Gm-Message-State: AB4q+uGfdpGC2xaRy37gmOmU07WMo1ulvs99Ne9c12TGvSHm00fmk/eX
	46lph8mnnpqW7hprBOKNxf2i7E2l7XWIHZ71B/gMK4R0zhe7BVO5jjHEt9J0Z5itsmU=
X-Gm-Gg: AZFdTZecXZglqSliw9ZGFy11d6WVQTLu0gYNTgNiQTEJG0qH4hQfVld5Ml4KvlMgPgh
	I7UPREuId0DSwzkVlIB5TKXlr/uLojcUVpMSa+hWqVPMWBByDFrqYqEzp9dgvJeaEyKB1S5rj3X
	grCL1S0RA8zcS0dBOvrbOG3P1LZ4kH5RgnJpxTeFYhimQ0q5jOdme534SEDVRfgFkC/R3Za9jqR
	NSutJzubRdmCpbByUjd0Fyaedt5kMHqKjW+bFI30zAJlDdMxurSlItvzeT5Iu4kdwvSq6egtANY
	uWUJeOnMe9usIe30as0sT3P3vIq4L8Ibmee2MUczvU54ajGrVEOxKRFXplQKg7WAz8koAOkXyUW
	99+GiJCsGhRi5YdkMIU3h1aluE8TtXhimeBT67ipBdo/a609UHR5dtDxu7rQfxX0FpbBI4zB1su
	z0QgcmnlW0gRnAOTEaJW8cLX7KArp0lpTW6DHWAaHqeiYPmktleh9Gi1JU0JrSjQLImaJZisVbm
	GAN3FNq+5Ye9zc401+r+DtyL1pB8hPeffTmidC0/n67HpQ51I2QJpoO/s7ZTvbvKcjaiBCIyZeG
	ZV9DHM0xMGlYBu1DBza2IArXUjHSWH9t3J1WIniFFX0AlUi0VxI=
X-Received: by 2002:a05:6a00:338f:b0:8e3:8df6:2d88 with SMTP id d2e1a72fcca58-8e9e6bf36a1mr3699559b3a.5.1797232673775;
        Sun, 13 Dec 2026 23:17:53 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ec129b812asm1151685b3a.32.2026.12.13.23.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:17:53 -0800 (PST)
Date: Mon, 14 Dec 2026 12:47:50 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>
Subject: [GIT PULL] cpufreq/arm updates for 7.5
Message-ID: <ax-YHnxVZhb-WLoi@vireshk-B250M-D3H>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git tags/cpufreq-arm-updates-7.5

for you to fetch changes up to 579ff0cb0937741c6cc2202f0bd5372ec4389865:

  rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData` (2026-12-14 11:35:10 +0530)

----------------------------------------------------------------
CPUFreq arm updates for 7.5

- Generic cpufreq rust cleanups and improvements (Bilal Hashim, Priya
  Bala Govindasamy, and Poil Zero).

- Miscellaneous driver cleaups / fixes (Haoxiang Li, Junlin Li,
  Krzysztof Kozlowski, Majid Hajiheidari, Manuel Ebner, Rajan Yadav,
  Stanislav Aleksandrov, Suyuan Wang, and Tian Xuechen).

- Add support for Tegra264 and other cleanups (Sumit Gupta).

----------------------------------------------------------------
Bilal Hashim (1):
      rust: cpufreq: mark Policy::data() as unsafe

Haoxiang Li (3):
      cpufreq: mediatek-hw: Release resources when hardware enable fails
      cpufreq: mediatek-hw: Clean up on frequency table creation failure
      cpufreq: spear: Fix clock reference leak in spear_cpufreq_target()

Junlin Li (1):
      cpufreq: apple-soc: release args.np after of_iomap()

Krzysztof Kozlowski (1):
      dt-bindings: cpufreq: qcom-cpufreq-nvmem: Simplify bindings

Majid Hajiheidari (1):
      dt-bindings: cpufreq: cpufreq-qcom-hw: Add SM6125 compatible

Manuel Ebner (2):
      cpufreq: longrun: fix typo in kernel-doc
      cpufreq: longrun: fix kernel-doc warning

Poil Zero (1):
      cpufreq: rcpufreq_dt: implement software boost support

Priya Bala Govindasamy (2):
      rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
      rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

Rajan Yadav (1):
      cpufreq: sun50i: Handle boards with the allwinner,sun50i-a133 compatible

Stanislav Aleksandrov (2):
      dt-bindings: cpufreq: qcom-hw: Document Halliday CPUFREQ hardware
      cpufreq: dt-platdev: Add Halliday to blocklist

Sumit Gupta (9):
      cpufreq: tegra194: move MPIDR read to CPU hotplug callback
      cpufreq: tegra194: remove duplicate counter sampling loops
      cpufreq: tegra194: add tegra_counter_delta helper
      cpufreq: tegra194: add per-SoC counter mask
      cpufreq: tegra194: split MMIO mapping from ACTMON offset
      dt-bindings: arm: nvidia: Document the Tegra264 CCPLEX cluster
      cpufreq: tegra194: derive frequency domain from device tree
      cpufreq: tegra194: Add support for Tegra264
      arm64: tegra: Add CCPLEX cluster node for Tegra264

Suyuan Wang (3):
      cpufreq: highbank: Put cpu clock if clk notifier registration fails
      cpufreq: kirkwood: Put clocks on error and in remove
      cpufreq: s5pv210: Fix resource leaks on probe error paths

Tian Xuechen (1):
      cpufreq: s5pv210: Release clock references on policy exit

 Documentation/devicetree/bindings/arm/tegra/nvidia,tegra-ccplex-cluster.yaml |  27 ++++++++-
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml               |   4 ++
 Documentation/devicetree/bindings/cpufreq/qcom-cpufreq-nvmem.yaml            |  78 ++++++++----------------
 arch/arm64/boot/dts/nvidia/tegra264.dtsi                                     |  21 +++++++
 drivers/cpufreq/Kconfig.arm                                                  |   4 +-
 drivers/cpufreq/apple-soc-cpufreq.c                                          |   6 +-
 drivers/cpufreq/cpufreq-dt-platdev.c                                         |   2 +
 drivers/cpufreq/highbank-cpufreq.c                                           |   1 +
 drivers/cpufreq/kirkwood-cpufreq.c                                           |  15 ++++-
 drivers/cpufreq/longrun.c                                                    |   4 +-
 drivers/cpufreq/mediatek-cpufreq-hw.c                                        |  31 ++++++----
 drivers/cpufreq/rcpufreq_dt.rs                                               |  13 ++--
 drivers/cpufreq/s5pv210-cpufreq.c                                            |  20 ++++++-
 drivers/cpufreq/spear-cpufreq.c                                              |   6 +-
 drivers/cpufreq/sun50i-cpufreq-nvmem.c                                       |   1 +
 drivers/cpufreq/tegra194-cpufreq.c                                           | 456 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------------------------------------
 rust/kernel/cpufreq.rs                                                       |  35 +++++++++--
 rust/kernel/opp.rs                                                           |   9 +++
 18 files changed, 522 insertions(+), 211 deletions(-)

-- 
viresh
