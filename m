Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873462;
	b=RcxSxzbVRc22zXrfDOTUmokf9vK5TZ+rdjmjEpraU9mC4ztTuZWq992qAycWmFtTSlbA
	 p3ms1SBKF2E9ajcw8cDs5VD0Q1LPYMMkdMPOrirduC+v3iaBMCDIN06soGno+8QazNtRX
	 KSBky0k61LxlsdreeMA+0mhAwYSrl9Q1Sqz31z9iplxjtSAntH+x1KhpRzFtyX33f5g87
	 ykMo426+1llj/KbHUrTCv2vS4En2NGzAeNg7NlGQvpmym8FTijSTwGzcURhRdhnhUdWRq
	 KLUAiY5PMBMoMRIwKnVPm48QCu6FlVSb8HTjzhfJXcX/PFN7BCYSPvlK8ysIjtjnYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
	b=CF6JcwNm63p9VnxmvUjEW5uIjem8lM5Czpgw4dqxFaUB5dLXxqxY6CCgy7UySk8/lRWw
	 YCsJb6h6jfxDea6NDCIfkLEHEWFy9qC2MEVM6QGu8mzthsSq5jlhuiay2XOUk0S8GKTj4
	 JV95obPQkxsHXjdwpFafy9jlGC7khvuqM6LIze3kWrVQxVIrbbUBrP9OreDMoOFL8SY+S
	 7jQtyXrEf2O1RXWEmCxtD+zn18dRNtCfBcFpn+HuRxR0Y/tEZ9djqkm4Gvp1AZCkKRk/q
	 KJrMfvWmflO7S/uN7iI9/lg9VrrUXmhUgif97MNmK3BblFkFA1U+Fqqpi5EsbdDzqDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkhGssRD;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56341606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56341606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkhGssRD
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-924848d319bso92562936d6.3
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873461; x=1799478261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
        b=BkhGssRDySzZO1NfQYQdZ8i/ufIdTCcO4UlFeAN8d34dgMvuSrPikL6S7qKrLoEdWE
         CI0AEfwGLulmszWGrFCUNT/b/VsoO+tENQiCxjyGT9oNcO0sJ7aiIok1OjFjIGE7Psuj
         BKdbTWv53TM8zkrwJdb3PoDDJ4PWffbw1mQJCrQIcrR/7h0axiXgzMlyvwICvvjp74JY
         mN18svrqISOSECLMSB3vBXpwRFWPTrERPns33t0+HYeaCx8F2BqGFEVitLwrCM7WqA8y
         +f2TyPkuhQIqcRlzaVa8oojxjwTBz962fJF28bX4VNhTygETY5OvD21Qb1KcGqiy/Zln
         yO7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873461; x=1799478261;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
        b=MNc23OTL4ADzro+wis3Sx4ziUZ8Z4ZaZEurD+mBPywSZLF/YoFoyxjGSdZkO4pVVJe
         Db6gNuT/H+bOO28wdLk8/Az/ndg3EUDx6bkX99463k1X0c549lM5lU/tjzD3SJRuXblL
         cW3TyjHmJwrLGpuMOM0F7BYK2UBKjf8WYjfG50sU9PatyFp3Bfo1nTucBcq52VrddB4c
         wHnwsEZ2gjSsdY9FB1mucDZs7kbcRhjMPP9luoTXLLo04KrjeMaIITqNSEuia/x8/zpf
         7cM+Pm4NDm175RpZlcpKdILyZc+ofFlvGzRk97Qc+hPre6LvMLQC03LgAYkyW6f9jJmW
         cw0Q==
X-Forwarded-Encrypted: i=1; AL+hErHjDDxrCZtYcIw3ad9LuvKNu2wDYFo+qqyhF9lPXVEmEO0b8R19/ac12zIiI4Di+rLxqg9ciorcwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0xiKe+FReCZP8bsT/QNvE31MQXfcNi6MjjSN+OmULZgAOTBYy
	WIvEbNQOi7eDA+gbInydw7mqtFHq2VmvXvwTgnN+astQWVmJ2+g9Mc3p
X-Gm-Gg: AZFdTZex7sP6LmvaqzLvuoPpYtxTu3pH4aLv6geQemLHkCHfBYKvXkRG9D1Ng7v4sXq
	9pSnCxrjXSyilD1aeVLWA0cad7kLsrMpTRm8FFHvXf7k4wXxpUIr+l8vQfGVUSUo743NvDYQPMl
	/MM+BywSlM2zpgM83En9Tb0DO9lCoTcLNUZ3sKz+na8Oe/aGUFMebomoDFfZm62lN7pJF82qgIt
	iOSUbv0HrlvQsMYykamGJeY5BtASbSEpmX2FYeTTE2ME3KlCeF+ezGmsId6RocnT1Sk2xQRZa7+
	drJ12OK5roSeRNI0xD4zeE9rs9bVpaI+zi5hL9rTA3JUcVQ8ZTki9hFPJs+pHuvETHzlbsVPuph
	y0NrDC/M81gWL9gHJDJ14kuArUK4q/yNsiFLubM+fDkJdtz23WmoG8qJ5A/GNj8EnDmonYHQa7c
	KdbSOFqzg2RDjTFYJZWBKs12jmKnQVg2ZmmwUXdUul2hkR0noh8rL/S82aDH8XSh1qxWLsT5gAN
	/qAcmLR9sgIDyISFIViYTBbBrjY6JE0X0Jq3T/SWRbfoVbD1bJn+m0IF3BIlqpTtZLI6LbUeAXK
	F/UAMO1miHBdGwXLQHyQRNSOzYawZmxEbGpK2JV9W5IaBf9b3sownF2kOo/UUajEwCe3Iqk43VN
	VHtvo0LAR5fihKRnpiQ7JdXLgqZHa1ffSW4IWDRrp/oHKXyzB3SX+i7KvgtVUppH+FG3jZydGVT
	hXtad3gnB7hqyWUl8fyqAQQXDFc++kyxrP+zAeOdDWBYcNfpWcLRU=
X-Received: by 2002:ad4:5aa2:0:b0:924:7a2a:e37b with SMTP id 6a1803df08f44-9249fcd0b21mr650177516d6.42.1798873461175;
        Fri, 01 Jan 2027 23:04:21 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm347184056d6.0.2027.01.01.23.04.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 23:04:20 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <00a64738-93fb-4724-8bc1-63d4f785fb6b@gmail.com>
Date: Sat, 2 Jan 2027 02:03:49 -0500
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
Subject: Re: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Georgi Djakov <djakov@kernel.org>, Brian Masney <bmasney@redhat.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

The same votes are refused on a Samsung Galaxy S5 (SM-G900W8,
MSM8974Pro), and this patch gets rid of all the errors there.

Without it, each start logs 16 lines, two for each of these:

  mas 2, 6, 8, 55, 56
  slv 16, 78, 79

With it there are none. The display, GPU, Wi-Fi and the bandwidth votes
of the other nodes still work.

I tested on 7.3-rc6 with your RPM message RAM and PNoC route patches,
version 3 of Dmitry's IOMMU series and my other local changes for this
phone. One of those also gives the CPUs a route, so mas_ampss_m0 was
voted on too.

Tested-by: Olivier Pinard <OlivierPinard92@gmail.com> # Samsung Galaxy S5

Best regards,
Olivier
