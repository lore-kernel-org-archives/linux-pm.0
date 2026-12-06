Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534175;
	b=yL14u2qor1SB1OoEqSrRlEzJuQl1thSPsJBkI56A96xykojt2ddtjCpVyA2BVfumhxAz
	 36UMzijILeJLSGC3Ol/8anbypyjVp3Ag8ApbImL6Q0vJOkOuW1KaV+hCPquAgaiZY0Tg5
	 Zv57B8OYnvkQSmS9RgNkUnQqyyu33ABFyjyjtpJ1LABLNxRj1TPaJqzehPYrNH/FysSq/
	 Vdk/gsHzLI8F1dbTK+aayJT9RG1xv6cw/f/W8F2FN9+gYjVwNZC3R3ZUaFvNDun0wROeX
	 /7M2ETFUzZxCDfW+q/Mb5E9M5rgybTbB+Rmx+X1/aALuSX7c6dcyP1+5shX2azrO0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
	b=rBupa2L6DOoANWNOZ5CiJCQMwxME6+q3ESx6agPypKhSVrWyjIoN9MsNN+k8KfKCVJk6
	 +RdqCc5ToLsARUvKpuS7FsPKZ9aYi6IpxeUSQ8yiRJ0lZtdkBcJcNz+BMWKbi3k1J33bw
	 bVy0d4xRm3jlfQ3Jf1DU0bCfer+JbN2TRImKEeK7s3Pl8/MUfWpESQr1M/R/lrTkcnoxT
	 O3TjuP+LbllDy6VAmNJT5bB5xS3KpQybZ9+cdeqMSuQDkoVNxW6/wrRWQ7Tts3Koorlrd
	 DwF3v0lCJcq+EAMx813Vamxr/gUOX1zXP0tN9ZT9Tv6VvMZn7w/N+vfyI5Tf5JvN5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D487F606A338
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D487F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387609bc451so997773eec.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534174; x=1797138974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=Mn5VxedLU6AJsL9jlqmyr9RuGlgYxpWiSnOKt8YX54J+XNCUB5vQn/hNiwDXsfE2ro
         NCXtX+J3OjOSoDXPX3TMQVzGu7Edk3rYZpuBJTHr3zWivDLCN5lHzqKb944qvta/MDLf
         Ykb8zdN2rprlQiWYPqGz2wkg8GVyacHyJ2WYEKQItlcdyQKNSGyFP0UBfHYRzJj/x4ci
         iyzXe2lexRFBeUnTKZTvyfcpkgGdhOcHtTgqGszUfX5MNsY7hH066A9nUj2iLvtYzVRo
         RSYLlGMj+6sESAcxhf1uVM5kfyBYSYgLgi0GWI9XxHEzOOFiBoPyOU9hmlt0YnJuOZZp
         BOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534174; x=1797138974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=T/ceBl2JftX/VKLJPUbo4zgncUi2kV68DICiSRVyntlH1SwsIYnUqkvYk8FzwLrzmt
         VHuI3eCWLpZhoDTTFttMsnSCfQjAHE0zdxZyWxWcjXWgyVm6ZwUzNV0ttRpyX5S9djTo
         fFp4imkCtTpdpdKnwJUAVEhmRE/3zqnb0MtfUvz8UhL23EI3kyLbo03yaGmt+0wUMaWD
         8A2x/kCBLEO15UkAJk0MbV45oE3SXFkbdw/zRuf7EsjPol970fGFGcSWWnzgwGohqFQ+
         wfGUMgBnUPoFEHN3USisDki3R8exnfVcqiN831fqiCWnyEDwY70Ijiny3SdMvs7tQT3Y
         ia5w==
X-Forwarded-Encrypted: i=1; AL+hErFx9db9lnnmKmtcn7bOBLfk0tAcfuSRIz8nuG58SQ2aTTWkIoRlX4dKmD9C9VE6c3LOL4+AgyRoyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZUqmNvRHgIWsscyu7LIdGFkgSgJKu54WeqG1MJQf3zCkPKJqN
	7Ib/YEK92P1f4N4Zcu1fYAb7fe0XzMk5gTzY/W4hvY/sohYOCVmIwuLxdvCMszou
X-Gm-Gg: AZFdTZfqMtSOtJ4HHOo26W9jwYveuAx4cOpxrol/dYx7rOvZMjBQO3pl8HR5atCwaMz
	mvIb7xkXRDWRiQdnBeNMia6aEEUPS9T+YgQkXU9jRx7fKi9mx1g3M4hg6UzHlzWw0rAYPb5GRKK
	P1c2XYyD63k7ucWvJjucyxan2KeMCvDH1t9icqTW3FS30Cn++iFI+wq3Oz3l8BXZOhk9MNGkYur
	WGm8hJq8508by8QGz9J2WqieEoS/rl2WH5WI2weJBgHbbGCqeu3rHpaecYmEb6Dpc8bCZjbUpDZ
	gBUiQg9H1vavFRpNsMOIuyhuF39ZIpDLc/ELQlE+VqTe1EDUgXwpreUiFU44zf0AQX/76O9m7s6
	ozFdF3ww/Xh6CLdHVXDOw+F3QoR0y0pewqyJsx9ab+5oKZ/044krCHB00qMWe4KkGPUPf1TM/Bh
	UQSbeYfuNnF8yWeLuBvjr7z4777fVkDhE1L7cH8XgR5Ix7c9Kr8aBt+rC6SShC4mHrohyW/5DRW
	jLq5obx6+9Rey8tAEsg+trYuh5r2EPciptaE7TZwZeqSZoyVY+C0ZxDKQG4sqj4LAoLNUvBuda5
	bzozUFB+aUNKPcsDOKHczuvTFht2/A4hi09WiLlwyDgT+wYbH7kh80uwK/TJkpduCaYzjWZc5zn
	4K6BeGr8=
X-Received: by 2002:a05:693c:8212:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38742d6a693mr10169685eec.15.1796534173821;
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:16 +0000
Subject: [PATCH v18 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261206-sm7250-v18-5-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=2011;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Lxq3CFJseoO9ilL46Y4nPxsD/4r785eSj45LGGuWSIA=;
 b=CMEfwfHoC6es44S56rrqIbE/lAzEpU++vwM7sfvg8UOY8g2ZWVQIlBYbjzPyLxGrFEfwHoFNI
 YoGfV2RSkOxCafnJiXf5XiQ9VsAqeR9H9JQ/3nr67CYb12jg/neud9Y
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index d796fbeae..037f7bc8f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -110,12 +110,22 @@ static const struct lmh_cluster_map cluster_cpu04_map[] = {
 	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
 };
 
+static const struct lmh_cluster_map cluster_cpu06_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 6, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
 static const struct lmh_soc_data sdm845_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
 	.flags = LMH_ENABLE_ALGOS,
 };
 
+static const struct lmh_soc_data sm7250_data = {
+	.map = cluster_cpu06_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu06_map),
+};
+
 static const struct lmh_soc_data sm8150_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
@@ -266,6 +276,7 @@ static int lmh_probe(struct platform_device *pdev)
 static const struct of_device_id lmh_table[] = {
 	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
 	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm7250-lmh", .data = &sm7250_data },
 	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };

-- 
2.43.0

