Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312501;
	b=X2O3XbSviOiGjTWTWN3TcxzfLnlGpkUXuugu1irM0kzbU1XxJ2zFYVAI8Ao4x3NdPnfF
	 ucFKf2OTxEgn7e3CGe8EgKNX3cBWkcnhaH+F4JkucdhNneW9+DrmwSzKgP2TyBJWRNjvD
	 z+8DWYI4eemfEvSCX/LRL1hU06F7KzHvVbJWy3CJz3ijlKKw5V74GvXgCEM+sXlHhxlWQ
	 rw4wVlSu2YDoe+E2Rjh3dUxwrv3hJVvm8mDJsjihx7IZeoRQ+QJHk5QIIUX2DyTL70RvN
	 c5+UpDtuSQc2tViZXdBxpjpo4I1cXQRVeHHkEnR3ifK4r+P1BD86x7jwwnKgfVndMhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312501;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ttmslPu85OVetGJkaAbo34/ciNc3a5RqtVENntzXqBg=;
	b=NJgY3INhQ+VY1u6UG9RbX16V4OOhErmazdmY3weUR8/a8crocCWwp97G9D34i3veDOdt
	 JcBZbxXRACFM0VxlKL5JSOUKWhCxCfDCsLQgvY1TsRe546yKX1muOb63hk7KknjWOhS6p
	 2wbPz/NUsRmzGGT27qnbRYETUkkKjNwX52CDKqTXA5oaYTH/cSfJ7SIfaQWSpcCn2MIKg
	 /mLw5jEGdS1kxn7h8gNd85C1FTiks/g0rnCozKBYPLxAmmkfHtM8C0KxKVe1HARP8x+Cf
	 ixguQqDzay/kz3nVU8KY8DtpAgVzz6y0DQVbnRk5S3Fwg84NxCvkijhWg7i5IGmcm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XhEL22KG;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB87606A335
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 15:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB87606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XhEL22KG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tt
	mslPu85OVetGJkaAbo34/ciNc3a5RqtVENntzXqBg=; b=XhEL22KGb/zes+Czw2
	13mYOrs9Dqv6sLj11084M73CGlWrRS1HueAw7C+hq3NmL62v2ykHgHCAA+EWDWUh
	MebK9lByOOz3iyIQXvz8SDGoxlWQXacaOuAxmDSGK8zeEn9l6nZqOBSIc2ZositZ
	WpMiIQQzvuiAM1ryMhvob1dCs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxxJjRFr8hCIMA--.39451S2;
	Thu, 03 Dec 2026 23:39:54 +0800 (CST)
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
Subject: [PATCH v2 0/2] cpufreq: powernv: Fix cleanup of driver data
Date: Thu,  3 Dec 2026 23:39:41 +0800
Message-Id: <20261203153943.1001030-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3XxxJjRFr8hCIMA--.39451S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF1DWw4kGF4rurWxGw4Durg_yoW3Arc_u3
	yYgr92gw48Ja92kFZ8Kr4SvrZ3WF4xGF1v9FyqgF98GrykJanYyrZ7uw1rt3W2gF4jkFs3
	ur4qyw48A34xZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtbyZUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QuUA2sRjUtNMwAA3z

This series fixes resource cleanup on initialization failure and
module unload in the PowerNV CPU frequency driver.

Patch 1 waits for the frequency limit check on the other CPU to
finish before the driver frees the chip data.
Patch 2 frees the frequency lookup table on initialization failure
and module unload.

Changes in v2
- Add patch 1 before the original cleanup, as suggested by Zhongqiu.
  Thanks, Zhongqiu!

Compile testing passed.

Haoxiang Li (2):
  cpufreq: powernv: Fix use-after-free in throttle check
  cpufreq: powernv: Free the P-state reverse map on init failure and
    exit

 drivers/cpufreq/powernv-cpufreq.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

