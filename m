Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890385;
	b=nfbZcTG4Ef7txoksEJzSLvyCY4Dr8ab2JRI1zDCHa2OCD+W9pgibEesc8+q7tq8iwMS7
	 fDpLiYvYPFYL4zHHh9jF+fJv1LlXhpkKnao5Oy4AE5wAkXozloZMHeyYf+3mvnVmLT0WV
	 J7TYam42RP7MUE4EBzXfXETMa74JrITnFcvNv3+rhJRLBRQOiVY9+APPB7Nhkia4dxSlE
	 cn3FlIrV6NdgHTroEM7lt+SInSxVXWqhF2hifyhD4p4GmIvmT7jkGlnf3/p/tsfuglGIc
	 7RYnFFh+imOJ6bSADfXwIQa82Vn2WBRkvwgSWvlz2aXw6EwRG3THzRrrET0JzEN+wIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
	b=NLcvwVCzAqb7jyxUrVdaXYRH0u2bYukKHLjCoj55pyZf9t38SU1F8KQPQNJ5a2Hec1tL
	 urcpTPg2NcyNWy/bl5sOrklxrS2T3hSU7B2L4cNOUCCQZUyymIL0Rnh+3EARn8c8vXbWX
	 nQ2mZ3B2WlZeDyLfDBKvuYSmfPkCBwJ47Wojj9U/v+GPpRJpf0pw/kKISQeu8PTfLhOfS
	 oBc/ww2Wi+AgckkXhJQiVQN6mG+c38mV0KFl8xf4leFFFP68miS/3s7lfxe/EhtDtoWnX
	 /PI8YuNanoEMMTiAxHQOINvaOklXvpEyqYJJ24FFRaA21dP+PZk1nckMP+Wpk/lFAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQWm169F;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFB0606A330
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQWm169F
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ea1ba5so9734f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890383; x=1798495183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
        b=xQWm169F99mLCKQqtm2jpR5R3VQHmSbPG42K710D6hdDLx6RqUkY5Ft0zm17s2rxBL
         7j2QKZtSyUDNYK6SXUvavtz7naBFdnyeWNePVxQ/a+XPFxjmPlnDeaECxSWAlfYJChFc
         Y/+jdKAzW2uWUSQ77XHE8lDLapObVuWpIZvqywMKmgbzcJm9OSbAu83jK74nQeeO08iX
         T5om/RrtfiuS/NcPSyrMAS6eErZ1ox0XqDU8y/hv2OiMDtGXTioxjoWG7aDnYuLjv0OJ
         kbSNBgCVZnuB1w4JBHUgoJfDv1IRE/G8vngmfgDT8bZbaVOl8v0tFkF7VrlEyftTo+Qk
         dVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890383; x=1798495183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
        b=bqeg1AUzD6gsZiozFlRN0kR6PomBPSyL4oOzGZJGfgqiurEyPyImUcSrxLQKXVMSig
         3/VMfDeMgoOVar4v/IpXezgZxlYz409uC1Fwkn7XCcgQsySqs+r8BfH0NhpJgR75pN9s
         H/bsGFQ1xLdMDvidcT2h2UMnn5M4902mjh2/0kGUG05wi5AH8w2vr2cYb2FCt956EoI0
         ihWCLUpB7DIwdIwyuB5l4Mk/sXDnQX9VRMDxLH6ufiVKK1X1/Qgt4qZs+/Yjx1LnoYps
         Z6jGwNOs/4gJoAQzx7mSUng1MV86Bmsoe1Jz1lSdqqtL43U30r/Ob7g5bEoTY6k8z4tM
         kQOg==
X-Forwarded-Encrypted: i=1; AL+hErEXBlkzArg24vbOdV5Xew9C00sGSi4CC05iVGDjQ9RxEDsO935LKD1Hp/T3rhtXIPtdFVBk8XukKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMJ4XFfUadhJypCytG2WWNSe2Ld1cuMHr0tmcwsXJyw+1ea496
	6lDLpc4tOgF2RFA4Z5sMUX3D74RXY4AeZ0l5k7jqKDT1/H3Sa1N5HEVE
X-Gm-Gg: AZFdTZcktQ0Op7hRuEwSzwbRRxSwNx04cNcNFwPbo54x8CGlRnWJUhglMM+dgdrdxFn
	YhqqFpQxXl0H2YuFW+y97znx4oC4X5+RwQM4rGRtwwh4JL/5lIBVxw/L5XwMx0lw3B3tPVJ+skU
	wVVh9QeXGFErTRHLHoHPLQ4svU2zvwRz6OVscOlEbqVhMYC17VVO1mfQxUQfWaxAheTSu+/efRi
	6LLX2fCjO98mIEs6aut8lwkp/T3x/jgVb+o+TipXCrkmVaRjo6gr8E3EbhPxGu/QxGyJ7EKG3p4
	OACywxz2LEOz95ktFjuENrUQjHjmwCTNKSyOWTJRIBPiuZuJfkMHIALAWYtq8Pf+rnTp+ge0FTL
	RhD60AMXqBTVO8Ucbngj7xa6L34CAlrmQEjGZlaAz/aAH6223YcjN+S2akxJmF/OyoAWmqaNYiF
	CQF3hcvhAXZOkHUSvDq5vShebT26w7OecthW0SmlOrS+XjO1u7CkoGbvuJfm/2H8Fj2pttMCXPF
	YNPi4KYBbwSF8mEg7UdTi8ZsN6/EOhd2L6pIuDqXY6XJRSubj5oacoAKYCJl4E1OEG0vZi4omqT
	ziBcaJMzOgKjftL9dwkwFNGb3LeIl9lNFteA1geX6E3zr/R5rxmG/kO4GCLFkqXdgCqcZd7+Hf5
	LMJiiAd5zOVTBl6A2uiQWRXyZ9woxsxsh9x4=
X-Received: by 2002:a05:6000:26c1:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4effbb95867mr68459f8f.2.1797890383205;
        Mon, 21 Dec 2026 13:59:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm265070f8f.41.2026.12.21.13.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:59:42 -0800 (PST)
Message-ID: <677752c3-6b9a-4c9e-a232-82d39c91be31@gmail.com>
Date: Mon, 21 Dec 2026 23:59:41 +0200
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
Subject: Re: [PATCH] power: supply: qcom_battmgr: Report charge capacity on
 SM8350 and SM8550
To: Sebastian Reichel <sre@kernel.org>, Bjorn Andersson
 <andersson@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This duplicates an earlier patch by Alexandru Andrieș, which I missed:
https://lore.kernel.org/r/20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com

Please ignore this one. I replied there with my test result.
