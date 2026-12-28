Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462399;
	b=LBpIEIKL0rbRVSVv8ovOOBHvOl7dQBFqVuB5H1Oo34oTgjfaXen2YtimyaoaUzhy4kSQ
	 HF4xyWH4Nx1VJxf+4uqKDZkkG+GYYBD9eqz612byIlcGqjIQ4BAUEiAvbmmWHVuVXjVtv
	 vE3jHXCgadx0fGqBX+BUZPMwr8aCMvjAFGsKTP8FEn++FEmbwYpgBBoUgkdpej6toCMrS
	 lNV0tTOHWAUiISMroaF5cASGbXmYjtt/s24om6TLSD84LWornNL9JJwF+Es/wz4P9QBwr
	 4iNm5DXINlAPAyw0IdO6MIAy7Ts54Tt15ZjcvLfm79EPpp7LyODQ7HyRgHSA+5umABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5+jLUYdRJDTFMKutNJhW5+169wP2OoBhLIWZKPWUVds=;
	b=IeaSfEfji/FHjUR/03Xl3krl1hSeSHPAfqSMEBq3xA9cjlh2mQRqBm3auhqArcuSI5uB
	 sxqPgBepqQPX8i9ZYW2zQ9qWFAwnSO1y8SyN2gnzoyGLxowOJ9/4ik+9R5GWst+ZW9Zsw
	 gDgDa+kt0yZHLM1UfLNkqKDyUaDuSoFw/1VCrD3fDq98LLRdD2QyN0xLpfwlwjgIN3pNw
	 jBolw/L37335nWbfc5GBxJKq48bN4Za0odfx6+CAg4hzqsZxF0Eu4WORNtX98uBxzl1YW
	 X5sFdqx86YiV0W6ZypVpLAC5TCIxTkkExKZNeXEm8sLB1W1j2qEz1Lj9w1DbSbFROug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ua1TIiS0;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004AB606A31F;
	Mon, 28 Dec 2026 12:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ua1TIiS0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5+
	jLUYdRJDTFMKutNJhW5+169wP2OoBhLIWZKPWUVds=; b=Ua1TIiS0jnirFLd1/h
	2HaHeIhrUYTep2UVkrBBDrXYdVriIPfQ3BRHZIhXJB6OsCrh0sFF7L9l6xSHUl/f
	49aPgzIrP4kidsh1Su7StvVOZlQaf0uvR6JuQfXSWdQaeg/kz2ED+To2Mr295Zmc
	1MeTlwAGfm8HCQIAUC6ItolI4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_9GsWzJrQXhQTA--.21273S2;
	Mon, 28 Dec 2026 20:53:00 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] power: supply: add the missing GAUGE_VOLTAGE sysfs attribute
Date: Mon, 28 Dec 2026 20:52:56 +0800
Message-ID: <20261228125256.4009-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-05-power-cover-20261228@163.com>
References: <river-05-power-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3_9GsWzJrQXhQTA--.21273S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFW8KFy7ur13CryxCF1fCrg_yoW3Gwb_C3
	4UA34rtrsYgF1jyw1qkFn5WFy0kr10qr97Ja10qFyayF12g3W8Ar1kWrZ5XF4DG3y3Ca9x
	Xa4DtF45JFyxGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU86pB3UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wxpbWsyW6zD+AAA32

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

