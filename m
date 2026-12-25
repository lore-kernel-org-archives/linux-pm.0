Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202167;
	b=Dch+ioXQmHyN8tglbCa/5H/gvveBsMfQSLp4CYaDiadMzlKwyOSMf122UTjcQQcK/m9r
	 bqYsoz152e6XfYqg9SWGR3V6H2R2N/1kq1MqXMtyUDaA4muk3HlOMvLthsSknEpedD6h6
	 xGFidBk2xuDaZzvgp9WIEAk6JEPXyLj1YqtaLDkd+7eOSVmDx38Bds5nM0qCU57eBs0SH
	 6lw+av3arOsNRpldt0WwzD/v0AuLf66oIc/W22y40JSGMycTti3tdvruEb2vUp2i2T4WT
	 WS69JlN8ez7iBRTKaPbXzPhLgr7Doa21XtkXpx2FDK+K+EPwLgjL+vp8dDKYnhuVSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
	b=Z1haJySJ7ZKbZL2F4GTBW5sbBk4KNLw/kKnuzZP6R88DsP/Kr+cm8eVb26WOYZ80RDdA
	 8Ww6LnoPd58vZD3/2zL7/4RdOzFvG6WNzQAbuhpoaTVx/EbpL2zi+7F9HurTz7x0ZsA7E
	 /OIvfQ+v7mNUsTGIr7rpd7wbzWpT+LiiPWKdwTyoaTDqGS+VgxtMv9D6XMXVwjl9w+Xwm
	 jj5ekRL9GYx1DmWnM0rv7rhqXA+xVZx1TLSXzVk/gYbMBMSTsMMQE1zB/pXnZKUJPofZZ
	 AtVNHbccIoeMENY2Z6atUjvY/bI98Xq8CBwJCdvaCqwTexjn7h5NIIeROaUU8rR1+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BA1606A31F
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 12:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f79ad9e321so17446215ad.1
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 04:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798202166; x=1798806966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=zlkZ04OO/uzvvYwklDYSmZmbRQkBFXqvtrd/HtV9c15fHd4LSXXcgpAHSjA4V21rtn
         9IIERG5HAwQjjkYvdWuftSyr+mgWI4kEnNrw4FJhvrpUQhvSiohWU34ohI8CJ5hFxPTW
         wJ4ay0GQqkv9shRt+0ROM1ofPCkkoqjbYHFJVE4aoOsC0q0nZZbAbHs4H30dFrbAm8b2
         fyJMCnU1PzLS3IITkwOGUeaoDiINu9K1feGXsAn7eC2VALGbV1v8C9gWAV5nYR8flj6+
         lkKETeBeDTEmfQh8bbxmhhn9l11pjiVel8SpKta3N3IJ/j23om+No0ztF+zp8ALLVfOc
         sWzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798202166; x=1798806966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=waTDBZzI5qv6tvGv9+D+aFQMQJkHDC+Xh6y6s9qrVPgUAQIMULjPFKPqKgCgIvCL/m
         MNOndmw3MFl2br5sdBsVWqpytLnA3Punq+VL/quNC42yPJe3VakXPTPZUJuLv8tXNdcQ
         OBSmrxy9jiF+30cByWa5ZI4F8Y9LwZL/4ghPdiYcVkJKb8LSTMqllYoRVCc1ToH3ADBz
         d7l3WdThPw4LOhUgwV+F8jhOLeYF+LIZHG+JBVp7ZezwY6FDMD9kf76i0XGJdDUIaGkJ
         0A8K2KR7YvIeAsquspjbEYUJD1xyqw2WvDt+COsDP1ZTpJN4Ui3lQ9AFTtU25LVOQZu1
         qEBQ==
X-Forwarded-Encrypted: i=1; AL+hErH3KkwBbxy9qQleHFNkKOOJX2X2P4OgjbjAWFsIDeRmdcnhJhhY+Mc/rTb67d/QZPCEpI28D2CiyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnOtBH7140kwIFXc5kPFrARuFAEjjaUJfeVgvYtnEBGo52fBfT
	F7IBLpk+zYEub53BTUupbApjV9kfadP33C5sQwLF0XKXOat4++CJozSc3z5JgF88
X-Gm-Gg: AZFdTZdB0k5B1fOi6FfkqzYzQv9K/L9DlYVa1vvgTca+fZ6Gy30UQw8KtJiDrgsMXrZ
	orOGTBQX0RAuSNruMGM9LZOTWdPZALgpm2Srh20xcCTdjaAreBO4IW0KjScfPGs2UN3OxtvmRCx
	UcvAaQZsbuT+c14akja3zQOd5vmfrz9g8RHoKWsIjopZ6OvL1NuI8mamZJZ8OEM2m4buXU7dSyG
	TTCQ821B1UPgSpZ4KZ8+I6s87VZrhms61RNigiR9P1wHu3hWrFSvK7VloZhrrfGcaQdzW7QT4uY
	CrLL2haPwINHP0cujuVzdDMXx9imCEfX7AlncCpuH0T8h1RmWeJAYhmAzxoyXvXXkIQ72QaFbG1
	TpCzk2He9V0i4vTufl/cAQHAXqU3GwKy6Ld5L0EMaT9hZW0tmosfTi8bnqjvw0ZIyIeBrthj0vk
	Y4qgDKLHaeIxtHgisjPa9OTVvW1YyBjUlHIWL6Rp8jeTEJRi0p5AP0SLnbSiwjn7jM5yoVTJpwO
	8XQqiJpqnNiAW1JCtV/Tb8q0Gaujk/quBGnE9oXaQx4Qamyp/GbhqJ81lXaU73vnSfKn3OQ5eKo
	+K5wxgziPYgTXaMmXG24uvZE7L8RzUzjBa66hInQXsfohQ==
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr6228657a91.15.1798202165588;
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4650b67c3sm2192095a12.3.2026.12.25.04.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
Date: Fri, 25 Dec 2026 19:35:58 +0700
Message-Id: <20261225123558.944660-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

bpmp_mrq_thermal() schedules tz_device_update_work for each thermal
zone. tegra_bpmp_thermal_remove() frees the BPMP MRQ handler, but does
not cancel pending work items before devm unregisters the thermal zones
and frees the zone structures.

Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().

Fixes: 7afebede62be ("thermal: Add Tegra BPMP thermal sensor driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/tegra/tegra-bpmp-thermal.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/thermal/tegra/tegra-bpmp-thermal.c b/drivers/thermal/tegra/tegra-bpmp-thermal.c
index 5ac1f63e163e..7893c0d059b6 100644
--- a/drivers/thermal/tegra/tegra-bpmp-thermal.c
+++ b/drivers/thermal/tegra/tegra-bpmp-thermal.c
@@ -303,8 +303,12 @@ static int tegra_bpmp_thermal_probe(struct platform_device *pdev)
 static void tegra_bpmp_thermal_remove(struct platform_device *pdev)
 {
 	struct tegra_bpmp_thermal *tegra = platform_get_drvdata(pdev);
+	unsigned int i;
 
 	tegra_bpmp_free_mrq(tegra->bpmp, MRQ_THERMAL, tegra);
+
+	for (i = 0; i < tegra->num_zones; i++)
+		cancel_work_sync(&tegra->zones[i]->tz_device_update_work);
 }
 
 static const struct of_device_id tegra_bpmp_thermal_of_match[] = {
-- 
2.25.1

