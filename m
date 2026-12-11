Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980814;
	b=DO2lWtakBVdFqr+Dh1tdnmYkFaCQli0qh3D1MrfJNNS7eMVMZHW+aJNPQ3hJKEueL6DV
	 3cssYLYfhGxM8s2mIN992E5mlnXGoXxec52niKHVzuvrq1FSP66ZV5FuGcd47sDnJWGM2
	 /ZjiJCYwEmVpBYGBz4fC4QExfOONS9Eyln4fEMGlEgNAfnO/0vQHoGs2z3lGPacug1Ipg
	 f1T0MCmubXQ3SeLsKwyPi5oS72wH84O8cA65vRDAzxYcSXi+jGSomOM5bwpeSzK8ooV8J
	 RLl8E5KLfKme5ZGuQjPWS39JOmse1dJgbu8HWACQzQKUIsiRULdFS3IiyjM2U3r3yxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980814;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=syHa35Kgh2sR50whEloGPdCdj7WdzLQMxfxHxE0mdGA=;
	b=DNI5j1JYVvYGCyUItalCY7hEAWwrcZdncMlfrMiIvKVSY7aKifmY2FvpJEK9ewmGCiF7
	 NkXv/KqIbzCs7U/BnNiSfUdGNa/rJ/9ql8sBhVUeMPKIbSdL/XmKtb/0k5cg/t5c9ezb7
	 l+zVuTyE60aLD7yZNCge5jvRjyyAKY8oHj/qlTCEC1c8xmbyo4nv+N+GswHqlJc2ipDRL
	 /+s9wmpUg7xoRU+cwl3INQbrz3P+MW/rtDse7BwlmAGpOtDXOoJfbdD/YokMN/zXTJ8H8
	 Z9Tvln7Q+ht+nOdfOEHSQkyrnVo/qSaFS9nP2yx211aBUqAYPHKVtB2VqXUd9TDz/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Kmd2UJK7;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6625606A68B;
	Fri, 11 Dec 2026 09:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6625606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Kmd2UJK7
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096592b6;
	Fri, 11 Dec 2026 17:20:10 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: amitk@kernel.org
Cc: thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] thermal: qcom: lmh: Remove the IRQ domain on teardown
Date: Fri, 11 Dec 2026 17:20:10 +0800
Message-Id: <20261211092010.1139446-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2646723c203a2kunmd403ed54b61e0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUpOVh9CGhgeQ0tDTUlLQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Kmd2UJK78XGlhwy+9QSjw+DInxh1uif9+yi6Qgns4ZnU51Oe1q8i4InD7KwmAFCEaZlbkHc0k0H4eobFj7iKDMsgBH4eRCrnl3tyIfYW/K7xoJZioP3E3zeVxOLwOqkCnWLklIJnbMrBIe0BY/ZQG/8A04sKqcJE3tlRJVzUaEY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=syHa35Kgh2sR50whEloGPdCdj7WdzLQMxfxHxE0mdGA=;
	h=date:mime-version:subject:message-id:from;

The LMh IRQ domain keeps a pointer to the device state after unbind.
Register its cleanup before requesting the interrupt so the handler
is released first.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 53bca371cdf7 ("thermal/drivers/qcom: Add support for LMh driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/thermal/qcom/lmh.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021e05..f45966fa885f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,6 +94,11 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+static void lmh_remove_irq_domain(void *data)
+{
+	irq_domain_remove(data);
+}
+
 static int lmh_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -217,17 +222,16 @@ static int lmh_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
+	ret = devm_add_action_or_reset(dev, lmh_remove_irq_domain, lmh_data->domain);
+	if (ret)
+		return ret;
+
 	/* Disable the irq and let cpufreq enable it when ready to handle the interrupt */
 	irq_set_status_flags(lmh_data->irq, IRQ_NOAUTOEN);
 	ret = devm_request_irq(dev, lmh_data->irq, lmh_handle_irq,
 			       IRQF_NO_THREAD | IRQF_NO_SUSPEND,
 			       "lmh-irq", lmh_data);
-	if (ret) {
-		irq_domain_remove(lmh_data->domain);
-		return ret;
-	}
-
-	return 0;
+	return ret;
 }
 
 static const struct of_device_id lmh_table[] = {

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
