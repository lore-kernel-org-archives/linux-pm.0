Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032522;
	b=jWZBFMJ6R+Dhx6svr3+nqrwc551iotWJr5R2bGTD/PHotmV9Ria9GQ2a1jrx+zlj9KaR
	 +1x4MC4c5H8mCiq5rx/NNvOjj5kPlvwFaG1RD8zSYpWyQBv9ppR4nSl/7qu82YpYeMNmc
	 BZf0HLxz1sV3nosylCBedKL4qfirYcVhqzf/Dr5VOPSWNA1cpF7Ot0fb3fcIeCTZQ7dRj
	 k82HU0XGtGM77GgHITNfIe3rwl7SX/1cdedvjD/SvG1nvlQFxA9HNBpuURJ8abx5Jtwtv
	 ifJXCiTX/PM8zAmyd5M/bD45/lUE6e8/hNROuRzddS+7kyzZD7JadsbN1B9+vFzsSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
	b=vj7Ay73cWbHWSe5FdhWQJdR0/aDptFYtj6R0pfpbX2pVFYy/MA3W3BWsB/dPqOuwFHUx
	 hZtEsD8re2VdRqDyC2+O696XhtA+i3zsI0IX16s1NFPBINBWloTGYuv0PHMTeERDWTLNS
	 BrUj9hP9nQ+7VCnp/GuygyfJrK2lBzWoxks+jq+sPbhJeEB0b/sZIwl4rt1rpF9DIA8MK
	 k98q2qB7VoF7uZKKFzg/5ooFXbeVihLOFTgtClK18YX+uSDCAs8UY1XcaW0eaZcT3d4Vf
	 84BTlIIl+3HV8azV+ohl5DvDmMNW13AKe8gDF/iB6I4/wieK24zMJyimzUkSiG0+qAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716B8606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so97773105e9.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 01:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032521; x=1796637321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=M4qo1pxZV/tx+12Vh4FgAFp2NX/SVIvIi9axDY9Vj0dBQGQgKPz1U9AGHcc1/7rOx/
         5ArrxAlsCDpk6VFgb2xdvUhcnX0Gz3KQIzNIbV7iitV9NFwrzCqoAX8TxFfZSa8+AH3+
         lOUXEtuQxYFpF77HOZk8Hh1MgRhIQQf7JbNJOp28+VqC8TsQatuX1RWiFb89IM+edAPq
         XO/arJyPgd1w0XYzYLCHG1rIynlyBgk5s7x0VEHmhtKLFUSXnHmT2BF7Y3Fz0hVyjl7k
         yCdJC2CNbh8yeO3x6ls0Ee4QmZBGW/jC2jLAo1xo5XCcOby1iGJM5bTtVcPGVryYY3pF
         9G+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032521; x=1796637321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=qnvnY4GCHnFaYlF2zJEA1cuAqKAZXunck31UAldaV3jvSx0QDiU5ZVhHCtry4sCxFt
         lB+TVtCki1VVu4dMxJe+CDgVEn+aRSeBvx23Xb6GmPmAn1mBpVuJRrKfEq0j7t2IWi9l
         OCdGsbzfZE09WtjnWoBEVLP3rtTVeJjUM/rBZjEl9d2IJ8ni81Le7dK3AZSgduzzIv2O
         GSaNOVVZqnnxCGdIku6PaNHsmPfmONnBzYgTwPh5Ajy3HXJrJDRyw5Gr0oWUi0ksUBlc
         q6lQwII4mnYi/Seg1TanWlBjy2EoxxGYi97Ug6UT07SW/fixewHMgQDgKHWCQV2gCE/z
         zp8Q==
X-Forwarded-Encrypted: i=1; AL+hErHR1tYSBxIOkxaqQqIiUcQF+5qBXytJQ28GxxsWPh0YyEHShttik2Li+OQ/TF5vA/E2KwtX6iD21g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jh9E4/eQajt9beNg4eG09Md8JKccMETQaM/v9oLsFPhe+G+K8
	ZwNR0MS7zDTLw9MCyXPOq7BqbZ5wab0Jof8E8kVFEVWo0z96vlIEB249
X-Gm-Gg: AZFdTZdZh3melP5UUpPf86aRzVFLEkA747+62uCVPetHeRZrakdPCYZwDNCwtpoOioJ
	IVTrLOa1DetvGi6KaUUSZuRIO/cKKUBvADWjkAPwDO7uX+nd/ICQlrBQ7ruF9zqPf0Tsu7KXWeR
	A66kLr1LPVsw9FMQ48KoHspRM8bL3lws2m+hcJz3uzDybye+fPzjhj7JEheKgYEaVNFUpf5yntW
	X9jBL22BjJkSLEIvjkaTL/1P36nF8sp5DnM7uYg3Pq/geoU+dtb43L6FzW88j/UuGxnrIBgaq5E
	sWVpQPdH+PaMkZOeT1/T0f4rUS6+D107xlMOzcVMDmnnW2Gz+O5CVTLjqjzNyaB4Sycvf6ABEY4
	wYWoq7/smHYF6/btQioeufo5UQm1wCICNDlVCPpvUf9kwkZiUX+a7/jwaSGg1M6NUtCFYhe9sVz
	pBZncV1q89pSM6Q2flE/W5WOZ6pj5K+8jmX10zSXMJoDBzm5IqNJ7lnCjnFr11n5GvHPFUkTrql
	41PkPEw1YCTjedTtO+aNC8ar8An/Do4RMGT8l/AxjxHK8LObJI3A294TG0O0qPXQX+Lo8jsgpNT
	ihEOYSk0ef6+WKr3ijqg4tqJk7Kfj8mGrVhjAMU2GNM22FocXvR0Hp2RIErXRdHDVI6x1Ao2KQA
	=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr771691275e9.6.1796032520585;
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
Received: from hp-omen (136.red-81-33-191.dynamicip.rima-tde.net. [81.33.191.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm910460675e9.10.2026.11.30.01.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
From: =?UTF-8?q?=C3=81lvaro=20Mart=C3=ADn?= <alvaromartinrdr@gmail.com>
To: superm1@kernel.org
Cc: acelan.kao@canonical.com,
	bartualev@gmail.com,
	benato.denis96@gmail.com,
	corbet@lwn.net,
	dnaim@cachyos.org,
	driver-core@vger.kernel.org,
	gregkh@linuxfoundation.org,
	kaihengf@nvidia.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	m3rthn.k@gmail.com,
	mpearson-lenovo@squebb.ca,
	pavel@kernel.org,
	rafael@kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH 0/2] Use hibernate callbacks when shutting down the system
Date: Mon, 30 Nov 2026 10:55:05 +0100
Message-ID: <20261130095507.43584-1-alvaromartinrdr@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
References: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Mario,

I tested this series on an HP OMEN 16-c0xxx (board 8902, BIOS F.27,
Ryzen 7 5800H + Radeon RX 6600M).

The test machine has the dGPU behind \_SB.PCI0.GPP0 -> SWUS -> SWDS. The
dGPU (03:00.0) was bound to amdgpu and the Wi-Fi device (05:00.0) to
rtw89_8852ae during both runs.

I built 7.4-rc3 with this series applied and booted the same kernel image
twice: once using the new default path, and once with shutdown=legacy.
Battery energy was measured before shutdown and after the next boot.

Setup note: iommu=pt was required on this machine because 7.4-rc3 fails
to probe the dGPU with the default IOMMU translation mode
(IO_PAGE_FAULT followed by "PSP load kdb failed"). That is a separate
amdgpu issue and was identical in both runs.

Results:

- New default path:
    power-off duration: 97660 s (27 h 7 min 40 s)
    battery energy: 67.766 Wh -> 67.766 Wh
    measured drain: 0.000 Wh (no change at the reported resolution)

- shutdown=legacy:
    power-off duration: 46364 s (12 h 52 min 44 s)
    battery energy: 67.766 Wh -> 62.682 Wh
    measured drain: 5.084 Wh
    average power draw while off: approximately 395 mW

Assuming a constant average power draw, the legacy path would have
drained approximately 10.7 Wh over the duration of the new-path test.

Both runs shut down cleanly and booted normally afterwards. No shutdown
hang was observed, and lspci -k showed the dGPU and Wi-Fi device still
bound to amdgpu and rtw89_8852ae after the next boot. pstore was empty
after both clean shutdowns.

Tested-by: Álvaro Martín <alvaromartinrdr@gmail.com>

Thanks,
Álvaro
