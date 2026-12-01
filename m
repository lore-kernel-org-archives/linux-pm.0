Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140117;
	b=0gpspRPRuWloiEKn1XQpZpZr9K8pcxwZV16I3zAm3+5+r9mlHNxKTAhEGxSNDKEjMxau
	 KCzefpHyrpigK14+fEC+Y2DqVNecb9KS7hvBXl4ENEQrf0qhhCGiQSdCfTfUUTrIQrC2f
	 +00ROFDCNoykdzaKmx+BUWTc31Esr94V3o1uLiBymnCNPlQhtwQsiwTAUevwcueylAwAN
	 5TYhe0yRLqZSPYnJeaDI5LN1kYpvWK9GeO4WiSEPOnM/YG7SeA1e04hlTzAiNyVyb1iqH
	 lbczyfQNCotyWKFQzaiHxT1M6Lz8vVTpQ/Q3zrR4bS7pOoCFVa/HvJCs/ZvthA6TGMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
	b=lI7Q9eaS/DostEUsrZ/u9rloGHK9BIsIajWa+57S85JhtS20AcAU0/yyKGhrm4aeNWVh
	 CHWsQIDa561Z4+B9Dm62hZ+XCh5uIio65UQLI514Ah6hz9jbVtIHNssNv4b686WxwCiK4
	 8Wm4cTIU/ybNuBGlcn7uJez9uUlV2+xS2P7CueblXFL0p8jaf8WF70XtwUdZKYhk6RNUh
	 lnqw758IoQgYRcRMn4wgoeZ4o06j+vVE0sKORQpymC6hnPelats8OsWB8JZdh8w5lyjf7
	 nHnPOBNQgC8fvCdHzUwe/u4/OXSeksErIwDt56Bq4vp2JMz2474Of6ZRo4E4WBsg+QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvhiHATB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6vaDa4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98304606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98304606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvhiHATB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6vaDa4o
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78Jj2749490
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H2zMEJGyN7OPc42NfPomAI
	pgjk0ebl/QY5sUL0GO2XU=; b=hvhiHATBAY+z5Bg/9sHYDnpi+KTKySi+IFsLKp
	4Bg5RbC56+1ncqx0NZ6Zkyp/C3xgxI/0cl2h6sE+BadEHGuxq3UGwFRUUiSrsfly
	ek14uynvgFU+AIUNHJ7Q84a6MK9X+eKWeaHAerbt35pNPTYctGczpX52rIaqV+6B
	uh3vGlZIih0UtooCoDCiA9vN1RDXmjZNhuipBxRoo3g+swP9QuAXX+v0hEDeaSI5
	Nocg638gmqiSSllusFzqRg86gIHJLI4r37qu5dhKvfZR9PkL5ylkUWnncO02Zocs
	N3xaVQuE6/+WUsWL0e6dTyaB3cLkaNowiFiDpQePKq2zN4gQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33h1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:35 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde9044a96aso8064181a12.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140115; cv=none;
        d=google.com; s=arc-20260327;
        b=LfAh7NeewbElm58ZsjvEMfzf4j1jGMmfQUHtldT4hCvC0Jndrc20a/95u9iP5TrBqX
         nlwVxscKMKRTNm65/XaBB9MIkHSLZJgvq0EZ0MWIRN/MJdz2yyml2caj4BgSeMnS2LGi
         bO1TuBxDKduju/Qrs/nujoQR+sOK29Yaga3GVpZa1FSm5WkyWcXIbTB2Kphvbq9+zB58
         hE8xdS4NThgXVQzAEPejeti8ewNh/z5LKpt55Q1V3wISfTeWvLRhP0dDip08O+1icT0N
         De5HvPwrRYUfi537jccz35lZFGQEIh4XifQsTzZxlacOlFdWThF6SM3FjerFtLLieu2f
         aRdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        fh=0+Shqlj3HBt8A/eqyLRHZ/UuOceEmqAQo9U2d1mWm30=;
        b=KdRQBUtGdV5xqwy6OOt5e2Yeh3LJuAA38RNBbdeBDKv/rfmIKM4Ih8EoWUftroQvyC
         L0lgw9Ko2G+y9LDnlBj+dQOHffir6Kn0xW3GAV8A78B4T83kcxhGHR0LTc6DOqHO7f7u
         q7PY0WTbgRWHJrsyzOgVVJtk4j2V8ZRfjUhXUV1mHoFV4XpRdUajqHuCvUy1836pZDjb
         jLwlZTceehzcngwKw0b7VJeNQrJqXCRhG2UYvgaw7GleYq7sPgQPhvagUukc0itrD3FC
         vwtc4WYaPyG/lYJAc8YIwO7fEcWqRsYeW+t39ZmbALz0rt/OHUnozJxzh2e87U84U8yd
         32OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140115; x=1796744915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=E6vaDa4oueu/NNd0LqIGaLtvttytMgAZ3H6SapOwOZkl4BQykA7YEVrl13mgbcFmJi
         2qjvK+uUCepzt11IE/NH04VeK18+xBA/YyQ4UVfIabF8ZSv16uMMporNZRXOWYrWA4OL
         oG38Sz58BCaU2cZAnCyn/uj1TwPEVHyryochOMqT9dpib94hYZMZ7W3XoX2HvROSuTtt
         31DgxWsDFP8FsB+jGU3V52sJpEu8wHgjDfm6A1dDCE0YX5ODtD7Rd2JlfA6/sEiCWI0M
         dqr/iDIpYBUMC4eXfOltK2d79YdddgWkW02FO38uCW06dRtQSJJAv5HVfNuj3ZHOnA02
         9AlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140115; x=1796744915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=PVkougWavtVc2rD6Af3trUsEF6BbJagCuD94aF8O5KqcOPv3hvci4/qXZ1ufB/TLbu
         9iJ9bPPz4i9Le/N8xxQlq4KEQJruST0BUmtZXQHcjxZmzR24mMhmvuRv8Ovx4NwkTKTd
         Boja69wTum/3abzqMmxE1PCkR5xMkQgV45tkZ3+pWSspLj7Fu7opxOX2IhvlDSxYdIFY
         1MBhZkm41/fd3MzNWYrPcdIkPPEdjtujUEP4AVu6EkIGsXfskzcMxTeNawayGks3LeNI
         D4iq95zzBxck5JXqO6VsxGDydkV8TSuOwnuUVf42M4HA80jkN38T/jI+PzYcidzKIF3w
         DdHQ==
X-Forwarded-Encrypted: i=1; AL+hErFOg1erGruXqcUTEERsez+tUVa+rYV2E78K5V86I8QddS5P/rR+nlP0ofO+0JB+tr0liNYjASz6Gw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+MVmgD+ZZtP0EpwwmIBPQt73xsBNR7YnZCFqyGZNH7ZpvDwOyE
	ePAQbUttiISlMEOK7uFfFOD/WWvXz/9GyBc3vE7mfpxPsythjZrrTFssg+u/8lDjiZw/KLS0+0k
	9xquQH7boozcGEkA+uQzShe89GaY9b1hXp7W200yDvDzwicN2h4tyUu3LQML8I60Ki+RaQwrsMp
	QXOcxgUwR7+c4Qi+8hSIMslIWLGHEkt6MLKtl+
X-Gm-Gg: AZFdTZfM6x+6Kbnbt0oqgc5wm/jpsdzu1KdKYCi4fhsOMX8Ala189Uv1+BiiKf5C5OB
	T62ieT2OfzNyesAcYGNW5Kvbox7dBSBTXZ36JZ9I1qoirO4331kwzoPng+HcozFCbvBi6re0eRB
	dhSuBwRerL8dHnTC308dk4gmGjuI3dYNgQ21GkiX9Cdde9GUXbY4zL/llq1w==
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id 98e67ed59e1d1-3b41c8d9179mr38015412a91.12.1796140114509;
        Tue, 01 Dec 2026 07:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id
 98e67ed59e1d1-3b41c8d9179mr38015376a91.12.1796140114028; Tue, 01 Dec 2026
 07:48:34 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:48:22 +0100
X-Gm-Features: Aa3M54pt6bcCSAV1NzWxM2CE03jVA6tpr4NzhpyZUokkX65ADIBvjo5jE78Sk8Y
Message-ID: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
Subject: [GIT PULL] pmdomain/cpuidle-psci fixes for v7.4-rc6
To: Linus <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>,
        "open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        "moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: tAwz0IklkC9DBWX9Jrw948Piv8sQtEYx
X-Proofpoint-GUID: tAwz0IklkC9DBWX9Jrw948Piv8sQtEYx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX6IHzA2X60qYB
 ZV4OxR8hQ0M73oQveJoY6G9CHoHzcft/VgGHlNk03oMWP2ixBOxxMS6uMMxpAopRB5P/l9SBNmE
 raQzC72bz0LmN4tWmauikiOpfNHQpc9ZZNviOuLONvjaoDIiW8CZBot1LZXZNHMpg/Fq1PwrmH9
 UocxPnhQlQjyBzKzwAK7rf4J/dogUMK6jNUL6j0QENFvIkc3lxqOGB+0jqqVaybg3+xZZypJFRZ
 /p0SKq32VDJLhE0abO/I/dZjEJd8gcoRAP55vxmccUoEm0CyPXxckoPTTmmD72cs/KbLQep0xNQ
 1KKlzLFkY/m3F4rNfvG6EPMsf94aqbjFGlTElfD9gVBf2zm/8y9/rzZYMm+diNsKRBd4k/bZBm1
 OE4sbcUgHTgx7qIBEzLoW0zWdjas+nx+0lDTZ15Qn8hJLLDMLIwNUfevSgJHLM8msM7SjXx5bAo
 7pXczEltZKDSq7YDLcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX5vMG1n92y8f1
 q4vxdsCI6RasRjHUFd1KRBROSRqsMFHbhc1pO5eXs/0FsD1FWD+SzHgP4Us1U/dgUpW4JOI9tCZ
 by/sK8KpMvgnG08aBNNQ0YnEjNPeujY=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec53 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=_ShSeisApqc3NCtF-H0A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

Hi Linus,

Here's a pull-request with some fixes for pmdomain/cpuidle-psci intended fo=
r
v7.4-rc6. Details about the highlights are as usual found in the signed tag=
.

Please pull this in!

Kind regards
Ulf Hansson

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb=
:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git
tags/pmdomain-v7.4-rc2

for you to fetch changes up to 249b101e717607a60904d46101916133997e3ceb:

  pmdomain: samsung: fix device node leak in exynos_pd_probe()
(2026-11-26 14:18:56 +0100)

----------------------------------------------------------------
pmdomain core:
 - Wait for device link removals before dropping genpd->dev
 - Clear states after freeing them
pmdomain providers:
 - Fix some memory leaks and reference countings during probe/remove
 - cpuidle-psci: Skip SET_SUSPEND_MODE when OSI is unsupported
 - mediatek: Fix a couple problems in the probe error path
 - mediatek: Fix silent audio from premature sync_state for mt8183
 - qcom: Don't clamp gfx and gmxc before sync_state for rpmhpd
 - rockchip: Fix a couple problems in the probe error path
 - rockchip: Manage the RK3576 GPU domain supply

----------------------------------------------------------------
Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Cunhao Lu (1):
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Guangshuo Li (1):
      pmdomain: imx: gpc: remove all initialized power domains

Jan Sebastian G=C3=B6tte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->=
dev

Jiaxing Hu (1):
      pmdomain: rockchip: switch off the subdomains of a regulator
domain at probe

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Nils B=C3=BCchner (2):
      pmdomain: mediatek: Don't power off default-off domains in probe clea=
nup
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_stat=
e

Oleg Keri (1):
      pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before sync_state

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Ryan Brue (1):
      pmdomain: mediatek: Don't power cycle domains on probe deferral

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtai=
ned

Yige Jiang (1):
      pmdomain: imx: gpcv2: Take a reference to each PGC node

Yuho Choi (1):
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

 drivers/cpuidle/cpuidle-psci-domain.c         | 10 +--
 drivers/pmdomain/core.c                       |  8 ++-
 drivers/pmdomain/imx/gpc.c                    | 28 +++++---
 drivers/pmdomain/imx/gpcv2.c                  |  2 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c         |  4 +-
 drivers/pmdomain/mediatek/mt8183-pm-domains.h |  9 +++
 drivers/pmdomain/mediatek/mtk-pm-domains.c    | 70 ++++++++++++-------
 drivers/pmdomain/qcom/rpmhpd.c                |  2 +-
 drivers/pmdomain/renesas/rcar-sysc.c          |  7 +-
 drivers/pmdomain/rockchip/pm-domains.c        | 99 +++++++++++++++++++++++=
+---
 drivers/pmdomain/samsung/exynos-pm-domains.c  |  1 +
 11 files changed, 184 insertions(+), 56 deletions(-)
