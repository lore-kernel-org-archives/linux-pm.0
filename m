Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534126;
	b=l6M2neCwMDcpAdBVPZ3PFapXvD5TGHxRkp49KRaeCqJWZbKGl68AXnldp3Erk6JayNWC
	 /QLhErNzM+mNt0mi/ITODc9RBK8m9X07M8E9nu8fd+iJ4cdiTXwkazUZJ8TXwqeGpcVcp
	 wXknjv4HSwGkjG2aCJOjdGqe5GLdRYhOCTMCKUt/m8DMpS5qLDEVXXiwMlak5FoYQ4I1x
	 pzZGC0TuxYKNBUaebYOwJXAbz2um0GiD+Uv2OJ8NYNkmgyOKwAGZoNLuFxmbhc4VdM7Zd
	 Y0+OoHHmhxs4JlYgi7x/OEf2alL3KS49RN8ewMHbCXKiJzcIKmG3tfzf4NZ0+YeBPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=c1Y5l3ZUI6OGf0UwKZWKd17hr0XFqs0jqqibRnMfcrU=;
	b=ELgjWOtFNKF9mMyW3FjF3BMIEsbw/YlLiiaRNqBJgk/tTkCsBlZrWM99rSevXnr156zD
	 d/qVIIih+v3fJ6gqigj+PYVkV998XJ/U+jiZNudm9r+m8CyVLwNRUw1iGufvIAQJb5uID
	 QldykvdqxfYcG1or1aEtpw6numloHY+4GvlbAQRck3BIaTuRFIAJxZP52OoPaJtpH9YoJ
	 QupqUXKFnJ3OIJJl0TMJ05X8FxeetB/PZV8RIwZWEmHDqeQc68XeTvMpp9ydIA0MKzWOT
	 +mpEPSZb2SXCGW+MFx8AOeM5ELJBEwGjn8eVxJyrlsLP+Vwns/BltCMh22lKNE7LsnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2h+IuIv;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB05606A332
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB05606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2h+IuIv
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1108747c88.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 21:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534125; x=1797138925; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c1Y5l3ZUI6OGf0UwKZWKd17hr0XFqs0jqqibRnMfcrU=;
        b=A2h+IuIvn+OUs+k3P8fi3eEKLQH6Zd3VE0+p/0tlKGBYGPpvSV/tlxyV5nlT4Czlrx
         64YenyKQZE3RtKBFjY/vFZ9kuhYRCgH2BdMzad6x5nObF+S5XDSbxF3+xUO8vzkUz9XW
         E6U5rh3NZOo3g+o+PUvCyUVFZl9s9nmYo06rLtpC8Hc93dNKEkmUz+HluJ6N0oI6DtAX
         tYTZ9KNXxec6mRYY5X5cRmapOyNscC+RS6E3xhG0h3kyJVrA7W/B0MNm2rSgOsWqoux9
         8CgwB4AObGIGCFTZ9+z42cwjDMQePQiiqAX1E/n19WR4u/7dFqPasIj2VuHpmnJr+nB4
         cmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534125; x=1797138925;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c1Y5l3ZUI6OGf0UwKZWKd17hr0XFqs0jqqibRnMfcrU=;
        b=QVcqTzzRzA/zGpgFERskoEwH+svty4R8Bt8RiEiQon20md/bIHaiPbZkvCpIfQPiEr
         iUwxg5BO7QdqVfCQ/IjKXE9k7Jfi6VnTEGjoCrDai9r8YNXrCcCQ0D8/DL1q7rdUeLhL
         rDyPGTgWZl/U7YHAG9W1SoTyTPXBpL604z1Za5aJVtVhPhwu3GVCorRQtVmOGWOzsD8M
         sRZ1N/5tHYwSMlkmDUILmwLzgtCSAEUWK7klQ0slcPTGWxlQycdIj0tvRNiweJ9WGgRk
         e7RN/rPSoxDiBiv7MDNmyDW/EUU+Kc18J1aQJLsX0TipaqN/sl88dAQ6qrrSxelTnYOA
         n0dQ==
X-Forwarded-Encrypted: i=1; AL+hErH/xqZIILxYVu1/44OyXxThewCA5SQWnVs6VjeP1fje+nU5hE5X7Dzk5QwKpkb0XpEPQha+ffYbTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVqmSKHZeV/rsEhTGmiVXouuYdGEvOvt3FBJ+st4dInxeO2ekq
	z9YVGXea3qotigETjHUwRK/xrB3wsleG/3998jbS85FDryjJ3mrrLrPhTBgetke6
X-Gm-Gg: AZFdTZfDa4Y5IeP7EyFqQUCW+dLBIUGf+pLg5RL9OG6Mgua5g2PdiLiRoA6cw4Rw8qM
	4RuvZoeHsMdcn8ZDezfjWohmuP/Z8pnYgr+CePPlSZjC456yUxfpYSYmilfSVKhcQ6a8x5GSIKr
	8oFqt2pIZZQNYeY3qclgpvqN3hLnjE84Vq7jm78oAxfmDWLkiKMmL5nAd3x90eqFb2qyHvuLreQ
	1TXhNxnNqGyUHI1zW2CV5ptSnjIo1Syh68zqLIgrRoPBXJ9nZNnIUIBR5khHm51kPo/YTNesWVj
	p59bz5L0eGUbg1/37iOJyt2v8so52lukmu+sErrRYW6U0dd8AbmyInNQeHtfRJ2uaEDh6WidT1h
	zUkzthSOzdzIFcGprG5Wytipy4JlupDXUutKiMM4o5JzJ+i4iKTJXBSZpPFg+GfBlQtvi/MKBb+
	gssDp4AHpeGCD/iZ8cmkJT4ICGXXNC+soL81kd9HkaVScRxrWyFMmMl43kA04x5+hdCQIgACDgM
	7HUgVSnkpsW6QLbcCo40eQs0rfXViF7UfzPtCPkRvyA1K01HL+i4uu1iVHBdZt9gEktHMzqDvQU
	dW0gxgS31RaRaBE0nfY7uCbk0eXVCQVxxEt9zoeHUHqCHo0H3Tjr8+5jmkxRA5BJqo5kgqTT3d8
	nrnpMNKzm7LYbYZJg8HK2FTStMDV0
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr9255409eec.23.1796534125207;
        Sat, 05 Dec 2026 21:15:25 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:15:24 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
Date: Sun, 06 Dec 2026 05:15:11 +0000
Message-Id: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF/vFGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDC10FJSSM
 xLz0lN1M1OAAkpGBkZmhkYGZrrFueZGpga6lqnmyalmxsmJaRamSkDFBUWpaZkVYJOiY2trAfy
 EdmhZAAAA
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=9293;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=KhQTjIoWlM86q7pj2AUdg+KBtoXulRuLFDTNN/fZlbY=;
 b=b1FASwqtxdXaJ+I+JjJE/1flnlDZCbZATNOl7Oy1AiZpGjquEaIOEn3nm74GE0h21gWt2ZEEz
 yhAxFuiZSdeCyBFjFnTZpsVmPZnCikAiaA+txa5tnqvPx9qS7Jk3fKT
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

This patchset introduces foundational upstream support for the Qualcomm SM7250
SoC (internally codenamed Lito).

SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
and 6x Silver Cortex-A55) and Adreno 620 GPU.

This patchset is organized as follows:
> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
RPMh clocks/power domains, GCC and cpufreq hardware).
> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
interrupt controllers, clock providers, power domains, and reserved memory.

>-----------------------------------------------------------------------------<
Merged patches:
dt-bindings: arm: qcom,ids: Add SoC ID for SM7250
soc: qcom: socinfo: Add SM7250 SoC ID
dt-bindings: clock: qcom,rpmhcc: Document RPMHCC compatible
clk: qcom: rpmh: Add SM7250 rpmh clocks
dt-bindings: power: qcom,rpmhpd: Document RPMh power domain for SM7250
pmdomain: qcom: rpmhpd: Add RPMh power domains
dt-bindings: arm: cpus: Document Kryo 475 CPUs
dt-bindings: interrupt-controller: qcom,pdc: Document SM7250 PDC

Pending patches:
dt-bindings: clock: Add SM7250 global clock controller
clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
dt-bindings: thermal: lmh: Document SM7250 LMh
thermal/qcom/lmh: Add support for Qualcomm SM7250
dt-bindings: firmware: qcom,scm: Document SM7250 SCM
dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
arm64: dts: qcom: Add SM7250 devicetree file
>------------------------------------------------------------------------------<

Changelog [v18]:
[PATCH v18 1/8] dt-bindings: clock: Add SM7250 global clock controller
> Rename to qcom,sm7250-gcc to follow new naming scheme
[PATCH v18 2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Remove blank line in the code

Link [v17]: https://lore.kernel.org/linux-arm-msm/20261201-sm7250-v17-0-1477c54422e1@gmail.com/t/#t
Changelog [v17]:
[PATCH v17 1/8] dt-bindings: clock: Add SM7250 global clock controller
> Move dt-bindings definition to qcom,gcc-sm6350.yaml as per suggestion

https://lore.kernel.org/linux-arm-msm/20261201-sm7250-v16-0-ff2a373e16d3@gmail.com/T/#t
Changelog [v16]:
[PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Make flags unsigned int
> Wrap the commit message lines to 72 characters
> Rename mapping arrays to cluster_cpu0x_map

Link [v15]: https://lore.kernel.org/linux-arm-msm/20261116-sm7250-v15-0-6acbb232fef8@gmail.com/t/#t
Changelog [v15]:
[PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Update the patch to fix apply conflicts with Linux 7.4-rc3

Link [v14]: https://lore.kernel.org/linux-arm-msm/20261106-sm7250-v14-0-7d167e993f9c@gmail.com/t/#t
Changelog [v14]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v13-0-355b65c6f764%40gmail.com

Link [v13]: https://lore.kernel.org/linux-arm-msm/20261104-master-v13-0-355b65c6f764@gmail.com/t/#t
Changelog [v13]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v12-0-57fbe9eef978%40gmail.com
[PATCH v13 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Switch to match data mapping instead of hardcoded 4-4 cpu configuration.
[PATCH v13 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
> Add 6-2 cpu configuration LMh support for SM7250 SoC.
[PATCH v13 8/8] arm64: dts: qcom: Add SM7250 devicetree file
> Place the nodes in acesending order.

Link [v12]: https://lore.kernel.org/linux-arm-msm/20261104-master-v12-0-57fbe9eef978@gmail.com/T/#t
Changelog [v12]:
[PATCH v12 1/6] dt-bindings: clock: Add SM7250 global clock controller
> Move dt-binding definition to qcom,gcc-sm8250.yaml. The device tree
schema of SM7250 matches with SM8250 for clock-controller node.
[PATCH v12 5/6] dt-bindings: thermal: lmh: Document SM7250 LMh
> Add LMh compatible.
[PATCH v12 6/6] arm64: dts: qcom: Add SM7250 devicetree file
> Remove cluster wise sorting of cpus.
> Add LMh node.

Link [RESEND v11]: https://lore.kernel.org/linux-arm-msm/20261029-master-v11-0-2c29e382162c@gmail.com/T/#t
Link [v11]: https://lore.kernel.org/linux-arm-msm/20261016042432.824-1-sreeshankar0910@gmail.com/T/#t
Changelog [v11]:
[PATCH v11 2/5] clk: qcom: Add Global Clock Controller (GCC) driver
> Drop hw_ctl clock branches
> Populate default values for GDSCs

Link [v10]: https://lore.kernel.org/linux-arm-msm/20261015051926.13752-1-sreeshankar0910@gmail.com/T/#t
Changelog [v10]:
[PATCH v10 2/6] clk: qcom: Add Global Clock Controller (GCC) driver
> Update .halt_check and .ops are per the review.

Link [v9]: https://lore.kernel.org/linux-arm-msm/20260901092447.3028-1-sreeshankar0910@gmail.com/T/#t
Changelog [v9]:
[PATCH v9 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v8]: https://lore.kernel.org/linux-arm-msm/20260901070717.20513-1-sreeshankar0910@gmail.com/T/#t
Changelog [v8]:
Same as v7. Resending the full patchset as v8 due to a transmission interruption during v7.

Link [v7]: https://lore.kernel.org/linux-arm-msm/20260901064357.20055-1-sreeshankar0910@gmail.com/T/#t
Changelog [v7]:
[PATCH v7 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Fixed missing (struct device *dev) in gcc_sm7250_clk_regs_configure

Link [v6]: https://lore.kernel.org/linux-arm-msm/20260824150156.1310-1-sreeshankar0910@gmail.com/T/#t
Changelog [v6]:
[PATCH v6 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v5]: https://lore.kernel.org/linux-arm-msm/20260824130437.2771-1-sreeshankar0910@gmail.com/T/#t
Changelog [v5]:
[PATCH v5 13/13]: arm64: dts: qcom: Add SM7250 devicetree file
> Reformat multi-entry phandle lists (domain-idle-states) to '<&a>, <&b>'.
> Reformat multi-entry tuples and string lists (qcom,pdc-ranges, qcom,tcs-config, reg-names)
  to one item per line.
> Enable QUPv3 wrapper globally by dropping 'status = "disabled"'.
> Move compatible property to first.
> Remove clock-frequency property for timer.

Link [v4]: https://lore.kernel.org/linux-arm-msm/20260821154030.2514-1-sreeshankar0910@gmail.com/T/#t
Changelog [v4]:
[PATCH v4 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Update .fw_name with .index
[PATCH v4 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added missing capacity-dmips-mhz and dynamic-power-coefficient for cpu@300
> Added power-domains for cpus and apps_rsc

Link [v3]: https://lore.kernel.org/linux-arm-msm/20260821081125.4522-1-sreeshankar0910@gmail.com/T/#t
Changelog [v3]:
[PATCH v3 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Updated the way of registering critical clocks.
> Made some more clock critical.
        GCC_VIDEO_XO_CLK
        GCC_CAMERA_XO_CLK
        GCC_DISP_XO_CLK
        GCC_NPU_CFG_AHB_CLK
        GCC_CPUSS_AHB_CLK
        GCC_NPU_BWMON_CFG_AHB_CLK
  These clocks are flagged as critical in gcc-lito.c

Link [v2]: https://lore.kernel.org/linux-arm-msm/20260819152545.3934-1-sreeshankar0910@gmail.com/T/#t
Changelog [v2]:
[PATCH v2 12/13] dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
[PATCH v2 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added SM7250 cpufreq hardware

Link [v1]: https://lore.kernel.org/linux-arm-msm/20260818080754.4362-1-sreeshankar0910@gmail.com/T/#t

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
Sreeshankar K (8):
      dt-bindings: clock: Add SM7250 global clock controller
      clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
      thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
      dt-bindings: thermal: lmh: Document SM7250 LMh
      thermal/qcom/lmh: Add support for Qualcomm SM7250
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM
      dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
      arm64: dts: qcom: Add SM7250 devicetree file

 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
 .../bindings/cpufreq/cpufreq-qcom-hw.yaml          |    2 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    1 +
 .../devicetree/bindings/thermal/qcom-lmh.yaml      |    1 +
 arch/arm64/boot/dts/qcom/sm7250.dtsi               |  803 +++++++
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/gcc-sm7250.c                      | 2277 ++++++++++++++++++++
 drivers/thermal/qcom/lmh.c                         |   74 +-
 include/dt-bindings/clock/qcom,sm7250-gcc.h        |  163 ++
 10 files changed, 3326 insertions(+), 19 deletions(-)
---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-sm7250-9e7ce63caf85

Best regards,
-- 
Sreeshankar K <sreeshankar0910@gmail.com>

