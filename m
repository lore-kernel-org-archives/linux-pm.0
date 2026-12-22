Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928185;
	b=VwWH2HmUCXNUWwv9Q8VTG8NsTF5grgia3zdINargYP1mFy/MTQjII/RP755JKoU0KdCa
	 D6p8B6zQpKo62EIGI40yE7QDqKM2hNytzuzu43kGIKRlCkQqCdDPCTsP+i1GXkQ9eBqAR
	 mlPPi2gpyyVKz+7IwB+uRTiJfoo+yjQwK06ZtBHS6Z9fL8TuqgeH3ZQbX2VM3XucYUcRw
	 Isg/r4Ib2IbiI2w4WoVfUySleaE0qtqv/Bq0p8NRqFwhkqzIFp8Ra885Mupa7IrnZ6/mW
	 16sT9KaOcD+OWQbfKNISRIARx5N7Kgg5z1WtvoyYdWGwyU4W/gRT9Zfu7buSQr6QLxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928185;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lh8ZltjeGoT1gmSZD5661CbafSTdsOon34PqYrAT8xI=;
	b=pUx/S361t1luKQX4x2Dv11OYqbbpro8Q/0A8C9IrtzFQOttyfAvm77YvYMm2J7uxP0Ne
	 gkmkrGVDTfLpxvqfaUIaeQ33f3N5QvBBzx9cQVppdk1l8oZ6NFGeDvTVulH/DHsH9dJVa
	 cCmd9hY4ZIAG/mV0FRSD8aFvlYgrSOSLipfs2+jqGp4iQFo4dZO/N4qlYb1okw1+j/bgQ
	 ZJsJrM8+B8Sxz6vc3K6OgoF83d46+BUP2LJlU9yKs5BasFt8ceKix0fV3oyAgSD5ptZA9
	 TVQKwtHkHgzDgpdTmj7yDicam6IjBzKo9taxrIoUUJUPDu0IM0dLSYMuZRAikLR+17g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZB5UgtC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD1A606A333;
	Tue, 22 Dec 2026 08:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZB5UgtC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797928185;
	b=kqs2qhRRChTho2V7qna2CtOOeStv3P9mm3HabILvx4MLwCyVpJxnuAFOu7vEYAQmKBsp
	 T8trgsoBylXYW6UmjAZPQpMCPJ71v0DN8hYS7gQEpFU8WTdm3Y6/EJwsckVe63JvNu2w7
	 fHvPF6JaghDINbn1k3C4pYpZfW101wJM0C6Y9WybhbycKh39SgZSuEI6/1lUS5iFOZ6HC
	 pNpo00yKOMVZsZwttYMp7/r47qcpgnd6KYEgXHCz8Ikc1LXuUpP8AzQWk4KaTn6Qa0TMn
	 7p6sISUudtvEm5mjBbc1aEcTXbP4j7AvPHYwpibrxA0BtlpIpnwm55t832/0Jrkv8mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928185;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lh8ZltjeGoT1gmSZD5661CbafSTdsOon34PqYrAT8xI=;
	b=O5OKykh/W/xtfX7uJwFTYrVotQZKOkLeDrj467iPQnMy8tXxXwBE28z/rjDMoNp1ZPox
	 yzGZAM+M9ac+kdydZBuACjkjikTdKAK7OWeGQo13d3ke8EEaXZKAV+LzFwdxJMpzoo2Dk
	 RHbWvhncfCsOJ/4VLFnoROs5KhahQfOw+QBFY9NeNbspdc/zyW0uZb0Hp5bskR0nuvbcq
	 jaVvQEgoGHrrMvrxK1LMH12IP/nrSwzaD+T8vHRahLF172cs/++gYqdhehFe2krTpZRMS
	 BKMTT+POqJOLb5KXNZysXlHDPM70PqcFvwWcKM3xcb1K30TDxPcYj8ab9H6C9gRcR1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC2F71F000D9;
	Tue, 22 Dec 2026 08:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928185;
	bh=Lh8ZltjeGoT1gmSZD5661CbafSTdsOon34PqYrAT8xI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EZB5UgtCKLBG2vT85fN7F8VarbvcBF5P2rD1l3V1+Cjc7VzK+O+rhkOzNUXWJzdue
	 +frOuFMR2MwL+V+LKQ3FQnrPciPkBIgldfo+mfDMORQfj6p3YscLmU1rHwhE2rv3S6
	 5Mlos0J7dU5VpTEK+LO+u1/tpIEt+2KEnY3fOYjV2i8QkLn13QudAyedGLoV1Rny7C
	 SX9i1z/KeVhG2rsD88LFm44uOtyBTdO1xtJatpGPtvg/Cp6ioCQKBc4wLy4PL5yg2h
	 ywV/l2UPq2f08/eU6GEmUbZ/ctoGrktRFyZdZZeSKX0GHZh0dbnYIk1jz/UUnMl7Q5
	 W9ZAXGSpKhgpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3ACA45669F;
	Tue, 22 Dec 2026 08:29:44 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Tue, 22 Dec 2026 09:29:44 +0100
Subject: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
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
Message-Id: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
X-B4-Tracking: v=1; b=H4sIAPc0KmsC/yWMywrCMBBFf6XM2oFmRFF/RVzkMTEjbdomjQil/
 26iy3O492yQOQlnuHUbJH5LlilWUIcObNDxySiuMlBPZ0VEaOfiEy84jAEHGWVFp0799aiJ/MV
 B/c2JvXx+zfvjz7mYF9u1hdrC6Mxoko42NFXitGBzsO9fV48PJ5EAAAA=
X-Change-ID: 20261222-cpufreq-lmh-limit-d15093a22f8d
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 Alexandre Rapaille <alexandre@rapaille.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797928184; l=2672;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=lSSZ4TbgASq9tGV4s0BozZ1/Vn6Ds3W4v8opVKgVJeY=;
 b=GfO17qRXWPvaYAA7I6w6tG+kILdwQdFj9RxncAcwW6U63rONEkvbnMMlW30cCzAPoK2xpTeMG
 aeEzOcjVJk1DwTVfA6j5owQFmu9WgQkhzqc9hPaCChzh86hT4zjvNU5
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

On OSM, qcom_lmh_get_throttle_freq() returns the LMh limit. Without
throttling that is above the highest OPP: QCM2290 always reports
2995200 kHz, with a maximum of 2016000.

Report the lower of the limit and the requested frequency. This reads
freq_table, so set data->policy, used by the CPU clock, after it.

Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
Tested on Arduino UNO Q (QCM2290): the reported frequency matches all 9
OPPs. With lowered LMh thresholds and all CPUs busy it still drops, to
1574400. EPSS is unchanged and untested.

SDM712 reads the same 2995200:
https://lore.kernel.org/r/20261213223553.616046-1-gabin278@gmail.com
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 2f731ec31774..d2aead3e1a40 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -166,16 +166,23 @@ static unsigned int qcom_cpufreq_get_freq(struct cpufreq_policy *policy)
 static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
 {
 	struct qcom_cpufreq_data *data;
+	unsigned int freq;
 
 	if (!policy)
 		return 0;
 
 	data = policy->driver_data;
 
-	if (data->throttle_irq >= 0)
-		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
+	if (data->throttle_irq < 0)
+		return qcom_cpufreq_get_freq(policy);
+
+	freq = qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
+
+	/* The OSM vote is a limit, above the highest OPP when not throttled */
+	if (qcom_cpufreq.soc_data->reg_current_vote)
+		freq = min(freq, qcom_cpufreq_get_freq(policy));
 
-	return qcom_cpufreq_get_freq(policy);
+	return freq;
 }
 
 static unsigned int qcom_cpufreq_hw_get(unsigned int cpu)
@@ -572,7 +579,6 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
 
 	policy->driver_data = data;
 	policy->dvfs_possible_from_any_cpu = true;
-	data->policy = policy;
 
 	ret = qcom_cpufreq_hw_read_lut(cpu_dev, policy);
 	if (ret) {
@@ -580,6 +586,9 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
 		return ret;
 	}
 
+	/* The CPU clock reads freq_table through this */
+	data->policy = policy;
+
 	ret = dev_pm_opp_get_opp_count(cpu_dev);
 	if (ret <= 0) {
 		dev_err(cpu_dev, "Failed to add OPPs\n");

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261222-cpufreq-lmh-limit-d15093a22f8d

Best regards,
--  
Alexandre Rapaille <alexandre@rapaille.org>


