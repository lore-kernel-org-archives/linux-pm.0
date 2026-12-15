Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374560;
	b=RLNyM4+8hvpuVI4quOLVMYjFPfV7h5RnR86uBkX8Pj0bhYNSJ5QgDWk4nlM0Czg91864
	 itEQcP7mvSUdYWpePYl/cYg/eR8J8FEVSzHMAwF3Ckl9hF71jQftvKHDiBPRXtQ6ZkeGj
	 /jNGil+ZfCfasIPCitCuY1voJluumdDhLW2kLUty+P2e36IwBtzJTQm+uTgyjTxcLNPWA
	 d3wnNHoWbKQl/6MC9ap1EIwJGsYvf3glb60fiCFmBcXu9+PC5qgwNfIqC++ti6gBmC2TM
	 IQE0b0ZxTfcy3u6Xpr4ZXC1t8AC2q3AzUPNG2ckWY6Bv1flg0JK80gMhORwqtFV5hSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374560;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GTQH4LQSNR5L1IPafW1zmjvsgKxAR5iakANS/WFl9L4=;
	b=hV5oG6KEOfY2FYIn5GuWjIVeIbHNTPt5kwxpvm0X8p1uejDixfpYNb6WGP5+CmCpf0ar
	 Xw4nz+hnnq6AWv4TkxtARzHcgtEaeAUzZHXjPV0Q2acQJiTncX49PXgWXxUJQw29HaYBj
	 x+ZxHzvOUIVqg2URaTdriC+s3cHhVzSarKHHX5BalFGSa28Vuz676B9dVkuFs/TXwRkGE
	 g5HXQRKjxqp+tHyEvPGYfCRou6kpQfhOkqY8E+0jsqzNBKHB7yIYVvioWrEacq2QMGytd
	 5vRNR+DjHIDZ4E5tIJK45VMghk/VGLQxg25tqUiS/daD9Y9DDMQYZ8v1PIs5op0iyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B173606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B173606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12499295e9.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374558; x=1797979358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTQH4LQSNR5L1IPafW1zmjvsgKxAR5iakANS/WFl9L4=;
        b=eIzEhwr3tMrfDWUfJfn0ss6L1jeUoNgwSTUnhTR7e2odhqPQ7WIVAdHbAPuNSj+Uvn
         GkZLX6wLWI66+TezfNLh38iFCAWzG5IS2g/RE3G+P1bozFSF3NeMVHnZ678beGGWB1hD
         WHr6YpmtjJ2nmwWkW5cdcjODTcc1158d4mwJDxJhLIZbQp8plW4n/peI7m6I/lfzvbkn
         Jpav4yMdqpFNB6Yfo0ieq4ychN5DUOvC6dRTamUWGzVxnlEIM3psR79g2Kyt4fZgZzRe
         DSTbVWXxCemsa073k/kKvv+AB+t1eeSK7hAcsx45qKFau/qhI9JJUl13Un5PylgEu57w
         sjWA==
X-Forwarded-Encrypted: i=1; AL+hErFUGRG4wGegwumtkPnTmbP774jcTwpotdcGtMPB/ctpZR2eFYpbgVZP3KonBZspChNJIoLsvMBn1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6jPntx5gSpk2c4XUM8oXT45SYC/xUm8xV+fBrtoco+nGLitK5
	CKv64CXoA22EdxFoTu8ozK/queHuYUw3m+ZVRm6kHPsc/bJPzK+JcNvD
X-Gm-Gg: AZFdTZedGnrytYiQQVaBBSxGp/1Om06XKTgkI+317IlkTwB9pbznh+C9/Rcf4ZrzjLu
	UohOIga7uYiBv+FOWZdVzy6YQucNZYwM1VUJu0/qohQYA6pYxfrONj7ZFaBDITHxEzA0tXVOVtu
	FAclT32iFWKseDzUHxxVKHwZEguSguxMrhpgckkMRfDtXW2/3+DQhZ3B8skvSkXcqC/JoqwVxwT
	4FoUOOloFsrwi8iPMpNhHzj8+Vln5NSNls0+6nZEvijPM7hhWDST7atDUEKaL1OK4lbcEKtMVZH
	12pVrAkpE9riKj/L3tOR4Jwvhsuua7VuyZXbPVkGTzmVehGZrEIYl0WM6DbueaZsRo7Da0+55Hc
	QI43QxTRCjlylP9ed+N2JdiGkPrvJ9POqoZlRxkQ3U4CqT7KPH7PdTtwWHLl0e8IduKGgkAyRxn
	CLePBi5ggsrJWY7UgmKt1PnMlPOM76nUkWUeBOJh1rzUK/EmEBH3m7HmLSgTR5R8g0MOZCxmwpK
	kaMqEBmA30fuNBbyU2+upI3Z1fWTPvvtBLQXrb/UyTEoGszULlDh4yvr/j757S5YIUJq3Wm9EaT
	A6rf8yXqb6PjeX2nIVjQU+tM+MCw9GtcrO3oycCEJd+c/Mf8qQNLHLzBy/Un0czGnSrlCbVa6n6
	Xd6LfNHxYEwKs+p4IsyVurEkY
X-Received: by 2002:a05:600c:3f16:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bd936b2565mr7626425e9.13.1797374558534;
        Tue, 15 Dec 2026 14:42:38 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:37 -0800 (PST)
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
Subject: [PATCH 1/2] pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
Date: Tue, 15 Dec 2026 22:42:32 +0000
Message-ID: <20261215224233.292859-2-tanure@linux.com>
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

The four Mali shader core domains of the T7 have the NNA top domain
as parent, but the Amlogic vendor kernel puts them under the Mali top
domain. A user of a shader core domain would power up the NNA top
domain instead, and the Mali top domain could turn off under it.

No device tree node uses these domains yet: the Mali node only uses
the Mali top domain.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..06603a72af1e 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -356,10 +356,10 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_SDIO_A,	0),
 	SEC_PD(T7_SDIO_B,	0),
 	SEC_PD(T7_EMMC,		0),
-	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_NNA_TOP_ID),
+	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_MALI_TOP_ID),
 	SEC_PD(T7_MALI_TOP,	0),
 	TOP_PD(T7_NNA_CORE0,	0, PWRC_T7_NNA_TOP_ID),
 	TOP_PD(T7_NNA_CORE1,	0, PWRC_T7_NNA_TOP_ID),
-- 
2.56.1

