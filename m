Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148627;
	b=kmfE27qnfKyVOSAsivn2XWZRDE5eugifPTW135+A5Ew82HcYaNKcgh3JOkzlwV1SF+Bg
	 61kwm9FpBT/oHUurp5h+n7z5o8Xl6fKgTYUEPOCnuO1yRt235DID/CjG+SgdQrBKCJsx3
	 LByOmekKaBqXfjZEvZl1e2ZVNLqwJEHKSIJfF6yZTDdXAoAo/qefb/UA/+UTWirGFrmSL
	 epUc7MSlhYK5eHztPE+7UHEp5pri6GP4beImEG43ln2z7arGAWgrQaqjFiT2udplR3UVO
	 +AwNn2UKGFpIv6SDhTwgCYQjp3P2nfizBK5phMBSrMDEXhfBpzIlkDvqoioLVdpSrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Z+r1ZTnx7Oo2sjpH0jGDVLBhqDcojksrpbY8w5PB914=;
	b=bjLEyK7VWwzMguhWfpMBW6CvhO1cWspwQpxXGc9I91V2zbOYYdQUsLR850O2IoNXPOdF
	 4upGi1L+NqYvr5znaBrRaP4oaw5Sr+ZFdGrH4MFjTSNIRWDNLrj1j/0tDygAiwgVwTQNL
	 r91lDWrI01RMecvwXUtchl/tNJSYboa5Nv/WE/ZZHgxpmpyHm/NIWev60sQvA6aCtNZMv
	 Oti1WXafOEWYfpK3rmU+xa3WJFbz7PHHss+sBD9lpHqheIrqyXeh9HBKcvIhPUmmCPFZq
	 rj8r8QxCltWUvQU30NLO2zQpqhW7UIzAHVadoI7Zzgd4orSjziY7chvFqQUVyYKAlxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMq6vlqI;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA60606A31D
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 07:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMq6vlqI
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so18868791fa.3
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 23:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148625; x=1797753425; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+r1ZTnx7Oo2sjpH0jGDVLBhqDcojksrpbY8w5PB914=;
        b=DMq6vlqI5Ioz9Z7bORqyk1M/od35XZNzJSCeqsoJRYpTP4BpqXKlbmW3tAufvpLiPP
         /HOGsOx+3UUDY5BgzKYcSFL8fwNl2VJgEMnw+T0HFnwhehiU9Li09vHMYJVXLRqfZHjB
         avAsMfZE3y7JrJLsdy8Odzm+3/8ZnUn52Eu0oHy/ThPYtio3X/g3xp18Cqultd81tP2y
         DN9trw9WR1IgVUi4URf5OqhQzVmxzruj0BTSvbiPL2dvTIGHtCIMeCjalb+2hL28srsP
         B1tic19wzw51P2QEEz9gM5eQtfvvXsfsQrsxeCUtIb1x/OQU1pzbsMQ2X7q8L+K06Xcc
         ZwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148625; x=1797753425;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+r1ZTnx7Oo2sjpH0jGDVLBhqDcojksrpbY8w5PB914=;
        b=Gz7Sl2EZhvrGlQ5DVcdX4gmLz7A0Le3FEzfm9L36ClUQvJOMy8qceQEZz4Jlz90j/U
         vxPfvQvOEA+x3kAn6wXV3ohuci859vAngJHUB6YK2lej7wUgJueWVIOWTOflUALN5uNo
         woV8DoHLrTX8RO/atJHYeZB6dVIoF7XvQTSwS3tC2EH2+AZZxOHYyKRtEzlHEIwEU1GM
         CIWyYCMCkZvJ6AfrZ/lP9Xc6ZOAbzMk7w92ykzS5EnPpRGDkjHtbswmC+wmPj0rNV1pZ
         ooOQXy6BL+WWGuF4rZMfO5UUMNB12ZZ+8IYOBwf8XMfXncXax3oEyQcfNF/lJ5ARV5gL
         t5wQ==
X-Forwarded-Encrypted: i=1; AL+hErEAtU50wC3jrfYVe/OyZpC5ur781eJQTZwUdO5PihAj5DUakbWfAz6AA52XpH1L1ndahvZ22rkOvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHiRcWGhHjb9VmxJegy3J5yqNXxZBmomDvEPozfGb54P/d1i5Gv
	JP6fvfpVM97goZh6wlyQRUzKmyapwjBRYG1YBTyAJuos84+X6qq1kvJI
X-Gm-Gg: AZFdTZcKyMs1TnseYS9iYpFiU6UQkSixYkk3VcCbFx2C9G1Anut0toswwRzakCwzjuJ
	64eLRrh6I6BV2wSZHWXqXVCbvDYau0TLjrEMfxeX9J2oZ0tL8RR1hFBohKBaAVTjSIDCVm4sOoa
	FPGbqwOZUR5QHWyggCmGOhN8Ts7Mye2d6czJtcuIufMkbCvo1hsu5oKmCagi1bqld5WdaXTihkQ
	oF7Ss/51RoXSBpB2cPE4BzHHzCi/6tLP0Hu5Cdn07OlDvvZnEE4A7Mnt2UJ0K+COJ0z14jWMqTz
	QAvTUy4rwl8ppsTHEZ8Y82xHnj0nZBXAeDerdwOBQiq5pIhFHwS5aJYSa+kHxGq0l8zgnoe2Fnr
	E1ozIRiM/C1KtHi6mt0lsTovVqJjLiC38m+kTqcCwyKRNUu5ySHqy5ZcnbTEW/hJB+sxi9dLzfG
	95l7pkdnqL8Y7eJn5Tjvpekle2ubrI96eDMdZGrXCnyG/UiTYnfeQLJRmCdeF5E3876o4mfk6V/
	UtGzfiZ+3rSo+/CtwO2bHn4V5r0CpSNa8GFbZFOYxtccfLm8bzvkUXsHcQm/fDb9+RdtYRFpEWX
	1y5YJTHrGcpL0E4C3Nfr6kkvhRSQv6q588GS3Lsj4MtLjUILxtIWPpi7dc0szdlALsK77do=
X-Received: by 2002:a05:6512:3d92:b0:5c3:9b2e:745 with SMTP id 2adb3069b0e04-5c5160f23d4mr580833e87.49.1797148624667;
        Sat, 12 Dec 2026 23:57:04 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bfb6b2d2sm2390031fa.32.2026.12.12.23.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:57:04 -0800 (PST)
Date: Sun, 13 Dec 2026 08:57:03 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Message-ID: <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Hi,
I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - Glymur) and the
wlan power readings seems high to me.
What is covered by the "wlan" power zone?
Are the numbers I am seeing expected?

Measurements  and calculations:
	# for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - %d \n" \
	"$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
	sys - 1797146497.399841265 - 1574556640
	soc - 1797146497.403290791 - 416479492
	cl0 - 1797146497.406641410 - 38297851
	cl1 - 1797146497.409338061 - 128548828
	cl2 - 1797146497.412391228 - 144178710
	igpu - 1797146497.415738461 - 13119140
	nsp - 1797146497.418881837 - 475585
	infra - 1797146497.422992987 - 86732421
	mmcx - 1797146497.425857661 - 5271484
	dram - 1797146497.429378074 - 55445312
	wlan - 1797146497.432394156 - 836980468
	mdm - 1797146497.435532064 - 0
	dgpu - 1797146497.439200864 - 0
	# for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - %d \n" "$(cat $d/name)" \
	"$(date +%s.%N)" "$(cat $d/energy_uj)"; done
	sys - 1797146508.899871381 - 1931773437
	soc - 1797146508.902295060 - 527566406
	cl0 - 1797146508.904701186 - 40932617
	cl1 - 1797146508.907538777 - 171462890
	cl2 - 1797146508.909714640 - 188040039
	igpu - 1797146508.912117120 - 16180664
	nsp - 1797146508.914704291 - 475585
	infra - 1797146508.917318285 - 104117187
	mmcx - 1797146508.919815611 - 6354492
	dram - 1797146508.921845378 - 68367187
	wlan - 1797146508.923840874 - 1009947265
	mdm - 1797146508.926073561 - 0
	dgpu - 1797146508.928714065 - 0

Time delta for wlan readings: 11.491 s
Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
Effect: 172.966797 J / 11.491 s = 15W.
Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 320MHz [FastConnect C7700] (rev 01)
