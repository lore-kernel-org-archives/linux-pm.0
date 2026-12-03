Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327738;
	b=5Vld5JWzhYI+NBlbgz8H7VaqTtG6gaXlbsIc4w19loaXs5tx7WTIoX5WSAFxuDdrnAs2
	 xMEOiL8FSY/W8x+MHC438dGJwQFifiADygDM4/eHmR/agqlAQ26M96eQFjFJ/gJ25nT5C
	 GJ9JTNs163QSM2ZLwk5KdYi1Urx3zw+YtxBZgMlN1kYxZylkClPOHx5OWSbEChWM8oQ6y
	 ivWLwJ6hHcDtv3BWc8wXRDtJUQrhsPOnt7ngr/NPgoTxmDbQ9Cx8ugV4t7KV740cdLkmO
	 iKOPPxhEV302SbcfhO6Mz1X8WI1LecgmjYBcZbPMRCjkx3Y8+5yLuwPuz1oI9IZZ1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f6h4sSesXScXaSMermhQ7MT2sr0Sfnq+CAx96g7rptE=;
	b=BxsJhCN1/FhG+z8+IcMa0FGjnwe4niLPtPRLD700T3aRkXVKjcYZHoxdUHsqSHnZhhpn
	 VFsO4oq8gihEPOMBm7Y70r9CWe6t8ynjVekpZvnDubKJQdpgpGSsU5FqdAjLZinAnEOsb
	 TyocaDt6EyHwaSNDFJoBIjWkRc1vH2ai6KVyfg1ADhLpRAi1gCkj3+e75nCRt7UP18zMv
	 aD0RJizvfFwL4hoMhgZzb9nGUP4MsDfoG/SiQ8tWyGAXs54HIoLGhXmWoERXU9iobb7VA
	 VXXFhgzmiW4yDbSDWxGvKN5ImkzaMb+xG8lA+fKCM/uBopsMyJHeUAOS2LPbZjzSl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b85JzDXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F291F606A322;
	Thu,  3 Dec 2026 19:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b85JzDXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741F71F000C2;
	Thu,  3 Dec 2026 19:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327737;
	bh=f6h4sSesXScXaSMermhQ7MT2sr0Sfnq+CAx96g7rptE=;
	h=From:To:Cc:Subject:Date;
	b=b85JzDXRjMu3NNoAI3Wo4hlCEL94zkP5m5TrvqRlupMVZgVjaOdlwtePML8tMLlhK
	 iaF7jMvLZMfH5wg1aBWeZEvos8FNCU5YAMd1U/CTnxoIV29vSnZFiSYMHceW09zmVk
	 IQUGwiOpf6USI/Uz6C+aQGITWxWBH6ZxSiuPNKF3Nu5LuFJE9LmG+8Z3TkiqzfDXkk
	 l9Ynm/kWxlM2pj4fLM0M7IOQW9EY4QmhfajIbvKQ2rgCLdA/b2RiDKfo33T0gd9EJe
	 Jvv2B54fedTFU2wCB5TqNBMxAJx/cPeVcc0ZmMEATFjkxVvgVtYgtfKn6P+pXzJvGQ
	 4H9WEx10CVY8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Aubrey Li <aubrey.li@linux.intel.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Jacob Pan <jacob.jun.pan@linux.intel.com>,
	Jez Ng <jez@sfcompute.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Len Brown <len.brown@intel.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Lukasz Luba <lukasz.luba@arm.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	Matthew Garrett <mjg59@google.com>,
	Neil Horman <nhorman@tuxdriver.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH 00/10] thermal: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 19:54:11 +0000
Message-ID: <20261203195529.3063246-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: Aubrey Li <aubrey.li@linux.intel.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Jacob Pan <jacob.jun.pan@linux.intel.com>
Cc: Jez Ng <jez@sfcompute.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Len Brown <len.brown@intel.com>
Cc: Lina Iyer <lina.iyer@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Matthew Garrett <mjg59@google.com>
Cc: Neil Horman <nhorman@tuxdriver.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Pengfei Li <pengfei.li_1@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (10):
  thermal: intel: hfi: Pass byte size to alloc_pages_exact() and
    free_pages_exact()
  thermal: intel: hfi: Publish hfi_instance only after successful
    initialisation
  thermal: int3400: Clean up ODVP attributes after unregistering thermal
    zone
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/rcar: Free IRQs before cancelling delayed work on
    remove
  thermal/drivers/imx91: Acquire runtime PM reference in
    imx91_tmu_get_temp()
  tools/thermal/tmon: Open log file with O_NOFOLLOW before validating
    and truncating
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
    imx91_tmu_change_mode()

 drivers/thermal/imx91_thermal.c               |  9 ++-
 .../intel/int340x_thermal/int3400_thermal.c   |  3 +-
 drivers/thermal/intel/intel_hfi.c             | 15 ++--
 drivers/thermal/qcom/tsens-v0_1.c             | 73 ++++++++-----------
 drivers/thermal/qcom/tsens-v1.c               | 60 ++++++---------
 drivers/thermal/qcom/tsens-v2.c               |  2 +-
 drivers/thermal/qcom/tsens.c                  |  2 +-
 drivers/thermal/renesas/rcar_thermal.c        | 18 ++++-
 tools/thermal/tmon/tmon.c                     | 36 ++++++---
 9 files changed, 110 insertions(+), 108 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

