Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484519;
	b=4OHKhyVn8wG7saxwuVlxv9vdgZ9Uxyi+2HF7iYFsyJ3dIwTyLetFAUb/UBaI/cd0m2qd
	 c1fvg9lU1atfK9ym6uZwBoLJ+sSXKr8nEdgsshztn2EqrSZsuDeGnZbHO2Yafgtf60316
	 x9+Dl3+gAwI9l2gn4oqgCjmWOwU+HkTnC0GaCrmPWbR4BdnsNeJ78yBZUvSiUUNOqOQIF
	 ddQaQiungMjOtHRz0lP8pjlYiD5RP5UDyYu8Bhv0RBxC8q3+F1hLZNYhn4jbfzC9zJV2N
	 9gwmdO18xpVmJrds88VC4pyfZvM4340/JxxoXs0nk0PZ/O+JZuepucewIGCzbnCsT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484519;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=oWjywF5bUTC6lOWSzUn29zUPbqSr7puWVlepSRuZ/2g=;
	b=UIhNMUOAuR+blwcaELFogtELeVRtvGIQGT/1PqTyxx/hDSq3Z8QuqvTMXALr1C6kg6kv
	 HoHxMPty8CnQhCvvsamTivEs9qC2tojiwOBPFFzqKqaCDJSVCkjI8Vqfofs8mdEUUrudv
	 oYI79mqeIFfud8BB2ftLCrHWCYPF4tq0HrZuOww2u5Fj5FpJsKnZiRF+NlfFzI85/bAWS
	 BWwycJaixpoe/CBci132WItY2VJDTWpJLyNT9eUr9ynwjSscckCQ/hODU3KR5/6/H3aXA
	 Rvo7Yygupg4b/FVg91KxPDMgw/SIzdOVSBuYsKSqTLIKupd5HGDep/1s1TnUUtdFgpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gpJIHfra;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB5A606A32F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB5A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gpJIHfra
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oW
	jywF5bUTC6lOWSzUn29zUPbqSr7puWVlepSRuZ/2g=; b=gpJIHfraoxKervzYCA
	Vq6WTo6UnogxnmMU4TNTUdcfbk8AymOs2mBVh7ZeQCGoV+yhGJA8iC5viK+VpXkV
	Mcpcq2MaaWvW7VeoSbYedIv6sa1IYj3u0MoztiT6Ln5ovXs547AF/Cwdy1nQ1Vjg
	lhwfSw8bK6gnqYzOY3g2WD834=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S2;
	Sat, 05 Dec 2026 23:27:17 +0800 (CST)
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
Subject: [PATCH v3 0/2] cpufreq: powernv: Fix cleanup of driver data
Date: Sat,  5 Dec 2026 23:26:51 +0800
Message-Id: <20261205152653.2722808-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF1DWw4kGF4rurW7urWxWFg_yoW3KFX_ua
	yYgr92gw48Jas2yFZ8KF4SvrZ3WF4xGF1v9F1qgry5Jr97Jan0yrZrXw18t3W3ua1YkFs3
	ur4DAw48Aw1xZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRM8nYUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RVArmsULVUm6QAA3e

This series fixes resource cleanup on initialization failure and
module unload in the PowerNV CPU frequency driver.

Patch 1 waits for the frequency limit check on the other CPU to
finish before the driver frees the chip data.
Patch 2 frees the frequency lookup table on initialization failure
and module unload.

Changes in v3:
- Add details to commit message. Thanks, Zhongqiu!

Changes in v2:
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

