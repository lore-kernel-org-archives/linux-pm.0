Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250913;
	b=lJj7feMWZr4GYpdwacHAA31Fd7KvKsGU8FJabAHg/90HLAz3WekGKtnvZqoORIG81I75
	 FDxehdOxb7k1/Gns+djhs5BpSE44BXWkU7c2nnhCeaCT4GKfXLcYpZ4Jx3JHMWN3ErKu5
	 Z093w7fW1dAFNJiL34LS3DI/x6pu06EmezDmlFkKCYYpu+DgLOPvdMhJXF3akgHhqKkxk
	 JfgRSEgAQLqZLzqvq/ROlGKL7AnE99q6IAcqSHbBQv1+7CSCWR5f5bdbofhEyCZwpEAI5
	 QIyRrmCYE5qpmQ28qUZNWOlCV5tX7s5wpeI+nijGhegBzECuNUzUtTEn/KPJoRIGJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPHQNyI7eE3eLTQJBhX0rpS7aM8wvQBEBOdVXuDjRZw=;
	b=TjtM55FWLX9byqM6f/85MS5eaBPafB9BB2E4HFNX6vhQD0UZyAbT4S84998XJff2YKBk
	 FszUDehM0PMeJedwMzhRgmeSWdRzrfQDmcthLSREeLimX9u8PZWdvafYICBiIEbKUcuHY
	 riiNwf9AzQ0DulGeSkPtRrTMiS3WjYm7NGZ+KpMfYCWYszZdg+boywqj6Zg+JS3pVJeFg
	 eiAyzAeHiv7l2tX/Q/IyTWM3ENqvp5HlAAink8hiACwAZSGdnFxtp3uAVPU0Ib7QIWcRA
	 P6JUuP5qFZuWRaZ1Er0UsD2vXbcAvW7M0RbVnW2ZKzUJ1A8HKsT9BTqhekvkKtF+M7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DPyXIr/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2F8606A327;
	Mon, 14 Dec 2026 12:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPyXIr/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2861F00936;
	Mon, 14 Dec 2026 12:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250913;
	bh=NPHQNyI7eE3eLTQJBhX0rpS7aM8wvQBEBOdVXuDjRZw=;
	h=From:To:Cc:Subject:Date;
	b=DPyXIr/fbXQQ/44OGO0qr+XBpyEybr+2VbvnNA93sj0K5EXrkRzY/GROR/P6f4qWh
	 TXioGbwZhKIEqhlOyUcR/sA9NKmDAlh717/FH+ZhZoYLTK4zInl238TyS08HXvj35k
	 073T94uA6XUN7t32xD2H3S6pUJonfZGN51NO/Pc6NmUHqXE/hJxZ5jUVi16eb2scNg
	 U7L9HBQL3tqmL9CPz71OWC4fokXLG9UdAWEVhAdMRs3p6JWSEvCdgu2QZ4nW1adeSi
	 NxVzXLqPw4ImYofDPKKgopaMxi3Wh+44ZhVQ09u/grBnzBAnuGzmcVXqpKMBxtdYCm
	 lnkYbVMw3WkWw==
From: Georgi Djakov <djakov@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	djakov@kernel.org
Subject: [GIT PULL] interconnect changes for 7.5
Date: Mon, 14 Dec 2026 14:20:58 +0200
Message-Id: <20261214122058.191380-1-djakov@kernel.org>
X-Mailer: git-send-email 2.34.1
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

Hello Greg,

This is the pull request with interconnect changes for the v7.5-rc1
merge window. As always, the short summary is in the signed tag.

All patches have been in linux-next for a while. There are no reported
issues. Please pull into char-misc-next when possible.

Thanks,
Georgi


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/djakov/icc.git tags/icc-7.5-rc1

for you to fetch changes up to 4a1eb268ff80d23373f122e416a3cac318933ed6:

  Merge branch 'icc-misc' into icc-next (2026-12-09 09:05:09 +0200)

----------------------------------------------------------------
interconnect changes for 7.5

This pull request contains the interconnect changes for the 7.5-rc1 merge
window. It adds two new drivers and a few small fixes and cleanups.

Driver changes:
- New driver for the Qualcomm SM7250 (Snapdragon 765/765G/768G) SoC
- New driver for the Qualcomm Halliday (SXR2250P) SoC, including the
  EPSS L3 compatible
- qcom: Make the Kconfig defaults consistent for MSM89xx platforms
- qcom: Propagate BCM vote commit errors
- qcom: Select REGMAP_MMIO for RPM and RPMh
- qcom: icc-rpm: Skip duplicate SMD RPM node votes
- mediatek: Assign .num_nodes before accessing .nodes
- imx: Hold a device reference for main NoC QoS

Signed-off-by: Georgi Djakov <djakov@kernel.org>

----------------------------------------------------------------
Aamir Ahmed (1):
      interconnect: mediatek: Assign .num_nodes before accessing .nodes

Georgi Djakov (4):
      Merge branch 'icc-halliday' into icc-next
      Merge branch 'icc-sm7250' into icc-next
      Merge branch 'qcom-kconfig-unify' into icc-next
      Merge branch 'icc-misc' into icc-next

Ishu Brar (2):
      dt-bindings: interconnect: qcom: Add SM7250 RPMh NoC
      interconnect: qcom: Add SM7250 interconnect provider driver

Konrad Dybcio (1):
      interconnect: qcom: icc-rpm: skip duplicate SMD RPM node votes

Krzysztof Kozlowski (2):
      interconnect: qcom: Consistently enable MSM8916, MSM8939 and SDX65
      interconnect: qcom: Consistently handle MSM8953, MSM8976 and others

Lee Youngjoon (1):
      interconnect: qcom: Propagate BCM vote commit errors

Pengpeng Hou (1):
      interconnect: qcom: select REGMAP_MMIO for RPM and RPMh

Stanislav Aleksandrov (3):
      dt-bindings: interconnect: OSM L3: Add Halliday EPSS L3 compatible
      dt-bindings: interconnect: document the RPMh Network-On-Chip interconnect in Halliday SoC
      interconnect: qcom: Add Halliday interconnect provider driver

Yige Jiang (1):
      interconnect: imx: Hold a device reference for main NoC QoS

 .../devicetree/bindings/interconnect/qcom,halliday-rpmh.yaml   |  131 +
 .../devicetree/bindings/interconnect/qcom,osm-l3.yaml          |    1 +
 .../devicetree/bindings/interconnect/qcom,sm7250-rpmh.yaml     |  176 +
 drivers/interconnect/imx/imx.c                                 |    2 +-
 drivers/interconnect/mediatek/icc-emi.c                        |    3 +-
 drivers/interconnect/qcom/Kconfig                              |   44 +-
 drivers/interconnect/qcom/Makefile                             |    4 +
 drivers/interconnect/qcom/halliday.c                           | 1781 ++++++++
 drivers/interconnect/qcom/icc-rpm.c                            |    2 +-
 drivers/interconnect/qcom/icc-rpmh.c                           |    4 +-
 drivers/interconnect/qcom/sm7250.c                             | 1489 ++++++
 include/dt-bindings/interconnect/qcom,halliday-rpmh.h          |  158 +
 include/dt-bindings/interconnect/qcom,sm7250-rpmh.h            |  148 +
 13 files changed, 3929 insertions(+), 14 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,halliday-rpmh.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm7250-rpmh.yaml
 create mode 100644 drivers/interconnect/qcom/halliday.c
 create mode 100644 drivers/interconnect/qcom/sm7250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,halliday-rpmh.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm7250-rpmh.h
