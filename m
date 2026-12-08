Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737215;
	b=0OUPULdWF3tIEa+n6S3firADgI0E2sOj/Kbo+DYtyf4p1o/VDX4pARY+5+9q9PVPMRn3
	 t1Ks0aEFGJuQbflP+3VMWZN64XyOkBbPt+/z6nmQNOVHhb4aLsBYGLTLI5ZFN3sZX7E/M
	 tVUwkKGmTWgSItNbrqZ0z59e4XRI/uz5RuXOaScAnSnmz9txQUDi/Ijxe2aiKCvbpjpN9
	 jh6oIYk5HaH2/hdbiyRyB6fbmVaQhGaUMfnW19xUeuoxcAq8Yg78n6Bg+CsAvM89d33ot
	 lAFqLW24PjyEBmagCLTQAfMpgnKxQy5Rqh0L/shQbUf2VW1mcU1ivCYZvU8T8KkT8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6fEwwo/kaiw/bnkBP9LiFe9cqIJfMRnIMBijdoHfdZk=;
	b=ezgwTTm3X3n1eegs3Z83zEReLdnZis/9Yf9tDgZWbwRbYuN6RcfmWRqeVDH5G2Ic+pTl
	 t/QE95bqrHM1GL58xWc7y5d+xOgeQHrcN9ngDyaRPrGnqitdDhHwmF3JZOGszh2CQ+JYe
	 t4X+nCNgFtuMwfyv/437yAjWaP3RgSdmshY6WJSqSokw5bU8+fMknSYmKIM0JEfMUDit7
	 fQ08nrlW/8o++3/GDMKVKOahR0YV+RJq0XNjc9ZvNFw/40MpwMGR6F7Y/4cikHWL5ZqqK
	 Oqo1EKXeHlBj7+4vBdjsfux5XN9TL0XYC1eDRIRVU6G+2IgIw9onfl5PVTQ8T8D7XMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgmN7TNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1F0606A339;
	Tue,  8 Dec 2026 13:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgmN7TNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604021F0092B;
	Tue,  8 Dec 2026 13:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737215;
	bh=6fEwwo/kaiw/bnkBP9LiFe9cqIJfMRnIMBijdoHfdZk=;
	h=From:To:Cc:Subject:Date;
	b=HgmN7TNMxki6BuwHKTaLV3qr0eV0cH3Z7XlA9zIZZ7A82M7ZCvBnLFOsrRLsKWwJ3
	 sXMj6/2Wdz/+3fhIy4N03S1xq8dFqwsxkR6D2EcmdihOIyf4AegM9k1jhrNncsaugN
	 +55Bh8bFH+5RGXf0JhjDFpXTc09M5dAxFB9gIIAIgh8oRJMPPCp6tqjtVa0fwSvGUz
	 Y+bByCS9p9qzgwTxJUCR52FGDI2n2uvU0slh5+4wv7+4QudJ6a0IBKrkLLqMqU/Nbu
	 2ms+/NSD6EZLrIijcBHQA2RPEkjNAut9vZq297ouS8vEma0nhHYUx3Bp08uqamt3IG
	 kOzSid4lwpBSw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	=?UTF-8?q?Matti=20Lehtim=C3=A4ki?= <matti.lehtimaki@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Aubrey Li <aubrey.li@linux.intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Jez Ng <jez@sfcompute.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Len Brown <len.brown@intel.com>,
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
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Stephan Gerhold <stephan.gerhold@kernkonzept.com>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH v2 0/7] thermal: Fix 7 remaining critical and high bugs across thermal drivers
Date: Tue,  8 Dec 2026 13:39:01 +0000
Message-ID: <20261208134006.225299-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

v1 => v2:
 - Rebase onto thermal/linux-next
 - Drop 3 patches already applied (intel_hfi alloc_pages_exact byte size, int3400, tmon)
 - Rework intel_hfi to keep info->hfi_instance linked for DPTI recovery and publish hdr with release/acquire semantics
 - Track thermal zone mode in imx91_thermal and return -EAGAIN when disabled
 - Collect Reviewed-by and Tested-by tags

Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: "Matti Lehtimäki" <matti.lehtimaki@gmail.com>
Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Aubrey Li <aubrey.li@linux.intel.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Jez Ng <jez@sfcompute.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Len Brown <len.brown@intel.com>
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
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@kernkonzept.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (7):
  thermal: intel: hfi: Guard against uninitialised hfi_instance on
    allocation failure
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/rcar: Free IRQs before cancelling delayed work on
    remove
  thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
    imx91_tmu_change_mode()
  thermal/drivers/imx91: Return -EAGAIN when disabled and hold runtime
    PM in imx91_tmu_get_temp()

 drivers/thermal/imx91_thermal.c        | 16 +++++-
 drivers/thermal/intel/intel_hfi.c      | 22 +++++---
 drivers/thermal/qcom/tsens-v0_1.c      | 73 ++++++++++----------------
 drivers/thermal/qcom/tsens-v1.c        | 60 ++++++++-------------
 drivers/thermal/qcom/tsens-v2.c        |  2 +-
 drivers/thermal/qcom/tsens.c           |  2 +-
 drivers/thermal/renesas/rcar_thermal.c | 18 ++++++-
 7 files changed, 99 insertions(+), 94 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

