Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312499;
	b=dWNxK3xJ01W/1RulMPHfDlwbUj6PZ6GjTAE6bOmoxk5VROTqx48nTCkgTJMJVHHcUoQQ
	 xPkq897/gRU9mFBkAv0adrtmYkcwEHig9CAEDGP3b5yBcdSeE7+un/Bw8Nwst7TxS7JZT
	 F3logJH9izz5zVzCwHNsyhvz5iFzKuO4LxItYrQVf20PoJ4JsvqL3szndpjDPhMH/VMt9
	 ltkM6h9RhdJu1ycomzZ8evs1OoJcIewMGHvrWCH0biTD8VWB3yXFt8PWbAVRjx0uTfxiL
	 NDcxW184Rf2k3CJleJRVWCMegabXaEG3BygO+/ehQapIYrZNwrApgFV/8DtrdV+jjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312499;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=w2njnTU/pCtE4Ie7toZR1y3DM7wXD1cPRU1TJYgqYd8=;
	b=i2EltODi3wpryNbcblBWjVj5jTBovQa1IRdgJEhfahJmUP0EmWnASLrTt0Cznk6tgPtF
	 U7noS95uXyeZRXYw0/iHgPHB3piNFiV4ROGB0yA/nYXGQ7DSxnVGBFZyb/LYuGrz2CJ4t
	 T7fC+0mXyB1Sp3/R+cI6hZEkNFTculnFNMUjcYehkIH/iqiRaFPZzE+/SmOISYRbcc8LO
	 E0ThRFS6n9GBYhVGjSNIFIku8AYdbRTRq9cV7lB/90iAob06ESzHIhjjawaOFi5nobSnY
	 Lnmqq6TSQJ5HDK7j55uqLhFyfs3sZ2NM6qp5F5WyWsM/Z+O5BoyU109GfmLncAxRHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QKLWNDis;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03752606A336
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 15:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03752606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QKLWNDis
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w2
	njnTU/pCtE4Ie7toZR1y3DM7wXD1cPRU1TJYgqYd8=; b=QKLWNDisKSQEVuGopd
	GPPdkEBYJbHrddqmzAekAelCIM4vFdxUj2HbDENqQXFm1U63yIr3IoOZAmRp8Lsy
	sH5SEDBfAoFRzvd0yWwtOTwfygR2u0M+lZz/cO2SXNmrnEIaOoqABcrcWvchJyAn
	dNzX+Rrvq9/8sOXHqU90R4fEs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxxJjRFr8hCIMA--.39451S3;
	Thu, 03 Dec 2026 23:39:55 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: zhongqiu.han@oss.qualcomm.com,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle check
Date: Thu,  3 Dec 2026 23:39:42 +0800
Message-Id: <20261203153943.1001030-2-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203153943.1001030-1-haoxiang_li2024@163.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3XxxJjRFr8hCIMA--.39451S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7XF48KF1rCF4xCr4Dtw1rtFb_yoW8Jr1UpF
	W5ZrW5C3y8tF4Dt3Z0qa1kWa4Ykrn8ArW7GF1kJw1Syr98AFn2ga45Gr1UJrn8Ars3AF12
	vF1jv347JFZ8CrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMoGHUUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7guUA2sRjUtQ0wAA3N

powernv_cpufreq_work_fn() invokes powernv_cpufreq_throttle_check()
through an asynchronous IPI. The callback may still be pending or
running after cancel_work_sync() returns in clean_chip_info(), allowing
it to access chips after they have been freed.

Make the IPI synchronous so that the throttle check completes before
the work function returns. This ensures that cancel_work_sync() also
waits for the IPI callback to finish before freeing chips.

Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
---
 drivers/cpufreq/powernv-cpufreq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
index 9dee341b407e..42ff23e14095 100644
--- a/drivers/cpufreq/powernv-cpufreq.c
+++ b/drivers/cpufreq/powernv-cpufreq.c
@@ -920,7 +920,7 @@ static void powernv_cpufreq_work_fn(struct work_struct *work)
 	cpus_read_lock();
 	cpumask_and(&mask, &chip->mask, cpu_online_mask);
 	smp_call_function_any(&mask,
-			      powernv_cpufreq_throttle_check, NULL, 0);
+			      powernv_cpufreq_throttle_check, NULL, 1);
 
 	if (!chip->restore)
 		goto out;
-- 
2.25.1

