Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160951;
	b=Qu4nxhnJIJpfn3oRqPH/AdfsqouUHca0nBZTpYDSEps5J5kpGqPP50GVrznw0+APpghk
	 q36gTiTZV41D38AzBseAbjbLokbFVCd5OSFqMmlBxTizVRN2fSipviZbdp31jbFIqXYJT
	 sNuWkegEDoZEW8dEezND3ww4rqrK/k9BJejjJsRYOQYYyPqv1vHf6+PG/qHqUTnaQBfuy
	 MUWuk0A2FgywcNlapIRCd2SIhP65gW0lwiCr/o5TluPgwbwe0rTiBl9gxHTVdedaa6Dqb
	 JjhOKEmreIITyOhfU7gy5bnP8ZDTkCgqjsX238TbBS67RtmzD6oL/Cgk88hQjvv+lHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
	b=zvXv7ZPTeRjKDV4uk/fTp0Ag2uW83Gnf5Drz/RxeHOpjIqqBKyRMMoPRE8IDNxiHqoP9
	 bKozba4nmdjBoIGdxBP34Sjgez8HxnBXIcP4Mt0uo/I4T0Y/Mg9eEkcMnxGC3HoZwTaAy
	 bdedHdQVRkx3C3On1rwa2mx4GuA86tyQLcH/yAb1KKvyatNDiOpVPAtVK/YV91A0m+PwA
	 M3V4z1sTw7uSDVInV6w0jWFSiHmsglcuY0a66JsUfh/FfSKDhIb8CpJ3bNfaMa0M1Prr+
	 /2rosf+VFVztfS2KzCLApC86c3Fsz5a8aHuY8pVRBIW/GrMMV0f94YX/keK4v5nAp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A98606A33B
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A98606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so156044565e9.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160950; x=1796765750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=uHnxWx8h9xfFVgtpxSA99M2Cpj4Te1M806gLk//hxB1nmxzhWOgxTSN6/emtP/U3Bm
         Y9AQWjs6Bzw/6uhNwJcTrJCwnuNUD2e9/NLdU9B3z4c9eIQus8QPksBrjwc2ds1X2LnQ
         Rq81dNWvgQdULkBe9hV6+R+cd+BbjM4mfXgyqASqYo7QaUh1ByD2S5gOM8TIi5fhoY2Q
         V5N3YXstu4sBqiZAAP1Kjupklf1bt84AbiLgz6JzPyWUvse0AkWVZlSeGuHaICPnqRjA
         A1QccEWYjrFLXa7FIwzFvhsG/KMX5eJUE6Kum0G+Mq6MbJe37hD2FOmTK7ghoNrTAuWj
         qHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160950; x=1796765750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=QlCeiHGhTLiL5YXI1m9hmlI3cKDIthxJV3hHUcjplpyI6SJcHBUWUF0X/1wp9qEtxu
         RkSVBLS3glBKALT2NKOjCoTC/R0pkexnVaP9ayNQ0cMPVR1K05lw7tJ06KJ1Qt6hMqBb
         /DDJuuvWyE4RZBrF7mV2GWL23gP+UdN2Tgv1pSEcGAi9YlNqKeZPv+bwFasXJdZZ2pgr
         WZfwpLOg2HTgepzPdTY7I+u6RglUmyiOFsiIbxr4N8YlpPkGEe1YFqHe5XjD/qNOcERN
         2sTgbZ3p/NIusrCZp5ALtlV0hVRbIe3t1cL+kPLsEazCUqi91FGVBnI8k/I97VjgpJn1
         f72Q==
X-Forwarded-Encrypted: i=1; AL+hErHTTij/+CcPiPIxxRc/wJftg6fWPEv8XbBZGZpxjlsREwnAs7MisCpfrDtiQjOScjkLKi1qpuvBFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1aDchwHrehPDk3DeYEz+lhx2Dc62xQem4cLdKU0hsjRzHAfnL
	vUv6NB53L8MAyHG7N1rgz26ldLMBIEB47BmneGWzVmjN3J7G0mqUfvDJ
X-Gm-Gg: AZFdTZcPgR+LQUWikqFZzHADofUba6b42Y6MGkWiTiCsUFi3AYCZv+ZaQGeIRF6c2Cb
	6xnmbwP8LsA9lDsyUywlh12T4JVwgc1wrbGJBJXAcMNaFHTykpChXdQ1oz7npdHy4b5D7CY1dXZ
	Eec/GARtjctEiKzOUFmfV6/nP57O3TBc6YwIkWZY51AFodTUCCe7sr5mU3wEzQLoswdElQkuN1+
	n6J+/Y3Sk512d9iib6Yk+uzTM+CFeC6IoPi5AjD912flJLEJrGupVBTxqpGpHSL9nVmhI8gHdtm
	oh2zl7laSEZum60i/OBPQl6V7ZKOV8uiDkZFAHglvz0lMaWXaqB94rg0GY37c6Jr31yFS5L+6gH
	0n+Xyxxi6L/0LbC1fk+CM0pbrPrF2JiE4/LR2RmPIIKKop1X9QdN5unINqpwi/7aVPp3wCh6zGu
	0dl5/nYFoj+7BuqRpI5TE9nMtdAQalbv5QczK5C12ARK8vD6JYuPXnryUm+Zdm63l3kBU3sgDbQ
	vp4wa4+lWPcSUr6el0fzTwroTLRH6/7uwhRwo33RoWyrrdl4yq9mL1IwJIUBGKGiY3NqyNniUyq
	Nn6wwqj+Wo45Qnfn2W3E83q8bLfgwPb9YJs18SNex9h9X2z3UPeznMwrzaz7MqkHGyBpFYMXfgj
	VKTZk8PvoB/v7Se743cA8ivatPvoKvH5uZOOejzQx1sDmSTc2262PJ8Tveo2tDrucUEiHTmQdhm
	Wg8+twN96B76GqeC3GzhJLc6sjpnWZgVolsSwLdg7KGWh93UCHGTp5pg==
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr291114145e9.8.1796160949702;
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 4/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue,  1 Dec 2026 22:34:17 +0100
Message-ID: <20261201213534.343361-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
index 2b458ed1f6cf..776cbaad9a25 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -470,6 +470,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

