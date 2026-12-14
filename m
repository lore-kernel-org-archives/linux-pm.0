Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222762;
	b=MLjj/vrbuh/ioQHNZGi9Gezv426PpWQaXCJ3A7eCT9ViIs7Ru7XkjwBFSxOiHZqDXDE8
	 jbHgNptcxMfdT2pzcrDESLcuzexPShTeBnltW4IorkzxqDQ+WER84a6tZaDHhPrkdbLtL
	 Ikdnrhavy7JJRaB4qZIo09XcH6T4nwt/TRYV1Oxf77ZuNMVbCQm+pSum4ST5B0YHlWIx4
	 25FW8fEL3s6437YbnpOywNsh2UNRdzForX6Fku0oP30xdIECuN2l5hkIm+FpiqL5S8FO2
	 AWFzNp/22W20ohQqBnIaWpZiyBIagPD58b1xIWebdc95vHqrGO5/i/mtCtqgrc6laCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
	b=M97fbGtWhmqOTJ31sLz4xPYe8f3X16MmeIjnID5CQZGBb1c97jP/YpTTvf5WOKwTj+kl
	 tjmLynCn5USkcOEE0Dqbq5NT0Ugi9eFzNZrFEVOqQV0A/4o4aIYsb5JZmIv3nnAr8B7ce
	 nZpJiPTn9leVgt2coeIzaYYbuwTyDhQAyjyYB8VGkiCMAcIi02Ftc6IxIJuxezT5XVYc1
	 sH2a1MSwKtU6Gh6djcVZfJfjBQAS3vZDxXiDyqT8yqnw6K8wJDf+0gD2H3lPmYEfVoGV1
	 fZswbXf7uCkSHlz9Z2BJfrIVyqJYkV4ek/yODCUOU8GM2lbTlx2fClnwcHEPdH1K2eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA519606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 04:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA519606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2820309a12.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 20:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222760; cv=none;
        d=google.com; s=arc-20260327;
        b=sYsHM+2bczu0Nc22BIgrY1Lv5DNQjb4klH2HJ+/DI5VTQB2NJAgUOmyJ1lOH597mVs
         F5PhtQyVs2YavxVxYdqSi4aqOFd0U1G9YucAmpWZpobpwAQJuPvFd4wiL6EvxHMlvJz8
         1pXGqowbg71T0/w0iVDtN0+D/KlVm98EMpHesssRjuIYIGnYahhHI7rNMXdfJ+ASgQe1
         PadcCYRwINS7cqS+J2fqtWuFDt/Ims+MX5dSbVjBUbhPM344tu8wHDDguwzqVmCr5Vuf
         4c5zPEy29AGebjcAyw6CynPcdlL6UsbQZWGi8C6JI3E9L+EO7rLHQv3Vg/Y8iJ9N4DYN
         qEMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        fh=cipffNkGHopY9RjIxMGgoMVOvB2dsuS4PxGgdyWVhkU=;
        b=PADzAqj4Yf24I6j72rE6JqI2v7FvYuR6Skcxdzz8xzASLQQEmMT9F1mLI0eg7L0DSh
         4Cs9nd+oQAfBsRIDJn08gFMrDia2GOeGMt+c4DZPzjQ+W/L0b+155Kt9yrGivvkvcGGW
         D6bPXH8B+yzyP+gxLJCHsTer2mZ7hsbDUjasHIHqZlltTiWDsYgVKGULjZ2q8iOImTWy
         eM+uc53WznfDQNbLZ9k3+CC7t2nBqhTTXdsBcE4MNIsLVqGaP0PdR4ehgmWdZll60jtA
         LWMXeLMYQP/R1AMxC7igXIgXeeBsCHFzbsMqUhk6c85WX2fBm1jcl7Z5XPYzHnqVIavP
         Gtgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222760; x=1797827560; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=DndAeBOKhEB1CEgG//sqc2f6bKbQY1ALPqKrIexwV4YN6LixG0OWLZ13LYjaMm/cOz
         gsllAB4Oa09lW34JARRySEBzw7v2ShkUl1zy+j1lH+KQp707K/0ZpQcb3TKVwVaBGt3V
         E0RKRLsD8Ca3UY49w34e1MGsyLzJDKY2lN8ufYURWJ2SFGbYVXhSOuWxLT2e/Xmf59OO
         Y/ioBJ7RPcd+FLvKluZWF4f/wJCRJfZTX8q/lbk7+IFtWOiXvJegrbkS2kirsX8g9ynL
         U5T8900UCJE+mSsqYMzeMS3rbtIXbvzywjaEyeM56H2Ezj+ct+GYH8Te+ZCAxpiMSqTN
         Ettw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222760; x=1797827560;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=o4fdZyAadc1xOrccXgUh2I5YkWrWFfchNqQlUsouguLb6G7ypZ7RVO+jPyfzuGyKzp
         vFyIWO+Av3zgJAfAgJirPhHJtJHUdrzdQxTPR3tuHL6bkvNFrq5jPQ3YN/HbIpmH8P7t
         dZw4Rx/k0X+y/qDPmccUXgPONnz4+ZTUNbBIRysIq+zkHLk6kFq7Jv2QasoIk9rw3tkD
         GZ6GyxauCASp16kcWKU2Xlm+an7PfhNtcF7SiUHxyCtpXx/itoXd5YTSRp9nAP1E2hZS
         jzX1CWl1TosLJE23epiuXO6Kho7MZa3SFKX7PM2AGXy08FwFPsAw6m93LXeQvqDPzjfs
         iMvQ==
X-Forwarded-Encrypted: i=1; AL+hErH8yM8sdnx0S/k2SyobTl4amRgIRjJpRVe9keVcprE9qhHesnsFij9IUX0e4hDOsOAJXTgC8ybD4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHI60wuJlJ3hhvwvamXDxrkeDZ51M6tmLwRQM7jbbGKDk8viny0
	8MFFtkgZHmccSWdPJGBZ1Bu1PgmnVehmsd09V95l0/DKVM1usOcUgJGvPoD3PwUFMYJHikTtc+x
	/0jkkE7wwrhPd+EV8MhgSd+h83QqFUjk=
X-Gm-Gg: AZFdTZeq5K8dW9KYoxRHE+De4x9mCxpxekqd6j1f8GZYdsUYZ9iiqGlyt9gWrP5tNKI
	p64cMR0L7tJ4JOw7XuqDUSvR00+FWU+DCfJfawLXa3Z/2H39AlSwj9bKThPfXkihs7p7pJJbXli
	7yto8JYBUpPwGqMaYocAuSxW6cNpS9F/2Ljk3MFrDq9mwuDHGHKDC9+Oab95RGAL41nC5uVyUjz
	f01GRJYnnwfmbGOkntjgbnH/L9sUwrKbsU9Z1kOgxaU+/7aK0K+AgM7+aFoCm2Mr0f4ugfO3Ca5
	H7N5q4ipLIF5/6H++TLFXEJFX7hFFknb+BhK5h2DhZrRSqqSS53VvH/Bh1cFn+qIey8zKFk6gNM
	PdO7pyc62+Fga/4ywuAaAYydiGRwSPlBDe0qDt+mYmltJOe1xhE0q+MnZkPeeTWApkl6B+ml5N+
	Mm30ZJaOjh2GEbhSRCJaBSsocd5FJL
X-Received: by 2002:a05:6402:551a:b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6c3c61b3764mr2265731a12.19.1797222760471; Sun, 13 Dec 2026
 20:32:40 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722016189.1367844.8269469647512611580.b4-ty@b4>
In-Reply-To: <179722016189.1367844.8269469647512611580.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:02:29 +0530
X-Gm-Features: Aa3M54rlS-moqTEHX9UxwAvuSgz2a6LXYtuojqhKRxA67wPNxSmVe3Zd3wfWtQs
Message-ID: <CAA-+ukJ3WN_jCmra_CN2SOoZi8Uv-kneSAbVeo55Y1D3dALEHg@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:19, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
> [6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
>       commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
