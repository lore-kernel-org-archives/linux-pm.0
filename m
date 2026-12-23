Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030771;
	b=hCfaZV+nJeDjg/RAeIVUsitDV/IEDPhbHqRdDOuZmMfPrzWTD+hySXVy748e/nVZEC7E
	 6BKBjSJrgEjjVtvx8ZDkyIf45cynJUDU/YCscX9y9qWjvI97XjiZzvunw9F+zcAQvhmZf
	 MHIi9iK3QXFNlBIfLueqL6x8kfdJU/Uf/VmCzMZIOFVPB0GhkoUq5LRAqBoDPDfUxIbXQ
	 EXyMFsvEn8wCWxIsUKTNtCq4Ud4KIuQQogxHTWTlj5jLnqm1c4j4ORVGoro8DEsp/iUyJ
	 dLkFHEN2UBnElI7qd+QU9qB+3ErxkBUXfUbhwMLGaE/nakO+ZQ1Gl9hLrE3Pzw2aabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hwO9fEjiEg7rFVfyqnqwmmULyh3fN0onegryBlsQwBc=;
	b=Jr3RQA7OL6bDLw+iP43rt49D+XAF9pjpA37jZ06s53mfDEjnn4KPRosvjgsgyrb6ZZJz
	 0ZTRGPbC3vnZtGPtF4gQkDxcpqbV7OcWrq1d5Xr6jmFD78BHsUmMtAdP1JNsBaOqW45RM
	 5u0xvvFRjhhecjKtXfizFB+KMQ5z3+KTub9VRg1adcmT2Hl8IGGKfjoJb0v/BSWa+uLBW
	 X79PsoVmHUIs0ZB221PCRBHLmSqD9MQJZRVRrX1N52OIHCOBH7tDPQAw+OUI7FeBUduxX
	 UElB3bGjVdBkLuqhf2D6RsFhMG8TUO3H8TKbabk8+2tebt/GFAGhzzfkvy3D+xFBpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtYPpIPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB049606A31A;
	Wed, 23 Dec 2026 12:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtYPpIPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649991F000DA;
	Wed, 23 Dec 2026 12:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030770;
	bh=hwO9fEjiEg7rFVfyqnqwmmULyh3fN0onegryBlsQwBc=;
	h=From:To:Cc:Subject:Date;
	b=TtYPpIPB0JNpo7fPVX7q/0AkXcn1kL8aodYszpMYhsCeR92+MtEK5bNQBTIz3voWl
	 QeF68uh6PsXhnuQT2QHIRXIgAJ5lRqo8GkWsQbtPpQL7xsDnocGBRlsEKxBYJr5l3e
	 T04sgI0qYYccx+EEHCiX/ngqOrvGJHWHsJc5gsnDy9rCGIkz/NFn7UEUQZbanyaqXr
	 dX9i0MoFGkWIv/fUMxZUNO2mzLlXulap8TbmCSTYIWMkHzGRPptUi5eUfJHrdbv2M+
	 G1tJD0lTHYLyeuGPYiz+pVFMHcC0NfncliRI9AUerHaLcCVAjAo31+Xr+2L+BG/4oN
	 SXylhWnWk1tkg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	=?UTF-8?q?Matti=20Lehtim=C3=A4ki?= <matti.lehtimaki@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Luca Weiss <luca@lucaweiss.eu>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	Muzaffer Kadir <muzafferkadir@mainlining.org>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Stephan Gerhold <stephan.gerhold@kernkonzept.com>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH v4 0/5] thermal: Fix 5 remaining critical and high bugs across thermal drivers
Date: Wed, 23 Dec 2026 12:58:25 +0000
Message-ID: <20261223125922.157209-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series resolves the five remaining bugs across the Qualcomm TSENS,
Renesas R-Car, and i.MX91 thermal drivers.

v3 => v4:
 - Rebase onto latest linux-next
 - rcar (patch 4): switch from devm_request_irq()/devm_free_irq() to
   plain request_irq()/free_irq() and cap the probe loop with
   min(chip->nirqs, RCAR_THERMAL_MAX_IRQS) per Niklas Söderlund
 - imx91 (patch 5): collect Reviewed-by tag from Frank Li

v2 => v3:
 - Rebase onto latest linux-next and drop the two already-applied
   patches (intel_hfi and imx91 pm_runtime_resume_and_get())
 - qcom/tsens-v1 (patch 1): only fall back to legacy calibration when
   tsens_calibrate_common() returns -ENOENT, propagating 0,
   -EPROBE_DEFER, and other nvmem errors
 - rcar (patch 4): disable delayed work via disable_delayed_work_sync()
   first, then disable hardware interrupts and call devm_free_irq() per
   Niklas Söderlund
 - imx91 (patch 5): drop redundant pm_runtime calls from
   imx91_tmu_get_temp() per Frank Li and clarify disabled-zone clock
   gating in the commit message

v1 => v2:
 - Rebase onto thermal/linux-next
 - Drop 3 patches already applied (intel_hfi alloc_pages_exact byte size,
   int3400, tmon)
 - Rework intel_hfi to keep info->hfi_instance linked for DPTI recovery
   and publish hdr with release/acquire semantics
 - Track thermal zone mode in imx91_thermal and return -EAGAIN when
   disabled
 - Collect Reviewed-by and Tested-by tags

Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: "Matti Lehtimäki" <matti.lehtimaki@gmail.com>
Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Lina Iyer <lina.iyer@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: Luca Weiss <luca@lucaweiss.eu>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Pengfei Li <pengfei.li_1@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@kernkonzept.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (5):
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/rcar: Disable delayed work and free IRQs on remove
  thermal/drivers/imx91: Return -EAGAIN when disabled in
    imx91_tmu_get_temp()

 drivers/thermal/imx91_thermal.c        |  7 +++
 drivers/thermal/qcom/tsens-v0_1.c      | 73 ++++++++++----------------
 drivers/thermal/qcom/tsens-v1.c        | 60 ++++++++-------------
 drivers/thermal/qcom/tsens-v2.c        |  2 +-
 drivers/thermal/qcom/tsens.c           |  2 +-
 drivers/thermal/renesas/rcar_thermal.c | 20 +++++--
 6 files changed, 76 insertions(+), 88 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

