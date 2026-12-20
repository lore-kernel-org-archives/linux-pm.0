Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783364;
	b=gc8PiWIDNR/hDzXIj+i91tMkcu/jNcFQ/Nnf1B+Xz+lViqYpmq4LVcrn6k5I8Vdt/bT+
	 dH/pmgPpzNBfBqdOd+i1I5I0oug9nJP1TQ9CbOvFzjFLlgi5ZG2Iv4nk4gqOX/SEmxCpd
	 NE5Gx1ofrlYqF43SyD99R+VxowvgzreKBUNo8fP50ZcNNPoOBGL3BWWDJQqUgd1oSDYqo
	 v7lQeDPXEf0sA9XYSFcdn7d1iiPQ0TWcb9sl7yIrk7yUU/EPfFrlcLSAeID/dgr7G8okU
	 wiaBFrKBKRu/5xV4dK96dq0Q5XU+p7YM+oj+Uj/nWEaBizi9ap32oxaFwMcYnP2PqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
	b=EpyPzdtjztk5najqclm14v+8/7StRVLcs9DBne4EFKCZiPAvUV42mEdmA+LrUncXCUn0
	 pBf4pggnSEAzNmOD/BqV6fMKoD0E8CX6eStUBwCrc55ULCRwGWZEsUr3OeJt0DyesllBy
	 T6WP35Ovha1DcV1dRiW8wZ0g4vHvXAgi26OOAaCquUKYULVv3FpQNXae6ubspaTfJFth9
	 HsVjF6SV5gZhKm74EKGkljGfCjdygkj97HdqEbu2jxcgaVLg4KLvqOmE7GNGBSIOPanBR
	 Y4ZFZ5i0E5tEtiMGQ/d2ipvGzZ6woF2sob6d6PkWL+REjHbWMLrZLPaC9VqjEySUZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D745606A333
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 16:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D745606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efdad4c962so13390f8f.3
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 08:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783363; x=1798388163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=bfjo1gtGxOgkJ7/9+xBqt0D4MRM2l3m7+71ZOhfD301/sBAFXkvw7cEkJAfCWrKpiY
         JkKs03C2IC960SmVdk0hVLO48nfKo6m9E5V43bKli2sDPcrino15C7z/dTXEy5XH9U4d
         F9suvk3Iw3akYIbhRq8A0tSmPHIY38jyZNf/VKd98pwEv9HjBwzopxuBQdWIhrggAUvu
         QXEDm785bWo2IsvO6osDGU/zyKB+SD4akxUBD0orQwVAQ1ufE7EvRMajCL5ayM8N+Ike
         wAl/0jBt13kRTBnmQNv0Chb4dYL1YGMGbEIr0pJvw+TQp5ZB+zC9BifXFZU/LEWlGZ57
         VF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783363; x=1798388163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=NtM0b+CT63scS2D/zd7XA7OsFAmgLDPfy1/zsXirZ3P95yhzaFolwH4IVnkjGp8uZC
         ueW0iMrzsASfEOKzw9hLb3Y/ZQkqDbVldvWYzKk1iYEbM/YixjAHi7dXebENb0xF5EI9
         SaKnLpjhskuv21dU0fgax9MK+jwv1aMWEDxFTFlIDyKSyIkO+PUSNdZIc+ueIdhiRU7H
         rUuTHBNjxpdPY/4uJEzE0S4RY7gDhdwgoSYaCu2Fxvz8ZtvfQhujKgDEUD4+/e/j5dRH
         V0U1kvu4mdh2u/eZDmun5WHIYc9NS6aPezG1eFvZVPCdPaHgB/GOORTsNufgHFUFATDl
         r5OA==
X-Forwarded-Encrypted: i=1; AL+hErHWOWyoGYiizqu6wfmvksT9eytOyCzSgJsb2+p4h8n7US/WInEq1svDSqe3Ohm0tYqvQXU8XVxHnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpyMkuFWvUlyOfVYzIC5bXXX2TLZAVustRCmr98svuTIXshft8
	fYX3gRnSmJ92fAW6Q74tOUO5ugTdFq6ovkqyJqbMEDvPzU0c3yjtXdm0
X-Gm-Gg: AZFdTZervqbML3MypyXG/5nRt+E8WTQwp1Cu9f5WrqZo+41GOvaiKfxWmraIJwmqYQd
	myXz+5xsZalOuVEBHtfhdtl+Co7vUUlr2HG6FQRpQppsgFg/4bk3ux403Y6irsUX2yTSviiQEpS
	U9YzEUVLvd+EMnk8RHGOd6fuDfqgzeq15M+v+WxqWy1Hg2DJ97ApoPrZYU59n0WnYQjbFDoDu4m
	tJuwagbop0GHxOlrmsxC8HpupWe0ubxFBAziJ7I83pSdM7C5Cd/v1eP1S2tU1FEetmSGm4I0fR0
	W8HjCmVzFHrH3j/+sZmExJHB21Fv9PVgWx3WiQmh1OsqFSwXdHHvJSgmp6JmispGbiLaZwWyHon
	2JVfH3Foam2ENtWjP4pdVGRA0+7qD0SPNLUgnwps0eirS2GfURZlV+vAK5hEjUfpy8Eq8XJSnU9
	9JH0HvlnjFKRZnuejaG6uRnETHMAAP7DjThPjVfCu5gbsg/NuFVy7boJ714aHr6AiPlHyinPS45
	cSZTbMfQUrdpnhjkhUtG/ARGXOig0B55zYPK27UepJuhahNKl1e4fqd/fwGd3Gi041f+tAeOBVr
	m7onc8dcuJlmnqsifYb9bGczUUM7RzUqF1mOMVGhmK3kxlIlcJvU9xO0EX8kVaWmgulgtDo3+WS
	r41W4UOuwhjd8a84yjwOxdHyFzsblbzAVwkE=
X-Received: by 2002:a05:600c:3e16:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdb2539ea0mr81326775e9.1.1797783362737;
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm4716853f8f.12.2026.12.20.08.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Message-ID: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Date: Sun, 20 Dec 2026 18:16:01 +0200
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

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS,suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
