Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462543;
	b=ZbnbPvbPXlAXOrKwCvyJtC2HjcmxukR8AanOnMnwHW4N70aUw4RFLcRhyhQJ0FmLlzJP
	 HMKQmVc3Myl5d1iOApC5ONzXDqJQxif3ubhd1r7/QIKssN6CVOL+xCtKL4DS+tbG/mAJZ
	 lxth1i31yXLPXSEolkMiw0IkL3UB0XPdEYYZWCgc2cHRfLU76q9BW7k8nV20ab+IIRyBB
	 Wn8+E3vwSfpVy8uRZFngQKV+/sCbXI5gJ+HkBCFwH9VRbhkGRIqf3qn4GSvfuNDnmTkGy
	 QP0OIfLaFLB69zDchlFEiVvMulaQwLLpdEyf8XUGRzKgEVSk5LKCIXCVybMqCFhkLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
	b=RfdBvHNmOSw10pFz8APJN4wGQmHqAxZZ3hQH19k/0f7Nu3+Oh512ztHu/vQojFi5GbZw
	 tSlIuHY3Es7z6CACwg3zP0FJWyrryyznMH6kQJGejkyUKTD7ZQpmQIkWhb5TDrUZPUxE/
	 ROzk/LWo68FEfoXakdZW/Ne0UCe1kTXRvJ4VmGSu/IfYmYZe1qmfS9G9sfdxrg59wZXZl
	 hRuG9R9Vz1qQWsgL7PI3lXXtlVl0HvkjOWl0ZBk2Z6AwM0Jci8vm9UGuR4gZXxtG8Q8Yg
	 xMCKsQLE4CNv2SXxrSnhlXg5/Q7uwi0JAJYLWdfPCWKgNEKlBjSXcVTgAondXplMZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/81bxy3";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A7A606A6B8
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A7A606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/81bxy3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so45294885e9.2
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462541; x=1799067341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
        b=X/81bxy3J8GpnJmozctmhRy8bMa2C3PONBhaB73zwbt2KTEp2b7Y+6yo0rEsbxh0as
         KYeVZD78Rny+3nc6JuHHR9Hj+DlnlBYzcEMlhIxiL9qPKDfw/F4ap/Oj2geXbI8nRFI5
         LmL71nSUYmZfdjmuJhvoKKMONA3FJKWKHrwx5alrHFYpk+7kacR4z0Qmk0EXERUVl0il
         1iBuhLHn63ynojBybyylV8pcfDAW9mhou1AnbHoaD8+fVbIoIG9uBjzXfaqJb2XgsX8l
         ppZrtLz1/Fsb1MpP3T2eM6fD0bYAvBsivO6wK0dKOkMfZsDokZf3kDFKNZfq6d5CTiHB
         endg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462541; x=1799067341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
        b=p8gaVRGZfaSKTcGrUK7v+iqcm+3kXz7tzH2qzyzmTKwCa858tMKN9Mf/6+XEHPfP16
         jVJkMjqncC8FLfKql+62Hn0y1yCFRQZBFhQMVnCFyJcTkQY7VSARLzL2kpqgqMXEULk3
         7WqnluA7aw0xPWMvH5hj3UF/HGhPgO/ea4teoyiOvrGCHPcrz1sLfPdgFIEKGJnOI+/7
         QEZGf5o32pd2qPOtcwd/gux1JWDeDcLB7D0tAkk8Z9z/sfyedwa0iZtBAzWqt6gOR+60
         MHDr3zJ2TZpn54VpeNTN6MTbXHbdaeNOz5n8djkreJJts4nvLYlEzRcfHkcOpK1BRd9S
         j+uQ==
X-Forwarded-Encrypted: i=1; AL+hErHzmVep9m3VFB0K2cD+XivuE/Z/OpVabLON9lF4CzoC5JyULNOEsOXuEjvYMIqnkWZX4KyHOyRobw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFun+vUZnicwxhoXftqHRqpRxlYBdNpSEmy75tCwp5EmMc9aAfA
	OeU39mVdwvjP/p+ke8vcRmPb9sjsmJG702+bCrJ/zfYrGpJHWRI8BHZB
X-Gm-Gg: AZFdTZeutZ3zfQm4lX/ihVmZ0iuEA4MNfD9Y0zEfF8qVuV6aMvXnEeL1ToqtpVC8RWo
	SKs4Ab4FAe4BDimxYMNq1ir/ZC2+ild+VRBEzHMRGwLe3bB/u+dnOtiuYdrvgIJLSkCIx6Zpq+D
	zWXgubitpIEQZ1eLSsZy2v0B2HBVS3QlwD/wIvMlYTAzroxkc2dg4+Z4kvgBkDioNEU0SnSrr2H
	miquOo5lqHoz8mM62BK7CRjGrtY3g/qpzFK8KgxkzCiFWg3VaEXcLEBohH+Dx2KgSnoEn5rscx2
	lbZDHJfN/+DcQKFUe96VHPrT/iFYOLqvkxu/VdWK6SoWekQ1U0Pz5pakyzRHLHXUgWkefo0aBKU
	CzdxgKtG1ZFyNia/nxSr3PmjUNsJGmPlW8u6d7YTFdT/TX3Yn6Quy70KeC3MZqKc8GKR9/V7u5j
	yoGfOfw4mQ+Kev3leTkC8jxM7ckYLKG3Nk9e8/u7ar89+S8tnRD46RdeDQdADdBTwomSVWGoYwe
	ays3dzyN8cyMeUL450JJve3LPctAzEWNgA1o+OlYUjZgg5RrQeGL/jDvEP2Z/0eb+eFFHNT6yKV
	sZy1DBatZ7bvIHXPJ09VrFKddCI+sV8QNQy6n8SDyCVbqIcEdWp+T78SBHODd9K/1mnDjshj75E
	alDmwA0OPoX5bY8kv3UcKcAhw/BsGmBZOhPLzGWIssiyKS/5vxCmxM2NyAFe648JBgzMwXowCVr
	fWR1XOgPeYyjaXJIupYpxH4Rx0HQXRglvzbGDylHCnpvuxBWhL0P8YxFE=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr295570785e9.11.1798462541056;
        Mon, 28 Dec 2026 04:55:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:40 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Mon, 28 Dec 2026 13:53:55 +0100
Message-ID: <20261228125528.482525-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

The CPU OPPs require CPR voltage votes. Fail probe if the CPRv4
driver is missing from the kernel or the provider is disabled in DT.
If the provider has yet to bind, follow the same deferred probe
timeout policy as the generic power domain core.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Check CONFIG_QCOM_CPR4 and reject a disabled CPR provider node.
- Use driver_deferred_probe_check_state() when the provider device
  is missing or its driver has yet to bind.
- Explain why the supplier state check must catch an unbind in
  progress before adding the device link.

Changes in v4
- Return -EOPNOTSUPP when CPR is required and CONFIG_PM is disabled.
  The provider cannot bind in this configuration, so deferring probe
  would leave CPUFreq waiting indefinitely.

Changes in v3
- Introduce this patch to detach the CPUs before CPR removal and
  reprobe CPUFreq when the provider returns.

v4 https://lore.kernel.org/r/20261224164554.970498-5-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-5-robimarko@gmail.com

 drivers/cpufreq/qcom-cpufreq-nvmem.c | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..1b9b8c154a50 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -16,12 +16,14 @@
  */
 
 #include <linux/cpu.h>
+#include <linux/device/driver.h>
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +57,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +474,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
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
+	/* The CPU OPPs require voltage votes from the CPRv4 driver. */
+	if (!IS_ENABLED(CONFIG_QCOM_CPR4))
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
+	struct device_node *np __free(device_node) = args.np;
+	if (!of_device_is_available(np))
+		return -ENODEV;
+
+	struct platform_device *cpr __free(platform_device_put) = of_find_device_by_node(np);
+	if (!cpr)
+		return driver_deferred_probe_check_state(dev);
+
+	/*
+	 * Hold the CPR device lock until the link protects the provider.
+	 * device_is_bound() stays true while the core drops the lock to
+	 * unbind consumers, so check for an unbind already in progress.
+	 */
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return driver_deferred_probe_check_state(dev);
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
@@ -572,6 +621,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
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
2.98.0

