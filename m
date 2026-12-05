Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484520;
	b=NZmiZfN3PcvwnihUO3pkXmF0OoBUsrg5r4VC4831t0VKOq/tM3yU8wZHXpKKV/nvimwD
	 N7ewuG5on1hMxnLzhlUHXH9peW3q8Fg+AVMQeBvSTVwqTgkDAkYNfZJmcAO+fAkyJ5o5m
	 y+yYz6l66VWJbCah7ms9JJi+M6c7mAQSaxFwH8xRCoWE2Vkfdtm4cNmMxc+8JJBx7paUv
	 hJJfNKd2gOKgU+VAMjpZF0bxbYHzHGy8d285QqeGMD0gzXNT06OqQu4Oie56MpoqV5IW3
	 A8aHbi5ehcBKzRnQyY6afU+MqLneB4z4+x+bK5LdZCbTrTKbygPaZcC388x8KE6+8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484520;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Ep0wpciC4E3wheFLj3BVkte/eSuJb7DwUWpulcxAiUs=;
	b=itwesYIzmX/MN+S+i5fBq5eywgN+/ltAH7CybCuUR39P2QIUvN20QUkveRJmKbBr4tDt
	 Rg8EP7xKYoF5TqegmZYpRCYwdxAyYRFyS6RR7/HTe9dJDEJ993flhT7kyb5u7xKYcPQiP
	 /2q4gsI3vgO8rZ4ig8EZu8F+sL9OPOqMruqobUcWzw2bIqJE7mdGoerJ2UnGSvOcedOcd
	 aMBwetmuepVs0n7SvG2DFdjbilidYkgIBUdxf7ddxfCvQY9vO8fc/7yB3UbnqETfqFNJk
	 A7mV0+6b9Jyk0G7JTkF+ENMZHht7qhz/EbqOweDkZAa3CSzkqoOOcKCoukE/vVt/UDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qGx4nYsZ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFED7606A32F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFED7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qGx4nYsZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ep
	0wpciC4E3wheFLj3BVkte/eSuJb7DwUWpulcxAiUs=; b=qGx4nYsZCMnIpNpdmR
	qhyoij4wo7NgXu0zKdhX7g3oUUDFNeO0RyqcQBk1WrclGBFQStocAA2d5uCQQxUP
	uT/7GYYC6lgnlN4gRryIKaViXutNAIGMxK2n+mcogn4EuC+giAPIzKitpa5SpTJA
	SBxLqFcB2Mq6993Ok1ebacB60=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S3;
	Sat, 05 Dec 2026 23:27:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v3 1/2] cpufreq: powernv: Fix use-after-free in throttle check
Date: Sat,  5 Dec 2026 23:26:52 +0800
Message-Id: <20261205152653.2722808-2-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205152653.2722808-1-haoxiang_li2024@163.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Ar13CF43ArW8Kw17ZFb_yoW8GFy5pF
	Z8ZrWjkay8KF4qyw1Yqr48Wa45CrWkA3y7GF48Jw4avr90vF1S9a45GF17Xry5ZrZ3ZF1a
	vF1Yq347JFs8CFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEWlkDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hdArmsULVc3WgAA3-

The throttle work can send an asynchronous IPI. Its callback can
still run after cancel_work_sync() returns and the driver frees
the chip data.

Make the IPI synchronous so cancel_work_sync() also waits for the
check. The worker runs with interrupts enabled and holds the CPU
hotplug read lock to keep the target CPU online. The check does
not sleep or take that lock.

If the check runs on another CPU, the worker waits for the IPI to
arrive and for the check to finish. Only On-Chip Controller (OCC)
throttle events queue this work, including thermal and power-cap
events and recovery after an OCC reset.

Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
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

