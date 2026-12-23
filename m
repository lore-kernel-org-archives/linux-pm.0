Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057893;
	b=uhtJzzwYvJCfpEEjo3gWfDvFJTKC5sJKWOvokyTfBSVmaoj2yDragAXQBzIhtIPbpLH0
	 lB+B264/+ZlyLCOWEg3O42bB4VpbhWUYm7t+ZjuQzbtlkxxWbqB2qJYda/GVsKzjCbv0T
	 7oHZDrvBSV5PGp4NcNPTyYfX9pGoSdvdv3zqkIiUDW+ah8clDe6Q33UHFtordIGPHVESW
	 yRjq4UWqvF6Dm3Xms2TYfbtXkDLqfMW9236+fRc2iRPY8Nncrxjs7VvIBN6j8VtSyA2/H
	 62LTo1oXux5QlByQppaugJ4VnALwdo4RnD0Gcw4BIdC2WUYW5Ab2VVh9CJ51fMhyyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
	b=A/lAsfpetVdFuLYw93bfVAS0lfOSfK7qIpwS5XFTc8Jg+A8g38NtcGKR/cTPS5YJZm7Z
	 yJJo7w5DjApBIK8Xd3ux9OXDZS1mgZYrvH/m1fBP7rja57HRz2PUFq/av1s/k3mmF1dZh
	 jJohR70yBUh2iQIQG0ppOAJSm5eXLXLcDMOrxnixBeXktPUfEjHMObpj+C2fM2OWIaxFw
	 J1CUfe82GQChxRJgePmDKdDeloZeCeNHOyszQtdS8smCqf9vh3Yjh9RbHinDxLXxVeI7D
	 14HfbajW9664yphTM5KhFwcXTumpqcmWcUkGuCYAEMXF8Nb+VfD27wtuTj3g26l9nDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8563606A6B4
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8563606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1361278f8f.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057891; x=1798662691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=SBXUaLc9+ofujNNsla9Ybe07O0CfQnLrSVvHNFxDcBt9OCStMF0/NZCbCSAzMaLoEO
         lZfk/5wdYdwEQZh8yuDDMnBhXFwM0kpzAJ6MbMmGdK6iu99Tyw6Defxe5l4iStXirD0Q
         9anI98NbWgFGdxbgtGpRAswLo93O3hMATisma0z1h191SmvSefd0BEwwA3bNk8SM6rfl
         wnOCXuEBJjP7ku24XJIn/b4vPV7ODmLinaXRjfpGx/d2k8UHLlcQntTXtD/bRUPrd9Dk
         RYsii6AgDVjiFfSfCMdPhFfjj09lxNvGsXnVyJYFmDzqE8unhYqCzCd8ME19gFexu7YV
         6A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057891; x=1798662691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=d36Z/owJ/tWJSNM+hU5oxMzt54GYbkqaq9/pwpk9Bm1m4KTZQ7YxE6FjNzqAGHkO0n
         Ny6uiy322Oi4RTnqJAyTANuvmg/bLxqZuWZg+KqaBnL6Rc6uwXxm9PsKuFGhr6etTh3C
         NxPT5YxUyINXYW28gD9ZSM0n9PaQ2FWy80O2I6ZCg3QgXIxhrJVIY/bOju7y9WZ005i9
         6kB4uFj+dWhGt+p02WnUO84AQBFyFMsxaxLC3pOinLzD7WIgCT5odRl5eEPYQYaPmoox
         ++qBjK2a6ABdogsgmrevehFYK3S16wmTuDTFVCQSSd0fTkdibKEvYPxV3aJb7h2Fpxc5
         KsOA==
X-Forwarded-Encrypted: i=1; AL+hErFMrltlRXTjv8+rjBw+6eLlPb09KKNBBK59yIw2gLpXQTQUOU3/iSFliC6YLDxILYuJF+JiAzWujw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGS1spgRTHr3dd6DC2abKS6ljSzEGLqlDFSTTzTIdPTmQ+FaXo3
	PpC7HgOdEn0nV/yPNelxJKOqyNHViQV8Qh/CEttY6Y2I9G6WrwCiuGp+SEhVAJH8Is559g==
X-Gm-Gg: AZFdTZe+Kg9Zb5ou6zo4gP4BkyrucxLoijQb+mBgMva1BuALS0+vjVmnxD8RnvISLih
	kZTyP4OCfoQcvwhKF4dsbi5pegbK8DMGmOAhCkq/xeU9KWrNV1UzWEYzu2KEfNwEHdYkE4MExKx
	6lnL4VAEAgES6cgZ/tlYOucKS1e8g+Uk8VhXsnhQhq99qsxrkooxwtaBM3VjhYOTQqHJ+MzQYCP
	nZHyZx9TqE49+5yJs/EckOrQGSSiOP1mwNW29kPw6OKUR6x2GT3Xv095B9QDw1b1gakPVwj3TRo
	4LocOOpudqx9YAytormkY6KQe4Zd7Z8EwfASBaXqBRt3XMa7TldUsv3Sn4lqLmK4S9BjODpmC9N
	GrFVaJJ0Ct5f1GLdE5F6z74ynnNE/xCxkHmPB7CQ+PSeOEKE4is4t1FrOXNDfgwAitVqZsr82b1
	aDoukvoMKl10lt9cwmzMAUlZYpVb0tCf6VZqdt+AK2rvO3S/Nvhu7ymILb027aICkSndt/rkZTU
	5iwXwtw5gTNhObLGHrSMGMh4MHkcFpL5AWe+zxHkJid7suj44F569n1aXGNcXanLb8dThbW2LsI
	FZfeSRhiR0i71A5ReTRTKMVp1orKlIgN9Hc4JbBGvUjp+HG7Fb/Det/pbLkqdzj5T043KFnWSGn
	t7oo5+uPExtw/6Rg17moAZ4eG3poMyiPO+leLBFWGp6otpJ+Uxk3IA+UUgBgY9/Motb3h507teq
	fodO4cYAnUgeN6SdfuIgaPb4Necyt//GjozRwV6UQaw63MlDUZCdxEZZhCVrVH3Ck/ur5UbgPis
	eBA
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr12816683f8f.37.1798057891013;
        Wed, 23 Dec 2026 12:31:31 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:30 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Wed, 23 Dec 2026 21:29:54 +0100
Message-ID: <20261223203117.1652562-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

