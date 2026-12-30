Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=eHp46L+vyqHhHMINmbLydaJrn0DDZqY5rBe5m/m57M8NNXB0j/loqCBthhwQ/Vz3hoJR
	 t5gp6iT+5Fvvx8Jmox1p7i5CdGfB5gtRw2WWdI3z+2NZvfHFffQmZRmV4kB95xXUeONFU
	 OGcQ+8sWh9RMrglE+ZNzD56xOa83ZuPBlK+7rA5maXS+ASUQ+Vmg1D7jjSJPcJ6qYk7ch
	 hW54DSbd3WGqf1dy1xx2VZuTtMoexnWggngJL9YImuT0Cv91VmNM0ltDBOBr3qzyaXRjM
	 E7qNs7EER3K//cI15YtBhD2QJtadqcKDy+mehw/ANF+oKvPWrF5YYTnCKzFTuPm1TeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
	b=e2KzhlIGwRkTZzW5d2US+jufaATqYYinM0mN2I1sxb352SSHg25ray/osRcMDVxo8Vj7
	 8s1AHvu1LSgqiT165fr34olxHGW0p1vuCgq64QHVp7WIns/4MaSk9a3NjHYGNq0dc6EIe
	 TZIhkHX2uzF4GNFNGYJyPwDT9oFkzhoQXVdcYxKcaRi8W9hMSpjNga5FhXfdeQEKx1fNY
	 4YMfy3dd3lpblWIByAVaeEQbCXp7jM2K8jItoxqOT4WOGFJ2UDM92AnWAj+1g+2J8JKKG
	 vdL78sOeGQcHnHhIC9VL2jfXp+ShXXYuluw8KYPbeJ3kvEozBlUCvH04Fc/mHAthKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B807606A68E
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B807606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1171397766b.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=Y7cojcbaqVYqZYbHdWUm9RuFzmJZuyF61jYPHtZorglt9ao/NJdOCQPLg12lwIOsZq
         HFKiO7/DwLobVxC7kKPsLZJAaTy5gjcRXt8j2DjOZWKj/2Z8QKCNJRVR2rslBFRWwmMV
         To1Fbm0ap/zUSaXZOc80dGrQwXtyqgc474uhIb2aXkWSnF2m1T4iVcQEX93SAmITVCDp
         b1aWK6jj8+JnDVqseoh24yL/fny/GvASFkTOFsOulzJGZNvfsA+MoDMyd2QgW47fm8i+
         iEIb472oodvLJdjnGieqZBjRHPTamoy7I9Fov79uQYO+Tu46kf//37dGHvhnL9fHdL5B
         YEmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=IOnhpK3W+NIFYzguMXPT95SpR3sNqOW7cSKzRhxbT/IjmZ8iyrbX9vP6tjTnuupH7s
         KYZCSBNMgmGhBnH7AXnSlq7hP9z32KCUSaD3iZ8+fAaPKmiF9MrditFXC1EvmHYQJNHf
         xlKL6yD6Q4I2LCCqebW1qBCeEfhozAqHEPXRVenDyJX5GeUTFY+2xacKD/0zd28GDKaP
         tYwKAAy0UYnOiig/UPSD4ZT+BySlG2OCLC8xZsbx5nfVN8r9VUV9Kx/pF4iTuBHVhBvR
         jlhgWxAjKDslyi0rscZmns7iWZS66n1VP3saCEEMsE86RAnfx1lmYUwjfj9ylInsaUde
         MghA==
X-Forwarded-Encrypted: i=1; AL+hErGNXLsOKLhV7HJ2Lu1brsXzRYIoX57XNvg1pAIIYE7K/IRfTy0aalAx0RiRczBGKv9KQeAQvVh9lA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSdMM4twDC0HoKQ08Hd2UkZY5ZMWeI1zrmzzkQb8PidzQTl9gH
	dZF7dQ8tORYAa/RjFY4mEY03x7Vu6A0dHEyS9jNdJeKKIteohUnwQr4Rq6thQl86Pm0=
X-Gm-Gg: AZFdTZfVWaG61gxvpkDDdFGWTLbnKPf2X4qx0hoEW81lRHnfWjDpdj7QREK872GXWB5
	ZJBSnEhCZdxTkpSN2WdjOVV17DNfNKXjg7xBLgyMQvjlfOuAFJnraXfuhVErEunSzsvUfivWmfN
	W9Nbtvt/K7TecPb9ZN8tCiEg6+o3cn3mfoDFO85U47nEHPCrRE/8l8jAf6LAZ4R+TWsDd//JM7l
	aMde5vAED0EtbFtGFWuPa0aIYx12difte/QbkE4T2QauLqT4AhiB7lzpY1M7jWBfcbnPfPTCgeT
	fdZQBhj4sv84KToGDP7zPy2+FYcsAHuXnTip0mprG4tMiaf8jQWZmMsu5gDX0TThIL+qUqjLj5N
	b+fKrGU0fenKECik/phZIRorrHRDjAu0i+AtJKMqM3+D3x7LY1pc2HJgTO9lFdATMptZv6L+Gby
	4BB75ApMHMtwNDE4xFrRRU5AFNFI7/cnn6zKypS/NllxgmYs+kzleG+Cb0PbonwW4WZTVWmn3+/
	Qu/krj1QXSw1kM1krdx5x2fdvmbl5nNAPLXS0CjXY2XsDtTmUOViEftpRM5xJHmySFvu+oiGlbM
	XC2xFN0gDfz7wFDOJtESeyC1vGkOE/cTWP2KCzeB3XzDUEsMijVewFMhSWuMz0Y3MfTcpFqkazr
	dohUQkViDN8EcvL8QGE3WsYpCgizmKkCmGYUIQFs=
X-Received: by 2002:a17:906:dc92:b0:c5a:95b1:8380 with SMTP id a640c23a62f3a-c5a95b18a39mr34825366b.25.1798627568761;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:03 +0000
Subject: [PATCH v10 2/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-2-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..5716835f4864 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -29,6 +29,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	void __iomem *base;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -52,7 +53,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
 			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
+			dev_err(pd->dev, "Power domain %s %s failed\n",
+				domain->name, op);
 			return -ETIMEDOUT;
 		}
 		timeout--;
@@ -116,6 +118,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

