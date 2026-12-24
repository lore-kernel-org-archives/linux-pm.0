Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130771;
	b=zg1yBZwdOaMiidwGCUmL3urfC1QBDU/deZ0FSfdldzkbTnXfWe9mBoMvPrFFO7fm35z9
	 +2WIaMy5R/eppgHJbO0L0+qIpug6yStMqkMMHVN0xs24eVXTQlKadIitgqVKcKX8pWxug
	 kIhe+6O2ofuhVN0daoxRwl0YXnLWJF/OQG0yDkb3iAA2x+T7O/rIZh7J9LQQF66kirRlF
	 KIwaGzEn/gEPvESM6lGR5HVLlwLhjsqbN4G63tMNtF6oHoTK/TZhvmloGobm27sySeLwh
	 al/t1ICTrwpR9vao67UCIV/SR9Ik1INBugBJxG4SljPCfWgSaeZtp/xikZzAdca0RhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
	b=WQ9RSSmSMdJ6n3t756NXOzGBM1z5qqJFt4CJ4D/1eTeQY0OaccU2rOnc2rHA+Zc4UPh+
	 yPbkfa8EFO/oKT55NMStUjubWSsMzDpT6gUvTtyHVMGRkck1q9NsQMwOEJQcqRVqwKFzv
	 RhzGoWmNG17otiLDcAXDmvIFAdb148Gz3/tjNRmhGnkLO3tqSpR/TKiY8VoWwVEw9bmZP
	 uvJ+vqktMVzeIZ3tgcJe4DtCreSHBnkOElvrxOsSeVAZR27oa9tPIPKScUBf6fc8SAF/S
	 dunRQlPtHd7ho0FGcpjcn72zY5Zgt1Wg94kaBIFfOI7VRAgI6Fo9m7YtqJb03jClEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB36606A338
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB36606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso27865735e9.0
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130769; x=1798735569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=0fB1KT7jV12zNg2aIX/8ydV+s6EEPqicy/vKYoFiWGvcY6iP/GsFhoOymP0DuAp8jw
         BOxgktSC+T/ZPgFqDLPbsKl755Z3E+2dR3iNSUAxBsCeVBmqzeNODooX2pexHUdgUcep
         fI/Kz3Wr8HtK9aElFP7i79OxbaCkU+7IojT/bhGj6qAzDCPzijwLaINxOzUNVam2eO/V
         7BVu60rebWrTHclmy/PUdJXH1mLwuJP6WjwIGaEvuHZx1bWrJ4xebz6QoixS76BHcerj
         Svu09cuN9kwNh/QuoVVa4I2LfmFK+h0kfgB54Xj/aMJtdcDiZez8M2ld1GJqUB8Zq4BK
         NPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130769; x=1798735569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=T63YvU19/McKGl8QDSYSI+J8BZ50ZxB97OmFYpFjaad4AvmVkTbdyDqLE8dIZvbv/6
         VV2yZ36gdDFwBc94RTE2HiIgKydom80dC9DRfxM1bdzm2eeeKiXU4TaGnZ7gjcCKb9O6
         3d/WzVBvOQP6ynV8b2i7scU3pHK1HbyoCJkbppHtAvNMLoQI+As85pq7YTORk8tTdKPb
         QnMUTADpI1exQggrXK2nMEsPZe14jqpHbj5PxQ5qvdWqywhkbnn6L5c1evqli90dM7ZV
         94LZu78rlcmnaqy1k+CW+FqFUJh3uWoAHD5SIHEbSqiAtWHaaERUuVw56qEEFp29Hd98
         XM8Q==
X-Forwarded-Encrypted: i=1; AL+hErFc5Ekfb4H7Tb6vCrk6RDP74K3as93dSbUqWIChkUFe6HwiIooUsGqtk7DSGWCzw7c6ok+HIMMpIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6GMm5p+zWUbH916Th4/02TUPKFmfu5Lo327rnCFeQay5W0eVF
	IxQrqMRQFiqi7SrvKi4DFdeS4ulOGpTto5YaHqa1kbe7bcOQkocvIrKu
X-Gm-Gg: AZFdTZdCIj64uwM3ihDRp33V3oqNqwHQipNdSxhJd1xj/gT/gfig5asoKHytvvfjjOn
	8ya9nPJy3tk5jubraerVb16yMHKHVE2np5QbDTkPu3moD0MHkv48tOFd6wdiQul6JrgT4xgILDv
	chXwIaFXcGdWDgPoX6T86r1mSkK9G9okyWBXLJacUgRCibDYCFz3cSccGxPetA8bw2PWQoubRNd
	x+BuedibCZKRMSsB87o4MpfxLYMgvZSKkxEt/oIILuBYiHTC1+upW/U7EjU7S4wn+txNnk5xnFw
	dOhLHbMYyytcZvTZec5OTjLZyMu5AkWSYQzgpf/w7bP1p/Ca+ILpY7xJ8MjtVTo1P82+8hxrHdf
	t6M18CSnoyATZux9cM4yu7KjXuEmtIYicMwPDG93enLz/QtSq8lN93gHC4P7QpF5rqfJzbbgF6O
	ii/hb2abtPbZabvLi/Ro6nCP7dwhToRBIqweTNov6rpW3BfLfTzpOavpyRNgVI9v8jsm51iDnVf
	9hh52//wQRsnYY9pjlSD3dN+mMxGEKvmds5msUO6R+hhoNpeouCnKexfmjdgTaQWzLzh+0JKXJJ
	oOgFDzmJcJ2+7wl5PBSbFOJ4LqUfnVg9Y+Q+/pgc89nXpT5kRNPXGSktFDup+jMb8J4rOjlSB9u
	x42nLuFQAMXBp/LSn4rl02MC4SK8kJtfiW+NsG74dtPa78Ddrs2IaUIwC/sMxQRqEzo954ipaF3
	fMLxEY1hqp0hTsqsJJk2EDU+BRAzyuRKyyBs71veJGLsDbX+mJaacWRHg6FrFFVlhWXiRy4bQH3
	9CP
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr165155055e9.13.1798130769164;
        Thu, 24 Dec 2026 08:46:09 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Thu, 24 Dec 2026 17:44:34 +0100
Message-ID: <20261224164554.970498-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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
Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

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
2.56.1

