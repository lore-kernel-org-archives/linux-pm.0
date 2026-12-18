Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586734;
	b=oOyZ9F/eF8Xom/OLk4ZdwSYrcyeWVIltiuodagT5nlISf/0fIHd+pEKZ5p2dXA7jucNx
	 mhZ5i/q3ins+Z5thAhPtRvrNmDwWT6WAVa4OQe2auKSbPGNveuHYMWlpKOv3ZmPTUQjPo
	 7Dpk2hoTX9sEiAQkg7XeAdyNsQvNA5ikaXzMJQnH9IXlkHCEyHjiyB6xgArS1o25BYaXo
	 Zr+8HzLa/RB43vgf1VBW8xIW/oz1HxElkLkSjNpeWe5oojMeNV2mSx9M8QDKlf38fwBg8
	 29aZd6w67G8Vgs9fjE6NcHIEvB+tH8pfQMhXpI5sf3OXE9laI93OXMzMqolxfUrHstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
	b=Xdq5Q6CtTRvMfJVdT7tlbqQvApHMyD7m71d5mC5o1XY9s2oWbn42YHmbiapp9Y1vsddJ
	 Y3UIV5BUwV7TF3HzqwKNssHWOsgSH8re2ErxcqVmxxqpVMR+8md/B8l+EQKVTz6x7EQte
	 ABPcZrQPYMReYQc2kO0GJaGyb/uu+jIF7xLF/uYrd6IhlB5dh2zNCzrB3oiMZ4Tw9XmvB
	 SnLadkZlQolzbbc31iswibd8Himke5kXEtvyoi1K1FBRJpd0QVQg0BFMRrJE1d/h83MZO
	 oOWTzU/pxsa//U+HY5nsJft6c3hZxTH6v6lCMZNp5ojFnb18AWGl+YNBmFxdNhm42uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B89F606A337
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B89F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so13563265e9.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 01:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797586733; x=1798191533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=Qqdd00rVsaXnvySwEiWuk33jiEWXfYU2dJAng8TSUJbcc1pL4WPs1rPxVSZR13tQ+m
         IQ03Gjg82iLOZQdypzn2vz8/infPGMvOUCfT46g1q2pW38t9lQtunYIyUaLgJNQ1oG/f
         vp6Hgn8b1Foju9F9B2pFhicOCZkcaKycWSVOt7hkknasisWRDdCExSDyLcU0bbk1KaKD
         gjYlJE8nYKYGUM0qhHpao3HFhol6toVkBB7LIH04UFmU+i5auYr9HAnoXcHYEsm93CIw
         /Vjrr2tcDxoTthV43zHDo2ayZtQcujasx8yp5jkiTB78XXSWV407HEePh8B5CREW6C/x
         Mb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586733; x=1798191533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=D+vrX3MiuPZ1vKsEAz9bJhq9LsacZ/Ix8TIu8Gjq0rkT7pmtDqcDPqczctn3pjilR/
         lj8vn5Q0UpwMF3eFJitdt7HHotCvMOMWRO67N/90K0IIutJjKlePOCPZKIcE6N1CXvG1
         LldA8NG4iNi/wxQbyp4ndbbTWJBYtg+99Xmolz1fnFRhJE10BXjPTBiJB1YILl+mHsdA
         UTuZwfNx8RYy79QTjkyPUUGNGf4oqDIzFplsoYXdkB4bqQohSGVIa/CvIw0rQ70VIINe
         Hzo0mSN2F+218OtnGfg80efu1kP2L5LGCE0SdtxIHArKM1BP7OF2UbdJe2oJA2C1+wm8
         q0hQ==
X-Forwarded-Encrypted: i=1; AL+hErFOgdwNn11TRgMDqh4za5XHaJh9wd2dbIe/Zi7VaEzKNwUS0hON8Pg9Fbs3xPgoLra0VcVvaqidXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1JzZaAbDC8C3IaNKd7FUc4kxXxMFoPRRjmFAfAT9CV8ic3YU+
	wBTTn5tKJn0M3ocbz7xAI7/FgzsbUG6pXD0r3u1j2V5dja1wTr1W66v9V5/IktWgGHg=
X-Gm-Gg: AZFdTZd0tkjIuSGbkQZnGH5g20xfwWikNBPbCou7srWSMudCDk9FmI+KNJ4rpZ6c6o/
	mq538norCTXHp3v8DHCVWmOEE1QKHW+xTUPOfZ56+EFjtEFN0pOeIN4JSV6RkkcpuZP/WeOCvpw
	BNV1gd84zq0w6332a+Gnu+hKRh0rm7/awHoSnGTcwnW40okReslpNVhJwBSoHzdVE51egxWP7tf
	GxfjVQ7E5Nqf4a8w8k/J6n4p8hePbsooDigmDBVD0iC/55NJUz4Dy3Li8mgM7khcPVETFRRa78X
	12U6sOzyH8lSBtPmlRHLa5CTB8R1eUfFfeLUS8EEuAXzZRfOF17B0DahAXvmRPAaqD9Rx973Isn
	rRUWhu2NsBVoDxadJYE9u16HMveDiiLYsgCR5uEQkUI/nwhr+duZcPFHghk0mRolXJTCMlKbV3I
	PSZWCPff2ftASicWueZz/DNXdGgBtiyz1HGOIBtYwlJ9tzt5yng/iOSzQ1f6BGFqs8+Pmdwrqk2
	k3wbLy6Ee2lGQLRpPc0jiOr/32kyHbL3vB+OPeeV7PC8fOtOs7y/nNLVXuIY/03q0dys2esnJ90
	fVnm7RGEEh+qfyHXaVbxMLUXguFAd1aBvI5LJtbJcxkB2PLFnt+JQ5kJBSBi
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr75484255e9.11.1797586732792;
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm282535875e9.9.2026.12.18.01.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Message-ID: <ac7bddf8-e57c-4e2a-a4e5-0d7db5906520@linaro.org>
Date: Fri, 18 Dec 2026 11:38:50 +0200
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
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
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
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Arm FALL[0] only if low >= 0 and the zone is not polled
> (next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
> struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
> acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> load unchanged.

With the rollback gone (see my reply to the previous patch), I'd
update sensor->hw from next even when an IPC fails. The core has
already recorded the new window by then, and the IRQ filter should
compare against it: otherwise a failed set_interrupt_enable() after
FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
cooling that FALL[0] then reports gets dropped.

> - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
>   restored the window 1 K below FALL[0], and user-space thresholds gave
>   12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
>   1090 were dropped FALL[0]), each costing one READ_TEMP.
Correctness beats silence :). It's probably acceptable. An alternative
is to have a driver "soft poll". While unpolled with low >= 0, a delayed
worker calls thermal_zone_device_update() every P ms instead of arming
FALL[0]. Do you think it is worth it?

Cheers,
ta
