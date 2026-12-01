Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133162;
	b=ve8CFoipHqrvJrEbcrHLvXTjw5ILRcjZ2UIQ09JGM/PGJ0tmK1PqNcmZWzJhD+gXgaoA
	 2UUwBTu3fSdpUCpTmHmC7s6QWMilHVauCMtFyiqhV4eO0GicNQ0D+gNYbfM8FlgfShvlr
	 n30vSPJRxDLyRFnHKXZhpVklCVqtWCBZQSuTJ7mn7s9IAxgdrvBEfgDu/rIGQQ5fGDNpc
	 5XKYukCbT6POc5i52Mfke0IPt67MSbNxvuoalnrD7zMw970dnE01cJKDs0svm430SI/Hp
	 H71DCwpDAizu9ul2ud10Frl7Zj8f2DT0z2JRY/O8p2CTsmwy56ble8gVOHOZciXdh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
	b=IdQeYj8zmO+k7JqKoG74eWzYNfvC3gbrghvMAkerTyfvFd+91uDx0iOxO6O//SUKQVZl
	 QQubDLi9ZCLnTy7r3iY8rzdT8U06OHn6ANuxmgeS3rdN2yhY++KWEhby5WerPKZlratT9
	 ROPLvGbU6gWoLbLB2nuDaGcwbZ3604STHbDEDlrfmdyGNS2CiZgjMREOXOtBOYYo3sugc
	 tE3+0DcAKfMR6Pam/pBxn8FKRSxqK7mx2iEDPTZopBwhavCDIpSGmQi4KrYnJG328DzDr
	 nyIzU3/GPouepYZeINUR8MpsnxUWUYDO8E+HIESA4NK/s5YmZJEinzw7jGT9BiAtQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC41606A327
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC41606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so927334eec.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133161; x=1796737961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=GDNhMBq4grzgWr3fTxJyIk0VWXp/4GZc7AIxMoomg7MPdHHPHWwwaAcbiASzM2mmst
         Lt8ckkvzxTWD3pmXF0xRMfu6lFNhYrIzzuCQcx+/OxyszOpoB9w7pk3s8/nYwArsgTkA
         b7NMcnHzmGqquNMyF4sMqu0C2iMVUTs8rVoPMaaIxacgwnOR6ezCPTxO+tuOAewkWEmw
         eNQ5LOc2Gu7Xrl8ztskRtKhwrnNrZLopeMHrqjIjQWlpKlFLDwS/DOL8dpvjOMiUwTHZ
         +Z9a5ZR0QvAhI7ytEXIvDnvvhs5FXUfjieK2jF18acdQHnPuoEaZgqbot65vadEUC4D+
         de/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133161; x=1796737961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=04sTu8dWwdtJFnnAHpgiTKd+EMtKqOD8ESjRfpkNHsTxXwEndH7qEiupvRJQ1rrvmW
         GpS15pGDfhhXFF6v5f6eSyKqRjIksp+t/CG5rhGgO8d/s21pKxuIY8ccwbUTLyFhlGrM
         AvntRyefyzS26xXcc2EUTirxY6GkXDxA/+tCnpgXqLtfnrIiMmEwqAzP56Ah9tHk37gR
         OcMZeecjJV2bu2tcUTA9yz5CUc8/iyV75EB37ky4uvf6lzjCzTC5jE8tp9Y7N3y5n8Jf
         1ahB8Q8GMHFYHdHEZphJ6W4ALqDSLh/rbEOwbpPZArFxIJT2Vcc7ffmqbhIx21ubDrgf
         KrVw==
X-Forwarded-Encrypted: i=1; AL+hErFOYO0wXDlGbvpGtZ8MmqM74Ayc8PfRfJCamsBCC/r0WQNmLiAXqutnYa/T+9BRILNygggGUwuCmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lzs0TO7en4Mw3k0/V6YPEcabt6JQeMx8CiLISTLRpM1DEWF70
	+V3g0znbVXmQdohyLVxSL9LpisU1eMb6p1aY2qUPaIuKJuUu1sw2jwU2RggwXEDD
X-Gm-Gg: AZFdTZctnJ+zKprrzwjWFL2I+oNskhwY7Tt0QXlI8l7iycMz8ES+SronH7tTcPuPExh
	FasmNFAx8m8FG/XzAsHEPtgRuXC5oxo4EeHWAEImOkFMtpdE3txxtTLxcCbn1xlOi6CpYLEfGta
	aeo0ht4OPJ1ahwQM+wpywcC3ZlXfh0jMQ/J1FDVTle2qpzeoSW5vMjmf3kbtl8hwlFY4oTUVRTP
	yPyNWCfXhxosnU7EOMq08nqIPLCjhzq6hyGLpja2+9vU562X4EK5D5xPLBc8c0Sc5X70qktlSOp
	2BQg1BwOjnAOhIMiS3H6fDPYDeRaGtgi1g3jZUWey5sCzECaLIF7/7c7dS5ERPxxJ7180lyeye4
	ufiED2zMMq+9k09eC3NgwSjrWjYhl62+SQj5AEWZ7R5CreNH3XDzAwIboYq2h8Ce38IEnx9HnUI
	o6Gaz6ZygtRtRsByYRKkJ4XPwSFxnxFA+4E/cMKsqtkM283+Wu+o3sOW9823GzjEOZ1b4SFIsMo
	+fddiM52O0VuyTyFggPC1vHFEI4F1a8GSnuTM12hy38wvCCUz38d/mAzKC2cR7Sg8Kc+4gxDBCG
	7Czv03QfxWd+84um4G/2VZi/LBISQ6fGzFUhHKODYE2VxEuyrM283aXVsSL/FvukVqW60pPy6l0
	Fx34epLv7wTOltLcjzWLL2VWqH790
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr33190427eec.23.1796133161299;
        Tue, 01 Dec 2026 05:52:41 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:40 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:41 +0000
Subject: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1969;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=zjDRfGONawL8smSExqOjqGx7Ve+lyWf8uFkSISqyuAA=;
 b=RDxZtCqDQrh3P4ku67lcYIsk8N3aZm0xj3frk7okVT6r+wrvCKKOiGQOHUSKbMA9rfGwHgxAO
 wTOJuIHKK30BrAymq6ApkXkxBxOSc08b9sSULOT5Jy7tgTeM/ZsS2qB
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

