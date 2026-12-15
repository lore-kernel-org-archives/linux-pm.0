Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374562;
	b=GtZGYsC7SCcf4FhnTfFkbLydTofJ5uNBi6DSZMxnvD1ykAKWHyplzOdRv8Qhu6Rr5xmK
	 Lw0kFRbdCOBg6O/9Qw39nC2SAxD6y0iSWtdCA3gHijYflUWrseV3/O+FdIHlWk7Z12BPm
	 21jtGqjtHOVXo8V8uImoM4/CVpELbgnQhOtiJm7Yg+NxjPChLxKxEHlJilRgsyUBvRezy
	 KP5t9dX7t1NdSi8rMexA4nFCKCk2YrY01Vc4+Ywnle0HsMb5MffWSfG0nqHoyB6qGpro3
	 B7RjupMCRpq04e3lJbPP3oyozjtVGS6TuoKzYxoZ40VlH0Z9j/DXU85FHWLe4hIc51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374562;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hHG09ytf0/aVOqKN8OMzCNgEiod6raaqnnbjvwQWMk4=;
	b=qTxHT9zHXU3E7Ki23hhPOQ2PLnoENKKp+0UNnoHDUi2+aDQc/awjEYzUFN4pBL2nqi6i
	 xeuFtPqhTV2etYzGXY/einVteoUNZdaucCVs1mbOm5IXMdlid5imqvjWXuVDp/GcOFE9b
	 0vYvhYQkcoVaSw1C+YZQqJC/cjrgYfPiSJrNLz0/f4rkUXvYxuzvYKIgEGYuNGCQsgxjZ
	 HXtga5Gx9QRKFm7sQpwWFNdN4Za+1B86AaskTMU4SFKXAqGIOTVPvBiKnO5uuYpdnWM08
	 +KoWQkVzlshQDit9UbVRHXxmgZViOWRZjoAkaO5TN0/LjLH2qczSwMOs7c9DyDh85jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC23606A329
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC23606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso977265f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374560; x=1797979360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHG09ytf0/aVOqKN8OMzCNgEiod6raaqnnbjvwQWMk4=;
        b=Y8iDfrJAQ18p8zShGjQeQLgbgmRH3W8xJgOpGe/T6mCsRtgcrhx676zu5FujZzDQeN
         rjns18h3ncmHYE595YmYRAHZ/o7A2uFZaD6bQfzAMqpuS5aq63BVHkfPxTcg2890sA63
         HO3xx2IgK3UXvCEAHxxJiWzl1xUBUnzWEA924OWRBNIQTzMJtcXHEzx24DOHqnJAo3QK
         eTnT+aZ0YOBnDhzbmf/VRvJ/oneVTeP1l+pU/wmX3woAHtv7e2vN3FT7ivgvpBNTR7RR
         alk0HtH0FdsnUcFz2+DYUwfLG//q+Gi0ko9n2wLwppZHUr7VbIImHymYt4HA4mRnZ20d
         zAIw==
X-Forwarded-Encrypted: i=1; AL+hErFFCrLloeCEIlB0Lqt9G/vhdDDg+SGHgoH5yo+G8GTeBGFRIroWg18coo71e5Zlf3rJzFqaBn4phA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVzFfCU79osYS62pgFUhpO3IJPvFPHa2u0148Jv90KHb7O7pIh
	GRQWqHVWeVjuSIuopTiNZHq+DMH6lDdmw1WM6cdKRDi5+vF5JXr3I3Ej
X-Gm-Gg: AZFdTZchPWCcmoipGdozzOjcOpakP6TOGBa4RacK0E+qU0vufu+r5jRiQ5snkYgr2Bg
	QhMbcI9ObuUrMxGT2oGiz8ybnwvmJAlDJKDS8NWgc7dzaT62NJwYiPJku44cVxe3zA2Td2p2yu0
	y9IEp2MeNpvJ9VrAehb2mqT/aglT4zXsLaq4otC5/0ejo7c5ii/WLxCjCtjD/9N6BtX2Xt/7U0G
	lZjaCeSxVG+jniy4/BZE7qc8cHdmdEd79BvR4/i8YjbojwuFTP9tjRIUiS1YR3xafKdoLT+vDHa
	Angu/KBcx6VJ3SJd43nGNaKrpEOzU0OQGR5WeLfWsYvBx2EXDrkDrjW3v3zaOMM/O8+Qfo1sqaf
	9w823NlL0LkETg/ATV0bt90896KGF2nRa6XVwEW/nRCXis8ek+LbDn73meymPjZw4A+aL2AzRYH
	CpJ+z32S4pL7ZYQb+0zsP0fpMfMXrKRlJnqgKURYjCfPtTji5qyWPEgXVHaL7fQgrQgq788sPiY
	VryGLYB6nVZPqndJNIYYb2R+c0sdtdhDz32qe5MMBENs/xhjTljybFcaqwTJmQc3CQkBXOPEAkK
	IoN8P/PkAXK7uNd5HN8WgA2ZbRRO94n68thlc5UjMGHT8NxmnZtVz+b7GQzmAcT+7RwSSwPvW2n
	TW15+EtFRP1akliac1huGn7zY
X-Received: by 2002:a05:6000:4914:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ea7ff10bb1mr468534f8f.35.1797374559982;
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/2] pmdomain: amlogic: t7: keep the eMMC and SDIO domains on
Date: Tue, 15 Dec 2026 22:42:33 +0000
Message-ID: <20261215224233.292859-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224233.292859-1-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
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

System suspend switches off the power domains of the eMMC, SD and SDIO
controllers. When the firmware switches the eMMC domain on again at
resume, the controller does not answer on the bus: the first register
read never completes and the whole system stops. The vendor kernel
keeps these three domains always on.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 06603a72af1e..8fd07f63a9e5 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -353,9 +353,9 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_MIPI_ISP,	0),
 	TOP_PD(T7_GDC,		0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DEWARP,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_SDIO_A,	0),
-	SEC_PD(T7_SDIO_B,	0),
-	SEC_PD(T7_EMMC,		0),
+	SEC_PD(T7_SDIO_A,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_SDIO_B,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_EMMC,		GENPD_FLAG_ALWAYS_ON),
 	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
-- 
2.56.1

