Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180822;
	b=SJn6LRuaIZr+C4nNPY4J11Pe9VM08fl/jmX5FyzMfbxIQLKpNy62jYGU1z+8aD/AwJMz
	 XE3lFjohRMvDp9Th297TDRs73q9vQHg5qGxWm9HyO6fYLZFO6H5IvUNZganehBkWp98VM
	 VhCg7xp+KiXZUyIaxp1USlxWy95Li1cy0AIGT/WVOqe/tRpdiSO28HlskP1G9aD8AXdE0
	 iEmwXYI5vNekDJKwGlYTwwKEpL/9ZnlfapJFepozExZe6ILAwQn/tSNWjnIHPWs4KvbE5
	 blDv2Zf8qjeqA2UsUXGX3azv+C7pCY92tzErEZemaHxet3uN4cqMM2D5hkF0eh5E9BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
	b=4cCQo6U7aq81t2xQ7YdsVY1x8q+cJb18bInPzw+cBkS6Wot51ONK/kW3lwogRnM+d3rM
	 ZDOMB82YtcKr9DK8kz05XhzuiILe7y0zUH3vipApMF6OinUX5H3yQpunn4NcHt1u4ApmH
	 Iv5WTBvTp7dw3dx0BexThdJecD65+Zr0nBzr+b/k76n0Q1PA9H7c+LzRAJXfpSjpBz5oo
	 7sadHHlbrY4BQ5qAUcrCambXvOj1tgYrqRnsLhXETSu/lM2r5MbcCCD91NirNSsfi4X3D
	 8ksRgILQNIaZLUa3hz3pxA5G0W4Ya1TN0Pl+72Xc4CEAl0mg0Z7SORgliXSGKeNm5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EF4606A31D
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 16:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08EF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so26602935e9.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180820; x=1797785620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=UolQz6y09IEPen/QztUjc89JRY2uJGv2dLvJLZ1JqmCNfcTlA7Z2sSiOj7JDc3AFFT
         ir4/TYCgm1jCvE6JfbmSshlNzIWZ+shUkoRTjH2VdYCxJp/t8fmmOMx5Tc6MTxo4+o7s
         mLVULkwMj9mNdGU6Y2OujOHemiwzFnCUX32O7oxJicS9eEuwDfvREkj/TP+MIU1qxskY
         R+QxQngBcmaP595oKIk0KFrwbbJuCf34E0ILJf6Cl8Z0MwlewkSnBs0POM9mmrhUVmgb
         r3n/UU6Wp1tBJ3SeHnN2Li/wTHwI5XIg5MtHply+cBUptlwTJveITdra7nFL7HKdxGga
         RYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180820; x=1797785620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=h7M1v/XjvEDNXKvcM1mD0P9ZVQZSUmQNDVl8JuPwEg21ZhhbLVtabfdVw7EJSwrquL
         ADeVxEVKfACpoEy2AgW+5J0LzeqAjU0rIHVchqiwgPeszVHA9F7CEz8ft7yKLksL3fnM
         Pe/NRp0RHYPpOFn4I29a+IME3w0xL4UgV1wIcpwb+YvKwPW+/5OrFblq8KuGN+Z36T+A
         saJpOIDhEAOVBskbxzmdpiFokYcB3YRsUaG2lL+55OYvjGrphZk6i+Xp7P5oXes4Uu3/
         Brg7v3hwMocr/tmXmr6kc+tfr61Q5ihYTSwMo93JnJkQYLjmaHKfnP8qeaTUTcJTxTDm
         hy3Q==
X-Forwarded-Encrypted: i=1; AL+hErGMKkHYhSGgBG7SF5gR3iO3wkMHktOyCIUOcrJw7Ojzk2/+WchAexxujjfFia7dPjvpPEUwKRQKIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yNYE0+FtVXhFHqFQmmWgxU6Q6dfZ0q8t91KAjqZbGAY6cprFY
	o7a5g+cJCJkw+8CFdvbSnNxCglQXdU+v0Jhibabs03brOFDnNf4DA9Wu
X-Gm-Gg: AZFdTZd5jiWkzkOfWNFVt4ThojQhk9grEdbGQ+wfaMIEHOuh/i9bSRBviWcbCh7ocj1
	Kksiic3+/aYVu02g49HSkWHkGgAuwWL3DEWeU3/fzybOdjGa7WRIm2SXWQfe+IoFYoIJWzK7fjP
	NCH984aNS+Lyl7yCsvOONnXMCmrlve1vu8iJzk63v1rC/u3zC3LmfvSd06azAw4T78yhYA1uaD5
	kLyApBwdVedMX9eEf5GKkK01uz9SpUY2+y/2laMk7j3hzTIkIhqWDIyoGScBtJ9SUb8248U0UTE
	GX9FOV2C7W9Bne2pM1iy0PmVsjzd6vQL9SH9LvxqrH9S3WGxfisFMyGIpzuzxLblOrLuxnIburA
	bcpCyQ5pxUgoU89uiCRMP+u1/fH5K0YFHIij6MzFG5EZDq38uUAQv6Zc/YA+6IPDIICD0/XrKG4
	d4m46Yab2UMs1YV2kICD16ehJ/niHJmSkXbvgsfWQzHkBe3fUH/839RzqfQTqeb997NLYl27LLm
	Q/1Cyuo2J2r/n17T/U4Hn77kpvt+HiFv/s7/fbZNAOqWO1+bJwq3tjHvfwbJRt1c2blWuvjOMB7
	grJC7zZaI+fDmoA2pRIYIplI1j4izEck4awSOfQGLItgrzGS3a05BWFMzynijGxC5fr7Zl23Rw=
	=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr73016145e9.35.1797180820274;
        Sun, 13 Dec 2026 08:53:40 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm197100865e9.0.2026.12.13.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:53:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 13 Dec 2026 18:53:30 +0200
Message-ID: <20261213165330.1850-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <ax31mmrJkgbiZXJL@saturn>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-8-tvlad744@gmail.com> <ax31mmrJkgbiZXJL@saturn>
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

Hi Sebastian,

On Sun, 13 Dec 2026 02:40:15 +0100, Sebastian Reichel wrote:
> On Fri, Dec 11, 2026 at 06:16:08PM +0200, Vladyslav Tymoshchuk wrote:
>> Do not do this for the SC8280XP and X1E80100 variants, as their
>> firmware sends no notification when a charger changes.
>
> Is that verified/confirmed or just an assumption?

Not verified on hardware, I have no SC8280XP or X1E80100. I took it
from commit 87fd20da8ca8 ("power: supply: qcom_battmgr: Notify charger
supplies of online changes"), which says the firmware sends no
notification for the charger supplies when the charging source
changes. That was tested on X1E80100 (Surface Pro 11) only, so for
SC8280XP there is nothing behind it.

I don't think the check is needed: the filter only matches the USB and
wireless property notifications, so on firmware that does not send
them it never triggers, and on firmware that does, it works as on the
other variants. Wakeup stays disabled by default on all of them.
Unless someone with SC8280XP or X1E80100 hardware sees a reason to
keep it, I will drop the variant check and this paragraph in v4.

Thanks,
Vladyslav
