Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128727;
	b=wNSaQa2gNjH4sXDnSOQyv75WITbjssCvdQslAg2Fg8e6MhcFtSETDB8tv5mgSQ/n+Bxu
	 zOcEDNLj9uodLv8y6M236fXvaAOHO+5Lu9KxHAP2IOLg8eo/YkkZcGho3BS38oJtAHbag
	 XZw9eDTUrVMwrBO3yBhwpmvwBbav/612LTp7ykRCJv9oZ/QZsc55v/OEf8+O4QswYLJoA
	 wZJj9AEVd9uH1FmC2geFjkH9xJhhsVsJlpRrMdkp7X1o7F3ue6HwZ4w6i06x0DfHS7EFc
	 cmvbsvCDJL7AcC/ew6//2XAkHXgnUR71FJqmQMomrV8Yz6ozfMqKfsOocoINUtGszew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
	b=sRJbe+N0yK91xsiUMlGA2ttbh4lQuYOGZPeFkjalBcUNJ30ofH01a8Bb/Fwu8aocH8ZD
	 SjZ8k2KA/BZ8T6SfghbZaH9GXTBK9gQN59nmOpkIF25O+d0bRXurbWSHhEUrHq/S+3MpV
	 xrVTJygcrhFpMniDeM7O2i39oHrqF1U7NiT1U8MyENWI0Ob+Z5+1xWHwgvVwWAFCwBLZX
	 W+SJHQH16HZVQ2YXAW+dtmqxLndXnURQL+LEVq9Q+FYWo1Fi1JTwoZOjlYcx/3gS/XHXF
	 kmRYF4c/mg7zwo2B4+E4D9FIjWJutDv4wFYCzuBt47DJvIrPKeym9vPYVT+tJm6Ua7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY6GsI3l;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AB1606A327
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY6GsI3l
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11574458eec.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 04:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128726; x=1796733526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
        b=UY6GsI3l8/Qym+CX8QLKP4sR/SwNqCCIvvmecCDYWpOFGbsbMKGGrkaPNEZysdwPwv
         h8GEQqK0Fgk+SVrQqUsJFqDs/eNPEkmRlI7aTmozAdz30QGzNT9fVEE8GySzi6VnWCAl
         TYRANbHbP0Vl5v5XUAiTb9TM5xcBbXrS88eDnxZKgwFAT0sRtQ1pMTBK4JmmkiqlOg19
         eCHp9Na3geaxsWmrLKnHC/3bvBCrGFOLDTv7Cyy2aJ5Y3QNSHhWTnqKVNJ38pqI+xioZ
         3CH1ihD0eaWW47F86u+9WHOKWaueIQx4dzPQa2xLlGEzXUpsiZT975FpIg6wPfiRVd7B
         Kwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
        b=v+SawCgrFf4SQeiW+8JiZhr2w0ui80i04XD3NyZHHozb/dD8jkLyqrb8P2YX/yAmkK
         I6IasIX+C3qa0e6WjaNUzbFMAPWTJDJgzkfnQI7wkK6SxvOaKeoibB6NEuWJDgldCmZS
         SZF6qSWO6LaC8kVyKI7WpXlvZGuTu9iUN1h0pynBIF5OOvFYxnU1ZDa6FZi56dnkNOI4
         1LJgXeZUwNyJ1eFAlC7WZkhDBselGeSgW8k1v0KBz+LkHQr4dK4H1ZalvGB+qVrZ8dxK
         NNcp5sxfJhmqr8YJr5xfDCVucBS2N36bl9cyYqIXjwWZOd3Sbe3c6FUCuXvCog0xASNt
         1WyQ==
X-Forwarded-Encrypted: i=1; AL+hErHQiWef9+Jj2ozWjo5kExZFBLPcmkgUGLdrnqURuz+KEs2voychyr5He+EbX9RrY6SBJ3isq/KxTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2dzDkAmp0m2FVIRursVKbNP5MDsZJ+MkOJBaJ4q0a8IAXAfI1
	TE1Uulcer/5ZwOZ12wFHFjQ/zJWC++VeXK+KGZjxNcDXpv2x6XWF6Cxi
X-Gm-Gg: AZFdTZdB0zOwSoxAHOgbUIRd/eOK7RmUFYOM95dK0W9cMrJ+xUx0fj4dovG/CfQxQw5
	SlhXM3brTuOxV16kx8BHNt6cNDILyGqjocY9w5/dKNHJWoYMXBygDvVY1Vt+RPMjXM553LlcNFi
	g1KAsvRfwdZjFAV08VAA+Sqka18r9sd+FQESTwhyL+NupM9b2nJdGRj715pDf9AF7zcnplwSp0G
	vS7FC5fQUEBkZOKfotmwkXWpVu2XnYqI49TnC41vmyVaPRNmgEVhu+Rv4SYLZOeod7iwD2voXE8
	9e/npmfXFG/7prsReqDytBt8hzZZbsOPZ0bz4qerv8hRnwRW14qiOfcB/3E/vfC+ngiTL+hBYQt
	hxa3gHHkCwCtohdEE4neVzIr+LdZeP6lzNBMzUL3wCNAyzlacNvFZJccaCclX66cj2mH7BJO97D
	GiLJialIO08sWgdj2hvKo7fW7F7DA39xW2qGZRxhrvsXu5YOFcmRUzbPuMbyYQOUeU4n/+9fG7t
	XZYTDy6BtOXZMazd3yDrtr13a3DvWGJy42n55TVGPnNAcW4ZuXFNYOJuwQhujMNqfVi/kD+9Dwa
	Fn2fyzl5bIINHEkT+9UYUDr7LLqpXf9O5g0uIOWubYrCSNV9dPiulc01oyzN4/qswnbI2lXxYEj
	xUqdW+ezQkbFh+u8yqVqNjFCEqTqs
X-Received: by 2002:a05:7301:6192:10b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-386a7f28967mr28896245eec.23.1796128726418;
        Tue, 01 Dec 2026 04:38:46 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:55 +0000
Subject: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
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
Message-Id: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=4222;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=D9Zi/v3kI5W5G/fthcWJLknUlwztbMGcE2KwtySxJuU=;
 b=XOjlaID/Cp/WJXR2kpuHq0tuKZhbXKnt6mOR1EGf1WPtHrx6KmbQsm8QY3FNQiPqiMP0VyUMe
 11Yq4bOy7OFASYwRZ/ZeUTY9P6s6omT5PqHKC11h6AnDI3A3tUgg3LM
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
LMH_CLUSTER1_NODE_ID.

This assumption only holds true for 4+4 big.LITTLE architectures like
SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
not register its interrupt domain, which in turn causes dependent
drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
fw_devlink.

Address this by introducing an SoC descriptor structure (struct
lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021..d796fbeae 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,19 +94,53 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+struct lmh_cluster_map {
+	int cpu_id;
+	u32 node_id;
+};
+
+struct lmh_soc_data {
+	unsigned int flags;
+	const struct lmh_cluster_map *map;
+	size_t num_nodes;
+};
+
+static const struct lmh_cluster_map cluster_cpu04_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
+static const struct lmh_soc_data sdm845_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+	.flags = LMH_ENABLE_ALGOS,
+};
+
+static const struct lmh_soc_data sm8150_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+};
+
 static int lmh_probe(struct platform_device *pdev)
 {
+	const struct lmh_soc_data *soc_data;
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct device_node *cpu_node;
 	struct lmh_hw_data *lmh_data;
 	int temp_low, temp_high, temp_arm, cpu_id, ret;
 	unsigned int enable_alg;
+	bool found = false;
 	u32 node_id;
+	int i;
 
 	if (!qcom_scm_is_available())
 		return -EPROBE_DEFER;
 
+	soc_data = of_device_get_match_data(dev);
+	if (!soc_data)
+		return -EINVAL;
+
 	lmh_data = devm_kzalloc_obj(dev, *lmh_data);
 	if (!lmh_data)
 		return -ENOMEM;
@@ -139,24 +173,23 @@ static int lmh_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/*
-	 * Only sdm845 has lmh hardware currently enabled from hlos. If this is needed
-	 * for other platforms, revisit this to check if the <cpu-id, node-id> should be part
-	 * of a dt match table.
-	 */
-	if (cpu_id == 0) {
-		node_id = LMH_CLUSTER0_NODE_ID;
-	} else if (cpu_id == 4) {
-		node_id = LMH_CLUSTER1_NODE_ID;
-	} else {
-		dev_err(dev, "Wrong CPU id associated with LMh node\n");
+	for (i = 0; i < soc_data->num_nodes; i++) {
+		if (cpu_id == soc_data->map[i].cpu_id) {
+			node_id = soc_data->map[i].node_id;
+			found = true;
+			break;
+		}
+	}
+
+	if (!found) {
+		dev_err(dev, "Wrong CPU id %d associated with LMh node\n", cpu_id);
 		return -EINVAL;
 	}
 
 	if (!qcom_scm_lmh_dcvsh_available())
 		return -EINVAL;
 
-	enable_alg = (uintptr_t)of_device_get_match_data(dev);
+	enable_alg = soc_data->flags;
 
 	if (enable_alg) {
 		ret = qcom_scm_lmh_dcvsh(LMH_SUB_FN_CRNT, LMH_ALGO_MODE_ENABLE, 1,
@@ -231,9 +264,9 @@ static int lmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id lmh_table[] = {
-	{ .compatible = "qcom,sc8180x-lmh", },
-	{ .compatible = "qcom,sdm845-lmh", .data = (void *)LMH_ENABLE_ALGOS},
-	{ .compatible = "qcom,sm8150-lmh", },
+	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
+	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, lmh_table);

-- 
2.43.0

