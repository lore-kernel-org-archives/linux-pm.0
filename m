Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783300;
	b=joOHYvy5Z3ROM0r+xsh1A5MXmI4twWvB+uQkv04kIOt1Xqhklfudf7DlOuPbE1ZngXws
	 IW95nWPeTRNlfXDjncLaorZaeWzYcPJOswsE21EJHsNFXRGr/4TzMpxW9XVtoG+ICySkF
	 PVzCboRS23kSg6IgaCCPA/NlQLR9V8McU4c6jha8gpHn1T3CC61m2p43t2BUTpXFwvpRn
	 +fe+EhYHdFGAqaXNiclq5iMle6yfsNzzBN6TUv99BE/dl8AFpUYt/zbYUUh8/ACjcQaU/
	 ryG3B3Fnfno95ckLtb4+gv/nLMDvDY9g0hp8/2HaW06y5VNXKdl4AjthxRUsh/wXlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
	b=l/jHUfAUkuQVmNzVfCApuq1j0nItjk0ovKKGjIplT7J22YcwDadvIloy1pK4X97NfL+U
	 wJjHQDaWL5MbH5BTGxCP8RW7AwHaQqnrIHiIL//vCziXPZCPeZVadyMVd24ibvKdzDiz5
	 i7IckpK/ZZkzCIArG/c7jBDYcRtP/rTgdq6buhWoLDkf/3sNsTb2M40KgXIj+bZhtLDdy
	 zlarGnhCaX0XWNY/CX50y3v8dMpGD5RDlIJ+vOcJ7zs6/tg2lU1Gn8r09rHDXLXQ4oNuI
	 zlUcS3gS2Pg+lsyh68iXBZDH8/g0AbDsVH97KsvfkGBYC8Nb5CpO/TykZP4cR/GZuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE0C606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 16:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef4e8f1678so120128f8f.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 08:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783298; x=1798388098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=zw0zn037aP/3yNrCgyhg1F02l1XX29ua5pegat7wwVYZRo4k0dt2ngY0kFhNICsRc6
         jUYGnQwGVFfPuhRMjdBeuxOfhrsXcVbl+PDJgXQiM+ryHEk2iGexWLHWrWAAMYt9+c+f
         uXtguLdI9gz8tbElqPARpyXmNNmdydCb3EZ7MQv7A9qYcRtW81YOyqoGFmVWltAsA+8p
         HZJllQohqoILWAqXaJpLDVS4/ebE3BgJ643jbUc2Keu0tazjKvzk21h3XtLbwQH84/G6
         UIlSQDyAaWjtE9jKPhMNIpbsBv+CoWlZshxxzlRu00EyXT8k4HQTwyuNnj4OmFgCrEJm
         2qow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783298; x=1798388098;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=m765sn8SFQz2vRlwUXyLg3YdTbVbZz+Gr5Z9AcPaeRTo5CpnfTS4FwJY4lZbCANzPn
         H7TI0tWdvE0pqebItU5/tEqNUaX8X92iUQuh6xSsLNAMf8mjOhlPvwhm/OwRMKRfgC3J
         Kpwcy6Yl0wVh3cJbJwa4r7RkPg7F8CQ7X5qlES1bb/avxVSN5g+7cE+YE+TwIbv/NsZT
         EFDN7Qv3URSXxQdv5ViVmGTANuVt6yGYuuBN5SIW0IklMy7LF2NtIwZIv9S5Fuq1jxx5
         9llpA1326skXCVlBK5UaXbw1l2aV1M8KYZVdzLaLNHujYSJECYujqGKIpWejxfGqAfrw
         zpuw==
X-Forwarded-Encrypted: i=1; AL+hErHUGc7VF60+9OUakjzaYpiQW22VIbDafM66oqO+UPHNI1G2dfCRmEsf1WUZtfqm9AW8BnAs+31fYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEth5SsVZNCOYSfyB0IYj6O6EyWuNPPliFddJLpb8oe3er+hEor
	ygIimwzl8VQ6ZFiGw8DTPj4ey3K804xFyMcAocNJ3KWgsMQdL8Kca4Zo
X-Gm-Gg: AZFdTZfamuOfGTPOjoBsVBdfC1Z3ilqk9sd7V2UVAnynd4c7Tw9ainkzkscwmCTctd+
	hU+wOyQgekrT9Bf70uZLpE/vzQhC70yFrtripumW97bzcrOjz8MBRWYWspW07n2VPv+OoHEY1U/
	JYOP01QbaKm/VlOKIwECEq46nIP5XcAYlYEtBbnAlwYQsf+xShzoX6QhFrRCFoiE/rKFt/8RddJ
	IWMCj51MNpuOtFf9SPpBIItkZ6/xjZCAUPO8SANE81GCkmB987Oy4n8TFBRrTlID6FxYANnUc3o
	WrUG4/7CwP1CoT/zC79RGO4w70ef9YmMRTpx94SUvIP+MTW7K+m4mXicl4GE2+UnnKDaApqz2Cg
	l2Ut3Rm2/44gqv8OEUI+ccq1zXGGZtyHxiTKV0hx1xigloQIab9ifUyCTipV355pkwpzXaDyp4+
	lOg0ivhs2njQ43quo5b3SOYxJ7JCa7dqyWwIZ0O8ermfkNRECQ2POaeS8ljU6YWxbJVXVFIWiZ6
	0OYpiQnsOQVc6Jwt6LNqqCBtWLRv+qWdixLJH2jCHP4hyMGbYsl4illRSzclyg6QQv8noiZllyK
	Srj8iIxF9UUNsLAR/9Aw+B47Myc+23dMf0Gg1FhSFaf20+lHe/4jZK09gkJWT32id3GP1wS5h7b
	AaaNZfzL+W9imVBPVFunNjcd4BOOsBLKkvS4=
X-Received: by 2002:a05:600c:2e49:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bdb2535cb0mr53567005e9.1.1797783298359;
        Sun, 20 Dec 2026 08:14:58 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm121508135e9.4.2026.12.20.08.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:14:57 -0800 (PST)
Message-ID: <9ab70215-0242-48bf-a8ad-d4781bcca28b@gmail.com>
Date: Sun, 20 Dec 2026 18:14:56 +0200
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
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): the domains register, CX
carries the GCC GDSCs, and ADSP (LCX/LMX), CDSP (CX/MXC), MPSS (CX/MSS)
and WPSS (CX/MX) power up through them.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
