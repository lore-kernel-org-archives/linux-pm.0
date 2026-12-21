Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858770;
	b=Wnt5A50l4EtM4W6507Ow0cat+TT/vvZrz1HltlQhdkByqfi7tv2MYVD1NI8qGgntetqb
	 9JT7MxNuciEUi+NnC6+2uV24zHbmyPAtH25zF2dMXlvTnpLYTMoBY1WoPfTKobUviVzol
	 tie8tHuFdc1+i0ZTyXo5d0w6htAULf84B1GAjRbqrnEQxlpbbtOGPq6ik4mgk9O5CyTKL
	 kkIZKBE3VpHRef+8/SmJnTCyU3yR+OKYaliiyVhx/ENXOCdBgq+84vH1YyR1xh3h/ebu2
	 TSRBl62PjjRI4eMb7b0+DbA4JCr4eOvTlWw69ojAH4SG4bjvPMlnooa854FBi+ZaN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
	b=gOVZdjxqj1LwgWqLWM3YwXOTM6mJXeeaXkjVRjQr2Ij4WWkXXxn90EcMSc4BAHeBhZvU
	 6kSYx2m2JS6UVbh11KSovl4XAGh48irk9O2iPIHfNPkH2TdPVvjH4Q+BXiO7PqIb6uwdq
	 Okhiexi0zM7Ab7tM12EMyuDUccQa8ea9YPc3kskZRuIzPZ7fUAmrNvINlbqcLMJxVRihC
	 s292vMhsXOylotfv8d3OL+SRLUtRirNOWYqU66K9dbzor+vlvMQqIuR6oCukuT+dWp6aU
	 2xeYkalScmkIDPe8EM9w0mcJAnqrKv82b3hUTJvDfugtuJ9byZ3W4HBb39OjPsRv5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXfI0jr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UiMoKWlv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDE3606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXfI0jr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UiMoKWlv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3Ni1289230
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFj
	efE8qDrE=; b=TnXfI0jr9Y8eGXG3AD+k4fu+43uBCvairtBAW3NzFptkFqB1enj
	iYowtJjx3iFcHJcfzRYyMauFiTTwjJz44mkjj2SWEBtitenCLPa0cDM/1GyvLdfv
	Nk9PCtT4N5TqpUtNlCBmZjHIyS2TGXzfe4HrK50DfaTAWJ/3fqLJEpVFe9CbNkJp
	pgl+6Z5uvy/V7IaHIwMks+40/9LGAhr6DKC8AXOs6NMcEicXWbmhEispAUq6qrrx
	j/ZussXbRvE/a0W1CWCwG6NKVZ9nKsNBbMVe6MghhusN5xH8wDaETo6CITDn71ah
	Q6uwvbxm8i+5xi821/iRU259ZLpWhwhYsng==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8vhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:49 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1cec8a50eso2527441e0c.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858768; x=1798463568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=UiMoKWlvL7/IriCAHPJdWwIIBnFjIBo2fqM4wsoLo1PvpUgbjd4aEEIfBseTUJcHgh
         UJigOuIBA3cd2Ab2L+lxk3Dn+BFS1ja+nltzQpP7FqguYK6BmW5Bo4Eoo77CZlgFYtOv
         vgql+4T3Yq+uQO+FE4Qb0ifBz4sLRghRZr1QmIhlll2Hp/5ljPLjZBa/AWJM8921AECE
         CaAWWD7SZjYaLkx//fdfMWH0PBZfmqq5L3bny/chZWWfFzbm0wQjf4L3RiP9D9qyeyzk
         /DR/DQMNlhed9WcAtHntVQBeOj0hd6o5wiUZD2QZkd3hvIWmSreLyHxZLIw2bQbbAGTi
         4Fpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858768; x=1798463568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=xg2yFEfeDus5A6dzp4U1CAA++FFhgEgC6FF+whJrWwZJRmynCh0tgINtIHmNduxTCS
         NkaIXKg8jBkORji5CaIjivUJcwwOLAERdq6ScIcLAKNcy1FztCPboZixKtVmQVjQTUbm
         sKGmcwIUi1IXaVzA/jimcWIfWO6P8BwmDaeRutbr6EJssA3896n2w5SyJsXaMsnfiR8n
         s8aoO1be3DAH1WFmsmv548r2vaYvM6eqqxcZvzNyc+G89C16XZKEDCWxFOT3DqGZs5FD
         o4zED856j/1VAfrtjlbV88ms0rQNyK0Znbd1UxK/CWip4mm2CjtQMV2TZko0WCwvIAPU
         RRbg==
X-Forwarded-Encrypted: i=1; AL+hErH6+LB5KAVFpBDdilJMVfMGPwCY84IPNkL0mCjV3v8tYf+pMK9/QH+jfP8lOt0Ujbry3UfIi+OoDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1RRKnHaWnoSlST0caZrjZsNl5N+c+1mzMEtCT5948KYFRLED6
	8fTssulLsXKTChQhrqgt3rD3sfuzOnEx+IzubHbJuPSTjpCJEIE/v5L67JTTv1EpWoY+IiuBQZD
	tgt3gGr7PrRLDmjbRiZWkaFVdqwQY1QQKurtx26ss3S1qO6iop4WGhZU3b5mbRw==
X-Gm-Gg: AZFdTZcl6VSICSnXARhNfxuXKFyYmj/cNRIzrBH2wO2gSYyakHh7SInpkY5zUriPq6z
	Uj4fVBKjf/uDxNamnCliA7UY4Drk4kM534CLgDv5kMoT9kAQuvIzjyZNU8lo9XUVBl1v6TyMOtF
	xstheTBHxsA1k8Pl2g4d9rrHqVj4Dv7yJ3MdKiDKyveTMNSQFZ9CGb3u4eMgcvdyrbgaWd0d/8j
	JS9Z7BNiW769eF21neNkl43BnV8C+RjpyiR8vI6qdmTvdIFd9xWNt/BmhnSb/dvNIOYAoXmwLMj
	kACj4E/pk2RmKzdiEHgLyvSMMlwT5mPiCcgfHPct5pnbu5KfojfSyUN9zY5n1+9mCtYXiqljSFs
	/23VZEyG/WBd7PDWyDv3LQ8WsInIhOcrjLCTYUDnBsEfPZh3QVj1vZdQosQlBSiFilDodp0W2Wy
	u0KuLdW/MdNoRSWrG38MYgb9lHFlYpYehaapqbKLyNQw==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278852e0c.15.1797858768292;
        Mon, 21 Dec 2026 05:12:48 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278827e0c.15.1797858767819;
        Mon, 21 Dec 2026 05:12:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm170230066b.63.2026.12.21.05.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:12:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain updates for v7.5
Date: Mon, 21 Dec 2026 14:12:44 +0100
Message-ID: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXxjkU+19e+0eo
 oEZjy9kOdFjNPSjpf6jez5GLQsNflUK9YJsCJ86qPvzPvtdKWU+/EFHmusOCBuPxqAZsWdJ6SXA
 Mw6ukcRI1sBCxaVotnwmBLZ4U0dnaxI=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2925d1 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=JvJoRe0hyDdSxZhasKUA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: 0O9BY8tzHCwXcjVoy6DwSr4IVa228eMT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzU62zfhHQQyc
 6LNjB8xu2B7G+HYvrttxSMwi1sDkC+UmurEGorjLnSF6G4wDPPT7+VGZnFCBi1VI3u/gAQdb3f3
 H/hiORtZTKDYgGawxsqVdBPWZQDDhyvdiDTyhD4yGH8K1AJ3H5HEN1HCY0yKLyubkPet1Xqda24
 hlRzjozj7r5Vg7GrZ+iUGIFD4sutKvVpi8WOfwatjtISX/v7YD/GzWro6gy9aNh0SAjAks3GYBb
 ifUHtDs4QGSrrl0TgysQpmNRu5S/sPBS1G3cX/87DNMQGgvGYf/N0a102FOnDXt8o+YWSt2trUi
 uQVw1/XP/rMVgHn57YdoIudLQa2X5QBAfQV0urd9rYAC+VNnM/jYGp/lSV2o2qVlM+fF0zacegD
 kXws6eFtQeFTp2QRLt9d9Te3yiPMoGwdy5AfdkFdh3kjPqKL+oultDQsyvVRE0NPgnM/FYR1W7q
 tmNR2vfP+mZXPocWuDg==
X-Proofpoint-ORIG-GUID: 0O9BY8tzHCwXcjVoy6DwSr4IVa228eMT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Hi Linus,

Here's the pull-request with the pmdomain updates for v7.5. Details about the
highlights are as usual found in the signed tag.

Please note that there are a few changes for the reset subsystem part of this
pull-request as well, due to dependencies to power domain providers. No
conflicts have been reported.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5

for you to fetch changes up to df8979f53af17d5c2e3eaeda8c751cef78ef0f87:

  pmdomain: Pass genpdspec to .attach_dev() callback (2026-12-17 12:33:14 +0100)

----------------------------------------------------------------
pmdomain core:
 - Add tracepoints for domain state changes
 - Improve genpd_get_from_provider() and export it
 - Let the ->attach_dev() callback use the genpdspec

pmdomain providers:
 - Various minor improvements for ->remove(), error paths and to logs
 - amlogic: Fix power up of all SM1 NNA memory for meson-ee-pwrc
 - imx: Fix support for domains powered on by the bootloader for imx8m/gpcv2
 - imx: Fix system suspend/resume order for imx8m
 - mediatek: Add support for MT7629 power domains
 - mediatek: Add support for MT8196 Ethernet power domains
 - qcom: Add support for RPMh power domains for Seca and Halliday
 - qcom: Don't clamp the vote for the NSP rail before sync_state for rpmhpd
 - renesas: Add SCMI remapping support for r8a78000
 - rockchip: Enable support for wakeup sources for RK3568
 - rockchip: Fix power on for RK3576 NPUTOP/VOP power domains
 - spacemit: Add support for power domains for the SpacemiT K1/K3 SoC
 - st: Control DB8500 EPODs from the power domains for ux500

reset core:
 - Add reset_control_get_from_provider_exclusive()

----------------------------------------------------------------
Abel Vesa (1):
      pmdomain: core: Add tracepoints for domain state changes

Arnaud Ferraris (2):
      dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
      pmdomain: mediatek: Add support for MT8196 Ethernet domains

Arun Iyengar (3):
      pmdomain: rockchip: keep the pm_qos regmap error code
      pmdomain: rockchip: use dev_err_probe() in the probe path
      pmdomain: rockchip: report domain errors where they happen

Bartosz Golaszewski (2):
      dt-bindings: power: qcom,rpmpd: document the RPMh power domains for Seca
      pmdomain: qcom: rpmhpd: add RPMh power domains for Seca

Chuanhong Guo (1):
      pmdomain: mediatek: scpsys: add MT7629 support

Coia Prant (1):
      pmdomain: rockchip: mark PD_PIPE as active wakeup on RK3568

Daniel Drake (1):
      pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory

Dario Binacchi (3):
      pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state

Dong Aisheng (1):
      pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain

Geert Uytterhoeven (13):
      pmdomain: Make genpd_get_from_provider() always return on first match
      pmdomain: ti: omap_prm: Use pm_clk_no_clocks()
      pmdomain: ti: omap_prm: Remove dummy generic_pm_domain_data handling
      pmdomain: core: Remove unused generic_pm_domain_data.data
      reset: Extract __reset_control_get_from_provider()
      reset: Add reset_control_get_from_provider_exclusive()
      pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
      pmdomain: Make genpd_get_from_provider() public
      pmdomain: renesas: r8a78000: Drop MDLC name comment
      pmdomain: renesas: r8a78000: Replace sentinel by explicit ID map size
      pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
      pmdomain: renesas: r8a78000: Add SCMI remapping support
      pmdomain: Pass genpdspec to .attach_dev() callback

Jiaxing Hu (2):
      pmdomain: rockchip: manage the RK3576 NPU domain supply
      pmdomain: rockchip: settle RK3576 NPUTOP and VOP after power-on

Jingyi Sun (1):
      pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()

Julien Stephan (2):
      pmdomain: mediatek: mt8365: fix defines
      pmdomain: mediatek: mt8365: add missing define

Linus Walleij (2):
      pmdomain: st: ux500: Implement more power domains
      pmdomain: st: ux500: Control DB8500 EPODs

Loic Poulain (1):
      cpuidle: psci: Do not log probe deferral as an error

Ronald Claveau (1):
      pmdomain: amlogic: meson-ee-pwrc: power up memories for boot-enabled domains

Shawn Guo (1):
      pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state

Stanislav Aleksandrov (1):
      dt-bindings: power: qcom,rpmpd: document the Halliday RPMh Power Domains

Tian Xuechen (2):
      pmdomain: amlogic: Tear down EE domains and their OF provider
      pmdomain: amlogic: Tear down secure domains and their OF provider

Ulf Hansson (2):
      pmdomain: Merge branch dt into next
      pmdomain: Merge branch fixes into next

Vitor Soares (1):
      pmdomain: imx8m-blk-ctrl: fix suspend/resume order

Yao Zi (1):
      pmdomain: rockchip: Don't log when of_clk_get() fails with -EPROBE_DEFER

Yiwei Lin (1):
      pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak

Yixun Lan (3):
      dt-bindings: power: spacemit: Add power domain controller IDs
      pmdomain: spacemit: Add power domain driver
      pmdomain: spacemit: Suppress driver bind interface

 .../devicetree/bindings/power/qcom,rpmpd.yaml      |   5 +
 arch/arm/mach-ux500/Kconfig                        |   2 +-
 drivers/clk/davinci/psc.c                          |   3 +-
 drivers/clk/renesas/clk-mstp.c                     |   3 +-
 drivers/clk/renesas/r9a06g032-clocks.c             |   3 +-
 drivers/clk/renesas/renesas-cpg-mssr.c             |   3 +-
 drivers/clk/renesas/rzg2l-cpg.c                    |   4 +-
 drivers/clk/renesas/rzv2h-cpg.c                    |   4 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |   3 +-
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/amlogic/meson-ee-pwrc.c           |  37 +-
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       |  36 +-
 drivers/pmdomain/arm/scmi_perf_domain.c            |   3 +-
 drivers/pmdomain/core.c                            |  74 +--
 drivers/pmdomain/imx/gpcv2.c                       |  77 +++-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              | 191 +++++++-
 drivers/pmdomain/imx/scu-pd.c                      |   1 -
 drivers/pmdomain/mediatek/mt8196-pm-domains.h      |  58 +++
 drivers/pmdomain/mediatek/mt8365-pm-domains.h      |  11 +-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       |   3 +-
 drivers/pmdomain/mediatek/mtk-scpsys.c             |  14 +
 drivers/pmdomain/qcom/cpr.c                        |   7 +-
 drivers/pmdomain/qcom/rpmhpd.c                     |  26 +-
 drivers/pmdomain/renesas/r8a78000-mdlc.c           | 498 ++++++++++++++++++---
 drivers/pmdomain/rockchip/pm-domains.c             | 178 ++++----
 drivers/pmdomain/spacemit/Kconfig                  |  21 +
 drivers/pmdomain/spacemit/Makefile                 |   1 +
 drivers/pmdomain/spacemit/spacemit-pm-domains.c    | 425 ++++++++++++++++++
 drivers/pmdomain/st/ste-ux500-pm-domain.c          | 269 +++++++++--
 drivers/pmdomain/ti/omap_prm.c                     |  39 +-
 drivers/pmdomain/xilinx/zynqmp-pm-domains.c        |   4 +-
 drivers/reset/core.c                               | 115 +++--
 include/dt-bindings/power/mediatek,mt8196-power.h  |   3 +
 include/dt-bindings/power/spacemit,k1-power.h      |  14 +
 include/dt-bindings/power/spacemit,k3-power.h      |  12 +
 include/linux/clk/renesas.h                        |   7 +-
 include/linux/pm_domain.h                          |  11 +-
 include/linux/reset.h                              |   8 +
 include/linux/soc/mediatek/infracfg.h              |  21 +-
 include/trace/events/genpd.h                       |  85 ++++
 41 files changed, 1933 insertions(+), 348 deletions(-)
 create mode 100644 drivers/pmdomain/spacemit/Kconfig
 create mode 100644 drivers/pmdomain/spacemit/Makefile
 create mode 100644 drivers/pmdomain/spacemit/spacemit-pm-domains.c
 create mode 100644 include/dt-bindings/power/spacemit,k1-power.h
 create mode 100644 include/dt-bindings/power/spacemit,k3-power.h
 create mode 100644 include/trace/events/genpd.h
