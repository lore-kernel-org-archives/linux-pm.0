Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110809;
	b=AUf2bQT44MH5MBNoj3SnedVqAwnUowYJXewCt4xjz+y3YBTsZKrgivnJxwq73gmADi4R
	 Q7pYcqSI2U0QsBGvSjt7SrnDUPlizwjVUMQiaof32DPin5hEbvkVDZnyRPC1YtgY2133h
	 6Cxnst1TtDfR9YFIqgd+RM7FnhNssVj8n15Gv9aSsEtBrsZyb8h8nnmcy4DCgvOccnPFu
	 zNvr7GUZrGSpxtr3y7nDPzqWM+FoM6Akc8hT1bh1Ebs5lZ3co04Si3SNFT1gX3Iizqjt2
	 cLdO9RQLn7zhcX66gHuA45xG+GSOOiConja+FMh6pGinF/jX2ScYzjaId+mI/KXc/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
	b=ZsZxM+/L+sXfyuxute4NkUkbWDRd8ltnNZmlyaWiBKNXWUwKTwLxMnk/RRFnsQxHOONE
	 /tATwf7UYpDerEECA893KduIHvkH39GSt7R1b73lvHw8dhJ5vASsqxbv6OWqIuYQCoEpu
	 YmHmuRbSNIM+N4avdD75a1dY5ldBn48yCpsea5SDsDt7GX6p3W2Gzmz0epdtauPSGhluL
	 RGLG2jFR8kcYufhpUyAyfZkAzzmmRcnZvbB2NDfUSgWUorMYOBsdSqpHKrTNI/qxoAgTo
	 U18oX5z2D+JRHH6wuHpk0h96ZHu/EPfhlL0lF3sic4dMYXRPq3glOh/NUbtIee2uZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVBgzGdM;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5BC606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 07:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVBgzGdM
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1934859866b.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 23:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110807; x=1796715607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
        b=AVBgzGdMYlAj2Lh4ZfoKEdqBArhBWnCj+pScjpGKzQ4w5jCa0JvP4MtmQRpxdjYpHf
         MvTmbDW8t0YCwmbLNijxY7Z2ceIQv6bYMxxuCwB4Jf5+GbTvJnEM6jF0DzKXojxF0gCk
         TxJgq/LoqDWmPbU0kkjW/HtJVUGghRDaioHLHK4eSz0qHILhGFdUlt9gXl1mmXn/tdmu
         zt54vK9HgAe2GSYUB3P4AIWi1vglZ2dxW1iznkxxUUpF/7LNllTT5e5AKQrnMD2QZMIh
         DkznwnRCzhk+Vn0yI/KIKFzLYS/ZU6R9ZGX9ih7wN4pYnJ1FsMTAaRjwGMSGkjVD1khB
         bIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110807; x=1796715607;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGTwSfrPCEuomjkXn58fzaZLrr7OteDhgcGu+S+t/FY=;
        b=WUqIEftIDaBHLA4dQ3Xn8AEfmdEt+gXzMagfNrcuywlwbefndAldqWh8gq9ebkxFLv
         FoK8CSRo5Dluc3xIKbL5CKFzG8kAMgja/pcniETzBbUNPNTpgZ2OofgP8UDCuII4IS0C
         lu3f/IsSIP4NahSOhE0a2bBt5jNEG2akgM/ymi/hSipHEj5+VFBqDsL2k8izDP6yeiNu
         mG9Mz6NC4Q+uj/nId/wl3gbvoD8zD94bosbYAfPVXwzHO1OOFJ6AFiHRXLHXaGywCkCB
         Ke3k79zx2wDoSSn0M+waJZceMsNuduHSt6JygzOQeFe2L2fepD1jY14dObOKc8mJ8bdY
         Yitw==
X-Gm-Message-State: APuU4Z/8AkM/uckR4csuXZhVjJHpOJWdp8i+9kZKRtqVn90GIMfl5LBf
	XflKsHs6wGPTUvilD0SrchkMMQY6odMWe6obuXcixznkeIGnCeFMMq11
X-Gm-Gg: AZFdTZfe9dGNmmO4DJSiRhgaJDukUR+ex9ej8zUvHIOt2M6hGKh6FK1+hmVdg5m4cBM
	JLftnk894m66hv8EvFlbWOF2wNUZa+ihDIB1XtdTRhxP+UEp/EqW0H7PurBzDhFykcM8ZmXwAUc
	We1c2FYePQOER0LBG91BRBlcMwtPcWAAWaPoNBSSr5AtCquynrAT3sSwfvna9vDcrKQm1PAM6Ms
	vJytrjlZHB89LQFQk3Hu1F6ndAn4ZKqhOfXblNJdiIa66XtrDIw+KRElVj0NUT+yyQTHGE6446W
	R8cBfhfJfuzUU5S4ufR6qRT/GRDso8215MX0BDikUArMiAx+/nyw7jNRDMuP8/TAcm3heE1pHE0
	fqkKWEsWGqkLES3441Y2kkvNQM/JT++1ugdAOuD+vVapVPU1vhmCB1Dq5uzcnUGvfOCqyEp5yJS
	hoYBxBdY593653nT4dfGMqNY9ACExndinAk6L7HIqF9eciyk+sdWNhjPYL+7O/eRB8tCvyK4qg3
	s+KYLt9Hw9EonSFDnjmS4/a8VPDeo4tx0SCoZ33ztNE+FDuRq2GJjQ6yksFdIXzniVb6iHtEjgn
	UA7C2wRPviDzOscI4ddkgtyjaaPao9X0dhk2
X-Received: by 2002:a17:906:b04c:b0:c48:1977:e1c3 with SMTP id a640c23a62f3a-c513a818864mr2403174066b.21.1796110807011;
        Mon, 30 Nov 2026 23:40:07 -0800 (PST)
Received: from [10.38.18.54] ([213.255.186.37])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec5115sm1217960366b.51.2026.11.30.23.40.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:40:06 -0800 (PST)
Message-ID: <37d5e08a-42ab-4a81-9745-2b856f856afe@gmail.com>
Date: Tue, 1 Dec 2026 09:40:05 +0200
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
Subject: Re: [PATCH] power: supply: bd99954: select REGMAP_I2C
To: Pengpeng Hou <hppiscas@163.com>, sre@kernel.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130124436.74649-1-hppiscas@163.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261130124436.74649-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:44, Pengpeng Hou wrote:
> bd99954-charger.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but CHARGER_BD99954 does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 0902f8366491 ("power: supply: Support ROHM bd99954 charger")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
