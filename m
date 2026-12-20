Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746788;
	b=COVcLoiiIOtP/wkqIG7q9G/I7ilDXgZ4Qs4zfGM94mFC/cmPS5UfbNxFifzk3Qej5Vmq
	 Va9THkLIcUN8Pm4fx9OaAxWq7Cf5cmgkMgqQx5VGUhSAea9DzL/x8Iy9oOfjbaVq47c5o
	 kZa6nZ5b9vE5OzY/3bgmC5eiKsKOZ0gX8lMNFbDeHbmFBVTNjLLO32c4Yk0l80JBCMruz
	 G2Ic4py/+QGLXhAiI97zmTRyBECY4T4KGN8pVNMR2PJnKEZsNQ/eN5nqD6Wk7UOZmhDSR
	 /aTnLIUk2WzjSVyVTIocfF/tFbCZvXzR1y9ELxlPLCldwpea9V+qiL0FqIsaTzGgT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
	b=LStEsagFsOfNhR0bHfOyseJyQ9pHasti+oNhTA1HH93tv8tWJJfnzcR22U4DNq3w/yNf
	 nhUJrs+cytmCritcYzMCLB6FegAaPOw7JqKkrRcp3LVzlmwumncJldIvLl0fVa46Yi+a3
	 XlGqZa8e42w1Ax9V9dvnriR0zDkORUnuO8I0PESDZJF0XmnJ05VCqlN9aVR0gUD8TWDi2
	 zIucgoGQUlWx2ahwqzD0+j/IqUrd4zgV5VVp/MxGy1QfAzFRUlSCjvHfTenedZ57IA9j4
	 HZEQYIw96ao6tWqAahdpmuIIQtl1IJPdbAMBEOU2OiHV3mEK/8WtqC8P4l2/8AVgY0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT+6HoZl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5BE606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 06:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT+6HoZl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so28250465e9.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 22:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797746787; x=1798351587; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
        b=uT+6HoZloEvM0IAPEHl1xjBF/I7iXZJWdponYey+mwtnPiHrLn6OORJeIIAjfZBSDf
         fsRb8tbAfMMnmjzcpVih9nE72apgkSO1ZCcgrfDmJMu+BFdq63mgt/WJR0aMXT/eUyYo
         5fISjeks854MVJR2J+9pND3APnRefcN4F/S8baCkyQvFsRaGicdbWp3x00kxg150rgwR
         xzjussOCMdp1mMKvODuSoZk1/1dYslEEY8c6qPKqZkOCjpI9OM2ex0kBsMmC06htvqAz
         1KwoMQkj+ztg9/lzUTUsiF+UvIuLbg/5Wvx1902jDEt1WEEKqNi5FkJD+3tTvB7A6q2X
         eohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797746787; x=1798351587;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
        b=aXDD1Xh/JI+ZIDNtBtUGmk01bmgA9WrzpyNA6tV7HMuY3Ccr9Eg81Ze34+lB7bjnX9
         KXpvnnucD3CxEifIdGtIf1NCCgBYToR8WckwvAW/S1aKLR2Yybo6eupLmp+OFmJv3+41
         VsConjP83cLIUkm+L2l3h4cCvdXSAYzQ1vxCnsqeL70VX4vkn4Sb+7+9uYRhdosBgXwM
         z7v4D6YJKj603RjT7d2Khla4O3QuFkkkqdiKtw7TsU77MyHAEWDFafxNcAAX0/vobYv5
         8iB3kLNWB15J053h6N3vL2LiglL16dcWKp2tUTFFWrNwaol2WLrZhgh36iV/P4dF7R1b
         4Sfw==
X-Forwarded-Encrypted: i=1; AL+hErEjpx9A4wL93I3ogf5kx+2udUEKVphLNSznLsUFozYBSrL30dLWbPm/uXi0cpV0aQBRPXWQ8RaQ3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9k4rGbSJPbS78SHaC0KHqet0GhIQDnFpN88edxvM/7f1QABZT
	XP4Oj6UBZZIm/Full4n9grEsFmD0s5Jvf8SKCZhR7mcIgaB1KHGv84UF
X-Gm-Gg: AZFdTZf10rkb/52hcrCI5Izs1qdM5cWpqAC2xMKO4zMwEm41aeIoG/hBzAYQt2bloIE
	Senm1iZT1iQZVr6RH/JViXFYP5IOC8DulmtW0IlL96tjH2799QKJAGBUOrdHoyFo+1K52YS31Mi
	qLJG0ViBuiAmFiPfHei7iPMoWoelD7A4lKGgrzuvTfou0/fSLiC+jwn4UlfoNUriOv0Es8lE9qC
	ZViPFRwC6I8Se1uQaKjAGvrRNql5N0hBPXkUT0wR+xBiCM2K8TBnv4NwgMGWFn/GvL/c43tYnCc
	sgSCT/51RbeXV+SWlm6p+XCz1GZWiNRLwWvdIxuN14kSGbPrc1wDItNNpaqW7KVErYuljYYNqYH
	WPLK7odak+Sk29PXHZrR+g4UXwRwLZ6YVibnC0zE9Qeqydf6yiYXkyq9DkQuWiWj4UZCThXplLB
	kpIflpwblrDCIm7sMUAo44rY7QbfsQU/YL+ql6p5N/4CXxHFEX8CO9E9fAMdKmj7ChL+9n/BBNq
	z41akDST81pJcbjTtvkoeq8l412F3rsh6iQ7lDPt6q5e/SzEg81VEbTZTh3LbNRqfs6n5F8Cq9Y
	Qk+feIP0/9izenKOSXdzL+c/GIail8QAsyR7iMIT
X-Received: by 2002:a05:600c:8715:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdb2552cb6mr61420315e9.17.1797746786591;
        Sat, 19 Dec 2026 22:06:26 -0800 (PST)
Received: from afrika ([41.211.35.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm105975775e9.10.2026.12.19.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:06:25 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 +0200
From: Sicelo <absicsz@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	phone-devel <phone-devel@vger.kernel.org>
Subject: Re: Drop POWER_SUPPLY_PROP_AUTHENTIC ?
Message-ID: <aydwWboOljZXcqfs@afrika>
References: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>

Hi David

On Sun, Dec 20, 2026 at 02:16:22AM +0100, David Heidelberg wrote:
> I noticed that POWER_SUPPLY_PROP_AUTHENTIC, which was introduced in 2012,
> appears to be completely unused. UPower doesn't read it either.

There are a lot of other in-use properties that UPower does not read,
or that it interprets in its own way. In addition, not everyone uses
UPower, while kernel is meant to be neutral. So there is no need to
drop any properties due to limitations imposed by UPower.

> I have a use case where I need to report that a battery is non-authentic,
> but I'm not sure whether this property is the right way to do it.
> 
> We have various components, such as displays, panels, batteries, etc., that
> can be non-authentic. It would be useful to expose this information to
> userspace.
> 
> What do you think? Is this something we should support, and would
> POWER_SUPPLY_PROP_AUTHENTIC be the right approach?

That is exactly the purpose of this property. So if the hardware is able
to report that the battery is non-authentic, you should absolutely have
the driver report this.

You will, of course, also need to add support for the 'new' property in
UPower if you need to consume it from that.

Regards
Sicelo
