Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.142.111.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018545;
	b=Oedn8kcyXvA/y0wbQiD1leu0fVFyREX5BUBdrIHbPeoD7aMY0RhIqW8ZLs1AjwUBE1JV
	 +/AsftXVN9lduahsDcSchNimCFsGo+BcY12GzInHVl6zEytvQWuoAIqv/KSH08U/qaOrN
	 6dnAUovSLHwI9mna98DJ50AsZeFoSHFhAhiRhoQST7p2a3yXTibDcHxU24UB99DBOKXuR
	 fYxgQlsXZbEJ3MnlONPWzTnAnkyYun48l9/MRB9jV0JmtwNYeUgw75RKPiIda7nRSs7nd
	 ROqd/bQsX24ScC8qHqsQwnrX5Fvcl7a9TPgolrFSb8oLfnh4fOEAoR6ZFihwREHJKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018545;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Sonic-CAuth:X-Sonic-ID:X-Spam-Flag:
	 X-Sonic-Spam-Details;
	bh=1rXtJAqaKlPSbdwOGLH50SAb40CuwKE571BRmqAXzAo=;
	b=q4j19qX+PFrFPs9vXR5oBd/Wx6dPf9FBBQ9VmZFY9mXYmFpmk+AkV7n9hAVTBxapMTv0
	 WYP+8JBwQiot0PmHMV5IpqGTFmbggmrzdGNuk0NJ1Drr5ty8ND7zaVxA1IYnWidnibGw5
	 B10jDjy9ftlylE6hD/jYJ0pluLFKRjcnGrly5Yc0pj7gtDbbjHArgCXM59CV+28SrjfRF
	 kaBSQLP347mdBnHG2Xk+z3VAqJu0AedshO7Y78p8oR+1vmaRvVEQOTNDgiYz2AcuYTHgk
	 hziBa97I1bIy7e7WEmuzE3W6Nq/ew0d+nl0HqJr8jEpM4qpBZWe33fIJL7yPLG0ih/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murgatroid.com;
	spf=pass smtp.mailfrom=murgatroid.com;
	arc=none smtp.remote-ip=64.142.111.80
Received: from c.mail.sonic.net (c.mail.sonic.net [64.142.111.80])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F4B606A31C;
	Mon, 30 Nov 2026 06:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F4B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=murgatroid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murgatroid.com
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61uL2019424
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:56 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 7716A2A60349;
	Sun, 29 Nov 2026 22:01:56 -0800 (PST)
Received: (nullmailer pid 4049043 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:56 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 2/4] thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
Date: Sun, 29 Nov 2026 22:01:45 -0800
Message-ID: <20261130060147.4048953-3-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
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
X-Sonic-CAuth: UmFuZG9tSVYpUKqO0ubbXK5JUqHOv+BHZeBlqIELfsfU1zpOmn7zGwJniHodLi904p8CJ1m6z1g9OBcnKSqHyA7Xi6/ULgBMgg/gT1Q58tM=
X-Sonic-ID: C;DjZijIPs8RGNuqV9W/3N/Q== M;tKV0jIPs8RGNuqV9W/3N/Q==
X-Spam-Flag: Unknown
X-Sonic-Spam-Details: not scanned (too big) by cerberusd

The RK3308 TSADC has two channels: channel 0 senses the logic domain
and channel 1 the CPU, as used by the Rockchip vendor kernel.  It uses
the same register layout and code table as the RK3328 TSADC.

Add the RK3308 data, based on the RK3328 data with two channels.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 drivers/thermal/rockchip_thermal.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_thermal.c
index 5e3270396..c1615725f 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1189,6 +1189,28 @@ static const struct rockchip_tsadc_chip rk3288_tsadc_data = {
 	},
 };
 
+static const struct rockchip_tsadc_chip rk3308_tsadc_data = {
+	/* logic, cpu */
+	.chn_offset = 0,
+	.chn_num = 2, /* two channels for tsadc */
+	.grf_required = false,
+	.tshut_mode = TSHUT_MODE_CRU, /* default TSHUT via CRU */
+	.tshut_temp = 95000,
+	.initialize = rk_tsadcv2_initialize,
+	.irq_ack = rk_tsadcv3_irq_ack,
+	.control = rk_tsadcv3_control,
+	.get_temp = rk_tsadcv2_get_temp,
+	.set_alarm_temp = rk_tsadcv2_alarm_temp,
+	.set_tshut_temp = rk_tsadcv2_tshut_temp,
+	.set_tshut_mode = rk_tsadcv2_tshut_mode,
+	.table = {
+		.id = rk3328_code_table,
+		.length = ARRAY_SIZE(rk3328_code_table),
+		.data_mask = TSADCV2_DATA_MASK,
+		.mode = ADC_INCREMENT,
+	},
+};
+
 static const struct rockchip_tsadc_chip rk3328_tsadc_data = {
 	/* cpu */
 	.chn_offset = 0,
@@ -1367,6 +1389,10 @@ static const struct of_device_id of_rockchip_thermal_match[] = {
 		.compatible = "rockchip,rk3288-tsadc",
 		.data = (void *)&rk3288_tsadc_data,
 	},
+	{
+		.compatible = "rockchip,rk3308-tsadc",
+		.data = (void *)&rk3308_tsadc_data,
+	},
 	{
 		.compatible = "rockchip,rk3328-tsadc",
 		.data = (void *)&rk3328_tsadc_data,
-- 
2.53.0

