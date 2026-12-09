Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797876;
	b=GtdC8T9NNs3Wv7O0gooWiW7NVE4liF6kgUjztTvlfy9yZVYOp89nZkaHiMHaYFeYH/9s
	 cXzxe30aJCelynH/E7xAePl/sI2dFbP8BYcbe/EuDZguSW+jr7gZwgUT/NJdW5tjhBtds
	 XbVbZKLzCpqmdd7Ky1jwvRGxwkaAtZR4yntLwsIRESQ0OB/QuBo3IpKLBcHKLl4+nTukC
	 wdbMK684SP7OUUZGauHCV3E+Bl3L019zKTznsqYBVDXtlrYUGorvtvm1uNUXnMf8NVvGa
	 VoHUuC6jYrfnhCrYQGlz4KVeCB6Z8JiXE9FMe/WUE3mVpn9D/ZFZ6RiNNZXLeDawU8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=;
	b=nKQ0j/3jFv8ImpFNvwOW+qSLl0lnbm6C/TM5iyR3KJo3Eod4DDF9EkU1WSFbMPPhGYXh
	 6+KxB2BUaG+5zdquiNNWim9I8+BF2/Hr57BIt4n/RlGjpXbypRCGTUZCYVMdv9MGNxlIu
	 afMRNKYOQVELXwOQqDTR+ExkW5oxpzqjB5fliKI4mzfamLY4g9jj2vfTl24WV3HbzjV8B
	 ceJZKKOPL+iB2kAn7TQxsy+1RRTxb84kvIEcnSrehWcK3yaC0AEhYnstFFFeli0tx2Y5P
	 Z3ZGHhV3UnWGoX9Bpnpb4Pmc/cjzN8JkIyEqMetfOxB3lP+kWA9xvf8DiGqQXKLkpkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAlSPPIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C922B606A33C;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAlSPPIW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797876;
	b=NdforsjZIbGp5gOx5yFdDq0w0v87lFyk9ObSWdjrr8pn7nP7GODWeivmaAikxHSSY4xR
	 vTFhXeDbJklxb5fWmScgrzd+aAS1umu/gdcFzb9UJnx1+FQGip5Befe8PdkxHrOchnzGV
	 1Eq43W8UoZovlw8p6Iuf3RBEnC2ZvX18AYeMgkLmwEWwRAQPnLCbyC/wvmZrg0IsDRNs+
	 CE9r1BP5Vb7VPFTuk5CeyjV7vu2Gz0aY8Bc/TtfI635NH1VY2sVudpIz9Tm3JjRd4QRDn
	 LsqBf6hBJpk/NxD6j1c7fPSZ+Y6Lu0Q276AJ1+whF3FijpRsiXqiuQQ7T4Ai+k7NHpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=;
	b=EEOUNhIgl0Ehswat98zVbnqfeLV+EAcppy6W5B356sgYe440v8xZuya9Wd4+CIaxmmjI
	 j/qkt+3jSf3QA6gGAYF4YoNwmZQyw0zvUwOzNJ0Z0m5zxKXIsnuCvK5cQawedBUQsUSXi
	 rLDMFDXJuVn+4HwU3tud9W4bK+OLI+Pp0v3amLcLqVABj7IjoYNueqqs69O05Gcp7MqjS
	 G4LbOIVzbCRteb0NxyFN1HOiKR7SAKRe7G0EGIUt3sDBtiPzpUq+0SG6U5kIaLIGxpjsR
	 0DI2QsMsf2Ii7SKE2tdQY3NZ9CKNXQv5KSKExP1u9Tq3j7olCPtzvYyiokID3neWkvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C2A51F00A10;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797876;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZAlSPPIWvUiyJLbkcSO4JgoWFj4x5HX4F/QCli8+9DnIGt/vzWMjL3aoX1Ub00HDc
	 ejnUOx2oBXo03J+Gl3f4W+ISuB8Gc44DnlSmm+8ZiysaSLjHm6O9wM/SJB8+5+ygrh
	 xE8adSxV0OuIr229aUPdFhNEeI3qIbB1CzZklfTC1jBH5Ce6SUK1u+FQDPRKyd10PQ
	 +azTmNkfbIcuADw7bJAdg2P0Rw3MbW6fxgNyNjyefkjzONeD3mlsyMN722XhO2uXns
	 s4Lq5cQ69hTXOev6n9RD3ZOT7Wg9wR89l0/u7J6h3duuvZz8V23SK5VlzHYpJFfaXO
	 0AfU0mZeI2V0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DF4151766;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:53 +0000
Subject: [PATCH v3 2/3] thermal: amlogic: Support C3 thermal controller
 driver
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
Message-Id: <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
In-Reply-To: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1574;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=jvNzJ5dY9+0SO9+ih+uLyBkUQQKXlz08i/5HFaNNCrg=;
 b=cWyBtMLao9cmhGm8esizCR+o56EVpDWRDQdkbwi1XFfFynXiyWL1awqc6LrEtTOFCk9kRxFmM
 XG+PVGTmY1GDsCWPa2L3gnfQz00413OFe7LQmtLarwbGBUgeDdcSWrX
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the thermal controller driver for the C3 SoC family.

The main difference compared to other Amlogic chips lies in the
offset of the sec_ao base (referred to as u_efuse_off), which is
handled differently. Everything else remains consistent.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/thermal/amlogic_thermal.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 60728de6968a..a01ad3c54be0 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -279,6 +279,12 @@ static const struct amlogic_thermal_data amlogic_thermal_t7_param = {
 	.regmap_config		= &amlogic_thermal_regmap_config_g12a,
 };
 
+static const struct amlogic_thermal_data amlogic_thermal_c3_cpu_param = {
+	.u_efuse_off = 0x108,
+	.calibration_parameters = &amlogic_thermal_g12a,
+	.regmap_config = &amlogic_thermal_regmap_config_g12a,
+};
+
 static const struct of_device_id of_amlogic_thermal_match[] = {
 	{
 		.compatible = "amlogic,g12a-ddr-thermal",
@@ -296,6 +302,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
 		.compatible = "amlogic,t7-thermal",
 		.data = &amlogic_thermal_t7_param,
 	},
+	{
+		.compatible = "amlogic,c3-cpu-thermal",
+		.data = &amlogic_thermal_c3_cpu_param,
+	},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, of_amlogic_thermal_match);

-- 
2.52.0


