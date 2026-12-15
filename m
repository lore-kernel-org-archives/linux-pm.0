Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340757;
	b=iHO4rDjfS0RTF8z4BODHDYqFv7J14ys0MpXJKOQvk8DvyXHMYTjIAYJVIdJidTUY0QcU
	 UuXumxgGxHye8d2++4dpXAiySxEBl27yab04ggGrBTyrGI3WHBgneDA6+zgvLzThjMm7h
	 FR6uRxcoLeSPqxTWVhBrPpDTpXqrZjNycnLr0YaYQWQ5GNoPrvz4efliV7twoIN+JHHFg
	 mqt2GDM5dW7NZ0SSj41vKh/wqsXEc2E6yARN1uvA58WZGmck7S1jNj0QY9ybP32kDoIXv
	 Sw8/Y2LKdo/OReJSHMF8zoQQKH3WFrDowvDC9tqmXfkjCmDYvGX6MEiswWZK7lQ6C0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
	b=nQv7ROaIPPamzDUG6Da1+WRyk1//I1oZCuWHdk518PRb4v6rIUBrKGHKRFygs3mI0r1D
	 iCt0xKSZNr3bmLw0gb+6+gMyeD1YyMQjBIniGlrucXS2hJbBnQC+l9XEbfe/fOdVOP5Uy
	 rz26AIe3MZxHGf5QrViNUXJlWDgl+pQs60piNmgKiUrfVWAURkEFFBCpcjnbdSDO3i8IF
	 80NBuPVStkJkrFjS8czl6L2i8JkirPmXB/SxoZU9PK33ZS1NMSk7S+gZqTBKBnsCgcBDq
	 IRINKWXwK6KYsoujT2mW5AMLFIXwd0z5AVW8AcpApYm54iHMYkhgMIBGi+5LhH3Jc/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B64606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so142909566b.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340755; x=1797945555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=zS06TX3odpz7jrvpI905ndLgmadd0xhgpH1HyASSKmJ3J3vs6nOqhL+sWU7nhb0wjy
         S7kLZzK31UZt68SknhThm3TYj6hKk7J3nTUo3/VbSlnA1uo+FX6iADJYuhG4EN3Tn7Nb
         KYiQb/JfyjincnqO+S0pC7YIkOGvkGcZcF8U+wiu7dukwjtaQLOm9/c0Vuj7DbhGw4J7
         z3A6YESBh6ksntr6/M5JBwLH/nub76Ut4IYTEmheVRqreSIHLp2L30TV7cBvZcahxT8p
         colZ5NRFqCPmAnY2BFS7nVknoQrm+P/ksDEdSeP0Ji2QdKcPFSOX3MyfmdF86snw32E4
         febw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340755; x=1797945555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=QOH3h51i3YHEbTx/b6hKV2oZzKMN0tjyFm8HNMwWJSzjEtfRK+8AP/IctPkPCjzAzc
         eTLuHpsnrFdIeqyyQyOsp7ucy1q5sNQJmJitVu7lPQU3mWuSJ7su/XNAZ8hfxnF+HxIP
         noGVgagWxdaVy3lhx4+tYaaMj8rU8ytGxJ4YfJBowK7hfjhqXTO9+6oTbtcpgYaDtejB
         kteflwdyYgOjro99r/C7fD7qr2WsInYcKR8KD2raQrLgX41LrDgshwYV4oBXPZjp6qK9
         2ie8/EuXfrhxr0fcx6UFeo8F+To9YkCY9YU9a69ptsEuQhDq33OYn4MXlDOZHltBYbdV
         CHHQ==
X-Forwarded-Encrypted: i=1; AL+hErFcoy3SjjbOZc6DWfv75t/Gs0HMdG8bdvIK1iXs8KOU1y4/HRZo1VbqFWruasc5TUf8qOuc16BoOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6w5hLp6dlLuiw9Xl6/KiYR2MYZrAiy3+qDapPzlJEalDNO9RH
	N0pgPEKyv4I5k+/xSv55VfjWPVCYjxm3Qkh5FdyxFcKjvwoLHyFhm5lSp5eFYWGfh6k=
X-Gm-Gg: AZFdTZf64VbyguUhMk2Ko6/Aemyb/5/vLwnxcWgA66dCnFO+biWpHFWnrD2BnWKCnEu
	JY0i2BFRs/PZeQmEUkwSORHQWDXw2LnUj+AvugcEP0xca3gjnnLB1AXHc8INYawK5kOvZch4ORH
	O9NyADY/zV/WgphhnRG+1X++EgAHhJnfu95CsBfh3GzD/fBOshdWeidNEqiTl35mqNXla9VBw7x
	bD8Zu50JGoyY/dMEIPCjrfN0s2i7gI8W0Uz01VpRcVXNQui85OMNZEgHoD/RvfnLj8twISdqrZw
	drSEjVFBjXdTf/A/zQjVSa5NYdXCDRrAVC4R2EeilbdRIM1gRjGSwbs2kYOws+dpSjoI+h//rwx
	PZD4r/AtyT+c98hHXgzaKmGn3hvYbFSbFcR2Hmlh61wgOCaX/ST8Ry7ZDT2skk//GsLBYt183C8
	5wH1upVQSaFZgVXije5dZVUoISs/KeCx2PrlbnkmTaTmz4FvZMUAwbYLW7OZxXfHiGwcwMwo1UI
	D6EQQQLAuJmoAX/xd+cew0lf0/L1wbqfsRLfbAk/rv+sz588kRPBiER5kzrgYNkTFMqQR3BfCSf
	pQcL0CLQSxd7DOD6Mc2PR2U4unqjmuFxDxqUG5k=
X-Received: by 2002:a17:906:f51d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c564b2a4bf9mr194353266b.24.1797340755292;
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fdf5sm3776142f8f.3.2026.12.15.05.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Message-ID: <aa3757dd-5c23-4da5-b30c-154218c9115c@linaro.org>
Date: Tue, 15 Dec 2026 15:19:13 +0200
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
Subject: Re: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The patch shall go via the Samsung tree:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

