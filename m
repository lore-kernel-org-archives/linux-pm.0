Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160950;
	b=lvSR7SCdeeJZLFe6/D1UZjIqKyDCAs0AUB8LHgpL95WV89Z9JRUp8m3SjCLJGEBwpRlX
	 EO7edv/4TxuGUZqKkZudwHJKiCiJKQScBsNPLl4sjeaYht4FsBq9f6Lw08wx98P6PkOYQ
	 nP8KC1cuu7UFlNyOtBje7VCI3Bdt6nbEVZLsgmgWnTW82mdIUG2hV0dS6dtPy2l1gqBSP
	 SeialyGKTGI9TMOoylA4H5XzwpddkSs7fiR/CibBeYPFgb4ApgQIVgcXxWTP9men1cRep
	 vSHgGbeILPh3JhVCpXnIt2U3KkhfFg7DQIQamXJb/tR1uow0WIUCabEI9/5CeS6/xoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgSM1y1esvWWaZIKXhlpXX0cf5GG43y06rdQ9Ymo164=;
	b=J4ehGGr1hJhUHS/BkQKM8Ibn41kfm0h4D2/NkUtUU1L2fxkA5nPXEd3xdzGlShqORGDL
	 lKtlP+uP7rYYpiF5UPQZRd8QZfaGUpXECGWtMFBWA4SUOeUHYPc+utsCjuUXhjG+BhEoC
	 LQ7jKHzHOBUSfRdzqIThs7CAHwmVsPiY7aO4kgAJtSkQnTKB+cqEQYTNZjPyKlIakP7iK
	 gIenLcktVJCM+zwVIndT4AC6GcD+rR0bLP4gVG3p0gKnSeOEEeTnsm72BXIcfqAJ4nRaw
	 4HmJj+JNUgPXt+jk7qo4YiqU5DqzKKh97Qmb3ygsh6h++/ffdn/Viv42CM3Rbr2LKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azFvn1d9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F4F606A33C
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F4F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azFvn1d9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so62440555e9.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160948; x=1796765748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgSM1y1esvWWaZIKXhlpXX0cf5GG43y06rdQ9Ymo164=;
        b=azFvn1d9Q0Jwr/rW9DPxu1zWFttcEe3I8eh3jjIOrSNCd7f9E6rLhEp/IpioF0Y+Jo
         BjDgNIm4EI+t4Gfff8vyuUZcTZ7zv5TsSIk3R5T8blc9oieZ8cjMSyE0SZNGMa2Cqcji
         pLmGoxxeoH+oG1qn4mSPuioF6FcOiNjTGvTwKgxziaGScRoEW3+kRCnfGow2gPd4F0Ku
         Of+1XzDRvY/5gkhX7GyVht8GlCJoqqa39LYh04hK+2aYu6u3ADIfSyKh+0lIXuI/R4AI
         kw/6foWFHY+HNTnFgevkvdIxxOkX+usZ7IyyzQN7ezP31UJHp6rQ91q1EHYpGx8VfZy/
         oU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160948; x=1796765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgSM1y1esvWWaZIKXhlpXX0cf5GG43y06rdQ9Ymo164=;
        b=rLqzjummg/YB3WQ6vjq11dOLIcqB1ImvmFVj71fwQym+cgLD/9jf0vsxANPobd47TX
         /l3k3/U596eEfvo0xxVQLYZy/YI+qdcjEvQ/S+HtYvz1A0R0dbJBZikqcZtDz4ejh9d6
         YN+pMrbNipoyjotQleMI7wR/fkfpycwtdLNFWwhkerGPdfVr94YD6uTJhB7oa9NLWz39
         giaMv125JhvxbJHuhVUM2VxEecI2GA7VpggExX8YEaBgeGGlUyUMwCz1wRcEfgKqrGqf
         tDO2LDVHZXHf7SGWzQ7+Xh8TOryIk/yO2TsSqMciDb1PjV6mYrkIMdQdgymSfR0M6HKb
         S90w==
X-Forwarded-Encrypted: i=1; AL+hErFcktQJLM120hqI4WcBZjpy37DhS3lAzmsZ/ZxapDqfqlt3s+jP7Fw3NUCZmJlscXornOwkm1O/Mg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bk2ub456u5N8ABXgneg/UwSEGMKWWqabfBVceDPa9s01h8MzU
	6TFBHCVseiP0NqWR/YbgjKEBmIwR/eANe7TY8wXmE3fwrIMjezfzkpPs
X-Gm-Gg: AZFdTZdWynxOQBH7C5zGpwN8r8hVKKNY7hpjCXWo23yu7pfgpvSXhn8u+Dx0kXPnVC3
	swmPKBgDO3BKn6FlH1KI1ssq5tIK6L/MhOed25GpnfUtAYxzeLPXOJHTQBqxZKAY5EkcPsNO+M0
	QvWPckHa/p6Rkvalcr7YE5ywKJrMTsflj8pjZ56ZFF7sgKIqJZ5J8FCnJSy9fA9oTW4T6wY13Mc
	wLA/qDXxIuJ0dHSLzRyYP0R5wJXpfjPZyqtbmHVSzB4kwcg2slcQqFWuSpnIVRKLjt00DUCfprk
	2GDbN64/2FCavMUghRE7G3hNL7SlFAsp8M6Uyf4ecSJj/iY0wG+XTfWsBshmic9VaMmMiF7ZzF2
	rd055fkuw6TjGedwWOiN27s3kyC39h05+W8Y0mbPhv70XptaqoMRvM8SdVLiHTzvqmJyW43Rne5
	Fm9BNJtWkSVZ1mkihLtP32O94/X8teZQ2mOgvQlZ6VMCduaCA4ycwXKT1zi6TQw18x7kxuqk7u9
	GNJXWsXyfhC8xaGK4WESZYGmZRmLPvHnO5mkuPysoz/AXpcxA1GhurUkSNUmCKF+5DJ6PXbp8xi
	m/2XiPA11Lh6Um7ntC/dmFGbaco7EdfiNYSX9Mxy1XTrqqHbvBOp9kWZgG7t+aWxTsk9TvXYlBq
	PUSa4jVMtnSyXZpCg/PLtbYz+CAzYdi5LgZIRl/DQntHvNNztyDkfVP8iykBvAA+/q8OfMFSUie
	1MSGVELL5tjul0la1BmlptYYQkTxqSKQH+
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr725592985e9.17.1796160948527;
        Tue, 01 Dec 2026 13:35:48 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:48 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
Date: Tue,  1 Dec 2026 22:34:16 +0100
Message-ID: <20261201213534.343361-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
the SoC ID and provide the IPQ8074 array power mux operations needed
when the supply crosses its voltage threshold.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/pmdomain/qcom/Kconfig |   5 +-
 drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index 7a38fca694e6..37cb042add1d 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -25,12 +25,13 @@ config QCOM_CPR4
 	depends on PM
 	depends on NVMEM
 	depends on REGULATOR
+	depends on QCOM_SMEM
 	select REGMAP
 	select PM_OPP
 	select PM_GENERIC_DOMAINS
 	help
-	  Say Y here to enable CPRv4 voltage control on supported
-	  Qualcomm SoCs. The controller uses ring oscillator measurements to
+	  Say Y here to enable CPRv4 voltage control on Qualcomm IPQ8074
+	  SoCs. The controller uses ring oscillator measurements to
 	  adjust the CPU supply voltage within the limits of each operating
 	  point. The driver reads calibration fuses and exposes voltage levels
 	  as power domain performance states for CPU frequency scaling.
diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.c
index 27f6bf2ed132..a8128d536646 100644
--- a/drivers/pmdomain/qcom/cpr4.c
+++ b/drivers/pmdomain/qcom/cpr4.c
@@ -25,9 +25,11 @@
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
+#include <linux/soc/qcom/smem.h>
 #include <linux/string.h>
 #include <linux/workqueue.h>
 
+#include <dt-bindings/arm/qcom,ids.h>
 
 enum voltage_change_dir {
 	NO_CHANGE,
@@ -88,6 +90,11 @@ struct corner_data {
 #define CPR4_RO_COUNT				16
 #define CPR4_RO_MASK				GENMASK(CPR4_RO_COUNT - 1, 0)
 
+#define IPQ8074_APM_MODE			0x2a8
+#define IPQ8074_APM_DELAY			0x2ac
+#define IPQ8074_APM_STATUS			0x2b0
+#define IPQ8074_APM_STATUS_MASK			GENMASK(4, 0)
+
 /* CPR register offsets shared with earlier controller revisions */
 #define CPR4_REG_CPR_CTL			0x4
 #define CPR4_CPR_CTL_LOOP_EN_MASK		BIT(0)
@@ -819,6 +826,31 @@ static void cpr_corner_restore(struct cpr_thread *thread,
 	corner->last_uV = corner->uV;
 }
 
+static int ipq8074_apm_init(struct cpr_drv *drv)
+{
+	return regmap_write(drv->apm, IPQ8074_APM_DELAY, 0x02111001);
+}
+
+static int ipq8074_apm_switch(struct cpr_drv *drv, bool to_apcc)
+{
+	unsigned int status;
+	int ret;
+
+	ret = regmap_write(drv->apm, IPQ8074_APM_MODE, to_apcc ? 2 : 0);
+	if (ret)
+		return ret;
+
+	ret = regmap_read_poll_timeout(drv->apm, IPQ8074_APM_STATUS,
+				       status,
+				       (status & IPQ8074_APM_STATUS_MASK) ==
+				       (to_apcc ? 3 : 0), 1, 500);
+	if (ret)
+		dev_err(drv->dev, "APM switch to %s timed out: %#x\n",
+			to_apcc ? "APCC" : "MX", status);
+
+	return ret;
+}
+
 /**
  * cpr_commit_state() - Set the newly requested voltage
  * @thread:     Structure holding CPR thread-specific parameters
@@ -2027,6 +2059,31 @@ static int cpr4_resources_init(struct platform_device *pdev,
 	return 0;
 }
 
+static int ipq8074_cpr_get_supported_hw(struct cpr_drv *drv)
+{
+	u32 soc_id;
+	int ret;
+
+	ret = qcom_smem_get_soc_id(&soc_id);
+	if (ret)
+		return ret;
+
+	switch (soc_id) {
+	case QCOM_ID_IPQ8072A:
+	case QCOM_ID_IPQ8074A:
+	case QCOM_ID_IPQ8076A:
+	case QCOM_ID_IPQ8078A:
+		drv->supported_hw = BIT(0);
+		break;
+	default:
+		/* AC and unknown variants use the lower frequency range. */
+		drv->supported_hw = BIT(1);
+		break;
+	}
+
+	return 0;
+}
+
 static int cpr_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -2175,7 +2232,70 @@ static void cpr_remove(struct platform_device *pdev)
 	debugfs_remove_recursive(drv->debugfs);
 }
 
+/* IPQ8074 APSS uses CPR4 with one thread and four fuse corners. */
+static const int ipq8074_ro_scaling[][CPR4_RO_COUNT] = {
+	{
+		3970, 4150, 0, 2280, 2520, 2470, 2250, 2280,
+		2390, 2330, 2530, 2500, 850, 2900, 2510, 2170,
+	},
+};
+
+static struct fuse_corner_data ipq8074_fuse_corners[] = {
+	{ .ref_uV = 720000, .min_uV = 592000, .max_uV = 840000,
+	  .range_uV = 40000, .quot_scale = 1 },
+	{ .ref_uV = 864000, .min_uV = 648000, .max_uV = 944000,
+	  .range_uV = 40000, .quot_scale = 1, .quot_offset_scale = 5 },
+	{ .ref_uV = 992000, .min_uV = 744000, .max_uV = 992000,
+	  .range_uV = 40000, .quot_scale = 1, .quot_offset_scale = 5 },
+	{ .ref_uV = 1064000, .min_uV = 848000, .max_uV = 1064000,
+	  .range_uV = 40000, .quot_scale = 1, .quot_offset_scale = 5 },
+};
+
+static const u32 ipq8074_corner_max_uV[] = {
+	840000, 904000, 944000, 984000, 992000, 1064000,
+};
+
+static const struct cpr_thread_desc ipq8074_thread = {
+	.controller_id = 0,
+	.hw_tid = 0,
+	.ro_scaling_factor = ipq8074_ro_scaling,
+	.ro_scaling_factor_common = true,
+	.init_voltage_step = 8000,
+	.init_voltage_width = 6,
+	.sensor_range_start = 0,
+	.sensor_range_end = 6,
+	.step_quot_init_min = 12,
+	.step_quot_init_max = 14,
+	.num_fuse_corners = ARRAY_SIZE(ipq8074_fuse_corners),
+	.fuse_corner_data = ipq8074_fuse_corners,
+};
+
+static const struct cpr_desc ipq8074_cpr_desc = {
+	.num_threads = 1,
+	.timer_delay_us = 5000,
+	.timer_cons_up = 0,
+	.timer_cons_down = 0,
+	.up_threshold = 4,
+	.down_threshold = 1,
+	.idle_clocks = 15,
+	.count_mode = CPR4_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN,
+	.count_repeat = 14,
+	.gcnt_us = 1,
+	.vreg_step_fixed = 8000,
+	.vreg_step_up_limit = 1,
+	.vreg_step_down_limit = 1,
+	.apm_threshold = 848000,
+	.cpr_base_voltage = 592000,
+	.cpr_max_voltage = 1064000,
+	.corner_max_uV = ipq8074_corner_max_uV,
+	.get_supported_hw = ipq8074_cpr_get_supported_hw,
+	.apm_init = ipq8074_apm_init,
+	.apm_switch = ipq8074_apm_switch,
+	.threads = (const struct cpr_thread_desc *[]) { &ipq8074_thread },
+};
+
 static const struct of_device_id cpr4_match_table[] = {
+	{ .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cpr4_match_table);
-- 
2.56.1

