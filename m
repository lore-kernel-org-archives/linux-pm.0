Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474671;
	b=4eR4DQ6Iu8fBai2fUh0hGgzf+x87TsCje8u6HjXKqPjrfb5ZYyMjoV4SB26V/YMUHWgB
	 Z5qF9v6e/nK0CaNst/hIeD6NoNVETc3Zw254UN4RCvJQFLM6iYv1ZePLCPZeQcAfAVxa4
	 zAIAa5C9a2jYD2Q8OgskZQz0fLVPirtE7wx0BH1jSYZaDMHdn5L7UYCGUbOCdnVyxKAto
	 YpwhTgUGx6HeEbUiGAL+aAyg1/w72HBkdzutIC1IkxQqqWDA584zzb4Ger1JifxXaspSq
	 HydfTgY2ZcvjuhfEll0UNfFbTP2MKPQdAr1kZ2EFUNXIRVsZbN66AO95yo7+gpADLCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474671;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=05aiqH+YeK0vIt8m2bMTlWp2PwxpP6pf+mh1Fj/FPOE=;
	b=qndX7QIj5MiiyrbTgXgXN9MZMcAy1W1gti9hfqBa5F2iyGeCp7KNNJWQAF4GD8txQ/W1
	 quLDrFukXuRQ3e2eV1cfURKF2vHxZhpQN/XuFeHW4Ks8dwbsc1CYi0y7JmVKbHCzSIlHT
	 z4e65r9IlbxuUWhKLA6q+Uloo5ZMmyYA7CXJSLs+rr9IPU4dY3NXEwVxj2JwGdhbQ/0Zx
	 bSZgQX9vTOyq6FvxWUeerEuiXvO99yeHza3YvBM+R1m4HCR01QZwQN/uMKG8a25QZO77i
	 O4y95eae6udEgXfuXHfzQL8pjVUr/Ci+1cahh/+S0ntGb59m8xMGY6Y5gRLSAuGOAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ey93XneS;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D02B606A31F;
	Mon, 28 Dec 2026 16:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D02B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ey93XneS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=05
	aiqH+YeK0vIt8m2bMTlWp2PwxpP6pf+mh1Fj/FPOE=; b=ey93XneSpEctOVymc5
	ze+RyO1gZg1dYgxnN1GGN1GST8gih4aoxXH9ETVc0kA9TtkUbrzlWma5ckQrgF1u
	Ka4EGKuP/HM1EqM/WLxjvNtKhgzQvU4f57jFROaCfhYOlntEuehaOYr79J8kggnR
	43V8NbhQMpJyKttjHdDh70EBU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3n0ibizJrmHSKTA--.540S2;
	Tue, 29 Dec 2026 00:17:32 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] power: supply: add the missing GAUGE_VOLTAGE sysfs attribute
Date: Tue, 29 Dec 2026 00:17:31 +0800
Message-ID: <20261228161731.6377-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-05-power-cover-20261228@163.com>
References: <river-v2-05-power-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3n0ibizJrmHSKTA--.540S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrW3Kw4xWrWxtF15tr1DWrg_yoWfKwb_C3
	48X34rtrsYgF1jvw1qkFn5Cry0kw10qr9rJa1vqrWayF12g3W8Zr4kWrZ5XF4DG3yfCFZx
	Xa4DtF45GFyxGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8wFxUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BxxdWsyi5xolAAA3G

The power_supply core has a GAUGE_VOLTAGE property but the sysfs
attribute table lacked the matching entry, so reading it returned
EINVAL. Add the attribute.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/power/supply/power_supply_sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/power/supply/power_supply_sysfs.c b/drivers/power/supply/power_supply_sysfs.c
index 9d6b24856..ed8802a44 100644
--- a/drivers/power/supply/power_supply_sysfs.c
+++ b/drivers/power/supply/power_supply_sysfs.c
@@ -231,6 +231,7 @@ static struct power_supply_attr power_supply_attrs[] __ro_after_init = {
 	POWER_SUPPLY_ATTR(MANUFACTURE_DAY),
 	POWER_SUPPLY_ATTR(INTERNAL_RESISTANCE),
 	POWER_SUPPLY_ATTR(STATE_OF_HEALTH),
+	POWER_SUPPLY_ATTR(GAUGE_VOLTAGE),
 	/* Properties of type `const char *' */
 	POWER_SUPPLY_ATTR(MODEL_NAME),
 	POWER_SUPPLY_ATTR(MANUFACTURER),
-- 
2.43.0

