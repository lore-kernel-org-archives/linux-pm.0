Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363308;
	b=oF9xZQq5AUiEa/qji5SqrJeUGXqB4aHLTnJ5WRPGnQL7vhqXGR4fgwZWDWuLMphiUcuV
	 VvEWHwUUBodbbuteh2AuH3sg7DZdevOiZJnBF8RI2FgD9PTWH8bXeVbfxf2xQ5V7e8Wnw
	 DFnxsZZ5cwUhEtdEzIQYWQTXUVdPYzhJA7V7nl9sSlzGUk7Fd2SY0MK89Oeu3ke4DPwaf
	 WVw9D9JJWVSk442hQueIH/uJcL8/cQdzoauoKI/4U7YVCbE1BDq4xj6Lud1/hNUDiPPJf
	 GqsFWwxShppfmj5o8YJXIFGaUmPmJvuTkQKvcwXymDD6C64lqUA3lZssgWZ2xfri4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
	b=F/gW2X6ou0RSDqBSruFjS4n5tIo+K332lLvKVmgc7Al9II3NGgvL2XY+istEPksx0Rz5
	 aBQpQtTfMJO3aFe+9HRs3jK5mtnSr1U2UEu54lVz602bkzdUbYBTa8niwQH1bI5vLplSN
	 81RKpRvyLy3nhxaV4YPhQEw48YsRVsYBbl5QLbdPJCgpzAkSPlD8QxAZEDCFNO80GV+1u
	 KIZlpeEYVkBzXqzLYs0zXjhWraxoli2+yV78nvev3XzkxDFEWilhBND4hxawPIo0xNw4I
	 NveiiD08wvF43J2/wMAZt6JelDvkeWS64e2yFjLC2x581D/eXTvSpWaFuNb1x7bRHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ebmrgb1z;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71669606A337
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71669606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ebmrgb1z
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8969055ad.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 11:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363308; x=1797968108; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=Ebmrgb1zin3STRhL0J6ZXBwDaiSrtNS1PsPLYDzVggRg5RULMZIzfImOzhIK/MaoeO
         yFGAW10QEQMDr0ZiPNcqnSetDoaUPwr8I6m0fm0mGvtH6bvlPRKrh+EMK6z/k4+BW64b
         tIj2JKNScXjva8jCGG/ti4JCwW2cXeereJj2TOHF5OCbYqnmxHllegRsl9EUTWtYB1fA
         xxI30enQDiMET9etYb8huxFJBrSWAQDaMJlFMo41TOhYraCGFOs+nPYNvSaEBskljERI
         AAPvocM5OFn7t/pInj6x47WUrJMmxBLyENNXQw0qOXsKYOZO4Xx4h1+ok46cI0erqjc+
         MzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363308; x=1797968108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=BGUFfjl7ZRoNvz0k0Rq8bkSTWn5f0e5BQtQiLxa89PTOs/9WWQjY1Z2FGfsIVAL7lc
         8+VBVyD2g+N0Zba4CdLSHttTbjKeeZVQoVduGmoNbOWX+7M9kGvUHrs8uMhD7CxVbqa6
         PHMvhtwvIslY3c+sxmxS7H6atr4wbOwoXVvEQQyL8ptUrf6hmmuNeCyb1ec5nCGaHw1R
         6TARZdC1VtTbbcIEWyllXEr+mZRxsM/iqlx+JLf2nXpKHhqQkiKsTHZLCL8E5IzUvd3/
         zFvRA7WJKQqP7FsXiq9vVSAvRdVMAVytu/TIQ5Im+FBe6+FTbBvhEDEd/yXp5RFb5j6N
         Th7w==
X-Forwarded-Encrypted: i=1; AL+hErF7XV8Rz2buxzFx0sJouNih3nhNJkx/VUilBtRQsA8JthlQ2V6MBrin7GSKpzWvlGKJw68+VsnNhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZS9fWwlAWXALRD4VtJXmxRVdi67YPx9yFKPtYBH6CiI76lmm7
	5E/MKNVyOj837MLPmk9MdYo07FLx8samAxPXQHeDIU/LOXEX2Es69fQkDv0eoBF/0NM=
X-Gm-Gg: AZFdTZc/+Ukbd5+XBtW48Z4uFOMZxVU67vELOd09AHPLVzM4cJLm8r/q89PU1LIZntO
	HEwI+0wF/xDQg932/OCKAaXPco2fOpYjHOBHkvsD/2IB5eG1dqR92RQAdNpZVjgjlDaMPbVUAjB
	IZZRp6xLopCrmvg85rmzFBoWgj+6TkXg9H9VSjTPzVAR/idXzDlgTh23M1sInjpuikdR/jTuFj9
	1KaFfrrFr+6zEg2oMXzz6i8EZf15uYAutY6UwuYjehX1ho5NjB4PyfTgi+xRWbu0d0CpbL+Pp5m
	FTvfxsZhM/gI5PYeNRkiua4l/dDc70szj8+KdEg9k7W8ey4hPF2dvVPRd8bl+dowbJ1I+Sq4Y9z
	ZD/xfs1TcL80FsikKUDanWAs/jTLmH/KAcT4G3GO7TLJzYccDYcpslDo+DQyi59DmmFOYP8fd6g
	ftmCyoQRCgOdtAdIbtelndblkqqVQyjGYDy64R61JLf4xh070Hkci5ovEnJiIzZ7PwUy/ZBu60g
	qEAO29Wzq7yQ/RQGawoNg92+Mh/mYEsp5Qnz/Zi/AiA5eI5PCpaptlTSz5B72h45ZAnJuwgkXAo
	hfmwXFkyZmzFkUd0GEd5+jUSMF4uGF26Vu4a8BT5UlE91RK4LsMEIwD1couige9rNqwg
X-Received: by 2002:a17:903:3d10:b0:2ed:379:159f with SMTP id d9443c01a7336-2f52122e684mr135555ad.20.1797363307796;
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509b998d3sm27177435ad.41.2026.12.15.11.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:54 -0800
Subject: [PATCH 2/3] firmware: psci: Make psci_power_state_loses_context()
 available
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-topic-lpm-genpd-retention-v1-2-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1236; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=FvRCM22Ooc7xjKX7CcGcz+C1zoPNH1UR8B3Bt+nNZpo=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZpZrt9iJqi3eeuPUrc6zO3c09MKNxmWq/C0
 F4E0jtY4gGJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZYuUEACPfdEZc/W2QlaIdwm+PTuZ76fdW7qeQVmOEKvbP0wJxPIrgE+Qt5bUvI5mVkMuanoQua6
 nTlpTd2GQVR6K9svorKNfP4dHE+OsG1/NBVVstbI36+XtODPSmivOYOmg4/YjhPGqWrcun3Yh1+
 dEMqoCUYnZ772PP5KbjPydHakcgJmCxLwResggbUlJjhIkmncLXgeuyfq4ZaAF3VWmoeZaWfwpE
 AtWKQLj5oEx2MyP7bUUWUNrckkl8hFP5cOSrmSEcnoWJ2hbZAXAoLb5kCC04YQxXNa6m/UnWGHn
 yY6DXNVW3757rW2XPSh+94KDu+FchtW4BtSL+6CfUgzit8lIf9wbdMs+U2VVzMCX28GULGwcwzz
 A1HzUGlI/6dJYX90FOFvI8TGbw48Wcqqck8gI6tDm31RJL4x8gcZqwFq4H+XO81sJ4mmW6eIbqB
 JXpesl5QEzr+PCU8RVqV+xtTJxoBZboELkItAcmSMWGNhQsS87vvAumcJ6urIlj03C76tAM7jo4
 JuI6HcRsgJxAa4N/y6D+GA19QZqqK2JjK39+7cGNhtDccp4TShP43bfDneNHxczwf17EixzW53i
 rOF6klSzjR/qKmTDMyuGflyXW5yW663kYGqmKy9Z4lcJzVHKpcMroLfPQ5DPTcDVCj3Vlfg+Ytu
 3ZPPkGk531yCKYg==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

Let cpuidle-psci use it to tell genpd which CPU and domain idle states
keep their power.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/firmware/psci/psci.c | 2 +-
 include/linux/psci.h         | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/psci/psci.c b/drivers/firmware/psci/psci.c
index e73bae6cb23a..8dd6e328d1c2 100644
--- a/drivers/firmware/psci/psci.c
+++ b/drivers/firmware/psci/psci.c
@@ -91,7 +91,7 @@ bool psci_has_osi_support(void)
 	return psci_cpu_suspend_feature & PSCI_1_0_OS_INITIATED;
 }
 
-static inline bool psci_power_state_loses_context(u32 state)
+bool psci_power_state_loses_context(u32 state)
 {
 	const u32 mask = psci_has_ext_power_state() ?
 					PSCI_1_0_EXT_POWER_STATE_TYPE_MASK :
diff --git a/include/linux/psci.h b/include/linux/psci.h
index 4ca0060a3fc4..26779e016548 100644
--- a/include/linux/psci.h
+++ b/include/linux/psci.h
@@ -18,6 +18,7 @@ bool psci_tos_resident_on(int cpu);
 
 int psci_cpu_suspend_enter(u32 state);
 bool psci_power_state_is_valid(u32 state);
+bool psci_power_state_loses_context(u32 state);
 int psci_set_osi_mode(bool enable);
 bool psci_has_osi_support(void);
 

-- 
2.47.3

