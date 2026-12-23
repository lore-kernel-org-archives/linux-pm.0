Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985150;
	b=BNrPK7ZrrHTUmJXoMQmnVfIz4cM/CZvftiW5rnpAEUbQC/NelYUJdQzligu7+2if9CeK
	 myQ8rEi1jmi8xVnKmcs7jx0PViTw5gQS21SnbV8JfZOL0u2TBlpvYe9+4RgamvYLFjtp6
	 rpp7/ve/+TdXbdnlyLcAdiS0A/EQ0psNB6Ht0Mbz4Z3IhwdxpQlJwId8+BgSGpAklHr6o
	 pnsmbmUTYVNBBVxGtlt2pT8GBqV/VNVz4e0CJLyBc/7olemyg3jG5K5a95AZWwKo5ZNmT
	 EeEnnc6Gsg2SNnvCrqSVs5zUJZ4YqpW46qwBkrQkLcM2VQdKE2Sc8CRKiQSmqdzWEzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KH1tJDcAFGHAOtjTVfxVk2ek3JrOe5YDaIX4JKCvNSg=;
	b=GA0cZ19u9klQRM9JPCPOb52EL9R/aYVpbywSrck2UEsGC86nTLzyiXteWRbkIBnF6Gdj
	 CV3fqbZgm+3UnI457nLDCZXJG1Nzjsa67/yntYrUl3caiwuZ6v/FknSNxvFOeZWhVfNi2
	 CvurFtzEKBj+npPSkEE23Q9dQ7lELRtQbNtH5MJHFdxdySsZN/YjjzIj5rUfGDVY3wQA8
	 mN5xBWePsHuM4m/2agCEhX6LCfLSSgZSMpm07gJeJn4pZq7FwGcHRv2E5VVnjsjwIi/ko
	 KVdHtE6uratV57pcSGezcSUAg0FV1UQIW+beJ9PK5obyOQe2t/ROTVZge+Df2J+xU4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ1ATgMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197FF606A68C;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ1ATgMm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985149;
	b=xiqD5Rh9HJhqcatlOxYyymgKLkz3MXxAwJXCPM2Nfs6bSS/DWoxFk0HZKfPNzALgIkKs
	 NCD1QELtZuGI1BMl8uoooOrqHANVBjxveWHCupmUmh8uMhKiEHRT0zSx2FQnhz2Zz8zMy
	 pDk8TjJDh18O13RNzt7IdE1NY98ohooVfasnbs4TGwtL/td0kWsVnuB6qwQYQArjD4tKl
	 erZCbFIFubzxdJJMOyHW7n1ng8ezZih4rLGJwD7FCy2+PaZoHVOm2pqv99qE1WM0d+bDB
	 dWAcQzg0WnGNfOh4+86wKjxCIFCLwE36m9kqrq60fqttatDBKGTupmXICEZ5MkSEndQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KH1tJDcAFGHAOtjTVfxVk2ek3JrOe5YDaIX4JKCvNSg=;
	b=UTzJKPbEh+nK5STEda/GFnZH2+108X0VbmfuXoGyCK3KT36Ge+kYiOZ1Ur+iZOktpNXe
	 iV3CpT8IVe0g2+iIk3E/MGu6ukEHgUHjB9acKTpt3aRenhv0uSX2RnhlDAKp4JJF1rbBQ
	 CAd4kUQ3G8y4Z3MZFZaeunoTrSslnafStC5SLGJfrlRIm1cptNI2BYkFTW77qkV8gd/GB
	 FO7Z2WbOFKK17woetHe1HOztL/IDXgNJSqKMCdhvUMF4F5aGmBWXvntZcyL7WhdbZjJme
	 gD1MaEmX64SmoxK9Oi7d2rFs4ldu8Thvq1JIBFXgWXfC/3bNhHQViWTTnDm3mCgzTEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C8D71F000DD;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985149;
	bh=KH1tJDcAFGHAOtjTVfxVk2ek3JrOe5YDaIX4JKCvNSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZJ1ATgMmWAgQTJ8CkPvjUPuo3g5Lf0Cb/aG9mu868yoRmEaAb3EaRYjafNQmoNf7q
	 EafhEelou68XSKZF3J7kTmckvRYnFxY0WJU6Aj5llc4e1qGK42i8NvNo5OdWKPn04+
	 UfD3I5JXyrUFLBfDKZenrm4LAcciBaRzWzKVqqLZTEPnQqCVPdYiiyqURpShgJwZUJ
	 sw14q5rDhMohKONw26C3Rt2fi+kYA0BP3alv8fzRch0ibkdjvaolBLTaF9x268LF1E
	 dqZZxy5JHiG5Y0LJKus0G6qSS5lJXiICYnb2sCxXn8XasgGNEGEeJdYZwDE8LDZT3C
	 Tlp6ypSwCDGkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1521656C58;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:00 +0200
Subject: [PATCH 06/14] cpufreq: qcom-cpufreq-hw: skip LUT rows without an
 OPP quietly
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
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
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1897;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=q2dWl427hJvYVOvLbjcD8XXAMLj8ql7Ly+x9cyGdswU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxNz6JzKY7/a5EbNDJfQAfJ05wtWzVb4R235L
 qW+s4dQHo+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTcwAKCRCLPIo+Aiko
 1X6lB/0X/fi93Pm7EaY0Kg5uwvcN7AXvarStNSXIhOA8QY7AY4Utfi7ZFVe5ifNyxxl6RrXe3Yz
 X7QXpPtE4I8+WU+tJhls5Kh9+iYI+S2pUx/xIGivF24/JM7Y9LPuJtJwldfM668JP7hpipdw6I4
 ehvsvElJcdZ4Sa4rjTxvDuoA37moamuPfc7N+tEEATh6dVlCCN7Pf1u3r+MlISdBSRsRXCcvucv
 1heCVR/ftAT7HoROr1EQgsY/Ijq9fu/MVtcmesdhlU7c1T54rbKI2QnXgz3OCo1FrBTqUnpOCcW
 mXAlDpLeE2w88aoAPf+43spTZcRrkF3hyhUKDbeAP3lR2ANV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

With interconnect scaling, the driver can only use the LUT rows that
have an OPP in the DT, and it warns about every other row. The LUT
depends on the speed bin of the part, so a DT OPP table can't match
every LUT, and leaving out an OPP is also the only way for the DT to
keep a row from being used.

Skip rows without an OPP with a debug message instead of a warning, and
keep warning about the other OPP update failures.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 9a4781afbbc7..ca13d9dce6c0 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -107,6 +107,8 @@ static int qcom_cpufreq_update_opp(struct device *cpu_dev,
 		return dev_pm_opp_add(cpu_dev, freq_hz, volt);
 
 	ret = dev_pm_opp_adjust_voltage(cpu_dev, freq_hz, volt, volt, volt);
+	if (ret == -ENODEV)
+		return ret;
 	if (ret) {
 		dev_err(cpu_dev, "Voltage update failed freq=%ld\n", freq_khz);
 		return ret;
@@ -274,12 +276,17 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 		}
 
 		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
-			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
+			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
+			if (!ret) {
 				table[i].frequency = freq;
 				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
 				freq, core_count);
 			} else {
-				dev_warn(cpu_dev, "failed to update OPP for freq=%d\n", freq);
+				if (ret == -ENODEV)
+					dev_dbg(cpu_dev, "no OPP for freq=%d\n", freq);
+				else
+					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",
+						 freq);
 				table[i].frequency = CPUFREQ_ENTRY_INVALID;
 			}
 

-- 
2.47.3


