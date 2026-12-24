Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130772;
	b=jO3ZbVNOVe6rqvtTAoBTDIC5utY6u1M60+VoKeRmoqxibsyJXZ2XlqhtKoCgpDu4w8/N
	 d1wL0Z0enjv+LCrUewrGYsz0AG8OddDUyAWakbBSaStJ5UqNp65l49goHMr9x1ZNmcyig
	 ENCQcEfPkAAplBEUOQObjhZK9z4DaL6PCpLgT+ftOjvE+UIwuaYcT7LsLiUU2WlvVHvng
	 /NjzbAqp2jGE+ZWfaITC875+TmvVm/bajcA3gbQzYqmTFpE6QtC0HwUmgfxuPNxSC6mtG
	 sMZGf4GY4zn2JK1FPZBbnJ3eR7143fDhXnLxSqBWohwacS9wlRURyfaMgCNuECbmOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
	b=AYi0vmQUfWTuMn+HTqDKRRYcqdSjhvCgiMoL81V3fS3skyV5yGHNxr5g8VJJerHGVbUr
	 YJQItacBQ6xGyA0Xy6VLB+ex5w9x3P8mttQerbjSXGBHI8Tok82Lc0xLfC9IrxTI2Ekq+
	 1K636PjQKbNnJtf9z8tPxp19uTMhi7Z6ciIxhyhxH4mxRmYje8JzsGrTBZm8ubb7t2zKL
	 BbVjbRyAhf+jMk2DE5xeD4ZyIE2G0oK5UAwMHMdjfdgxEBw0HK6qKh/C3V2dRvuBalLMf
	 5gDMfk6Qgs2mh3NR1Hi8v4LZlyMlyx87LuG3ruHyW+PiLacguzICcwAUT6BqGWtRRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlptYsu0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6DF606A689
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6DF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlptYsu0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso22074495e9.3
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130770; x=1798735570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
        b=jlptYsu0ylNZfWPttSedLoYsOTzPR5W4EDLG0xQVzNNgfXlJ0VuPWgFrXkr6cT349a
         89QOMmA+1mSasTd5hcK948aQzwPJyqeQUbNpj8M4wqspUvWB+8QzhBO8aWqWyRsX32f1
         Tt1bkQIkFbuZ7oQl+G6qMbjFyjrfd0FUxZW7QNAAvqtq4q2nFC+oYm6QEDtf+9r+bptd
         h12pM2GUnNByaByDD+ZH27VU1vtToPKNrAQmbixenKj524+sOMUJoPlsNVtZmUWKRHVr
         gkmQnZ5wqoGAMVkMlUZ+W19GcXN+aopfXAwz+Mg+xbSjBnfPR7j3LJVDdo1ATEd27v3P
         fZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130770; x=1798735570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXye0ovjLdNHiBoufHmzG2HntwddJ+uFGOMaTgMceBA=;
        b=gXVMC5llpXPuz2vjepBcOsr82hlesO2PGOm/HLpEb4xYzpHLADbpMiGP1bzY7HNdyO
         dL14mWDuBmZLUlqu5YpGL+zbQ4m2x1TdToWWj4krD/Jv65ObeBMZ1Ct5VwpN/Iayeqtk
         K2Y96xqk/bq4IsYrtkuwGCD7ogR91dRNCpsSqVJ1/7B8tD6BB/R0WYwd6pW/Lacq42qz
         JFLi/BOmjs+S3vG9QDAN8/VyPaAqIjPconfPvVGbMP6haoDlk/5X3Dv/HzTKAQve6CfU
         xpozAB+SSh6TVd0PYexe8mt4hu+beSlNXWUnoG60Fc5oCR/SDBdDnDr03c0k5naOFNay
         SrzQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Wzc5hyE50ctHSK8+E6OeFQugIrOtz3hEvEhcQcnoMxyZQg5XwbRT/9Whr43N+lHt2+Mb6Sa1uQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxXT9l53pjWkFvv9f4ViuM6xMT8PvSOvrtKDsiVsLL7g7XenD3
	YOJxDLmHrNDX/QP5SVxbVktJ/4BGVMGJcNBsLgyM8homR4vhcClTPg6/
X-Gm-Gg: AZFdTZdPqhbrrNuuRBTgyd0ABlYNvVMzzVN+eHR+0v5lz32fnrlnlTN7Bk/jHlJRLWH
	so6GJlPNhqlJP324/qTdl6rAs7w3oSHpUOhxK5ixFQ4mDkP/00RdH3j8OP9FRA7PXLxa4iFqkL4
	x5wvsejJcrU9umv9UmjJOVo8CjNuRHP1lv6noOoIO/xnUdLUEokN8DJsqRMfukyDGzLSBL7BBaP
	gODXjfyeg7XroxPrVxiBDaZt76wLS09Q4voX4qcqfXa8yJEibqPQprf+0ea6XAqIUQXIbP+AU+q
	keSz18wD9CqY4YcAXBjYP/aXUtg/+T1fN7LT8CyW/GHM7/pDYzMP0331BAWLuTsHyospQaX7ZA8
	IBUcxs/B6orzsTzt/U0mrKWs1iJB2+YCvsqDGODtt0SE3GYsv3pA5tSAziqSc6+hZgQaKKaA59W
	ULpl1I+iogWpFIAyzBHCs6YrIB4j5BQR6YCkR4Z8LY3h5wGGPWxSwtxp7KIPfFNpM5vgxIhXjk3
	k/CFaq+YaA71SfnEzSQ+NlrbZb4glUgHQsvXoG7W4HmyZc8BNkSpRpMJvrBV6XlwKqNy6B8QYeg
	9m2iCFhuqn+7+xhwmrmzVSQiioZgxHC+4gNVqrOwv02Gj6xwUGCRqzu652kDA5yGRX51c0nKNOh
	7hxc8/EFelSQetzeh4j33SJmP+kvoG5PgQhY/Jz7GpeTHSviPRLCvRn8lVgbypumwdkWPNmUnQl
	rINBxg6ACNPUY/y77m4yXPkMTdn9tTuMwSugom4n4r6Ip76mHaYFP0Grs=
X-Received: by 2002:a05:600c:4f56:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bdcf8b762amr167338055e9.9.1798130770361;
        Thu, 24 Dec 2026 08:46:10 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:10 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Thu, 24 Dec 2026 17:44:35 +0100
Message-ID: <20261224164554.970498-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

The CPU devices own the CPR domain attachments, but the cpufreq
platform device unregisters cpufreq-dt and detaches the CPUs. Without
a dependency on CPR, removing its APCS supplier can leave cpufreq
using domains whose backing storage has been freed.

Link the cpufreq device to the shared CPR provider before attaching
the first CPU. Check the supplier state under its device lock so a
concurrent unbind cannot race link creation. Request a new probe when
the provider returns.

When PM is disabled, CPR cannot bind. Reject the configuration
instead of deferring probe indefinitely or registering CPUFreq
without the required voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- Return -EOPNOTSUPP when CPR is required and CONFIG_PM is disabled.
  The provider cannot bind in this configuration, so deferring probe
  would leave CPUFreq waiting indefinitely.

Changes in v3
- Introduce this patch to detach the CPUs before CPR removal and
  reprobe CPUFreq when the provider returns.

v3 https://lore.kernel.org/r/20261223203117.1652562-5-robimarko@gmail.com

 drivers/cpufreq/qcom-cpufreq-nvmem.c | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..eaac7e206ac6 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +56,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
 		device_set_awake_path(pd_list->pd_devs[i]);
 }
 
+/*
+ * The domain attachments belong to the CPUs, but this driver tears them
+ * down. Order its removal before the shared IPQ CPR provider disappears.
+ */
+static int qcom_cpufreq_link_cpr(struct device *dev, struct device_node *cpu)
+{
+	struct of_phandle_args args;
+	int index, ret;
+
+	/* CPR cannot bind without PM and the CPU OPPs require its voltage votes. */
+	if (!IS_ENABLED(CONFIG_PM))
+		return -EOPNOTSUPP;
+
+	index = of_property_match_string(cpu, "power-domain-names", "cpr");
+	if (index < 0)
+		return index;
+
+	ret = of_parse_phandle_with_args(cpu, "power-domains", "#power-domain-cells",
+					 index, &args);
+	if (ret)
+		return ret;
+
+	struct platform_device *cpr __free(platform_device_put) =
+		of_find_device_by_node(args.np);
+	of_node_put(args.np);
+	if (!cpr)
+		return -EPROBE_DEFER;
+
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return -EPROBE_DEFER;
+
+	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int qcom_cpufreq_probe(struct platform_device *pdev)
 {
 	struct qcom_cpufreq_drv *drv;
@@ -572,6 +613,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
 					    PD_FLAG_REQUIRED_OPP,
 			};
 
+			if (drv->data->link_cpr && cpu == 0) {
+				ret = qcom_cpufreq_link_cpr(&pdev->dev, cpu_dev->of_node);
+				if (ret) {
+					dev_err_probe(&pdev->dev, ret,
+						      "failed to link CPR provider\n");
+					goto free_opp;
+				}
+			}
+
 			ret = dev_pm_domain_attach_list(cpu_dev, &attach_data,
 							&drv->cpus[cpu].pd_list);
 			if (ret < 0)
-- 
2.56.1

