Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057896;
	b=sly5C6JKd5iFGmtNsrXPSc17IJiCxDMoQwXaanF02SAf3yx7lrFmk+dIsNysNoZa4ZQA
	 tdlGwk4osrQrIvzsL3lkSl9v9L+5sFTaIsmASBvgpLrfLWp033D35SR/GjLYRfiHg6MCD
	 YeAsHjP4mvwle1KVc2BYBByKvFEnElXaeA+B4OvpQkmb7/Oj3A7foa+IDXsceCm1nEPR/
	 AbqjgsOJOIPdWS6bvKD/haUXEwqQxfbn7RIWB17xUiqHpMVg9aOLxnQrz/bzGxpPQx/HI
	 ryedNDGf8ljYeecrfbtU6p42OWeAG1tEP3Ddzxglx4DZQ8Nw0SihcLmL+qN5DVP7T7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
	b=AOFAkyvd82/RpPc0WTYCe7s6sdawC+g4mo8vFMvzppTBAmEZ773CyAsS662EBnBZLkY/
	 k0ryz7i44u14Hezu1ga4vZ8DzagWBVUHIj4LIwND4FHzHdLmPcXvzRrzlPDHjHUE3BO9R
	 Ni31oEtoZ65hqDocZRPsIoyyRd6/0a1DvmwXvxcp1pSPICzhBaygkkP2ePZeddMdcL3vk
	 7oX1OYG/3ID88Tetzb5DKtKG2jgst62uzTN/KhHlzuVKgxkWtZLXqEJNnsCQZ2GxCp/mp
	 XupW9/cJK73+ryfKtuMj1zTjbdgnQqmqQDu9AiFpBq/k8Mz/b6tV+BflDOT+ZiIyD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4389C60A2609
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4389C60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1056158f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057894; x=1798662694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=PqbRR0eoeOymrv9uMK6X0bVSfzcwc4RZcxV/7XnNYopN7DfwMf2foBu26BjO31luB6
         VsRnnnBKMWq7/QrJ4nuHk3j1l3YDFLh8y4St5Qf+aVo9tNQzykViCMiIxcYc/JDar0uD
         E5ZCJ6pNYTSx9Y4yo7vdczUeFIs0wU4Ec57QJIunObSSt4jh+o0aMaD1lGB11QPbv0z+
         2Sh7ESDLuOuCltc2ubZpkKcgLf9/+2aR7dmkjVRyQn7ECIz4U+7ifnr5RLdEXMXBM9gi
         8QVBDz9PZYHT5o76hPoV/UN8+WiBwCrkK6qu4zjrKWgt2HPMbcoI9OiOaMirWXaz0nSC
         sV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057894; x=1798662694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=HisZDxhw/z7PXU2FIE1LrZPZK3KsOCOPWmwR/O+YxbpFLaqoWiVm3TZVP4oN/UQJA/
         Ua5/IOSf2A0CLTb+fzG2xwAc2iDTKfQELqQmC+FlS/MPSD6WWYuN/vKAWZjjYl6oMALl
         Ole+rx85ADSDngJVwHvi9eXVL+1GNDS/WATb0FFeDLOxQubnSbzT/vSMFql1qlFHSHka
         nfkXgvPLKB61FBeIXNa3nmxwqydpBv9+9hFjTtEydl4h6LYKhuYJO6oTeZVkPGqDc5vd
         SmH1HV5IXZ10JwrAuCZx4vQb6Je/jw/G0QusG27k2NQ77Skj782LBy9XEt4Ns97zZfBo
         4LdA==
X-Forwarded-Encrypted: i=1; AL+hErHQqlt4/DG/evyaQWZEg0e5bG9dZm6BACT9YJofRAkskgsclgpcDBpfZQuORTuwJN/TRRLznknsog==@vger.kernel.org
X-Gm-Message-State: AB4q+uFASTHP0IMIaFPurOJMddbu8HI1vXp1ag9KpZ56I0tSqm8ZuasM
	F7ZjK43obauxc1hLKvFWjqRr7ZZT8eitrqAk6YS4FKoMBaMCSn85EKNU
X-Gm-Gg: AZFdTZeNnml/SfXIlPKZ611oZtH9wFnzqrGeey7E96Csj/7qxyXE4d4OeDgoTYeBTrN
	HkBx1h6fbsiflJz05YNFNcdD+9THoAGEMlnuiWBoMNt8DnbqQpCjWK8eQ62O2eWe+HJL9v3SgCh
	66lFfthJRneXAFsKMRJXQmkJG9b8cOA+jwNo3XvFW2RsxTDkkPUVpgFo6KZ5GHtYHMeIyGshZVG
	0omj1kw+wAPDiiilUGYvLvM/JoYJB0AbMW5AyiqyltvE+0NxrnE/1oJFngMr/piSHRN2spqdRl7
	OOyaRHLfKgwzUJpqQrwipK22eJe3zWxUGP93l7LHyhiaoeDEEHh61ahchXhhFGFPTZ75iItjNj0
	vpnEcK8PFCeHdulEuFBEH45abMcMfgy/uPDEFphILp81N7Bns0ucMIroaev2x2Ev1+CoF1FzgXG
	RVJb2C3kmU3ZPf+gaXuVQN2M2W0Far2xE1uTXU/qJP4TEv8V6ZFew85WOcqlbbQL9zaKPQBb3YL
	sf+c7DpgfA24+CtOphcQvFqyPjMdnSoL+oyy0hbUKPZlEkxoAayyVqrMde/iSS2v1Ap5Oz3j5vY
	fnDlsowF1UxL4Jo8a4cahQLtFmpmWhtqqYZjaXNjVbkeDRnLAnugr5BRCV/7EQsUfyKUcVVzZ79
	kqUCC2kHe++oKyimu0EKsK1DNCv1nnb2WQ8eFIxJvlz/G7Jdy6X1EvrPYzaiPetA/z9p6HjlTtb
	9N1LARbAiy1CG0L3afzUOQmsqcSxUvBrZCdt1jBI7hNQ7ugj3m3FOJ3XJx2VyPCAd+A1Cs7duXZ
	5hd
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr11291945f8f.3.1798057893654;
        Wed, 23 Dec 2026 12:31:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:32 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Wed, 23 Dec 2026 21:29:55 +0100
Message-ID: <20261223203117.1652562-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..0488cceb7ee1 100644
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
@@ -487,6 +490,40 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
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
@@ -572,6 +609,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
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

