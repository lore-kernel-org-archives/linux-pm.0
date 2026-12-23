Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008099;
	b=AFqGKF3BvczLz0fXcMbxtjO/1XQK2t0gExtPGDpxRuWQzYdY0vwgQnvnEdD17RFWWGWV
	 upqGywNPzTgI/CSHGyNuYaBqAvK5ggadRzow4fpxcMX/xNNnfARjUEFNBeS5MogU9gJSK
	 hiqZc7YZ+rBEDdH/gyudc7WIUFlQG8iD8V3EbZkVbx4S5QUdwBHPjUGAKgolG3NLjcFjP
	 XKvWwRyoq/EqDx7v7EcHjKOk0lAaj6SdOqdSjVi9evsLtumH5fF2O+fiMDQzEqHmMJBT/
	 tM5jzjZINmp3soRxaCqZp4/CLH2d5wNRGBxBBjDcpyS/bt9tUhxbQPfSWI+OSj3oVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EyeNEGBNdg0sIj7vcUFGknuGgZtBf3asazVE6b7Rxw0=;
	b=0mQ6usKNIkZlITH3RaF1rvMRM9YOrB2NMHQ4QfYCqswVj1kK2OY/m64Rh1giF5mrAJ1z
	 btvbQQyQAiZUDGMFd2+cLg2KoIKT9MpTN7+SfB+F8tAShJX1+JU/atQw2NMro550MLqbz
	 nBF55FwfSJTklCfC5e5H7sdzkdfkTlNQe14j3QCPOPKrsJhYGIuVrYlTujN0kEsLeL5wb
	 wtp+qojqCdiDLfTEDk5yppHLLD9RzzT3HW9qwirYnyE29a0f6E88ljmTjuOJ7wP6MSRMo
	 0DkvAGOdknzV9RxIOU3mJfG3ZFXhUOv/pxwJXOj62PuE/5nLXs0IR5fu2A2L1UnALSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxUqWtaS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2EC606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxUqWtaS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386b3524415so177458eec.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 22:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008098; x=1798612898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyeNEGBNdg0sIj7vcUFGknuGgZtBf3asazVE6b7Rxw0=;
        b=pxUqWtaSERACGkvnJeKruoH5nFZ7JSEAy4I/DtwgI/ImhHE+JhRSsCdrHfCYmG/V7P
         JnAOQORCtk/SsJ4QF6m5ACl9kuUpA0w1M65NCxbzc0tJGk1oVKBblPN0PPb3g8ZJ0S3G
         RTom0cmr5SHD7zSirSCMWugiQ6uVyS6qB55AQqv5qVMUkTIE2gLTNug75+sVHFwfzbz1
         MWfTkMWYtRxy9WsEH2W1GCYTcNDdFjU7B2+qRk9GPu57TM/Bl3GNuynzelz9JrEAsgUA
         G5jTFIn/Ot3F/sii197A8eV7Hkgc0cWqGeYyeFsPhZH4sXQNAJVyyUMiHAJlmFENLxoC
         J+Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008098; x=1798612898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyeNEGBNdg0sIj7vcUFGknuGgZtBf3asazVE6b7Rxw0=;
        b=Z7FKDX9qeg5lwGYj5nYKooAXlJuxrMpP1qBavNOvE8AA0xetbV5ERTqFgcCV1Lf7/m
         tqHMC5WJfm02XOP4KRhKXaA6Rq7Nx88Yb6P/Aj66o/d9OESgHyBm2CqJ26alq+id12z4
         n83S6Hj+XyG7bTJ50wU/f5P5glDHgVFrVYvZxlYXbar0rAoMP0BqxpxfzxhvUgPXGnry
         YV6ko52MyZgczLn5JaWZpxFfQl+Xj+NjAHFNTEU6uycMZGijle+c9ldbmMq68KHCyVoM
         70uxjaL7uXRZCyc6axnnaCxTbqZ7GSlJjniMRHw2IUNlgLWOR9aUCEvX6Kb5EDSlePmF
         sqFw==
X-Forwarded-Encrypted: i=1; AL+hErGQkI5XPvWvyTYvRqj+iCMr/e4n/CcTr1Js4QokpKGyb8UMlv0O8hTxry6it1DMDrf0He+B0Hiklw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJwwoC+GlqCADoOhk4AzT5qnSPeBsnV58VURL+uG9q07DWHztA
	vH8sVd+3TqmqJE+ZbIpxZmsN3R2d2ldPqDVlFDxbV/Laj7IkZ8YJE1Qo
X-Gm-Gg: AZFdTZca8axWp6602NB01x5UwmQGnsYN2ehOYHvkTWTNQWouANGtzhOXfsx0y/dnCrj
	BSrXLty4ya2gW/8JTcgvzoVno+zrqWB0MWk/3iQ/9EIXHtk3c2nkAqiFYXErxzWJKPCCm+LmZ06
	8GWsxGKZMBWsX1WMf0+Srg5dXMH3hwNQCg+ag051tIcjLPeYlyBNazkgduvCRWCIJwDddFSdb+G
	dWHkOYzv8B7cToqdBZ92rIdzLFd2DQwSlZN+aRo2FqHlv74VpCuMPgTS9DI2RXPBt88bYQqimHA
	/F+S8wrIVBwu1a5ssyGei6yaP6iskeiYL9H4/dDbK/TjAsMrxwJ09YX86Fgxe9hGqY461FuF+Qy
	5rRl3jV3/FhyTmh4SjTbDLez54v0ph1Dztx7GyOherN3uJp0ek1ZhLnmzMmlRXXG4bs67K9sV8m
	ezwb5JYcERzQllLBlgKUFwSvNi6eEM2uV031/KH79C4f02kJyShzKRxLbmrjJ7RU7JxOhxx3PLM
	oRQNtZ2IauR/zfKo4mijlYNYGx2d/C6m3kR9zq3S2e6WTLt2fU9Rby1SayLRtcL9nh+1bBaSmYK
	vA5bnPBbLGJbF9HYjQ78m+CbhSl53iyyzek5hzkOlvMXPrt7Df8gb3bJqSnFwSkb8j0vxHulA6M
	spEqDh+9D9++wk26B4hIFxahfIOYng6NE2UP4NfGyb3fZDzs4SNZK26ExmNliuFFPRcIvdVvTlJ
	pMbG/fvgs4OcowT9U97KjWPl9YHuPes7uT4r4KJ1ETFbR99ewUATGGQFeYsCTYZYTXe9jn3ec8B
	Azs+zIfJIerkeU1Zik34j97P8Tq7a8g1AIK4UvRdLvD9b0=
X-Received: by 2002:a05:7301:7309:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38b14299863mr6168997eec.0.1798008097821;
        Tue, 22 Dec 2026 22:41:37 -0800 (PST)
Received: from cachyos-aura ([2401:4900:6877:cbbe:2edf:91c8:19fc:29d3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm39184383eec.17.2026.12.22.22.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:41:37 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] cpuidle: teo: Keep the tick when intercepts predict a short idle period
Date: Wed, 23 Dec 2026 12:11:31 +0530
Message-ID: <20261223064131.12183-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0j7mb6dGFumY9PLC8sda-7E1gSfg-=ruwQavPMX=cLHHw@mail.gmail.com>
References: <20261202082511.1475746-1-navonjohnlukose@gmail.com> <CAJZ5v0j7mb6dGFumY9PLC8sda-7E1gSfg-=ruwQavPMX=cLHHw@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 6:09 PM Rafael J. Wysocki wrote:
> This means that the attached patch should work for you if I'm not mistaken.
>
> Can you please check it?

It works here. I tested it on 7.4.0 on the same machine, with a module
parameter around the tick_intercept_unlikely assignment so that stock and
patched could be interleaved in one boot. Display off, HZ=1000, 4 rounds
of 45 s per case:

  idle            PC10    time in C1   psys
  teo             70.4%   0.85%        0.96 W
  teo + patch     78.9%   0.04%        0.63 W
  menu            79.7%   0.05%        0.87 W

Package power at idle is the same in both teo cases (1.75 W and 1.76 W).
psys reads lower than package at deep idle on this machine, so please use
it only to compare the rows.

With a periodic wakeup, psys and p90 wakeup latency are:

                  teo              teo + patch
  pipe, 1.5 ms    3.93 W,  52 us   4.17 W,  62 us
  pipe, 2.5 ms    2.65 W,  72 us   2.29 W,  73 us
  timer, 2 ms     3.13 W, 232 us   2.80 W, 233 us

The 52 us includes one round at 10 us. The other three stock rounds were
at 62-70 us, and all four patched rounds at 61-63 us.

State counts and residencies in the format Christian asked for last time,
teo -> teo + patch, summed over all 16 CPUs per second of wall time:

Idle:

         entries/s       residency %       above/s         below/s
POLL     0.0 ->     0.1   0.00 ->  0.00    0.0 ->   0.0    0.0 ->   0.1
C1      49.6 ->    88.7   0.85 ->  0.04    0.0 ->   0.0    5.5 ->   4.9
C2      17.4 ->    17.2   0.76 ->  0.92    2.4 ->   2.0    1.6 ->   1.9
C3     292.7 ->   290.2  98.14 -> 98.77   52.0 ->  52.6    0.0 ->   0.0

Pipe wakeups every 1.5 ms, E-cores 7 and 9:

         entries/s       residency %       above/s         below/s
POLL     0.2 ->     0.4   0.00 ->  0.00    0.0 ->   0.0    0.2 ->   0.4
C1     361.1 ->   615.3   2.19 ->  1.20    0.0 ->   0.2   50.8 -> 167.1
C2    1705.1 ->  1977.5  12.93 -> 13.63  169.1 -> 265.6    2.8 ->  10.2
C3     224.8 ->   219.8  84.42 -> 84.57   49.2 ->  60.3    0.0 ->   0.0

Pipe wakeups every 2.5 ms, E-cores 7 and 9:

         entries/s       residency %       above/s         below/s
POLL     0.1 ->     0.0   0.00 ->  0.00    0.0 ->   0.0    0.1 ->   0.0
C1     115.6 ->    82.6   1.44 ->  0.29    0.2 ->   0.0   29.6 ->  47.7
C2     835.0 ->   812.7  13.12 -> 12.40   11.1 ->   6.2    4.3 ->   1.0
C3     277.7 ->   285.1  84.95 -> 86.90   62.7 ->  55.3    0.0 ->   0.0

Timer wakeups every 2 ms, P-core 3:

         entries/s       residency %       above/s         below/s
POLL     0.0 ->     0.2   0.00 ->  0.00    0.0 ->   0.0    0.0 ->   0.2
C1      78.2 ->   161.7   1.13 ->  0.39    0.1 ->   0.4   23.0 ->  59.9
C2     528.0 ->   525.3   6.80 ->  7.08    6.7 ->   7.5    3.4 ->   4.3
C3     308.4 ->   302.2  91.38 -> 92.02   62.7 ->  58.1    0.0 ->   0.0

Tested-by: Navon John Lukose <navonjohnlukose@gmail.com>

Please go ahead with your version instead of mine.

Thanks,
Navon
