Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005193;
	b=U+lWBhPOQHfJ2vTaNx/CBHp5TnINRWN+h6r/T0gzAbe6QWTT8Bta1WIZjlNQMx8xbbFI
	 YYPdryfWsV2wVivVwXiGNaW1F5JRy+w8IGRoycZQHGalJXcL5mJC4R2Ef4YDs59LTdVSX
	 hnxIDNJqy8MHBEavCw7/DrM11nHl88WA3ywrwoOgBdFEJnArWS+3HchVkGFR1DiHJteT1
	 MIR9QGRj5ckHswrNzfWPBlrb+0nY7Dc3BtQYtVUuQue1wV25hEsCfOAHN05qdty63ASaY
	 dOYIQ9mOvQyLxx/dCh70Y2wBkMcfvBaOy9vcPPXdhr4EmFz3GwQxLMzhYpOUfUzyYPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005193;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=BR0v7E3QeDKSbefQLd7fue/liHW8HGCih4Na31YLG0k=;
	b=BGFAogEccvejbC4b+Jh6A5iJL1vy1/OYpwZkUzwsbNoxPXRWdWfvbN5QeQMGT/7bvuG6
	 MH0rJEIeCKmkWmg4wii+ZzQM1x/xK8H+FGPF/t5oD3ohkWgvXTycuh45fflF0Kt6nge1R
	 eopLctyaCMI8sBVIwEbSXw0LSi8p0ct8jCYI/6QcuZFQqwSHp/IDZGn4RlhcbXPRadYOI
	 8//JHtYHsU1ZSEkae+i6vtx05pQ/G4Ted3Hh0BfxVUiAeTyV+eT8vKVQi5/yT7eNp+S1G
	 GOCpifUmnpw6CY6swhkYgmDuClZWFQoP4Sy8rqWoUcLK2qG8wMUJVC+ogxzVZqo4P5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E7Upevsd;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EDF606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EDF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E7Upevsd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=BR
	0v7E3QeDKSbefQLd7fue/liHW8HGCih4Na31YLG0k=; b=E7UpevsdxPt4hctdKS
	HGmHksUobkmyeV2NI24jPWUfhXGbDQB+9SXZNYHSsVzPWtNWLV9td5ziGmY5sYst
	whLXISflX6Rl1vS12k3VJkD/80gGZU8Cc0P2rebNnZUxHIy5SrmmnJnradfC43GA
	Q/oYfYLDdenQ6A4HiTTE0v5so=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHNUEm3QxrIdxGJA--.35095S2;
	Mon, 30 Nov 2026 10:19:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	rafalbilski@interia.pl,
	davej@redhat.com
Cc: linux-pm@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Subject: [PATCH v2] cpufreq: e_powersaver: Release ACPI data when BIOS limit lookup fails
Date: Mon, 30 Nov 2026 10:19:16 +0800
Message-Id: <20261130021916.2118880-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:PigvCgDHNUEm3QxrIdxGJA--.35095S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try5JrWxuFW7uFW3urWktFb_yoW8GrWDpF
	sIk3yjkw48GFWDGasrtF1xua4rWw4DCayxGrW0kwn8Zrs8GF1DWa43tr1UZF9rZFWxWa1Y
	yFn8Ja4DtF17CwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRVRRtUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gdezGsM3SfsywAA3B

The resources allocated by eps_cpu_init() are freed only when
acpi_processor_get_bios_limit() succeeds. Also release them
when it fails.

Fixes: 27e954c24167 ("[CPUFREQ] e_powersaver: Check BIOS limit for CPU frequency")
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
Changes in v2:
 - Fix a nit  in commit message. Thanks, Zhongqiu!
---
 drivers/cpufreq/e_powersaver.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/e_powersaver.c b/drivers/cpufreq/e_powersaver.c
index 54689ebadeb2..da2bb6d7dd15 100644
--- a/drivers/cpufreq/e_powersaver.c
+++ b/drivers/cpufreq/e_powersaver.c
@@ -284,11 +284,14 @@ static int eps_cpu_init(struct cpufreq_policy *policy)
 #if IS_ENABLED(CONFIG_ACPI_PROCESSOR)
 	/* Check for ACPI processor speed limit */
 	if (!ignore_acpi_limit && !eps_acpi_init()) {
-		if (!acpi_processor_get_bios_limit(policy->cpu, &limit)) {
+		int ret = acpi_processor_get_bios_limit(policy->cpu, &limit);
+
+		eps_acpi_exit(policy);
+
+		if (!ret) {
 			pr_info("ACPI limit %u.%uGHz\n",
 				limit/1000000,
 				(limit%1000000)/10000);
-			eps_acpi_exit(policy);
 			/* Check if max_multiplier is in BIOS limits */
 			if (limit && max_multiplier * fsb > limit) {
 				pr_info("Aborting\n");
-- 
2.25.1

