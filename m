Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985148;
	b=yvMP7+bNWtAx9EZ1bXn86l+T6TrVix9lXq+1YwExDZZ7wGqcHBcld8LMaG1W6uVSP8iZ
	 0LNJIlSzmaD4GsArmbBGgZxsX8WO2TBXPcWVpZLHuKAvTivNwfLVbV24knKUfjMs2YiZh
	 dsS3XIVp4hPieJ+mWrvERmxViBrhKagREKL4ycjQ/vgU0vxGffsiLc1Agm78T5LYHz+MK
	 6Rrna2thI632mqzrBZo7QPVJsPFuour4KiIyIUdcOEsw7/+YlDgbnxfTAjo1o17IAc7c9
	 r6q0b/L91mGNVyBKbjSEWh/LezliRhtHOTWKVWQEttoDIJLy+N6/sUVC/3UzSHrcD7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I0yiNx+532uDaM+vdM+qnBhvb+Z5a8Su09FjH9pLMVI=;
	b=Z7JcXR949kW70x3jCwXmhJb4VJGoHFiQSdh+sumnLoP7AROBr9xKVPjy5Xz2c+5MBsCy
	 0QTaFtJfuf5xtKXxX9e3uno86UIQHNjlJKbJ0CCSaULqJsLndl/PywYk7qHxMFUMAfdNA
	 gcfi69Xp4npJnJNUBrIZKHj4o8/FjYzuCXdYdNwzk9DIFbZr2YT/3Y31S8wqxwoTstHtc
	 2I4qfjO7LhTO41EPjlDoUJ2MXTuY1rzH9fbK/z1zcZtrpnrbTc3U7azrHWE16gf/EiFbb
	 wgL3wksjfk3spEP+9Irwo2/gTZo2JE2gHShavOkfIiPJmygSKb6s7I1XIzN3QAoTgfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY6B7GUZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7672606A33C;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY6B7GUZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985148;
	b=RpYly9tCHtX6knaYJxmAtOS94eNKSoja//sXatON77Hh3hSzXvC/bEXSjhIKfsPBXfrQ
	 ulSnw29wiY8Be/b03EaZzg0PHFG3oKzPu1qnQjgE0xnUQiYfA5BLgCf8qoWJAqVFCNhH/
	 Ir53vOsW1T4W7TWJX/kEqJmWRC3UUXC+ApeJPiJ7i2bpNSYPXAT3Wwfnj53NOFWSXuACi
	 ibbu1yqaGDqLwbiMoU9eB6+VQGPagMrA56feYfE0gSAM5lgttw8SpDc7+DcuBwoxJMmei
	 b5PT3BKPiKHTIlebXcuF57axZW7zF4l2NRzFBA8fTh+nScOgPsG6QZH5v76t2ViLHGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I0yiNx+532uDaM+vdM+qnBhvb+Z5a8Su09FjH9pLMVI=;
	b=cxfDAMlyMXU4hMo+JP/54bu0w/QjUFTwwl5O0WbW0kCATbXehJQMeFIcSt+0AMb9QiF6
	 gO0PuUXsidRNT0VWxTEs7oZsdsBOomHlZ8hTMGK1F3QzcoK/eHLgK/5Q0xkx5ck8lG71H
	 +qTLtbXkXpsGTa7B3/1gTEUsJ0RQddyx/iTSA+PzIqMRmW8g5xwBO1BCac1ql31CvmYL8
	 r7uf+m6GdijIJ8njv7vd3v9uInjjF7bd8MG5PKkUxRt9+ADePAB2jgc2szSnCHtRb9a1K
	 T610IaUdpRPVLaQmggVfyy6xam7Zl23/aWbetMCdfpNoORtNyjpr4136ns3clsH7NkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A37D1F000DA;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985148;
	bh=I0yiNx+532uDaM+vdM+qnBhvb+Z5a8Su09FjH9pLMVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SY6B7GUZ4eJYoc2T+SSzeSzT5vTRlWmFWe9es7zBw+vxtQOZfR6+fFbEjY+mxhgP7
	 T9R28tMuyQ7m+xNCm4NJXXwG1ecGi6RSvqvoAum/il6+BCF/zOxtxSFIHWzq5rUcaG
	 yEl1wxsi5uppcZBp91pklluiNO1lOYEFL+4uqUYDQkod721OYDtnAaQUXppq9Nog8o
	 hlD5pVBpzRVyZhkengbwbFOxCdOrs5GyZqd4Sj/nsCgx97B8PrfHVdiEViVsK7bU5B
	 m81wSkBNaiAulk+1xZWCml4bVK+2ZWuK3k2sa5PVEx6ma/Mki1isoVJhGLYGVRLrLs
	 JP290akDsAOtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C96D356C2F;
	Wed, 23 Dec 2026 00:19:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:18:55 +0200
Subject: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2145;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RMEuYoud/aFgz0FlbsjsL265Cx9miC1XqzF4Tgb+kQ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxNxwXfklsnl0hcAOz+thPJ2ZWPmSpUyyejJ4
 EBkGASOhViJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTcQAKCRCLPIo+Aiko
 1RTICACJSNuhySxtefKhvgk4uQq2iV0EPNxss55GZfx171RoWbX/4iHwjcXVfjxbe3BdMbzE9w6
 H447y8HVok2lFIqthpRx7/tENVu5drdB4SFDGdh87CiVcME2onfmPhTn530b0fGn/PsObjtKMm6
 FbocW9sKb+cKI2AE80UjvuC/JkLLj89Cdr4oR0R2gcCnN8bJQ/4T1DFv8xmyb9ljbzh1++boLh3
 In+hWo6AUU3OxG+3hmVdbIFFxuxIBuOWxg56XZgwVuPpVTwP9zu/Ur13RUBsLtkr2KVNOou6a3B
 Jm3LuFC4INDODThTDuQbHpx4iWUxFXlOEGBL0fWI9oQdjMLB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

The LMh polling loop updates the HW pressure with the throttled frequency
before deciding whether throttling is over. On the last iteration the
throttled frequency is only known to be at least the requested one, which
may still be below the maximum, so the loop exits leaving stale, non-zero
pressure behind until the next throttling event.

Report the maximum frequency once polling stops, clearing the pressure,
and update it after that decision.

Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 2f731ec31774..8c9e5017278d 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
 
 	throttled_freq = freq_hz / HZ_PER_KHZ;
 
-	/* Update HW pressure (the boost frequencies are accepted) */
-	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
-
 	/*
 	 * In the unlikely case policy is unregistered do not enable
 	 * polling or h/w interrupt
@@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
 	 * If h/w throttled frequency is higher than what cpufreq has requested
 	 * for, then stop polling and switch back to interrupt mechanism.
 	 */
-	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
+	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
+		throttled_freq = policy->cpuinfo.max_freq;
 		enable_irq(data->throttle_irq);
-	else
+	} else {
 		mod_delayed_work(system_highpri_wq, &data->throttle_work,
 				 msecs_to_jiffies(10));
+	}
+
+	/* Update HW pressure (the boost frequencies are accepted) */
+	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
 
 out:
 	mutex_unlock(&data->throttle_lock);

-- 
2.47.3


