Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027278;
	b=sNdzZDSKwLYYLbry/8eZZZq7q8bfR80Dq/DkzAhUCHXQ5QOvH/6apvWjx7a1MHqkVMkR
	 O4M4marZtauXeAUOtiB/w9aOUcNRt2MVp86LWXVn3E2YKnl/kx0ZixjdzG2L50DpCnonS
	 D2zcOqtxrfLIV0LVisSwbWy3dVoIvl0p0eFkNQ9j6Yx0L+t7wlURelu3XhgDcwBN7UFtD
	 L0soBo5Zm886L66iQU9t1+W1Af4CMz3m+r19Eun1NOWdQR4TKDVohjyRHehk4AnhrypYz
	 hvHVOwyejmvvAQu0g6JTZmeHAm8z9h5I3au4CPlILs4N5tmsYlOPGZybjGzPgrBIvcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027278;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=iTEjrOwQvjqFfKImmEMWWKvt+SK9pcgS7nZ/2YDNZ00=;
	b=VuljqRdMJb3Mr0wPntZ+DmzCMTnQ3D581M8rIFOznWtGDVu0qRFLkrSoCigrpqk9MVjA
	 8QB6TV6GvDX38hR0TByWb/cXyZ6yWW/Ep8SBhGKZb67zx3RQdLwfsSDzBClOM0DiLmYxW
	 5PeMajp8hn1AGY3UuRVbddf1/LuWNGRdkG6G6FvovcmXs2HryXrFT7Ypmt+0ehni49ekm
	 zbSnJcSMcgqzabZCSdB76W3+diIs5OzV/69ezn9v+l95bET062XABJJ7uBHa0HKQYjGHt
	 9FTKoQszK4Y3aHJ183wcLB5ywKgHYpcEY8pbi7zFBsf1xjCNxlQQbNAuwfPfkYT1X/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PTKUWCv0;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B792606A338;
	Mon, 30 Nov 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B792606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PTKUWCv0
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bfb2cc;
	Mon, 30 Nov 2026 16:27:53 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	t.figa@samsung.com,
	kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com
Subject: [PATCH v2 2/2] cpufreq: spear: Add a platform remove callback
Date: Mon, 30 Nov 2026 16:27:51 +0800
Message-Id: <20261130082751.2183908-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
References: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22b91528d03a2kunm582e8b60438214
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUIaVk1DH00ZTUIaT0xLQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=PTKUWCv0ju3MeCz/c3+jX6rtK3MDrtYtIR0npcL8Kb2FpeZ5pw16TB+XW7OYbmimIQsir6lIYSV14ABALEcbruOfxDFY52xBaDIXCFSPhpWZswF2mRNeea6n02WjUblGpYzvSlBqN7accVRaaOkWvawf1543hExHbMD/Z2VaWBc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=iTEjrOwQvjqFfKImmEMWWKvt+SK9pcgS7nZ/2YDNZ00=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The SPEAr platform device registers a cpufreq driver and retains the CPU
clock and frequency table. Unbinding it leaves the driver and those
resources registered.

Unregister the cpufreq driver before dropping the clock reference and
freeing the table.

This issue was found by our static analysis tool under development.

Fixes: 2449d33a4055 ("cpufreq: SPEAr: Instantiate as platform_driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/cpufreq/spear-cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/spear-cpufreq.c b/drivers/cpufreq/spear-cpufreq.c
index 188d4d0b2c56..6c3e6ceefeec 100644
--- a/drivers/cpufreq/spear-cpufreq.c
+++ b/drivers/cpufreq/spear-cpufreq.c
@@ -233,11 +233,19 @@ static int spear_cpufreq_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void spear_cpufreq_remove(struct platform_device *pdev)
+{
+	cpufreq_unregister_driver(&spear_cpufreq_driver);
+	clk_put(spear_cpufreq.clk);
+	kfree(spear_cpufreq.freq_tbl);
+}
+
 static struct platform_driver spear_cpufreq_platdrv = {
 	.driver = {
 		.name	= "spear-cpufreq",
 	},
 	.probe		= spear_cpufreq_probe,
+	.remove		= spear_cpufreq_remove,
 };
 module_platform_driver(spear_cpufreq_platdrv);
 
