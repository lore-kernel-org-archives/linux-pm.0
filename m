Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967115;
	b=g3N2mIp6ZJI+zNqiuuZ9HLKy3o84d4z8YYv2bgvA10ElRciDkOTMUDopRjGicDb1G6FQ
	 g+nnMMPrr3eT0fAMwWxT8056s4r2cubXunt7teJt6HLxGrahIiAN2DTw0NjQ0qpWOzHkm
	 Yc1PDvdSPJW8we6LlvhyP7jOOfqMXreYp2sjRcyZBCy1T8UnsLB8hNswANZrJwLWIgzk5
	 ejliyHzSf7xD1E2YUbcndb0rKM2Ky/roHm49Otn0JJagHA8GkX/YnHpUH5aI7j4YVtfrC
	 9aFg0MTNhZBqxa1xzTFRT7NIGPRhYDNYz2ZYZ8lCEVugp8sY6tawTkWWCOnjvu+uqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
	b=Wvtawjxuxt1OFiLTVg09hzt5bKZsj4qBbkUSCz0E1hXjB394ri28phtg5hUo8DR2UAdl
	 t79EfK/l7Ry/WLQel7SDIYnUUx2LxHfYMBNla3FRm5KhSiZ1XAfPr4su4GMsMaaVPAk7X
	 ceNcAhL4mK0b2KnG18dJtmmSaygcbOLjzHlzgc8eaHN4G3B4HH7c7oBB1ZrFdvi8Hu0FY
	 TrPOC1XeTxRLd8Nnu9OCQHa0DwPh2NT23qEZoybCaIxrBNCjWVrJiNK4nwHBdnrRYQMjA
	 dMEkg07Gug9J0wIX3/H0FqVIMzlh7yGPVwpnUR2YJTTwnS9HXxHqZloRMQrnEvl6nBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18F6606A33E
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18F6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso532098f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967113; x=1798571913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=ZI8thsZAl0KTIFxunDU6Ol2eDPjjtYb7qFG6tcqkRb4GgW+6Rr/i+21L5vVtQqWz3C
         ZGp+jHywU6IuWSnG6+apZI4ycl4tqISUXKQS2NxME0nNH4SSPk2q9LerPdVuAvMmcGEb
         mdMX/c2OrxMBCn4EADvg5NE47gT3IFqq6o8GJ9bpmbkBwFeXedz5e9h9scmFWYLxUrIM
         vHB3NvYNIgYAVvA9uFY5tAlNdz3EASqX9gsxMNubmdtx93TczQQB2Enp+R6t22dYsgP3
         55DNCMN+cPIYTkRBxDaZDIST8G+DaaDdurI8722r2iZGuwscsXgZm4RAB9xVdFzfJ2Kt
         h6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967113; x=1798571913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=nr1fj2Zu5OMvzVuYpY6+CC76qxIkMGFpWFx8BzLQto6J2YteZAjfeLFdAxeUZqjiYL
         GFYzTf7jXf4q4tw2vDwvrCFvIxvR9MrGJ/bvg3fWao29v+1XAgbXBRb6PE30TNx2C0Eu
         EWxR1nCixxiq+BJAJqi4s8U8xSrIHylGNMLbsiHR7kJ/+wMFvr9m417XhBp0Z8FWRhkg
         i/CdP4VD58JFg1V5j/kr4pn3IOmSqJbLIAj16f1ozapmjdC8yKwg9F+O2/qR3thI+kQd
         kInT5CDIG8JEbckAkFaP83EzM1JjHOA6G3QbjpBuznOc4zrkf8J0amCfgDp66l/mlEer
         /cWA==
X-Forwarded-Encrypted: i=1; AL+hErGmtdTqcPhY3NZMISdn8Roq2jv7GgJ8XNpOhDHPAS8gTe9PTxmN/zCQBhfM6TpxmzyM3U9fpvV0Jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYxRSLhIRisLkW++ZRlERY8guUydpk1R/dmtu5YYYqs6/vIB6Z
	hYIkyalq8dLtiEaLO09O+QrmpGu0X51E34L9GJZ3+burzgGKvcQBOstX
X-Gm-Gg: AZFdTZeEMFmZbZzQgKkntGX9GdRJHt4Sk6ubE1ExzuLqc5GLPZIOIi5ovoY0SS7Pji3
	Dj4b1yJN0r3mkHSkkz2XBRRTzANE43n4kNjTYt3gX4PoOKydpzwLRV03t+urnQIQkXX1JrFPaza
	+mpD9V8oNXtKJ3ODU8YivgYSKzxBJ9MO5mOz5Cy2pA0JhWWeq3dhm1WoBmd6UIvdjnXt3vHHCCl
	o9dc/Pr9E1qXOd1mtsn4LENpTOK2RUcqgLqWawdouoaP/LJhMZz6mlw/6ZExJbWLPypRR7XYiNP
	EAZ+xeMreIfCUfCv4j4OCNVhis+SWndSS59Cr7iBC953KNnOm7yk5RpJ6BNXMEE0Vfi15tmfTer
	3Lli9pNaj+Ovpwhv+FFyIG1NM2oxdXRDemF4Eto30vLLdXFMGecCDTK0pfD2oETHbpbISzAwCFr
	GxavPZd445hDwAaHPE/YWEGTvmHqLIkAN+OUsA5okj3rF+DB0AzA9/eu/OCqSfMy93F3aRX6gra
	3GC0gHLk3fMlzk8dPgbj0vozMq0TRJrVaphj0eS9z7t7NE7pTYM+JP9gV3PTSBeOhJGEZxAKO26
	zMatg0G9GODbdewLA/ByYj+VLMtqEYol4qLwT+8FqDzV6Xxe/4kqjN/lag991DSjGZOfWRHugxP
	6fxwMjyiJz18mkwh5pA+rxACdP/PtzbbTzqZMvs/jOQ8qEnWkPeba7TxRhP2ej024h4AwRAEue2
	CzEjuKIMTN6rFWTDKoeKl3TgSZISrRZDbmUBYzGY0hy+EPkaYLA2z/
X-Received: by 2002:a5d:5d86:0:b0:4f1:3785:492a with SMTP id ffacd0b85a97d-4f13785497amr3847667f8f.51.1797967113066;
        Tue, 22 Dec 2026 11:18:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:32 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 0/6] Add APSS CPRv4 support for IPQ8074
Date: Tue, 22 Dec 2026 20:17:03 +0100
Message-ID: <20261222191825.1086039-1-robimarko@gmail.com>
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

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074. Connect
cpufreq to the CPR power domain so each CPU OPP requests the appropriate
voltage corner. Use the SoC ID for AC and HK OPP selection, and use the
calibration fuses to set up the software closed loop.

Dmitry Baryshkov's parallel CPR series, provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.
https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com/

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v2

- Fold IPQ8074 support into the initial CPRv4 driver patch.
- Use the vendor fuse adjustments, corner interpolation and TCSR CPR
  mode. Preserve the last closed-loop voltage for each corner.
- Move the fixed performance-level to fuse-corner mapping into the
  driver and use a standard CPR OPP table.
- Accept a dropped genpd vote at level 0. Release the CPU clock
  reference after reading the rate, and release the corner table on
  attach failure and last detach.
- Register a shared IRQ after controller setup, check ownership before
  waking the thread, and acknowledge on the originating thread. Fix
  probe unwind and guard debugfs reads before a corner is initialized.
- Match the new genpd attach callback and include the HK10 PMIC before
  introducing the CPR controller's supply reference.

v1
https://lore.kernel.org/all/20261201213534.343361-1-robimarko@gmail.com/

Used Codex to assist with the genpd, attachment and IRQ review fixes,
the fuse-corner mapping, and patch preparation.

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (5):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 ++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2268 +++++++++++++++++
 7 files changed, 2662 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

