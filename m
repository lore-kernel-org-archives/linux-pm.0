Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730225;
	b=p6SSclVaIVMbq0Cb+bZaf8GQo7ZOkPXvxrGHou2rMeB2VNUjWX2vRAXjTzmVXCuV7tzZ
	 RK9rNAvCnmuS86MiuBwInJ2uOHMKjzthvvmWimW2HPiyGIZcJypiv+lHw2gT/F1CgYWWk
	 UKr4saY49QRkSc3brOV9F+I906phW3f8cBvYAX0p4vZ20QqEDP661qOxZ3ectE6wInov+
	 247GugrbI0l0OWdboey4fggSMdkhwFMfGYGRtY3eR3j6svyJb5ojkXWgdXBQGFnxkj9Ts
	 B+49TpFi2KAqmBeYwETLDXC3+Qx+fprO9FSDMTIQuYMxe3GoEeBxc6h+PHfwzAuhCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
	b=1qYf95AhXdvhAeeYeJJQeRyQD/6W2DAxI7Ci00yy1s9weJaL5dUuEguwdYClVR9ytLie
	 NyoN//eiWXa5txOb9bY/m2qE+cORVudrt3PioaZo4f/cK0em0g/4P0dcLvnGIqMlLkTyL
	 UHlENZLzDDhjsalzUJzpCFQlV7iIlBupRHQ+AiB9pNYsi2RzknRSdX30ULpzU0pHAmXHr
	 O0NikIK5NW/sbpTGOsJebqC+S0XJy0UZf4B9lSDc8ybT19blzKH79ckzXZlLc+sIH9wDo
	 nP6+IwCtFeBMCzow7G87/zvMUQ2XmH99NTLtDXcImBtSNi6KYOhoylfDz5k3VQTWfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F73D606A333
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 01:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F73D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1669146a91.0
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 17:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730225; x=1798335025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=EreJKwiGN7FQZxbtMJ7m8eA2jvLzt5a7UiME8vfCMLvEChNl/+74SbvA8JqPJ/998s
         uw8p8lHFRSQwGfX/oXELYEkT/iMv+9ZN3stGu6Jr+0V5zIR7iPI125BXpA5QfEDqd8i4
         EIqC4WDwGhLkAG8J1bc0g/XhOWvLNz/v8FuJ+9+P/oq+sAMkgtrEtUfVGEIasf5NMmgh
         QcSwof3ETvKiQV3XWJzbdSC2ACBW5SVu8x4p0O0JYznDPFBzVDUEW3tMtj92i71Ysz8q
         RGqmuuEgdNoreZcVUYAHZxxry9HYrPBgeAeqZQZ6d1C7IhjqhkdC26jqxZxY36flPmVR
         wjkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730225; x=1798335025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=P+Ahxy4tmiYNljzoatHvAhpZvPX54KEICfzeChyf+PUN4S3RAM9ZjVAMkyaa7g0pFH
         CC5+nUbj2bgVXcXb/HXW6QXLX18HVvqzyzk7CpFRYBEiGvmS6IGfSpAhS56dKaeVDg4J
         tKebyaODkkZoO+JGGppCLCAS4wEkHf960/SAR8+LWC2YP9i3+tpIBPoeg+sm7f+CBDSv
         Z9Ysm3wkdSoqDx+S4sWLMv7lRq3IWYgoWDWvRrgA/9qIA1aGWeijTG1OhLhdKNfMeoZV
         /wbNxH3PWu41E6Hf0bthKZeZJKzCYqPwwUPRmHJZe5H21nAzg45XVUyHcaG/5yOIwFwn
         CucQ==
X-Forwarded-Encrypted: i=1; AL+hErEyuHcmZ4cLEZPKrt3asNdT4fPjPsXG/vOfC4pmABb7aNUOWchjMuYYRPSkhxy7Z2iNAs5U6H0Ufw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9QiFOllh9J8+T+893PPwmNiWErxZ0w8BQQQisabDMvuCU9v4i
	6Kmrdew80w4k16N9Ad8UoRRW74obzBCOy5vMwSpDuEEMyaNsqk8kVY1g
X-Gm-Gg: AZFdTZfDUEiZ2Uie6oHu9GQTo19rvaWQ7PPQFfc9CCSmqurvR6I6CXO/wFmx5ow260v
	+5rjBnfSiiosq8AzIAwIhRYpWC+tX5FxFXFoZTMXUqJBW0+gQWOpq7rFLF3HyE4d13SQGpdQnbm
	Xbl+JmE4YDf+mcuUQ8NOCsOmD4nlkqoDAQ6Rtb6KITkLO32orbG3VQ4So7tKvFi1VlK7Fs9K0Gg
	aTiVa88rSUx2u6m3zc9nxglZcxyN+Ori6O+zcA+ZnXYLsbOdnGjk7wduhWTwmAh6mVj7L7NqHkd
	zRGZjyoOntP1ZnK6fsyqDxyzqsm1dsCgUs2yoejLN7OQX847iaMTMb1X6AgeAaTNmI4EtPGoRii
	rILEZq83nj2JMAkqcBvf7xtUS0oYOYJmAVq7zkRefGZPdV5DgBJ15pSG3gEgbXGGxKM5a8xhFKz
	hOjtnV6tyiQNn39fUi8i4IJCSxHOfTsmuYh/aM6pNTExomQ4zto8T13NeyRV5DxPdouV/GVvwj4
	r6eiFa4H7PW8HSD+4BUm8a1o4dUd5JQF1LyJ6IyECF/qWcjacp4N8wurRK75mhcbte5oVGIp/9d
	uKUefosbn+sIYykQy5/aXsywQnsYi4DPT8mHN8leY8AtIq6ek/tsOg2V55szj/wYAZqw/iDUvYN
	HQD2TZbMTQqGuhX25+sdH2alfRMgwZvUvkn7k492e2CdLi31WcxMXJuW6OcuzE4K04qwvx1ZXfg
	pkmZL3J36SzHIFc6gUl5bOvrf8mVL5N1hq1lHdDWAN9A0H5XeaLawgz3xcoCypQhYFK3KHcAbFF
	nS3ZL4VzA==
X-Received: by 2002:a17:90b:2fc8:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b9b6915d41mr2196298a91.28.1797730224756;
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm2368839a12.1.2026.12.19.17.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Osipenko <digetx@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Martin=20J=C3=BCcker?= <martin.juecker@gmail.com>,
	Mithil Bavishi <bavishimithil@gmail.com>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] power: supply: smb347: Set the USB input current limit from APSD
Date: Sat, 19 Dec 2026 17:30:21 -0800
Message-ID: <20261220013021.59268-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
References: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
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

On Sat, Nov 21, 2026 at 10:30:19 +0100, Patrick Fischer wrote:
> Bruce Robertson posted an RFC for a Rust SMB347 driver [2], which does
> not handle interrupts or USB OTG yet. This series is for the existing C
> driver; I am happy to test the Rust driver on the Nexus 7 as well.

Yes, please, and thank you for offering. Sorry for the slow answer.
Everything I have run so far is against i2c-stub, so a real SMB347 on
a real adapter is exactly what is missing.

Where it stands: the driver is still small. It binds, registers
"smb347-mains" and reports status, online and charge type; no
interrupts, no OTG, and it does not write the configuration. So the
useful test on the Nexus 7 is modest: does it probe on Tegra 3, and do
those three properties agree with what the C driver reports for the
same cable. It binds the same compatible, so it is one driver or the
other per boot.

The current code is here, with the patches under
patches-v7.4-rc4-smbus-io/:

  https://github.com/brucer42/rust-smb347

It sits on v7.4-rc4 plus the first two patches of the I2C SMBus
I/O-backend series [3], which it now uses for register access. I
built the July version for ARMv7 but not this one yet. Let me redo
that build first so I am not handing you something untested on your
architecture; I will reply here when it is done.

> Is someone able to check the meaning of the remaining STAT_D values
> on SMB345/SMB358?

I wrote the original driver from the SMB347 datasheet and am looking
for my copy. If I find it I will check your STAT_D and APSD bits
against it for the SMB347. I never had the SMB345 or SMB358
documents, so I cannot help with those.

Bruce

[3] https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/
