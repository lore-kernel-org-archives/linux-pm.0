Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130768;
	b=id/sa0wftneDB+8wSuu4rUR0ljCaN8ZK3Zm6AO20KRIDbuQNhaI016nAhG2bTShHzc5F
	 jHgGxAlDW4RLMH5kQsUWlDCZq6LVoQrHR6shYVkt2GiWbfNBLzMqDf14Njer+VySFdW8T
	 AyOr6fIodpZ8SaJ0tKyB6EjsGmrM+4VEBPgAwpNOm24wuiYbvAIM4CLcKHAaStJeIgpwh
	 HGp4n5vm/niQv0wjrRgh6BAxctYZhwEMSMpSrVyL83Bf83K3VLOxyy5Pndv5Rxs9nHJ2b
	 H6yXgK5vpeYOqLv0GJln/if0wPEyTPDdtLDKC3jlKaAh92W3o9ccPgHhl3BUqq3NU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
	b=zvx0Gw/2sspo6WXfIjg6QPbmiqSYzS3P3QXe+RvNp/uHxIJ1Gd4YEO1tcDR0qJLyXBk+
	 4VhXtaRZsWyFojTascFWZBjUpe8Fa2TQxsPV1H53rkOczr5wNM7CmlMUpqzZ8RJBniZay
	 nocWfZHQtlmZlPNireXn7msopbYWgQW1EWLI+TH8LC06Gj1miez9o9AysTFL4ZEvti77U
	 x1qqgmIv+img8IyrwFSvFvJLjIWUSo+PrlZLfT50Y5IDxYv4YlQl4jIgL0TqlRQ9a1bgC
	 tYT3qUoNuhrTIJhRCxjqs8/Vqt1JlVsFMsIh/bLMcXLA6+n9UIpKx8tQqT8ERiWkZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3/xRZqU";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11374606A31F
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11374606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3/xRZqU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21976615e9.2
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130765; x=1798735565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=p3/xRZqUAdDEQMGF89KrokCPtlnxMZitAVjeOtUVcIZBmGcJJqGj/FtUIaHuAudBLS
         09co19lzArikhnUs4fZRhpxpmbJV5Nglbe/IhklKHNQP8x5EZ+rdV5Y18dvmhfIP7MpA
         odY/O0teahonTUjCiHGtbDsWptyfAxeLgq0vCHdsxIl6crKC2isLDFBRtTIJoTY1kQXt
         gYcUKDBkKSAxbOWd9omk5yW+ngsFwIYhyGpdOl2kSfjQCAQyITUeN9ABMOIpR4urlObY
         GcJAQNlOgAOaLXHlHVOnO97u1Q4DAGiP+i7/UvN0/r9wYP9/B/KFAPEPAj8thaggM7kR
         HxeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130765; x=1798735565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=Gy8xKT1SOGSlWieaWIc+aChfvyz0ycofJ4p3DV338kz21l3qEB7+KkiIkK0xjUai5A
         CB2POZx8tj1wiZPMzB+Qdhhgj7Z5YwZ8q7TdT4nYLh4Z2tIYhfpiopzO/KJkjXTDtiaz
         y3+LQZanlF02yr0t2V6sKrjzfwaSnD+eKC0DNdA7iNtkUzLoP64EjTNiqDDJ0gcApMDE
         JFaPSH4uiajaEg/hyuTeMAZsASHjVH4fcFWzDj6UCcTknGXQ24YnxBNjJB8LHWuqym0b
         BZ9yHWJ/Y8KRqgQPrTrVT9+gxpueIGlxkCc3nOSF9iPlVL3g/lyL8bFZnOUnWoQd65fm
         jUjA==
X-Forwarded-Encrypted: i=1; AL+hErGwamwvVIA3Ab4djsB57UKq8uQ0Vgb/Z5M/L4OXRHCsgJ0DzHmUnJj/JXgbSa3vsmZYsUaldjcCLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEueACkQAqELUv9BSn+YU347ONSd6JAcY4ZiD/fKqaARidRWGoG
	Y15VTdHZ9jQFPZdWGADLu9Gkys+TXEF84Qmrjn0D3cd34479IjMkLebN
X-Gm-Gg: AZFdTZdR/Wggq3COKJdKy3K1+NX1qq0ABroX9CZlOHU+931FfEgsHSFhA8ojsh22pa4
	Yaepqkxbofoc94BAYytq+S/uFAcJ9E3a9EftR7QAPWT/JtIQfnJIqu9mNOaRlHgks+3jEt+6Oj2
	Hx04MXyUmJrFLiBG/bJNtsZtw0FyPtcBPXQ05p+uX/uK1DmO84yuGW8QTufIDM04Gg9vUGFQ0zh
	8etnn2bMaciLtOrbDxkajEZq2hU/+3BQJ0tZKql5kAONTjJQ977PdGIKCDuCy1CLkKRj77py48J
	ejp0s3+wkNvVErWJ0sbeECZtKquIet6EAHZGnOGKVBiwCnzMvQT76USdQRVUuKCTaRr77GovEhm
	g4NuXaFQNtRMBLJuz48D+W4C70z7kSCZ6iSoeyL+PBc7B87ouMtd6uchCVcNMruFfxwgcGMr9MR
	xe8yx/vavfggZ9UTcz8skaWWe15oc0viQIezqzbB4Li1YltIjbL3AUZAWsnN4ILekhqEOGmvrj/
	wumHI8nd/+eq9i8HcXb/BhHxTq3kUDY9GdXws8BUZBA2S14zQlFKtDa/uh6PLtSyJa5xuGHpfnN
	tnBbcNsWRhm1B1g3xfusAFtbJXRXKMWjZR7stnVomNZl7fA/zPkQyc4pJTMZXoJo3f0kdvOtzyJ
	Qoygp863J4C22FWc2hjCGcq8ZGnSlOVPuDuDbtT3nw5Y+dfrOTPfMtdpyZcR4YkDZvgPsVxznQh
	SXzAt3fWlm9gUviq/zOo6/JWxFQCg3qJI8DvNzYBxL2x24YREzTThH32s=
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr162381285e9.7.1798130765242;
        Thu, 24 Dec 2026 08:46:05 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:04 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 0/7] Add APSS CPRv4 support for IPQ8074
Date: Thu, 24 Dec 2026 17:44:31 +0100
Message-ID: <20261224164554.970498-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series enables CPU frequency scaling on IPQ8074. The four
Cortex-A53 CPUs share a clock and a single APSS Core Power Reduction
v4 (CPRv4) power domain. Each CPU OPP requests a voltage corner.
The SoC ID selects the Acorn or Hawkeye OPPs, with maximum frequencies
of 1.3824 GHz and 2.208 GHz respectively.

The driver derives voltage limits and ring oscillator targets from
the calibration fuses. In closed-loop mode it uses the oscillator
measurements to adjust the CPU supply within those limits.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as
well as GPU support, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v4

- Mask interrupts and stop the loop before clearing IRQ status.
  Clear stale results again before unmasking at the new corner.
- Limit voltage interpolation to the fuse frequency range and use
  a 64-bit divisor on 32-bit builds.
- Track regulator votes separately from thread state. Restore the
  IRQ mask and loop state if power-off fails.
- Look up the APCS regmap before adding the device link, keeping
  the supplier locked across both operations.
- Return -EOPNOTSUPP when CPR is required but CONFIG_PM is disabled
  to avoid deferring the CPUFreq probe indefinitely.
- List clocks before interrupts in the binding example and DTS.

Changes in v3

- Use a zero-cell specifier for the single APSS power domain.
- Order CPR and CPUFreq removal using device links. Keep the CPUFreq
  domain attachment separate and retain Viresh Kumar's Acked-by.
- Restore supply and mux state on failed transitions and track
  closed-loop voltage changes only after successful regulator votes.
- Validate fuse data and register fields, widen timer and quotient
  calculations and report the loop state in debugfs.
- Distinguish QFPROM cells sharing a byte and correct the size of
  the third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fuse corner mapping into the driver and use a standard
  OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 and v3. I used Codex to help review and
implement the fixes, test failure paths with mocks and prepare the
patches.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   52 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2392 +++++++++++++++++
 7 files changed, 2836 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

