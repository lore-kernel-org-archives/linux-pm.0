Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=5cFHeFpN7ZCW3LNyln/xijPr+LLribrhiyIKoFEcGil+sq8fxeWQXWEkcSQ6fgKCIa1j
	 F+fOAIS/GsIIAdG5hKqImB+q8zUujOgg0N3/ExaxDDFMlW/g2yBfiuLwhwHRIKU+mMAIR
	 tny6sl8Fzoh2AWfbu4SXjZfxPetxrjpgcwTcU50gwWPe1M2Dn56nWTbWBpf+WThBaI0cI
	 AhwBooaToRIGnf65fDNc8D3kdoFYq47MXbQY4gNOENWLT0lH/5v1msmIgxnyE4g76CJPS
	 bGUIknn9manHDSuivgLP7eA0ATO3e3OKgsNqepIhx3gS+WlhWkjZDEwUODoJDP73tAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=161/rnKAYsSgJbf6cunrnHhPW8/gAbAoqtXpPk2GzWLaJbPsFmAu0yv4gMvjnxK6bmGw
	 eFQJmaSU+UpnU+jpmmh2HIuPD56s/FsfsPsSzQz5Oji77yIbUb20Uf9d69Ix1Mj6rAVvo
	 n5iqyaSW4lcolHG++7gFQ+eezsQRIQdNldVWyNYmYE/YcRxNrpSxbqCw1sISBNB4X8mkl
	 WYzr7dYw4LoC39w998GbKrBNoiHIsd8Ql/v0XuXRpzQ2xMqwyMhDpg4pzxOy1jAAboGek
	 cMlvshoTOWrxT63Cx72Atu15tYDJHBkNQh68ui1Sp7vsAwN1vb3u7net6hlvuxQogmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263FF606A339
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263FF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so926385e9.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=s/aNZE3bQxpzPBI0duOXp/FDJy6UoCvpVcywJa/QqOgRrfyszzDhFo7egkQbeNW7GP
         9zzcdrofmREhWWKs71S+m/xy+m3W3We4PS7wXUoXLQQ7SzWrvW841GogdjEyvS/noyMk
         oaYslOzhWUy4nGFLWXEtgUbiMtRBqAAvt1vfOZDCqIYQBmA7jgpOLN/AOTnnJJchQm0o
         JVpxo2nAG/v487cXMnJKF5gQbC57PjR3hKDKPoNT1irNk7m4tQr+ltySvRUQNH0xIFuT
         DNs9hmc/ZWCod0mj5lzgvcfCJ0Q6MKoC6bFo4biPvyMuRuiffsEMoDa46/nAPX57dC42
         TXDQ==
X-Forwarded-Encrypted: i=1; AL+hErHRaJKLf++tkNOnROwIhGLy0YxMek1pyKSYPuy00igRgyXaLsgA2LlCP8JqHhwEAOI3t7MyyLurAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGA8yqgdLggI6ogTQObVZ0B2nZNS/gqFETdnx5VV1uyeZmQ+oD/
	yBtghSXKqTHPkTzQ9PGJxHElg6eAqxSH0XvuNHmeuepKL9g3WnDfSQhg
X-Gm-Gg: AZFdTZdny6TpzO7zyPm7sg/2pzTcAXclj53w5J7+kbOAtHFmRneJ3MNgxVE45wL/RAr
	gQaad93TA/4oJPuDMkiVgL5SjT2klXXPPj+6LuzFyUav2PkcJNAwATCTnHGLxy8Y6KTQIlSicBL
	n1/fuFrTTVzusjRspRDybxYd7sXlS84C80LzE67ydpqQs/c+vAhIyj0fxoxPyo3nd61Y16I/prg
	5aB2DowNlS5oP/Wuh/+5v5RkuYNSE87ugb9KXoL+fcb/m580uphVb/OeO0IQIl3s9ZgVYzdeeWG
	JfRdEDTn59rPVMmNImxaLFHDDDnxnZuvQmNMz6wPNJyJ3uWa9Kyws+gGW2+t/9NzjbaOo83HRR2
	6ifa+PuqZL4kjqEKWoqwcVKEh9WBRscE1nywmjjAC/lfCR7jH3dCELPyIBMPglGBJoND64t6NVd
	u0m8fj9pwuEs68RAAeILbi3vpuVMwtFQwIHbKv4FL1IblwL/2huMjF5EunMvqchrFMoRPSzY7ma
	ZJgV6zjMLj0yaqQ3ru0JugALLcQpegG3RluGOINeDVX8Tcl2MZYQjJQDuhAht7IWq8ZjM6YpyWa
	klW+GGpDztzNYATB4lMaqTvyeR15TFFhdMkNzeN36+ChV60DEMmPyTYkRMKPbk++TQhEq49zuvG
	IzfnOiL9Hl4+ug1NXDbo4VpZKfyBMSQfWAo0=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
