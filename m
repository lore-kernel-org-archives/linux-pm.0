Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783777;
	b=StgC+z5oTKhpQDXSf0FfeTLzXM07Pte0zvFxqxYIz9GLU9Z2UOMUW30P5cLOrkOqp7z9
	 /D2j9HgHZdG87MuMqZqY0oZyoSQNz10Q4ANvKbi7/z5fbRz3uHHNASwXghHydplCyvPjY
	 kY/0zFGSmBI9ol6jZEOJhFLkupeaU4AE18XK0/Iw9h2+dZgavA/Oq47CWKv/HH4pQmwmf
	 GBbFOgZlv0lNljGAeg2Eb+N7wUZ97IpkWV/9/KEWbBORBL5amwR7SlB7RDxsCz70N5/0F
	 bKMjMHL9S46tY8zaB6OUARPtKtgUyQ9P8oaAWVeHuMyd5uIenzXrTRoDmVh3V/BFexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
	b=J6/fdJrp0YTvna80+wuildEkCIX1HEG8ONqHp4ecruw/KQmkGNjSizKvu3nGq4dGGeD8
	 J+NowVfFS1pvWg/jBPUbJFjHzZfWkjYD4L3I55z6a8C0vGTQN/nCyAYUFgt1nRB0Xo31m
	 oW0Q5Gjv81TroRb5W41pktldCoPxGUi6AT6YBKj2SYw1Ea4pD0O2I+g+qCzCH4wzA9gOv
	 BOWidioobsS57YKTUbHvTk7g5Y8Y1jkkOhsfZtCs54vrmnqkU2qE3qFq26I9gu/GrBiaT
	 vLNBzQ5n2smqU2TGM40mHsFpigf191QBltyfK4LTPOQx2CyUm7Cs8c6XT3pK5JD/hIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nTZY/U2i";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9FB606A325
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTZY/U2i
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso3262345e9.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783775; x=1798388575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=nTZY/U2isoSXY2pPBe79APcmT8GFDeIbHgDaaFLRRr0DASH0CfIZ5chK6swU12FP6J
         LxVmnBg9GvaJtCzZprl1AavyCGOaFhC1S7I3u9EaUVUjME1F5wqgsUFWHayMa+twFMxS
         DPShpONLVD+tQUpTMBiSmpYOkT4zqKow4tkwEyH9+/5K6hcAtnFO7VLNs5NiJf+31rci
         MBRmWKEHfJi2JfkVNnDKTmhkAE32Ltc/JWK1LJvQYGbI51mLWJ9MjeWADVE0AlZgMqOO
         RxNUBnB9bB/x1mAz2PMXRYFxv8pjflcW++tnyrJNwFYBaq28akYMuizwqg+lopj08KX4
         Qa/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783775; x=1798388575;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=lUd57hW9F5vhOQVmDnBtTQVtnHP3TXNcNSp/5/N6XrWSvnjGFV9rufqHE2W9U4EqRh
         GCf/UKa99frI6K84+2kt66DUpWpnLT6oxA6TQIZvQOzefjfgIciC/Hxws0tt3afmh2W3
         Cl0M3BnilwKVbN9kwkNVIC31Q476DrcHH3akSzUQPErx3h8V5jr/abLG2cImkWxKI3nz
         Nqk5Nbeyt0gGVFGlSnDYulr8z2Nyynu5I55KqNy4/nUqSe1W+5V15x9hPROfTAXi6ksk
         rAOGLHLVhGnnFw5839uH1S6m8HxGnj5COeaB0d2hYcJHIlUJUwNUKT27cpxOYU1wpd7r
         Ia3g==
X-Forwarded-Encrypted: i=1; AL+hErEg8EFDCkqWZgrJIyQR2Qzn4vPifUgF0+Zyx1WfEFPV64LbteRocxmqAfKuIo+Nzz5hyHlBmOybTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPFY1bawaq8RtH+y4/oyyjyjoZ5GEQB6a5IpBeGdZzzDAW1WJ6
	WHxRqLd3jXlabWfn/7efMJ4+xsJ6gt4bkMp8rJKGr0/xYi197OU5GI+h
X-Gm-Gg: AZFdTZdfSfvuOmRZ+FLA3vGMrJRgFblUkGNeCjfepfZdAKUzRyOl8MP96oYg6NobH7n
	QCxDTrgldOwVIGHBtAlvamU6Xo27nsYX1E8EcpJ8ktbRLr5m+4NW5wcDmvwEdjYncJY2d5oWpzU
	LoWJtYVV2zCe3rdO8ksBmbQeebaaitOSdER0fE734rfOgVYG/uSkwgAsmoIAKLSeTpFMn/j14st
	3Z+iiFYeg8v3djpR+GN8MUnPpAu30CD6vkbNQPzpmFrB1Lc912a/FPd/a3qMtj5lj2ug8ycyrhJ
	RC7UV0/ddQMVUHsy+sCdyH4pE11Ztqtw9qkYOEt2D81UuWcej12nYdjRixgXQa0NNMdPrmE3r9I
	PGsPxbXQGYH0wDp5SaBGPuY+VyzdBA8IpPLUwsA/xy1yhKA4cPFt8F8Eex4Jl0TW+2gyso2DowE
	m/NJWCT6bZTtNsYl1qRTb8cALPmzCSUSEkEWY8Qvao1pYbD7u9PgDCjNPh0xonDj56Cq5evAXIR
	lbeWit/qejNqJoYszYBxQrUp0PwE1koxO3j4Trwp57uexK0ZPITFXdvDPCo2QmMp2MiyKOG2ApL
	LbPCqM2JeII5830fh6XPESJpnup8qwatHtMdgErBCi98NlwLcSOFnZdCqoaURMZjM/LlF33ng6C
	ACRnXksjLrXci8t7ap+MEE63gDCmVmcHQy6Q=
X-Received: by 2002:a05:600c:83ce:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bdb2482114mr70752355e9.0.1797783775055;
        Sun, 20 Dec 2026 08:22:55 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm65961625e9.1.2026.12.20.08.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:22:53 -0800 (PST)
Message-ID: <6d756165-4d7a-4878-8be8-29d1b02fee0a@gmail.com>
Date: Sun, 20 Dec 2026 18:22:51 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Language: en-US
In-Reply-To: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sorry, this one was meant for the interconnect series and went to the
wrong thread. Please ignore it; my reply above is the one for rpmhpd.
