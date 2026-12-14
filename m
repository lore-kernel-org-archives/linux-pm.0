Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217083;
	b=SA7eauYQma2kA7EXlvNq9jC5xWtXNiSYsjI3zWEAMiMK/ZM2IItEt0vBQW096B758qL5
	 ilUiRmkmRnn/FJsOCbgY8lV6T3OYnjvg+KCBsUIxDwqIBAnWRMPf4B9m32gpKWHVT2QW6
	 GASQkSTwEaTAVvfJXHTd1+1MchTX+9/JTPeqg93PQ+d7X+zBoV1/6UPRPnUsWo/d5C6C6
	 dIGjCslItmVAlnLuzBFsTEOLFuHfzlBQ5vrh033cgy8SJnPtxMyiWS4VYRhhN/zeCdXfo
	 8S1fRgr/vPFILNvJ/st6fo+NaGIEX2ttvNIiXxQbULqMTahRp2Un1EfTfmlHHqVHIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jOvpyK9hTRtM5Krj3uFVJFebEkzR+Q3HouJ/PLyB/WM=;
	b=jXzsxlTt7M9tu3B79+mFFRRv5ClRYfAIzouRO8Huo2fCridDW3KiOvOwfdoRJjsbWCYD
	 Xj+XN/+5cVvC/EQrhMeRyLtG3i9vs6yee7yxIZbjuYCmxvQzuERpQUqzhd87y/lvb+3Xu
	 xyuqqoQVjjH9t3wvPeZe/no18xjyKlLuwPPVSU30WetnzCQMSoUJQfceJjJvkFM486uP8
	 8WoyGdTectyZU5xcQb/yf7a4PNn2ZsTAUwCt6QHri9ApmKY2FrUoQpR6t0j3QIMpA02ka
	 gZSS1Y5uCmAUH99Q5hu96sH0R9ee2BmhS3MSQNNpogjIFQjygrt73D40l37I30uWp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2u098zf;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6EF606A32E
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 02:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2u098zf
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so433272a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 18:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217082; x=1797821882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOvpyK9hTRtM5Krj3uFVJFebEkzR+Q3HouJ/PLyB/WM=;
        b=H2u098zfcDHvzoiHW+1yCQR0NQfncxazuo3ilnRnk2wmu0cX28rjxOQNpfCVwTuCSy
         PU+w7DbVGqEL+2e7PB0DoKD14sVgRNVFBGfny3B74jTEQr92pCl49S7MhW9sIokYH5QD
         g8SFkxYIw5conYWpn7dOKCxxHG+0r0AkL7tTnq0Z70Kcmmz3Kkk6+xassF+iYCAi/S0X
         2TQMN7QuD1QG7HGKSZqf9EMZ2M8gmaI3CgJ8b4f1p4Gy4Sjo0sJiIFqzKZK+elIAL4YL
         wAh6BYqVItZ/byIurQHU2ICSq8/kbIByVAc/SuPGIVq5jO31LxY4w1c7ANjQYFXUAEkG
         Ouug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217082; x=1797821882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOvpyK9hTRtM5Krj3uFVJFebEkzR+Q3HouJ/PLyB/WM=;
        b=vODQ6MGf4FuOcrue9glUvLk6al5Ir2IDVcAYIQsLM8dorT38ySvq1gtysF1KL+ZCqh
         OjZ99jbQQg4sJQycrX7B5lzk/CUn3GdXVzkhR2ZgXbmGtOr+wEx1GxmaKhDIAIXhz6Dv
         1MnDpND9nHxS4whRy1eaPtew0KTbMj9p7c6aJ8IT+W0OO8aHpwbeCeL95Eu5F+cRXZ5S
         2Aipux95F7+OC5BbXocjzx6V/421oOlFuj4Qydl3OZXFo3PS1k1ocnu9r9IgVzdDhCRg
         jg1Zm0m9ucauc48F73TLZXM6CWR/8y3Ght0Z7N/vSVRWvZMhmyxuOPoiP9wHLyA8r3Mf
         yy0Q==
X-Forwarded-Encrypted: i=1; AL+hErFNq0UoaQWdTRl3pQrNpbcgppUJIUphE/4/tIRAuyRPLqBCvjOnLfu/7EDJaevDwVOXU4HNRUHo8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGh+8L+bOT1z2du/kzdUMs0J7wOuOFECCi4Hx9G0hkgBchcdnsb
	JXYQWog2/KfYArKDbRgg3NL6QtQEXO23zaYWyZhXeRkqlMpfeklI20DZ
X-Gm-Gg: AZFdTZemTqsZuxBCUZCZaVnO8xStWOl+4t7CFWPab6B3MczGjvdIPaEqk3tMfMSVQJO
	WwM7RQCAhL9o+113TsC5jJajD6kKXUx1xApAOz6Za75wkA8gDg15owqQOw2THjthldDp0fCjAoA
	nJaTFPz6FF3VT4DlXqVh9fiPgSTOv4e5AuMz5H7mci3W3IYC+4jBLpY3F0qtzheEdD43PMAL3KH
	uZWBX1aNor3O7KSIDL9KzYs9M01W7DkPuNyupoaT4+la3gifxPsTAgzkQwxxia60PxBxEkV7Gq4
	WyusiFl8wQ5DQ8SYLbpyMaJi77cHlR3SLEBpaRWLKLVBtLy8AOvS97bLiapbNik7AWKSJ9cSx5S
	bLVYlec279dR9hp8ymO/B9T365t5vzjMkcggU9rCUIXbLw4KmMm2DY8jToDEoAASDu0zwsKAfdH
	c7gdoLVomNeo/ACexy0ZhMRvbtuHDjvDitP++vVke7beNRehdqyQsr82aAONlHljE2MAlK8sYkK
	dqkYQsn9r6qawW/nG4OT9GALz0mW1OKe1I+AMI9XV9P8EuoEQ+o3qawFoYRuYkBYklTuqWKzvhT
	0+KQO7Klbc9k7RVsbpzg8YXHQXnUruDrM+ANT6L8x5J7bZQs9QuM4ADmGbcF32POweFXgmQdo/Y
	07nJbJ0Vsfng6PRyMYDXGthDqqWOr1te4Mpy6vMHaEGyxFk9vpbdTP08LViuOGc36cqhks6ovEb
	csNODIhyzsUUjH2VKY20ZmXmg=
X-Received: by 2002:a17:90b:254b:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b8e06bf333mr3727856a91.37.1797217082213;
        Sun, 13 Dec 2026 18:58:02 -0800 (PST)
Received: from localhost (d206-75-30-114.abhsia.telus.net. [206.75.30.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm14320774a91.15.2026.12.13.18.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:58:01 -0800 (PST)
From: Brett Tegart <bretttegart@gmail.com>
To: Karan Shukla <karzshukla@gmail.com>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-pm@vger.kernel.org,
	Brett Tegart <bretttegart@gmail.com>
Subject: Re: [PATCH] intel_idle: Add a C-states table for Wildcat Lake
Date: Sun, 13 Dec 2026 20:57:53 -0600
Message-ID: <20261214025753.142999-1-bretttegart@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: CABoscT+f=sumYO9meVX4b0R6+DO0L6AhQ9OR0jdBUcsAqFtwGA@mail.gmail.com
References: <194df922f197e738bf19e86be4e4ecd25c141f74.camel@linux.intel.com> <CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com> <20261213133305.14439-1-bretttegart@gmail.com> <CABoscT+f=sumYO9meVX4b0R6+DO0L6AhQ9OR0jdBUcsAqFtwGA@mail.gmail.com>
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

Hi Karan,

Thank you for the new measurements. Your updated BIOS (1.6.0) shows the same _CST values as our unit. Your P-core results also agree with our measurements: most C10 requests reach a deep state, and CC7 counts most of that time.

We tested your two explanations on one LP E-core (CPU4) of our unit. We used the same method as the patch: enable one cpuidle state at a time, use hrt delayed events, and force launch distances beyond the target residency of the tested state.

Result for 0x60 only (n=6,928 deep entries):

  - Wake latency: p50 60.3 us, p99 76.4 us, maximum 122.7 us.
  - Only 0.6 percent of the wakes were below 5 us.
  - Median CC6% of the deep entries: 99.3.

Result for 0x21 only (n=7,073):

  - Wake latency: p50 58.5 us, p99 84.7 us, maximum 128.3 us.
  - Only 2.0 percent of the wakes were below 5 us.
  - Median CC6% of the deep entries: 96.1.

These results show that neither explanation is correct:

  - The deep requests on the E-cores do reach a deep state. The wake latency is in the tens of microseconds, as on the P-cores.
  - The residency does accumulate. On the E-cores, this time appears in the CC6 counter for both hints. In our CPU4 data, the CC7 column does not appear at all. On the P-cores, the relation is inverted: C10 time appears in CC7 (mean 99.1 percent; CC6 about 0).

Your turbostat results fit this attribution difference. The reading "%c7 = 0.00 with partial %c6 (15-40%)" is what real depth in CC6 looks like when the reader expects CC7. Please re-examine your natural-operation E-core numbers with this split in mind. The remaining difference from the ~90 percent requested may come from interruptions outside the controlled test windows. We cannot confirm this from our data.

The P-core result raises another question. On CPU0, 94 percent of the 0x21 requests woke in less than 5 us, with CC6 near 0. On CPU4, about 90 percent of the same-hint requests reached a deep state. The behavior therefore depends on the core type. The kernel currently uses one state table for all cores, so this one table must describe two behaviors. The maintainers should decide how to handle this.

We can run any configuration on this unit. The probe script is ready to share. You offered in August to run configurations on your unit; we can send you the method.

We must also correct two statements in our patch changelog. The new data shows both statements need qualification:

1. The changelog says that package-side counters cannot be read on this platform. This statement is too strong. In quieter test windows, the PC10 counter did accumulate (median about 51 percent across the CPU4 C3 deep entries). The zeros in the main runs happened because desktop activity kept the package from going idle. Direct MSR reads work. Only turbostat's WCL support is defective. We apologize for the incorrect statement.

2. The maximum E-core 0x21 wake (128.3 us) is higher than the published C6S exit_latency of 90 us. We derived 90 us from CPU0 samples only, and we disclosed this limitation. The rounding rule of the patch gives 130 us for the combined worst case. We therefore plan a follow-up patch that changes C6S from 90 to 130. If the maintainers want to discuss per-core-type tables first, we can wait for that discussion. The C10 value of 160 still covers both cores (maxima 152.8 us and 122.7 us).

Thank you also for the "above" counter baseline. About three quarters of the C10 entries end before the target residency. The pbe follow-up will select residencies from break-even measurements, not from ratios.

Thank you again,
Brett
