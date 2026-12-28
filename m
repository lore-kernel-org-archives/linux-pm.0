Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473026;
	b=Xj05x7p/rXnz6OHGcvHGkGrJ6xKUKjnkt/FGoOgdIszjyhnIwXSqB3nGpeq5ETjzrchV
	 QlsjvoxHAEfcSRfZgg1ct/BsChM7ZgGtM2OYExODG3TWbJhP+1FExY0E0DenA1jUnfqiK
	 E0yZwCtm+uNuxZ6a+OLuQr/errErK/BeKD32oPCJxM+F5hY7h1EMOcWQIy0OViC+K+CW0
	 EzWuAG+WYVLLCN8Kb2GX7HcVtJjmUi4wr8p8+puzRgGP5V5t+Mp+u+X54RA4H4ZOvlEri
	 Z/0va5jMFIU7OM7ko1ppTL9mu+lGAkVW/4pi9oQlYuqIuqB67Qcg54Q7muqTCev1I0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qbOXR1Pp9IJn3U0q9macrbODnLUUXgAUrkarRo4MCtw=;
	b=Wp0npp+ojuXE0IizetzTXggu0kwQC7S5NoBlg/9X555A6NhP9UIcp8mR9KpeRPfz0IYH
	 3x00Bf0vEX5cx4+xF+Mj1Zgz/yyCsYXeVm/cC0qJmgc99UtZSOy472e5OAPMh/1YUVyGM
	 XDGMJ82GwXQFNWgOpl99Wq81rwA0X9tUPZzxeWOreRIvu2lkWtBdHXo7DFHS1ltlziajv
	 SEym5ozXGYYacPmXrHEdoUnM1VLSRktMjmL91Otrf1RjO4MM55bIe0fpgfMv5jRGwIWGI
	 /ZoguhLozjnXPU6rF4cne8OXA804hXk0GaFtP8ptkNgTSOGPKTbsSQ3FQke7LYuQ7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TS1yTepE;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3312606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 15:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3312606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TS1yTepE
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68093fbb824so3538760d50.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 07:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473025; x=1799077825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbOXR1Pp9IJn3U0q9macrbODnLUUXgAUrkarRo4MCtw=;
        b=TS1yTepEVViXQFCHTZ7EAVqMcNkhTM57Xvlv5+AtsGRnW8+VQ0k71yd7dgvtcxtqw+
         XUipOBsQVXeNditepknTkHcA8ZehLJ5OmtuqQ/Td2270fgRjAiYfGMa018Zk+B2FxQDR
         J2ge4La7GVyyLbT8Hl8Tm8bxvM7VKSZnRYX5zIAqEJ7pTvxKI+/Q6QDil7BoaMM4BuOH
         l5gfI95iwrcZp8WTw25de/ARzvVsA+HYc2ZI1llfN0GhbdQe4Dr2EZGB+ETLniOwXLfM
         R7VammL+rJKXoA5b9IjC8H3fJPR0LVnbf4+N4Q9gA9MmEP9m1PJnZiRxUz2aIYTwkiwl
         d8Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473025; x=1799077825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbOXR1Pp9IJn3U0q9macrbODnLUUXgAUrkarRo4MCtw=;
        b=ijECGePwYP/U+dWjX+8CulkziDMBd+An2SDJR1GX+dlcHvPvYyrekP3Z0c2LG+Uf7/
         y3Y4tZazzoK2KgwKMXeF1he4E9AkZU3DglpHPlgqeYZUN0kTn7c8UhVXg6ujjVrBPBir
         iKVHdFXC0m1KTdIk8ghpN4ZRSgCJS3aOpSaurJfARCjV7O1fCk9pXltzPZdCUJITz1bE
         iVxibLxRkKPwFI1SySdsZXWuZ3vq5xarYXgq9dI7ZMIiC6NiVUdUkvbnRHFTbFvUvbls
         qK2IezzvowSx2EHeg7a+OAEgTY6owwlb05rHuasxbywRhMEUk+pS2SnbgOA4pzDnWIZ7
         Uqdg==
X-Forwarded-Encrypted: i=1; AL+hErGB5E6j/Kq6HeI7qvz45HQfATmYwHNR29aXwf/qhKe4WGIWQULthkCqUI+x/RVS3z2rX1SevZclPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uELkI+VLBGoFJDYsxiCnFpSnOE5Pjbe5aNBgqVI82JfzyHSN9+7
	gWu6LoFJXnAqPvACylPuMF3ueoLFxPUeK2mCcaIUC8oOdProW/DmMqxT
X-Gm-Gg: AZFdTZdis5cJBUKt2rcYNLMglZSkBZ7xHRE8J0pI6jl5pDsQz6RdTcfgy+ePc3wIHWX
	bTECLbuRIhPBoSkKIIZEXB/ECGjZFQEqB3Dsed453VKeWtj89GMXf7bAflVUiF1Cb50hAxsGQ9x
	GaWzKm45G8Ht3pCFP84kEZnJd9U0WnnX3tgCPzj9dyZzmOP/V7mVfGVgzrgUgDt5Pz9uTU/f0Ld
	qRs0APp8YEX87e+p74xDGuwbTW6sai9h6t7c4DpEnMoNV3cbnDZ31riWMXazQtkZCPGjmL36KtJ
	vYkL+dSkyO8zCv7sWv8x1oh2/T3qlQabOAYRljXMUGNaidFPkQsXuPgpn74GK7JRaXW95QINmwf
	IsQf5nNiB5SfbP6otOKIJZObD7QjD0fuaQI7J/p+x4MvQnmbLMY6Ght/2LUfSVFjHiBVXuLhW1B
	0z3Q3qQwcCauLcCsy+K0Sgy0dbJQMpeCj4pmwEJGAxzIL603QO6SmRNp36qULkUZ74Uis/qHfAd
	HaIaGA+rlGpgxIneGsNdAQvJvCQaANW5GLlaDUNoz/INF1vJp/VFBY6SjLuScPtCIs70lglqoVg
	b/9j6fzs2mAdJNIaBu4yOEIAAQ3vBjwgnCi2EV4R/RZDAuMImNxHAsKAVxNZR9wP6R1uvGQJ4Zn
	wbnkXazVU8B16//6aAliKhGSrWT029NAbwE7MkhSPwZdJBBYyxcxtizs9157pxB0U
X-Received: by 2002:a05:690e:13c9:b0:680:47e1:3267 with SMTP id 956f58d0204a3-6820ebae02cmr5412761d50.107.1798473024562;
        Mon, 28 Dec 2026 07:50:24 -0800 (PST)
Received: from ?IPV6:2600:1700:4301:34c0:c52c:f625:6fe2:f372? ([2600:1700:4301:34c0:c52c:f625:6fe2:f372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm12129412d50.15.2026.12.28.07.50.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:50:24 -0800 (PST)
Message-ID: <7834d3ef-3bc4-454c-8835-ae91a5df3140@gmail.com>
Date: Mon, 28 Dec 2026 10:50:24 -0500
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
To: jimmie.lin@gmail.com
Cc: konradybcio@kernel.org, sre@kernel.org, sebastian.reichel@collabora.com,
 linux-pm@vger.kernel.org
References: <20261225-b4-mm8013-current-sign-v1-1-2755761a917b@gmail.com>
Subject: Re: [PATCH] power: supply: mm8013: fix current_now sign
Content-Language: en-US
From: Matt Cabrices <mattcabrices@gmail.com>
In-Reply-To: <20261225-b4-mm8013-current-sign-v1-1-2755761a917b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On Fri, 25 Dec 2026 13:14:20 -0500, Haipeng Lin wrote:
 > The MM8013's AverageCurrent register 0x14 already uses the right sign
 > convention, so drop the negation in the driver when reporting
 > POWER_SUPPLY_PROP_CURRENT_NOW.

I tested this on a Motorola Moto Pad 2026 (XT2575-4, MT6835), on Linux
7.4 with this patch and other patches for the board (based on
jimmielin/linux 96ac02f92f0c). I logged current_now every 5 seconds:

- Discharging: negative in 343 of 346 readings, down to -1465 mA.
- Charging: positive in 256 of 258 readings, up to 1381 mA.
- Battery at the charge limit: 0 in 8106 of 8108 readings, never negative.

The five exceptions are all within about 10 seconds of plugging in or
unplugging the charger, while the average current was catching up.

Tested-by: Matt Cabrices <mattcabrices@gmail.com>

Matt
