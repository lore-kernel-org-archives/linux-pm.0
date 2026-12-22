Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967120;
	b=lwTiowxy0GI4k8F/tGc/+Sxm7TUKF5T1ZfrV+OI1+kwNpvI0oUyIOkplW6EosAPNV3vz
	 n4Xe1l0gNt9qkzs4zrTqXtXwHWH+LCRB4cJYYnc8x+HyUvZE7FI0qGWkf6NAgjrc4tFev
	 oAFVUOfP9QRxDGBrpwXvHyBlQiwAsqptqXsCa4ES74SIuFckTu4wjRZuKYOrDof+b7qGG
	 PtCs+MgSotJwvGNqdrBNaNvDCKWRldtbGwE4A6/R2A+boGYhB37k9vM0KcII8L33hY2Ev
	 u5mh3GMLXk/ALV1as9nJ3hxg0Kr1pUw++SVy0og+LsQkpQ+9lsxzNfMvhp4jDmuF4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
	b=r18E6Xw+/8GE8pmT77HvvcACV0eeXkQUqKjwZv6Yofj4lRZfWh1siqywkqo2UpC3yp/Z
	 h74uGldh+DHNBA5fM8UgcnFR+M8k/kK3dX4F7KKXW/70esQUxWUxJ14r7CRhhErK6v22v
	 yxTmLVRBbZnXMaXNwR0quhM7nOmQTHP+H9zen7gFQ1X6hKZgkflEE1dIuyohvWpRMQB6W
	 2F34NVSHPVc2REBeQDPuD/VcdkWHqNeM/7Egt8asBng2Y6KJBX8kkukWZqicjU9PmYbm9
	 solB5g6vAP1GSv5Op+1rXJAFnlu4OHLJkt/rOwjH7L1QrikVRK+mK6mlb4Mx9tfKXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB692606A339
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB692606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso8692555e9.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967118; x=1798571918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=qtaXsNgM5ZhtUE0T7k8PbU5cKwrIflfn3J2zUxQ1Jttmfw+XQZHhiK2y8CsaAdqcIY
         DOUBudinuK6hgjxhSpf3LPSXIFG0VAWH1p0FWR3nTKUCUrtZB4vjjljOFV+GzBDLSdCr
         l0DPgWJ9JVh8HFhXgJ2R8w+XrNeBOuXTaASiWXwDoPukpazenLrnsvU93/F0tXVJlmen
         TisNZD7Ei//jHRXF65ysgG6YHSrZ3bDEP/GPFUfZYwFZ7H9icxcuxkiNqM1W90xiAa/u
         xnPWnzVUEaj+MsUaU8jEsJDigxKbzfTpC9qn51cAG/GK2QIzlCN8n1b1jPKxzRSh7/Hk
         2BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967118; x=1798571918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=0D+/2gnx1fIIduGt5yP+63KxQf5Dac/e0b3imK0OfhCjKG6QAaZVN6V3/6LUG8zi3+
         U0S/z7ldgT5sg6PwDrfN/tFzwXCdibwS4zBvcWyuKJ5Mqt2nln214TXoet82L1c1qDTb
         EizI49KoZRGKCezIAe7dof2wEMlZxNHzfcWBd6aUMTi2FWaxonA6TVbkR+FFAUFWSqBN
         IA51otqDOhZDfXewiWx/dbZMhu+cQ9d8nV4UHNIAt0F8EE7BCeAjxobf4l4L633/mRwI
         O9JMzqUH+FI3sC3M5ntk1OpVSNpJfCFl7W2GD4zyXNbGm+6CSMxO8v7wPGi1Qt4wsy9m
         JvDw==
X-Forwarded-Encrypted: i=1; AL+hErG4b4ANZ1POp/LCYaUlfYhmN4D8JibRs6m0nRq8u2r/eOhFiivf5BkWNQN0GtdcBiYJOaossyv89Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfBhe1cH7r0IxWb0K2YxAYR6K8umQGbR5UzQa5Z4VKuPRs3+Oj
	PrqP2uaZpx1I3PjntTd2GQHpwdNj86lcLBjFGymtnDsIC4ymHFNThGPR
X-Gm-Gg: AZFdTZeecNfsYuwnTZaZHnKuVW3Cs0JUjbqJqKVhjCsG+Yj5yf7979MUgokw09/rMOO
	AbqwzRbpZuWlq6m3CqMKtd/jHwcuerfWeK7YprsWRC1a3VoI7VVmOmIDOJ+baoHqFTYVWEBetfI
	AkfWzMiPOqtJIWy5ez5/SxrspX2NV8CnzyA6bMLZfZQ4puEwnJ0ySV8LqD28lIjiJibYE1p262q
	Ojecs7Ez8DQ6jKgPWnd3RlxuGWLdVxceWlh96BIzZz3FKHfaQoaAXbY1ZuXnGpU0byKrfOf2kGH
	Q88mtT6+XJnWFXJSQimGSScr18cSJj2T6sgr5Z7J36hDrzaq1JC2L4+b1Ul5JgqxMFSQVoxnE9N
	hso5FCqlQQ2QExPq7bproc2izBPOMl50PPz3Egb29HnlxKAg/X3qZrzNJrkg5nGOjlhmsdeoOqt
	HH5z4c5wLhwxM6b0n0SguBmryHS7MMfgq9zrcC79usq48rucaZExoe+myNrUjzk17ZcSRgRg61M
	XnzcT+HV95Z0dEgIw/PDZfOLB3iy2y4TDoOZ+2WPOqWGIMEJUB37XJSh6r9lAVKqtuwQQmRnsQg
	VSFsqAzsbmdgxAJpHy/Te6pwbCRqYvMI5QoPa4w28GP5s+GQPStAR84lxBezgANbABV0Ngoz1wQ
	c03uDoJb/0RdBVE3uDwtyTYTwat60Zpi6EHrcxOr6fUd1y/nZxcxa6vC3eHik0wCynWLPwb00z7
	nbVRMc1K/1hqrbQsEEjGFivsF4UsiNsxaxiU0VSAXx7IykFg9TwkDf
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr59707905e9.14.1797967118334;
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue, 22 Dec 2026 20:17:06 +0100
Message-ID: <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Attach the CPR power domain while setting up the IPQ8074 CPU OPP
configuration. The existing SoC ID filter keeps AC and HK frequencies
separate while both speed grades receive CPR voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 3f933a434526..74abb3f47081 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

