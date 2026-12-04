Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353984;
	b=e6JDijuSk9+GqAo53MdK2oItlIl9cyi/9oBVim9WLKJXI0tZjPUXaNbegq5+GA7hu5M1
	 Z4UhN7Xo3aTkrwZq9ejfNIocArp8zixlMkDKg+7sm/MiKfx/69lAlm2vi+Uwn5dj87mD9
	 oAnFqSghRbvNAWM/kNsEXbRZIuPXBHaNTAAsqnE1VfclYYOnlgSELkNPRGShQY2GmLwxZ
	 XvmAeNVHo5x0O+Kd0kPtpntHicI37/eAao6lxOzGl+nsZMxOT6BEUl2xxQSy+PFYNZ6dL
	 JF+3lR2ueZZFHv2PP/VxomTuvA5XvWy821bGfgx3ucEfIh0izQ/1FMTSsQ5KSEXoXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353984;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5L2fvSNAs2/IZ52X/KhLSHrfJxauzZtXvYi9WqzBEEs=;
	b=aKle+SzhIPj9U03IMsN84+5s+Ig9c16WsCeoJ5j2M23WxcdLh338FAL5xrO6Qk6K0fX7
	 BLeCyz593PXSkL/CowtzLKcRxj2Py+O5UtccaoH2zuvi8zDldSTGOD1psUfJyq892ma3O
	 IMoarXYvYLk/lTeBrbCC9oMrFnFYD5Q2qaradVksMhw4NXKIZkEbN23PekpoVU+4XMjj3
	 GWT+6lGm//fSXXmwHlSFKE8tEZjO+PW9ICwOAz6qINQL/Ygsi1A0y9vxLMWkMUM0pY1fi
	 6jePaE9ThIbL5doeJRBKMM3PTi9KY6yVUuPcD2eCBDU+aoL3BdwdlqljgU1HrsSWMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gVPlZ9NG;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399F1606A322;
	Fri,  4 Dec 2026 03:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gVPlZ9NG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5L
	2fvSNAs2/IZ52X/KhLSHrfJxauzZtXvYi9WqzBEEs=; b=gVPlZ9NGGdWIPGOtr4
	laYijvftEmsIoqOsl94cmF9LP0WhAuhqWhrOjF02HYeRnmB3Ih9UY+sTOn2oP4Qy
	dbfh7bR1t126qaNDxcFpOW1t1z51igwzYquBoJkdJR+MrExDy/FdDDFfjIUh9bVr
	ksJfpU/h3xAyYjqNt+n4GADh0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3n0etLxJruDK_MQ--.15889S2;
	Fri, 04 Dec 2026 11:12:46 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] OPP: unlink opp_table from lazy_opp_tables before freeing required_opp_tables
Date: Fri,  4 Dec 2026 11:12:43 +0800
Message-ID: <20261204031243.1758640-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3n0etLxJruDK_MQ--.15889S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ury5CrWxZF1rJFyktF1fJFb_yoW8Ww4Dpr
	45Jr90yrsIqFy0qr47J3ZFya45twsrWrykKrn5G34Yq3W5AFyUWa13try7XF95Jwn7Xr45
	A34qgF1UWw48Gw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q5WpmsSL66NVwAA3x

In _opp_table_free_required_tables(), required_opp_tables is freed and
cleared before taking opp_table_lock and removing opp_table from
lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
opp_table_lock can still find opp_table on lazy_opp_tables and read or
write the freed required_opp_tables array (use-after-free).

Unlink opp_table->lazy under opp_table_lock before dropping references
and freeing required_opp_tables. Release opp_table_lock before calling
dev_pm_opp_put_opp_table() to avoid recursive locking.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/opp/of.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/opp/of.c b/drivers/opp/of.c
index c773766e7..cfe5b8111 100644
--- a/drivers/opp/of.c
+++ b/drivers/opp/of.c
@@ -123,6 +123,9 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
 	if (!required_opp_tables)
 		return;
 
+	scoped_guard(mutex, &opp_table_lock)
+		list_del(&opp_table->lazy);
+
 	for (i = 0; i < opp_table->required_opp_count; i++) {
 		if (IS_ERR_OR_NULL(required_opp_tables[i]))
 			continue;
@@ -134,9 +137,6 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
 
 	opp_table->required_opp_count = 0;
 	opp_table->required_opp_tables = NULL;
-
-	guard(mutex)(&opp_table_lock);
-	list_del(&opp_table->lazy);
 }
 
 /*

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

