Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540147;
	b=JNbupTsar/JaU2uuMrfwyZHH1fO5ziYfcGM5vpuOp2186/pYJOjNMIhdGQO48P2dIC9b
	 CM/6WDQEvsiaII1CvjqVE3QsmQ+kWUS3/tkgky4dhzPqpJeU0svnF2tLFkqDvu1w2QN/M
	 Y6EtnJaRHkFkN5n6DWv+9vGlvL5oiw/OYdIpwYJroOPGRMBanfR3dzn36umLW5GPIAShO
	 N/HGOPLczqJECPqzoyqc9izqgWvPwguIOJvhzwpwMsdu7iLpqyXecb6QdTfNF2T/Q7FLP
	 Kg+uSN2WmILh6t1W1PXH3puJ1X2ipzHyfWsSWSyP2upw7G51ubaD+GF9+ghHDLp2Krw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
	b=2cZl/Tc1xkFqkHcUZr0xRqjuMj+JcXMmoI5wyo2QGl/gbimg6tMYTxQQiyqjCZN5xtFh
	 AySLSvzVd3aDGKhF6nn91g+0a92rmR3JEjVutkr5AiHJA32Bp8lMHvhnEPpO0P1vkuouC
	 YPYkjpycGkVQZvD9OhUncAnwFe4+Im+i7k/K7s6ZvH3gwh77JdyjiU5SpjnXEkZNvUtEk
	 HGPw9CmslyZJBQVHXKSuS0Gs1pGZ3kPe7Yvo9VCSvf1oWjMjjAY4jFxVuZd+frh7gJvqX
	 H5Zy7VCjdGqWix4Jw2SFW7JmK8+AyAGY3xpb6Ysge7HE1EKjwCkuokHaZa8Dp5vK0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495CC606A684
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c93485068so101959185a.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540146; x=1798144946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=IO2lLCXFabn7h8JkAugcNeXExDLg9IUlbohCVTQZwU46zzpj2rVc6z50hcVwX8mzsL
         28rcOamvhwi5BU3yG27oaR98lbpVNSpvGJDQ+Z7pYNvRu+1dXRbw6DpeIGsT8Nxz11JD
         62yUUMOd07JhEIQpFbhxho3BlIXsWIfXr6cheqt9YTq+4IMdYIQ6eaTeoBC6WrDAzPTy
         G1MLUW1SYE/kXt+uXIV9NYcbbFXEyZoGVTHUbq/pzE2TIvNQdmCRv7ke5HPv8Czzfzhi
         Q9bieZcerH3uavgTTzdz+Ujg++/1EgjOcf6sBB5QPfbsVFXsk2VbkK0XrWh4/rIvPiG0
         Vz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540146; x=1798144946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=l3SWDcrsvl1EN7bEuhVsO/FPUeFZBrWKNhaha5+PEu5QGjCCsH9rZJvrDrD9DWHF9+
         +aUf2pEL3A6pJm6KZ+bsp6njknonsNGHwd5NzHslmK6vO1osnP/5R31oO9DUNophw3Se
         4PlR8Ikw5tyXRV68Hvg/YH5EgeA6jI7jLW9002uYkZIEsSq0D9NZ+8avCFHlEtpuC8XB
         LKgF0eLLbC6wtU2Bv3rfL3WvKLSsQwGLP0BdwYc5aZ8ENuOKh4M0k6KCjwlUMQc7SiG5
         5XE2b3aKD5yRO1Cx1VVoeOnbCGqwpgMoQ95j8d6MT0nwRV0u1a66pV+pmNc0FCDnWs3k
         T6fA==
X-Forwarded-Encrypted: i=1; AL+hErH5UF/8/VAgy05ROKIB/jj8Kc1A/tlWteyLQFIclOYAJ3v4DpuFcPzO65fIvB4klXAx7TlRjEnVLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEir72tBcFXDI3cDbb0vcs9zIBVgxpdVE5pcj96byrWQX+/irMI
	09wFoq48uVry7dPPWAvIfy6fytdZTBkwNkG2sHyydGZBIEQWgG4cQJrG
X-Gm-Gg: AZFdTZf1zGFgAo3ML00DMDAD8jEdWQp+quoHASlYt1XD4WptrT+K+Lw04Js6oRFwJqJ
	d+Yej7JKx0sVH6C4jzCMSCSUtlDVqmE/8SkibjCzNLnnlP+2TwR13ecgNQOJc8XNJxuye5M1Evc
	ZST47Dyo7UHNJQPgakQVqocM318rLRzdHaNG4X3LrsFPciLaT8J4k6u75oi0TBs3HOrnipPsGD5
	m/L3fPpK7d30ZWMb4oP77Ep/0NpmxGUgHTyuxRvtGyxNbZNHj+QBpryER1eC0qHUdrzIspZ2fTm
	C9pmlWdv+VykeqvNFAAvxxLtz1clkkFmXxgxgHQxMcSwJNpPJ+OtGLbk9D9Ifqd3nMHWS928+ig
	pbMyR+6kt18Tbeg4J3H8pqUuWRz5lPkYgmDfGqsClCJVa9q3DfK7UiZYSdvPcA2NtkPpGDrCDEt
	5xuK93hMpCHrDDzehAJyhqshEMZ9XNl/NyYtPQsyX9Fh+kRnOomV2kPEZLIeh16pKLxCShEnY74
	vOc4nWl/tmECOOljzp7XJHirntQKSVj8zdUE7FAq8IKX5Ytu2GGmPCPvWGWZh20hYQr0y1eXmOV
	K1A1dknCWMijAmPcaCTHhNG6P634IUzDENHtLNOOfpXeViPxM/x7RatD8MxJlFtCPysuTp7hQ73
	MO3Fkie+iK3EBQdcFuytg3mIg1y6zEUscZT/5OBGJLqg+ec6rFXe7N6Cx3NC7O4nI/hbEP5qYDQ
	SKvpt+qoJyo/vPwzKNEqSB9c8h9YX5xlGPkFbHpBjkKPP0BdkxK9ANSRaKcX6lzOKgQb/uoklpE
	EsAQfVHw4/gNr4v3lBtge4Nh5mKFNuIAGVpY+cBMufCTz551IsW94JDoItnIDkqL7jUvJQRnbkP
	XTTuPeWmIBw=
X-Received: by 2002:a05:620a:6589:b0:94b:8a9:7aba with SMTP id af79cd13be357-94f1162180cmr367279185a.33.1797540146191;
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:22 -0500
Message-ID: <20261217204223.54227-2-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

Drivers that register several PM domains have to call pm_genpd_remove() on
each of them when probe fails, and again on unbind. Add a resource-managed
variant of pm_genpd_init() to take care of both.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 467d6e6e3..5a0d168f8 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2660,6 +2660,37 @@ int pm_genpd_remove(struct generic_pm_domain *genpd)
 }
 EXPORT_SYMBOL_GPL(pm_genpd_remove);
 
+static void devm_pm_genpd_remove(void *genpd)
+{
+	pm_genpd_remove(genpd);
+}
+
+/**
+ * devm_pm_genpd_init - Resource-managed pm_genpd_init()
+ * @dev: Device that owns the PM domain.
+ * @genpd: PM domain object to initialize.
+ * @gov: PM domain governor to associate with the domain (may be NULL).
+ * @is_off: Initial value of the domain's power_is_off field.
+ *
+ * The PM domain is removed with pm_genpd_remove() when @dev is unbound from
+ * its driver. By then the associated provider must have been removed, and the
+ * PM domain must have no subdomains and no devices attached.
+ *
+ * Returns 0 on successful initialization, else a negative error code.
+ */
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off)
+{
+	int ret;
+
+	ret = pm_genpd_init(genpd, gov, is_off);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, devm_pm_genpd_remove, genpd);
+}
+EXPORT_SYMBOL_GPL(devm_pm_genpd_init);
+
 #ifdef CONFIG_PM_GENERIC_DOMAINS_OF
 
 /*
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 0f2a9bf48..8e9f065b1 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -326,6 +326,8 @@ int pm_genpd_remove_subdomain(struct generic_pm_domain *genpd,
 int pm_genpd_init(struct generic_pm_domain *genpd,
 		  struct dev_power_governor *gov, bool is_off);
 int pm_genpd_remove(struct generic_pm_domain *genpd);
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off);
 void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 			   unsigned int state_idx);
 struct device *dev_to_genpd_dev(struct device *dev);
@@ -379,6 +381,13 @@ static inline int pm_genpd_remove(struct generic_pm_domain *genpd)
 {
 	return -EOPNOTSUPP;
 }
+static inline int devm_pm_genpd_init(struct device *dev,
+				     struct generic_pm_domain *genpd,
+				     struct dev_power_governor *gov,
+				     bool is_off)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 					 unsigned int state_idx)
-- 
2.56.0

