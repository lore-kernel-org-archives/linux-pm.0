Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253904;
	b=lxcR0h0KNDjjjLuYukv1+xvmx/NJ/cbhvSM2NPhLyl5m+EfVCdCSMDBULiuqh8H3NP71
	 8RGvgIHO1Ks7FtesvQE8HfzshvDW8woF+YRCdGXXKYFpSTSruq5QIGD6DUskkb76l/tCk
	 jAIWFv0jgoUNuWPa4asZnRgn+rWPXHio0JwNGyLU4whO6TDsYjcf6/BJoJgNnX1qRVQKh
	 zRf+XT6XacrvB1ZVGpTk+6lyIXZdMassOTomAJpMjpVTBjFFDv9q/xpj6bSyXDY+QKTP+
	 niHckkjcnrR2EtWfB3WFqbMP8RzISsH4cV9yBHdUrRPPx6zqmXtAsLPQUk+X/aYLwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253904;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xii6Gv81XqGzDStsNH7lsgY0150Bp5HfHkUHDHDfk/M=;
	b=OH4CVheGSACBCUVtYto5a2Mscb8fKuJylvOzaui/clThDRGAR3R7IUOmQfJlg1ESXvhI
	 l9dKG642SfUck+it4xhSmD1EzjnAbijQ2IW412PSPLGc++L1TG7SRCLgIQ51ocEHYgVm4
	 YYdSikgdO0cxgc5VHdq9RHSrfx1ISa9vZ3kqr+0n2n9bxtW5jFK8BcJKaQRmgnXO7LaMI
	 Q4fb4HMsttUuNKBMmhNqRw1Gf4rWILKCL9h48v/y0+InUJaOlsQHFWiYJCD+jMlh4/8XK
	 GC8cIpPSUyd5/VLV9iG6nl/Hm2vajyHqHWONy4AdVlbRnIGY0/dhMxPpsx7r8uRE4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="BU/QMyrJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1B84606A33E;
	Mon, 14 Dec 2026 13:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B84606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BU/QMyrJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 905391476;
	Mon, 14 Dec 2026 05:11:40 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 50B763F9A2;
	Mon, 14 Dec 2026 05:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253903; bh=pYe8qNvaw2oSBvK/N1uc3erwtYNxvlJR0H0mpYhksV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BU/QMyrJ+WVpM7G/hAplj4/lPv8xnr+zFNddmtB+JpiVQyrdA5qwHlWzC3hGPnR7m
	 37Yi5gmq1VqGei8B99Nmva3OsxQc4qiCOp2/0SOrPkkfyiVvkqWDrSk48AeQLyjaX2
	 VqNGxhf7xiVglLlLf+Mh4FB+1YNmW/f8DKAfDTf4=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: sudeep.holla@arm.com,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	quic_sibis@quicinc.com,
	dan.carpenter@linaro.org,
	d-gole@ti.com,
	souvik.chakravarty@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 10/14] powercap: arm_scmi: Enable multiple constraints support
Date: Mon, 14 Dec 2026 13:10:48 +0000
Message-Id: <20261214131052.272954-11-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214131052.272954-1-philip.radford@arm.com>
References: <20261214131052.272954-1-philip.radford@arm.com>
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

From: Cristian Marussi <cristian.marussi@arm.com>

Initialize the domains with all the discovered available constraints,
making available multiple per-domain constraints when the platform has
advertised support for multiple concurrent power limits.

CC: "Rafael J. Wysocki" <rafael@kernel.org>
CC: linux-pm@vger.kernel.org
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
[Philip: Amended Copyright]
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- clamp exposed constraints to MAX_CONSTRAINTS_PER_ZONE instead of failing probe
- warn when firmware advertises more CPLs than the powercap core can expose
---
 drivers/powercap/arm_scmi_powercap.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index bbd02800e8a6..0b72ddc689aa 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -2,7 +2,7 @@
 /*
  * SCMI Powercap support.
  *
- * Copyright (C) 2022 ARM Ltd.
+ * Copyright (C) 2022-2026 ARM Ltd.
  */
 
 #include <linux/cleanup.h>
@@ -474,15 +474,23 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 {
 	int ret = 0;
 	struct powercap_zone *z;
+	unsigned int nr_constraints;
 
 	if (spz->invalid) {
 		list_del(&spz->node);
 		return -EINVAL;
 	}
 
+	nr_constraints = min_t(unsigned int, spz->info->num_cpli,
+			       MAX_CONSTRAINTS_PER_ZONE);
+
+	if (spz->info->num_cpli > MAX_CONSTRAINTS_PER_ZONE)
+		dev_warn(spz->dev, "Powercap domain %s advertises %u CPLs, exposing only %u constraints\n",
+			 spz->info->name, spz->info->num_cpli, nr_constraints);
+
 	z = powercap_register_zone(&spz->zone, scmi_top_pcntrl, spz->info->name,
 				   parent ? &parent->zone : NULL,
-				   &zone_ops, 1, &constraint_ops);
+				   &zone_ops, nr_constraints, &constraint_ops);
 	if (!IS_ERR(z)) {
 		kref_get(&pr->kref);
 		spz->height = scmi_powercap_get_zone_height(spz);
-- 
2.34.1

