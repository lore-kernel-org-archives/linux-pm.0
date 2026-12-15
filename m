Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=wt0myJdQjuxCBXNj7jiNlcmKNVqOHglLQ5F2FbXsQqHRgEKJDPdlz9dePvz8Y8jZista
	 WJSvu8C/Qo3xyqkTXnuF8FPMdQ/oJJq9uAd2n6vT0z9Giv060VFJsG5W9T9EbCo5kYhwe
	 uzxzXmr+oHsZGDKLa1pZSMYjSc42kjwdLR25laMNSSJhbza32sxEpwPi7bnyqjiVsTZ7l
	 WUHsPrrfxRmSPFamnHJSa4WHof9OrH4RadCAF8eKzR8NK1Dx4950MH5z/4hbuie5DebGR
	 iplElsA+DT7hbsUEiNXZxEy4KFnKrHCv3FKKAr1ck4QEkDvzgispwbAjWzM+j9oz2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
	b=r8Y6r3AhrG1VlVbz6FdeEA4bSCh7bcf2Pi2O7hHeVBJOXbUPWz8z87w86nrHpE/SYL7H
	 elofIby6y6zG+/YdDTPXCafCsGymrVl36CnE732i5KN6PsJr19TAh7kC1x508fd6c3Y0A
	 A4KXsVJffKnUoQxdL05cPbgNlo9s8kM4160sB85hYsNZZeR7oMSBlB/zRF8yPQ1oDj8Wb
	 3FyywEDdnzh0JBe4mk24Q4869+N+W0fIu71i6GcqRfznEoMQy/3ztc9JrM+hhuxN79mq1
	 CQqW8LI6iudXjCBFllIjXfBeyHgBstSrAHvQOqXM0yIlct40g0KdAFSq0q+Fp+TOZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B975606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B975606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1431954eec.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351041; x=1797955841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=T4w1fR8mFWa4Rk1+JrEt8gqZdg0iPR+bKhgkQkuxJJb0vlCrZ49Z7bk9emqdCOKSkl
         jjwFzaElq6azkPSvMv+i054oBxHfx11nSl2D1yfq6obEbe9Xeu0t7IgczgKaRs12eWK9
         jRNV5ljrVkBuYh9OQ0xexRntKCw3oXQBt91yvJ9MEvk+6O7B9/dg1mJb4Mt/wkaDk34r
         sl0A4ijoH+2KdXs3YX56M5JDONcffXLugpZib8asKnToF3hw38W6d7ddp/eRY5oxSIdQ
         oh0rNJgN01oYJxUdxmH4VOZ8N5PbVTpbgAbUCgk0mWClxGtlsZX0Wt9iPN7U5ld7oVdO
         +4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351041; x=1797955841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=DhS7k9t/5E4Bi6ISBn92vTURQZ+ZhMMTNQhMZr4kTErBWUgHeGf4qLyYQhnv7g83MZ
         rJsK+aAfsy5LCcLdZ9Z+YfAxOFfq9dT7jsKlsS97WocEtreC4XAJXKrtDpbwmOLvwqCE
         w0JRo8HFMzPGxRKL/76cpXu28R/GI0ff2rTuG+RRxz7O3rhPusjdPifTy1i9SDgH8n61
         wRdhRpqakEKOGbo6BPlJfx6mMI6GfVvPojJW9zlF1pXKndbbMzSBWgRF/ZuNESbTVcpD
         Ne4ySDZiy4tBe1cXH7obp5xrzob4mRtpQUILBR8jg3FRDPjke6ViXmgPYYiLyjpY4ncZ
         ORUw==
X-Forwarded-Encrypted: i=1; AL+hErGVDeJ5iG2iDxoVBBXXtwAfES5OJuK5+2+/yAR3ISH2ce3zqSvu4HJrNUMvBOTkRBYL6f8qD7uhtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE91LYYK8f9obTsg/wdeLZAXeQ8HH2/wvZ0cmDevjm0p/ucmZRS
	aBGV4U7RmwZSCcCQVNItPpsAKVUDfeshxOATNkMGUcB5xEyAFszrvthlchx98SP0
X-Gm-Gg: AZFdTZduhQUimOP1aCXBqFHHNVMUnAIcJ139hdw9SXfdHCzJjxjBHATil58c20GHJzc
	jrxirxD0oiPZI77a2z4bj2InBexiwPumPJI/DdNuaMWmnHvgO5s9Gda/FdpelRshBlYrgKFkf3n
	i8deXwCsskueO2BTCZqTQ07lQJbKDE/poPezAcLHmp9BROhYrJkDB0cZe26SMErKBWw4v5ncBTl
	TZEzoBjT9qKxhkGOdr5guVy1XIwoQyOk0CaYaKo0xxXpunAjkJ7qqpEfJw6iCwkHqtG2h1ldVqV
	vWUYHxCc5LrwRsT8QRga4Fm8ZFgEcMJOPEMbflW3sRKzrb3yayXg1VDmOzxUyTibuu6D+MoILfB
	zsGeooa9H1XsnhNt3JTAuuhcZLkWEtiQVgGC9vN7F4XYQDPjW9B7jAZNi5OdfS26kp+bBQmsUYA
	unwU56qkZ1BGNjg4yVvFJsprVTDDtI9pmYSxZ1XDQgmV1Bujcz7piPJhQEAZeceQpa9y6CO78VJ
	+Zw5rkF5w7jv0H3poWloykJ4kVl/Du3NcMXU3yrcplwLjan+qDnzFIquji7xlS8FJoa2Ip8f1ED
	6i8ilNmtqOOurJ5DN/sMtSF415G3hpmxSz6W7ZaCdw2YynMuRU10jFOxzMSTDDSaTs10DyVLnwE
	=
X-Received: by 2002:a05:7300:8ba9:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-389fc4bc94fmr11792664eec.0.1797351040525;
        Tue, 15 Dec 2026 08:10:40 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:39 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 16:10:16 +0000
Message-ID: <20261215161023.2055073-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-5-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-5-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886: the charger reports "Southchip Semiconductor", and the
charge voltage is set in 8 mV steps (ChargeVoltage, 0x04, = 0x21f8:
8696 mV for the battery's 8.70 V). Details on 6/8.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
