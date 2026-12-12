Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072962;
	b=vqPX0cozHPZgaP+ptlc2FuewPSk9T8/EoVAvqhkJAnkKw6ksaiPd6Sz9D4ky6HLSG5Rw
	 TMyfoOByzcva9KeRx3cTvubXScmZ/bFWzAwdclwP/I2HlQyimw4wi/oBmSShuQpJLUaoz
	 v7wvmrvjhY6xvu3f3me56P185O05Kp2rORdGyJryBc6CfNsTcLXVAJu/iudJp80h/Qdzn
	 WfDEiHCjp5MLkxdoySOmvLwXtEITyjnFCYXeTkfCdM0+v+3Thj6C9ByFG/DZoYCtB4DTO
	 Mnro52HEDPAZHTF1Ugnr6W9Xv1CDr1wzuEpe/4mJnzQgpyfM11hXLyagMkfrZ8ZpxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072962;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cqNbDxhOmhDSz7hMe0rfVbkVams98xDbFpadx8clFUQ=;
	b=X/woPQTjYwfi2GNcu3GXCJAUXh3+J6b7bXq/uxI5Qr6G4KXBmximkO0ebJqmSn9a8Bpy
	 B3L+9GtGRr8IgmgQvSlLpwYyRFvhOcJ0EIRMRbbL93r0A3oI96vbo0elEiMdlDNsK/6r0
	 dEc1eIQwaNBD17PwdrEw/0ZD2PzpnzbGOif0bt246//iM9X0JY1TzyRhT/maVsjtZWeo0
	 8iwwDoETeOMCgARAaTjll0Xu+K1UBRpDR6mrxHxG+3k0yEgmuhlmGIx2n2B8kpoEXAQ0V
	 jgDa51drOsW5DFPmxeMjsuQuJbhFnZWYRy771PonIGvTpLCWH6sAkRm83zTMa7dq3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8x0ORIR;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6EE606A31D;
	Sat, 12 Dec 2026 10:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8x0ORIR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cq
	NbDxhOmhDSz7hMe0rfVbkVams98xDbFpadx8clFUQ=; b=W8x0ORIR1M8mq5OEkT
	z1z1QdaP1XaDdh4rBvz0yYYE7J8i8/WI68CqlMHfSnTHSLFDJOqHG6LnioskoXmY
	PStvQvLcrEiFJMzOEnABe6xOTDXe8XQG+SR5P4sEh3BXjaQj1Eht9QjwXpqRzAIj
	l7xWEeN4XNpLiJNFyMpfKINFE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXr04FKB1rrN8WLg--.14015S2;
	Sat, 12 Dec 2026 18:55:02 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Date: Sat, 12 Dec 2026 18:55:01 +0800
Message-ID: <20261212105501.82997-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PigvCgDXr04FKB1rrN8WLg--.14015S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww47Zw4xAr4rKryxKw1ftFb_yoW8GFy8pF
	W5WayUCr1rtF4vgw1DuFWUW34aya92yrWjgw17CanYvr1DXFy8Z348WryYgFZ5ArZ5JFnF
	vr1UA3Z29F45ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSHqcUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AYtwGsdKAapBQAA3n

apple_soc_cpufreq_find_cluster() drops its reference to args.np via
of_node_put() right after of_match_node(), then passes the same node
pointer to of_iomap(args.np, 0).

Keep the reference until after of_iomap() returns, releasing it on both
the !match error path and after mapping.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
index 7c50ce74f..63332f8bf 100644
--- a/drivers/cpufreq/apple-soc-cpufreq.c
+++ b/drivers/cpufreq/apple-soc-cpufreq.c
@@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
 		return ret;
 
 	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
-	of_node_put(args.np);
-	if (!match)
+	if (!match) {
+		of_node_put(args.np);
 		return -ENODEV;
+	}
 
 	*info = match->data;
 
 	*reg_base = of_iomap(args.np, 0);
+	of_node_put(args.np);
 	if (!*reg_base)
 		return -ENOMEM;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

