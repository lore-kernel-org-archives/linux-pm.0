Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462541;
	b=HgQIBij9ubqGT51h3nhEiQ0eWmbN1dAdHPaHTjtmbJLN3Wi59VyzA/nV3UkQtx7SwWJF
	 jd9XYGGpGKz7i+u/hwjRF+D33ptgW07H28vABImeurfC7KpUe5LS3i9LAnBXUDYALKQtF
	 LLSfQUERzc0F0qqErXRBxvIWX3n+LTP06EW9qGb0fAjEG3SDLK97RMUHgjAC2GYUIaG05
	 FkZZvEh/LdNn58dEzknot6iOPlXNU1fZyvyRUm6U1bnaakev6HzjHwBUI7OOBGuGQrKNX
	 w9I0MS0asFV3scgqwmnYG25CuvMqxc0075oFrBau7qH1mkTmt4BDUftThJR09bSef3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
	b=L59sIRKDqa+TCZC14lKhDWW7YZzvcjMfcHopCKQSEnJ3VybYe7PND0UmsYyvSE5nX8RT
	 hYJzbRjxgNqrKULL+psUKEBYcvqgjYrMc0PaufXRM/kh8VQXFH5ykVaOkLdPenQNFGdKS
	 hFxt52HPWHhDjE2m7dGz9/7vpRHd3un8jQSJg54mBvQEHapipItK+ByTurjcF7iphMlAz
	 N92pIpk4hpz7VzeWLV5Izna5akzZqYLRtVLQn76iq1UkyLB0/bUSxQVZ2Rh1pcR/INR6k
	 juj/S7a/OUDrMcShigZXQvpITONHyk+P4bXSrSpy5TXcGi9H9FzsRE8SJSBEpJNtnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708E8606A6AD
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708E8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so36870545e9.2
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462540; x=1799067340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=ek0ZIIUvmiA2qPNBQxWKoMk84uvBGLCtHeFXyPWoTHScLUiBFByGOBF4YkVacG1xeU
         Y+ACMW5FB7FzlKQXDYxylVK6mWoksitlmQXH7fcKevAEXB8c8EzO3opYbxlXHXR/O6Bb
         gHYIhG4U4FZyVq7NCqQjZe8QiMvZICL3BtAlw3oisXdH8Ih2gDy3SwnxQbpi1lmA4ZS4
         5+8+Tby78rnoLWtBp4SDgbcaO/aGHaB3gOQt4AuNK6Bmw8eOga0olJ6uiHIiEnRfVwhH
         8WSVp3B1FXg2ZcJRlXiYC/CNjnh7XSyjmoRPPtrqPl7MiKkiNBcZ9qQv5hHcMA9GHBHN
         38Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462540; x=1799067340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=PNQiPUDKXdMSCXEV/GjiGBk4uYsfWkUi41BUWn45FBAEbZYApjcDtCPYy0Cw0RWYyy
         28wITvuBu4m3zFKsGCtIbtBjvLTlY/mKG7kiAohrZdsw0NC8JjiVGgV4Gkn2Bk48tZFs
         O125xuFT3GnohjHEt1x0UW4rrp2Bg1Jextdi5aXKPweOHeuR0CujAl7VM7fF9F6QURCc
         kgNHTtDunS63r4720CTGVrADckZNpubyJmOrZ1wGXdEZ636a8suGPj/NT8CBCdOdLkX2
         O5M6srd8TRXVYwMR71ysdcTe6u/qcf6vGJV8O8DmMVtS7uazeFu6whzOBwIKjw5irjDJ
         sblw==
X-Forwarded-Encrypted: i=1; AL+hErGduSQ3UKZkhLEzfI3oLOAq9fUiTPwo2nNGlGaABYEMJ30RSe00gPIa5E6enCtJF3JWzVtChtLTkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF83CToTDrjmpY/B27hYQkSnsvR95wps8CDn04yASvHkmi7nKtn
	N+Qfa5rhr1gmxyvDdEFtXSE13kPAs1ev6esMP5sPribWVqVfbTkCP7Rc
X-Gm-Gg: AZFdTZcb++lCNwp7t9Z6x+IInoSpVVfPxTQk6PHW5Lkz/fehaMePgKWY3OlqMvf4pBA
	rWh62ZoqwpDR12HivGbJ0Bd51JzHX9MPlUMOpb3okYt/G/K9nmcHbbJEIaAS/g/IXfCLwFQHuZd
	IpUoMU/zCrTGb2oROe/dvM7SzZufrdRD8EaT9DHXUjNoBf4cYo34S9ETLAgfJkCqRpw7xYjSGaZ
	Ipz+ogMjR4mgEtPW/oNB9duLFfwou+f1aSssj2Uz5bb5DluuhOEvgWSHyJSsbU/ZWZbxR9ge+DX
	hdd23D2I/OO7BQ0Y3j9tLNnKOb/PPy/FsFYWbltwJK7Mg6VuEf/uTwOhCKbNglRgXb1uAcDfHrS
	rkTNwtT92WXEMH1ye5TaV0lCpK4ywR5+b/8ik0ZlH7ljHY9JD9+P/EnIlj2ti/daDC1QS/z9lOV
	X/M6Nly/J2wkRisAFP+sfqrjBPqpIrUFLZ/891b0xwn3DTDm6P8opcrVz186j4HWojBUS4iH/Zy
	OKofH3hE1DDWIssr2eR3TNj98hINPR8qeXXtb2WP4y9HaCoWaBH7UBrB5mtTMRjDIVKolYvWn7l
	z3Mkmq6mNoBqqkixAfQnW9bQD/K9ftV2YfMJc6LMZQLfhq2jGfaS73Fpr8vyI27Dt+1uf1RfOAe
	9mizTWgneOX8JyOARVuvjeyhn1iT5QOB+b3ly2UnbwS2bwcHIQrInxQIKgk+mWmCBejpN1P9c2z
	9LNyy3wpyyn3YswgSEuZMGnuXK069lWNyEFDmSI4twmTAH01gBsQp8lW0buov5cno1fG4hBqFYA
	ukD
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr209117355e9.14.1798462539865;
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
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
Subject: [PATCH v5 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Mon, 28 Dec 2026 13:53:54 +0100
Message-ID: <20261228125528.482525-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

v4 https://lore.kernel.org/r/20261224164554.970498-4-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-4-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-4-robimarko@gmail.com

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
2.98.0

