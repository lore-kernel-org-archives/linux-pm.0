Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985148;
	b=m0n5zeKqLNOcsN2VjeXvVu0oHwfvcdVGkMlze11uF3F3MrbkgRElmQcn7Hp3NPeWTKgI
	 J28HQEEhTvYQXy+fkQyFY29ALMlJEDpy0NedOKQbCByLXIHtYT14NEOmN2dkLcZe4v3hT
	 Lr8kC05qMZygDUUAnoWZq5SXcWCRq1sKACaMVY37SX/59/x45k2gKjiLFatn4eba37oxn
	 hTQeTjAJw4Cmq9+8t1WaDbMZifpGBlCE8LVS+s+fy0NpcKFGE6yeEtcEHd8sklw6LD1OE
	 mKeXfUg6d5Pus+D2GLXRonUgyvcd61xRfRshLej8K2z6boaRmK40diGX/N9JINYEfMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WAseWU0zcF4UY3g6Xj3zbjo1TQTz6IKgiBl7mUgxQZQ=;
	b=DJhjPCbgffFCykBy/aTnklcqvjoWuFG3yVqiqJKVDVnh9lynmpsV3h/SZiGkzz7hapzV
	 rnXvgWPnyquVEUAXS00BElZYgzbeJ3AgkkSpy8ELTBu/AGCdn+K3BXQU0lbgytz0GnmIW
	 OZZDG9AObU5PASr3YXJCCOF5A6fRf8pFhWDoxq/JSiehDO1EVYk4roxpS2e06c1QLy28k
	 tKqs8QM/mpeqSMWdb5aBFJ2Ezm/cXKvCps4eWYFetdf4GXjiTuJuHaZXOzsI/xw10dp6u
	 NPWpXuqYHT1j/zHhRSeoQY2/XK7t44gg4kUdhZJjcHWZ/Tt2gaAABjFgCBKeCEKfXNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY3QYgmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4605606A334;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY3QYgmG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985148;
	b=SrW5IsVTWiAXS9bNnA2GR0J5PDhH7LfRdRgBm0xQN+USUEgtwfPtRT5Y/a+qMDgKGfPB
	 /0IOqAACqnr7RRJQn/L7XltAe4UdNDw3e8M8MRyLxMtJZkj/jfQqgoJLMPthabmhrSyKW
	 E2qBXuuseHNkn+TpalsCk5ewB62KXLtFr5ebANMDqoWhKFgnpNEkexFzWgspm70JTOuH9
	 pfl/HEexD7Nl4mbmS5X+Lm2sUMYPknmR4U+zvRl5wvOqSlu8jD7476XEb2IuOYcdRI0Rf
	 G731S+bdKnqmI5WaJF+vHtJyoYpgeYN0kQnM3MbYRCCz510iG8bTJiaED0xB4Sgi/tA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WAseWU0zcF4UY3g6Xj3zbjo1TQTz6IKgiBl7mUgxQZQ=;
	b=vDoTW5qNQKPkOfmSsZaybsDpdvX8bPB2kucRZegoU+sxwuwzKj8NDLjdN0Sqeh5sp2xr
	 GETa5R3ukvr0afEbxt+/Q1/fX+nBzE/WyaZQPs1MfyxOUod1PtmLAX+7RrNtpZoKulOKk
	 tYvuBbpKbzIILWZGgzMm8ClbvTCNjxfKYb8tAqiAOzqy46LVf2POOpaib7uokav9Crkv4
	 3pEVRn1VFXbRZpXeQRAjO6Ka58CBQbmBRk3ewc8gJRd/kWFO6eFWE027RxBzr+/shsYDG
	 s6dAaf8BFhnCsSvykdrx+xZGYPWEf3MYL2LeGqo7DT6vvFxwWBsZqkUbwuzP3/NTndA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCD251F000DB;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985148;
	bh=WAseWU0zcF4UY3g6Xj3zbjo1TQTz6IKgiBl7mUgxQZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EY3QYgmGLKT0Hsy2w58c2WaPjmresgIZ1Pigzj0vDl4Hr+bHxKVncMXLmR8hhsBkM
	 TN+blqaYKKDuqVpHgxJ3i9Dgnl29GDWOALbcGxV8oKLDqxq1qxm1Qsoh0FJ68CHrzF
	 Cr/3piYMEuiQ3nnbCMZWoY3IWm5wgTD6x1UY4c8In7DS7s7boxS1wyalSDJBg/nh7P
	 pLZ5SySrEKoT9j3JCerAKgvjqlvgqCpAoE247TfXmuNIVb2r5rEy6vqdB4nUsyM1+2
	 lQSr3b5vu1D4RU88+Bm3qHZNPWwbE+ZsGs9T4tYY49yeFK26X7otbuS4Z/LcgeKT2h
	 aDRl/OmL7k3YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5749E56C4C;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:18:57 +0200
Subject: [PATCH 03/14] cpufreq: qcom-cpufreq-hw: report the GPLL0 row at
 its real frequency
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1992;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x/tzkbwuK7mzBLJcWBH/PIrb3N7/hOPKYsrLt0J4jyo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxNy12884epwTZN5mJGxlSZb20nfOGwZtuYZ3
 HvpTznpOi+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTcgAKCRCLPIo+Aiko
 1c4xCACygCdIiMNCNal8NQXQkfFJUPgceKGavqQXVFhpKLSvDF0E3ClnTIn6OSwc7nmFbRrHIbk
 p+8hBOkgvTjhTzO/IfglDNyD53p2WWr0LISeBODAKO0zL/eI0sSb3PQWVCxcBNfxz31J+2dLtzD
 ziYrsybLl5aSR9f6PuD9Dk6mhthS8J76M6SBfGF5vGTMr4TETdg9SXBml7Nf63hHwiDdXuyutfP
 xQ8DFp9suep7Fez8yENv13jcHyWoR+SlNHEHmUiBjlP7fLP/dNK1Qo0fU8N/JyJLsp0cETaFTiA
 E3YeecY02IbP3Z9u+5tlksJX4nwTZGzNYbQSjwD/PWEKjrT1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The lowest LUT row of some clusters is sourced from GPLL0 rather than
the cluster PLL; the driver lists it at the GPLL0 rate, 300 MHz. The
hardware reports the row's L value (15) in the domain state register,
which the driver converts to 288 MHz. With the cluster at 300 MHz,
cpuinfo_cur_freq reads 288000 on Qualcomm SM8250, SM8350 and SC7280, a
frequency missing from the table, and cpufreq considers itself out of
sync.

Remember the L value of the GPLL0 row while parsing the LUT and report
the GPLL0 rate when the hardware reports that L value.

Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index a93277b89836..8c060c5e8f88 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -62,6 +62,7 @@ struct qcom_cpufreq_data {
 	struct clk_hw cpu_clk;
 
 	bool per_core_dcvs;
+	u8 alt_lval;
 };
 
 static struct {
@@ -141,6 +142,9 @@ static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data
 	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
 	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
 
+	if (data->alt_lval && lval == data->alt_lval)
+		return cpu_hw_rate;
+
 	return lval * xo_rate;
 }
 
@@ -261,10 +265,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 				      i * soc_data->lut_row_size);
 		volt = FIELD_GET(LUT_VOLT, data) * 1000;
 
-		if (src)
+		if (src) {
 			freq = xo_rate * lval / 1000;
-		else
+		} else {
 			freq = cpu_hw_rate / 1000;
+			drv_data->alt_lval = lval;
+		}
 
 		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
 			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {

-- 
2.47.3


