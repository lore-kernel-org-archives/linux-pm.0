Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374558;
	b=sZ3jzWRQJplRqPhT7u5OtJfp5v5zcWbxbW2nCxXEXyxJL712GexZp+s4B95raymyshqZ
	 IFWNXVStrNVffiKXSk2NKXMF7i3mfrLf5BiVpD637T0zoll/h8esRmUPvNzOuWKEFjVeN
	 zDKfyDxtMMULaIOBo8g0N1eCoVHyYLWV1iUPjyBfnnDae1p6I7iydCMSan9FDfcxxrgzq
	 tUW/xYb85bhqYiqXXcSS3WSnU0c3jkDGCRNxK9/wXFRq/12Tp8KHwt8kdVHbEXnyxaof/
	 D5STzwYp/xJc0jRGKf0wAuGf8ijTdxfsu5ie3biY4a+tEcy006xqlX2R56aPaEa3g4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374558;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kKul4c3LHxGtdDJwbF4gerO2O5FWNmZAG0W2fDxuinY=;
	b=HHSOt7fK7ESAh/Es6gvki1g8Nw3z4zGmhOjmUs6MVl3m14E6l3ZkR9TDXu06K3YO51RT
	 WNYMMep0HLYzG93aFW826V/2pQjX8J36ERWpW4PXhhTNnnrnDgJxDa9CEDfAvbZnWxUcx
	 4d0mE3eJz3JZwjaNebYLGCxZSy4tOzTOsbR+uQ5P3S9Z+V/R6BbQwOk6790Cobo9YijdD
	 NB0R0wU2PQBB0giYuenOmCyF9arzq7a4ZGo6qVBeeTyNFM1CPJlvXam1dbxPaDrmlq3TH
	 2TC3EhU9Lcdg3t6JR3yB2rOZov9H3hjlN1ycom10s0Tjm9nQ3Am9FURKHsdnK1aRTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5432606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5432606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so11595155e9.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374556; x=1797979356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKul4c3LHxGtdDJwbF4gerO2O5FWNmZAG0W2fDxuinY=;
        b=uyAJaMEXwXOXHR88OP6tvaebYcSI0LNc7BxHmFDKxqxITHqeK8sc3ppKFrYFI61aBR
         9GUAlC9BPRdVbKY6F54W8qRl1mYaFBjmzSYZTYwNQ2a9Ul3U/r4Ys3j4WzZXM7m1wczM
         KZ/wh9rwNfetiLM0JXuYBG0hPcSd/D9SKVpK0TP9WH+/jpJm5d01qfO+JEQaJpcq5yAo
         iPDRRp3IC2yh5zc3Xh2Bv8oTpDrK6XcZqnL5UG/YMdDYD92uHDbK+wJs1rxjsgzXhE7V
         12bFNi5zWK9beO59+56JWQwxcP8Ee1l21odAVIPaKvf0SkbdNRcfbYmCnBqKmbo9mAcu
         7pPw==
X-Forwarded-Encrypted: i=1; AL+hErFOasONXWMg2IBNfxN8JbDWHKPnW5N+g6GtFei2bmf2YnJ/yyyPACfqzDxN0FpVppBjnO4RPf7ULw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGej+9kpXt/tk/d8V0HafGf+lu4yHMDbe8+c1ELlY7K1hE9et6V
	wlaWYfQ17e1lk+zpVjUvopVobd2Y5EQAmmsTCPzjGvgA6vZf81TM2F2u
X-Gm-Gg: AZFdTZdWZb5X5LfpRGgqAbUgO+GVC+uTwPqbY1peQ+Di4tlADVuMavtbtMeQBIGJ/sw
	43nDublwnzcoZBjPG4q6339R8HZVxqykCsY7C5gLgOcXrJGZDtRKpUi178PznDLTnezsyYCt1oz
	3EEXyIiWutmHEkpjWpWbeQ6wIuOpE4UXB4lzdMKdgvPbn7VV1SjnnAEimFl4BL3Q620llSOQNwn
	U8Tgfl0AW8UfYYwqPq244PcUmdeYg4bTfXRIVRHiQUrRGVTkYCu0CatmbUNICKLwdc6xBxMvpqQ
	xQEC07pIYohRK5R0uAiX5vP25/d+8vskGPxgd9iS8cxPgyqXLfBxKWnIP5LNwYCnK5apvrSxQTY
	TOdXOn652/cbbJrCslhVLo3oBh0f/3kPMeoa8WD2hwL37K6VA8OQtj/FvaEtnl8bUv6UsjKxLlH
	k8A+7QKy3gG+MOeOw2+CLq9Icq+j6Yyu2j8ZT3hblyKx/PksTJ9WpwiEZxre0cQZY+ywAGcdrEE
	wEqQpj0+vziyykBGpaz57qb07CQwtQBIy9/os05wAgyLAaYp/sl0QxOFUG4vukA0Sk5Qza+iDeH
	3PZRdXhnhyxzrVaCudraryeaJatAV/nyNnTvLDn5g84i5EMY5ElN42AVh35Et1sb1PSJjqjV2Gh
	wHUfZNL1DripR1wx7ZXMpbpqa
X-Received: by 2002:a05:600c:620b:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bd9324d786mr8642115e9.0.1797374556336;
        Tue, 15 Dec 2026 14:42:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:35 -0800 (PST)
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
Subject: [PATCH 0/2] pmdomain: amlogic: two fixes for the T7 power domains
Date: Tue, 15 Dec 2026 22:42:31 +0000
Message-ID: <20261215224233.292859-1-tanure@linux.com>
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

Two fixes for the T7 entries of the secure power domain driver.

Patch 1 moves the four Mali shader core domains under the Mali top
domain, where the Amlogic vendor kernel puts them. Today they hang
under the NNA top domain. No device tree uses these domains yet.

Patch 2 keeps the eMMC, SD and SDIO domains always on, as the vendor
kernel does. When system suspend switches them off, the firmware
switches the eMMC domain on again at resume, but the controller does
not answer on the bus: the first register read never completes and
the whole board stops. A driver resume step cannot fix this.

Tested on the Khadas VIM4 with pm_test=platform, which runs every
driver suspend step, including genpd switching the domains off. With
patch 2 the board resumes and the eMMC, SD and SDIO hosts stay bound
without errors; without it the board stops at the first eMMC register
read after resume.

Lucas Tanure (2):
  pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
  pmdomain: amlogic: t7: keep the eMMC and SDIO domains on

 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

