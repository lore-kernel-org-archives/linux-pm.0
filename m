Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303333;
	b=HhRebKYnbvNSGcjkTX4+ZVPNToCDS6PIk/E6axuLIfaKb7f5VdceDRlzxXbTBaUH1b5k
	 VPD3aiERpOHhwrvxrYpI0vcybM2DwayAS/qkUNIO+oc/TY+e4bNQ/FVB2cWprRe1aJWMJ
	 ohJiYnzFydflt26yN1uzv/SFxbm9i5oz5PRRcg+Es1y65YysM7BJcqGtBftt+XRaqmxAU
	 yizfRfrWTTRft99HrjB3zEZanOacjq8uCJ6XLt+yKto65/z+7vb0Y6OBxFHjQnwCvneeD
	 7QjZHgrxw2Ygwx3lj0rbUaMrJiD2PxiLTuh2ZcW/W7Neub2cgu7trlaA1v6LEIqY94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
	b=e/+99DihaZbccWKOvc+lYeYfNhkgGpNDNUFrZlc07hpqgSRMXQpyjD36mPsHfAvyQBLx
	 AlNIEthxETJfacp8L8IzwmnjE4s2vil/8ucocsM6GZssgONZWxePV2KaC+/KJWsd/0wIa
	 R0YI3SL52JMVYWPjK2vGsJznj9+o1W2w6Nrhh+JPCunPAStOqbOpL1suuR9bNW28P3omN
	 uu7+6Dct1JeiK+4vUW/5ln7l4SiwsfN06gvCJQabHHg98maADGjF9xpnvSqF75vH3WjIz
	 xa2whWGbKNv6TWeDVlKp3ROOPb4iq3TNCGS+VesK/Dt64+jvVJ9eT5TtPisiF0bbz1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ6XpUc1;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF33606A32F
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ6XpUc1
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so23045976c88.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303333; x=1796908133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
        b=MJ6XpUc1tEbiEgGamguCtVNEGjLFC3yDx1r1/mNkgEG20JZmCAmriJDLevSs3ZGaXV
         0BKZaeAZlJOGWO29y0ILxcNCH4RMdemIkvo27k31kpBBtSLkJ8ZoOhRcm3ynPGh9VNa/
         44E9O2f+0JOr1i4a4huswZPt/Q/JivIQskLt+QHdYvo3N8oxmlsHiSNpjlerFyYkFrZp
         +wDuNnrvhCtbnmSlkmIYI/41w/utRACSde1vEyPp1PfEe/gIAnpuyKiuEKFqHgl5Qm8l
         gywxjeYOG5jO0P/c8Lt/YQhyuDJMWnt5xMUU9OXXUauuHGlTlCAlgSwDRNuriW1ROtFv
         mLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303333; x=1796908133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
        b=pglO8hPkfHSpCtyPgKgm5bAv/Usbg1H8tE6jZxlgyhoaLyCEZdelvXzqGuz01Evrta
         CuzGbm1PCGdRKGZpoRRChUaWHglibv11z0xfRFKjyksNqt4+CDnFDoJgGG55JM7cEFXb
         ltrS0+3BStpAnNync16tq7cQlL0Jfou7dQrvURLWS8QvMRMPxQMYkl/lKIdtD14i+LVP
         H/kkXrFP2myWNZ48aTd2Dh2cure6WBD9LZoJ2jU4NQmCqRx8zGFqZU6TZhgB/rtXctJO
         HIzpaXzfjj1ESx2sNnNEzzGE358Ouaqmz3CYrwzhRvo/FjbMlgL5DSIIBZuAQ2cYSd2v
         DbTw==
X-Forwarded-Encrypted: i=1; AL+hErFVE0RCi6QoB2A8L+PbZZ9OezJazM8Nz+EFHhh5PqIJY5/ZYYhihso/Nsv2bMUdui6BhDoIxHRYvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8T01HnSsPejFOsfgrRMxxG5nxMNyY5N5c4M1KKdL4oldIjssZo
	3FFhgvwGaU9qLl0QFUaqvQGtOs8Jjs9kNBVDuKbDAbCNuRNc7Y+jIW67
X-Gm-Gg: AZFdTZem3aYmAj8IHdWcY9lVQ4NK/P1iKeHMTcRhQN/YQ6PeBxPoSFdrxLNo9VgOUKt
	QfeRN6KuUTddUZrQi+AAOhX70jkMkprc7btmY3DL1lXGfavlj3+jI5Mue5FFY8mNsQ+IkgDhbcg
	RasESi8uY5LXzD10enDZ4koiJCTlC6o9SKGUXCTt4wImbZ+wbyxdqqjaBM5EBpSgqeLc25Uarho
	oNopmVtgGj8mCpIINFxPbXTNNkllgVErejuSWv0IffrxpCC1Sps7IfAB8MilzwOfEnFOHRUde25
	IjepdeygQjWbe2HIv9Knpmkm5SgJBxooDHMI3Pbv77AY3FMRSiiGsUc4eMalWp5Pwag4/U3IfAF
	lApusogmhmCcpEjosLQnEeXWoaV9dNPD4ynPYugivhby+cFO9UMjv+v8uKNYee8dNELf1eywtpi
	2t8X7Z488V9bzdcfUQi7t9MthVTw0A9Y3mf4/S7zqOcdq4/fpmcCCPyveE4EPDQEl/HImU5mJ60
	pBo5+Fx8fNWYUHz3hzxEpyGReC7EoUqyQpte/fz2lm+VahrVkfeL73XIVVvrwHqsPWQ9ks62FkW
	T1hrTdlJTukQufiHyP/LScrMhquaGcxnZjY=
X-Received: by 2002:a05:701a:ccc8:20b0:1b5:b713:73c6 with SMTP id a92af1059eb24-1b5b7137472mr10270008c88.17.1796303332494;
        Thu, 03 Dec 2026 05:08:52 -0800 (PST)
Received: from fedora ([2409:40e3:504b:902a:9687:c84e:8a5:c3d1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm122052333c88.6.2026.12.03.05.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:08:52 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Subject: [PATCH] cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost
Date: Thu,  3 Dec 2026 18:37:58 +0530
Message-ID: <20261203130758.38506-2-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request") moved
the boost QoS update into policy_set_boost() after calling ->set_boost().

Because amd_pstate_set_boost() still calls refresh_frequency_limits(),
it evaluates policy limits before policy->boost_freq_req is updated.
Drop the redundant call, matching cppc_cpufreq_set_boost().

Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
---
 drivers/cpufreq/amd-pstate.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 69bfeb923a53..03444a81855e 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -899,17 +899,13 @@ static int amd_pstate_cpu_boost_update(struct cpufreq_policy *policy, bool on)
 static int amd_pstate_set_boost(struct cpufreq_policy *policy, int state)
 {
 	struct amd_cpudata *cpudata = policy->driver_data;
-	int ret;
 
 	if (!cpudata->boost_supported) {
 		pr_err("Boost mode is not supported by this processor or SBIOS\n");
 		return -EOPNOTSUPP;
 	}
 
-	ret = amd_pstate_cpu_boost_update(policy, state);
-	refresh_frequency_limits(policy);
-
-	return ret;
+	return amd_pstate_cpu_boost_update(policy, state);
 }
 
 static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
-- 
2.56.1

